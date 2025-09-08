
unit PedidoDAO;

interface

uses
  System.SysUtils, System.Generics.Collections, FireDAC.Comp.Client, Data.DB,
  Pedido, PedidoItem, dmConnection;

type
  TPedidoDAO = class
  public
    class function GravarPedido(APedido: TPedido): Integer; static;
    class function CarregarPedido(ANumero: Integer; out APedido: TPedido): Boolean; static;
    class function CancelarPedido(ANumero: Integer): Boolean; static;
  end;

implementation

{ TPedidoDAO }

class function TPedidoDAO.GravarPedido(APedido: TPedido): Integer;
var
  QPed, QItem: TFDQuery;
  it: TPedidoItem;
begin
  Result := 0;
  DMConn.FDConnection.StartTransaction;
  try
    QPed := TFDQuery.Create(nil);
    QItem := TFDQuery.Create(nil);
    try
      QPed.Connection := DMConn.FDConnection;
      QPed.SQL.Text := 'INSERT INTO pedidos (data_emissao, codigo_cliente, valor_total) ' +
                       'VALUES (:d, :c, :v)';
      QPed.ParamByName('d').AsDateTime := APedido.DataEmissao;
      QPed.ParamByName('c').AsInteger := APedido.CodigoCliente;
      QPed.ParamByName('v').AsFloat := APedido.ValorTotal;
      QPed.ExecSQL;

      // Pegar o número sequencial gerado (AUTO_INCREMENT)
      QPed.SQL.Text := 'SELECT LAST_INSERT_ID() AS numero';
      QPed.Open;
      Result := QPed.FieldByName('numero').AsInteger;

      // Gravar itens
      QItem.Connection := DMConn.FDConnection;
      QItem.SQL.Text := 'INSERT INTO pedido_produtos (numero_pedido, codigo_produto, quantidade, valor_unitario, valor_total) ' +
                        'VALUES (:np, :cp, :q, :vu, :vt)';
      for it in APedido.Itens do
      begin
        QItem.ParamByName('np').AsInteger := Result;
        QItem.ParamByName('cp').AsInteger := it.CodigoProduto;
        QItem.ParamByName('q').AsInteger := it.Quantidade;
        QItem.ParamByName('vu').AsFloat := it.ValorUnitario;
        QItem.ParamByName('vt').AsFloat := it.ValorTotal;
        QItem.ExecSQL;
      end;

      DMConn.FDConnection.Commit;
    finally
      QItem.Free;
      QPed.Free;
    end;
  except
    on E: Exception do
    begin
      DMConn.FDConnection.Rollback;
      raise;
    end;
  end;
end;

class function TPedidoDAO.CarregarPedido(ANumero: Integer; out APedido: TPedido): Boolean;
var
  Q: TFDQuery;
  QI: TFDQuery;
  it: TPedidoItem;
begin
  Result := False;
  APedido := nil;
  Q := TFDQuery.Create(nil);
  QI := TFDQuery.Create(nil);
  try
    Q.Connection := DMConn.FDConnection;
    Q.SQL.Text := 'SELECT numero_pedido, data_emissao, codigo_cliente, valor_total FROM pedidos WHERE numero_pedido = :n';
    Q.ParamByName('n').AsInteger := ANumero;
    Q.Open;
    if not Q.Eof then
    begin
      APedido := TPedido.Create;
      APedido.NumeroPedido := Q.FieldByName('numero_pedido').AsInteger;
      APedido.DataEmissao := Q.FieldByName('data_emissao').AsDateTime;
      APedido.CodigoCliente := Q.FieldByName('codigo_cliente').AsInteger;
      APedido.ValorTotal := Q.FieldByName('valor_total').AsFloat;

      QI.Connection := DMConn.FDConnection;
      QI.SQL.Text := 'SELECT id, numero_pedido, codigo_produto, quantidade, valor_unitario, valor_total ' +
                     'FROM pedido_produtos WHERE numero_pedido = :n ORDER BY id';
      QI.ParamByName('n').AsInteger := ANumero;
      QI.Open;
      while not QI.Eof do
      begin
        it := TPedidoItem.Create;
        it.ID := QI.FieldByName('id').AsInteger;
        it.NumeroPedido := QI.FieldByName('numero_pedido').AsInteger;
        it.CodigoProduto := QI.FieldByName('codigo_produto').AsInteger;
        it.Quantidade := QI.FieldByName('quantidade').AsInteger;
        it.ValorUnitario := QI.FieldByName('valor_unitario').AsFloat;
        it.ValorTotal := QI.FieldByName('valor_total').AsFloat;
        APedido.Itens.Add(it);
        QI.Next;
      end;
      Result := True;
    end;
  finally
    QI.Free;
    Q.Free;
  end;
end;

class function TPedidoDAO.CancelarPedido(ANumero: Integer): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  DMConn.FDConnection.StartTransaction;
  Q := TFDQuery.Create(nil);
  try
    try
      Q.Connection := DMConn.FDConnection;
      // apagar itens
      Q.SQL.Text := 'DELETE FROM pedido_produtos WHERE numero_pedido = :n';
      Q.ParamByName('n').AsInteger := ANumero;
      Q.ExecSQL;
      // apagar cabeçalho
      Q.SQL.Text := 'DELETE FROM pedidos WHERE numero_pedido = :n';
      Q.ParamByName('n').AsInteger := ANumero;
      Q.ExecSQL;
      DMConn.FDConnection.Commit;
      Result := True;
    except
      DMConn.FDConnection.Rollback;
    end;
  finally
    Q.Free;
  end;
end;

end.


unit ClienteDAO;

interface

uses
  System.SysUtils, FireDAC.Comp.Client, Data.DB, Cliente, dmConnection;

type
  TClienteDAO = class
  public
    class function ObterPorCodigo(ACodigo: Integer; out ACliente: TCliente): Boolean; static;
  end;

implementation

uses
  FireDAC.DApt;

{ TClienteDAO }

class function TClienteDAO.ObterPorCodigo(ACodigo: Integer; out ACliente: TCliente): Boolean;
var
  Q: TFDQuery;
begin
  Result := False;
  ACliente := nil;
  Q := TFDQuery.Create(nil);
  try
    Q.Connection := DMConn.FDConnection;
    Q.SQL.Text := 'SELECT codigo, nome, cidade, uf FROM clientes WHERE codigo = :c';
    Q.ParamByName('c').AsInteger := ACodigo;
    Q.Open;
    if not Q.Eof then
    begin
      ACliente := TCliente.Create;
      ACliente.Codigo := Q.FieldByName('codigo').AsInteger;
      ACliente.Nome := Q.FieldByName('nome').AsString;
      ACliente.Cidade := Q.FieldByName('cidade').AsString;
      ACliente.UF := Q.FieldByName('uf').AsString;
      Result := True;
    end;
  finally
    Q.Free;
  end;
end;

end.

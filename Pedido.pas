
unit Pedido;

interface

uses
  System.Generics.Collections, PedidoItem;

type
  TPedido = class
  private
    FNumeroPedido: Integer;
    FDataEmissao: TDateTime;
    FCodigoCliente: Integer;
    FValorTotal: Double;
    FItens: TObjectList<TPedidoItem>;
  public
    constructor Create;
    destructor Destroy; override;
    procedure RecalcularTotal;
    property NumeroPedido: Integer read FNumeroPedido write FNumeroPedido;
    property DataEmissao: TDateTime read FDataEmissao write FDataEmissao;
    property CodigoCliente: Integer read FCodigoCliente write FCodigoCliente;
    property ValorTotal: Double read FValorTotal write FValorTotal;
    property Itens: TObjectList<TPedidoItem> read FItens;
  end;

implementation

{ TPedido }

constructor TPedido.Create;
begin
  FItens := TObjectList<TPedidoItem>.Create(True);
end;

destructor TPedido.Destroy;
begin
  FItens.Free;
  inherited;
end;

procedure TPedido.RecalcularTotal;
var
  it: TPedidoItem;
  soma: Double;
begin
  soma := 0;
  for it in FItens do
    soma := soma + it.ValorTotal;
  FValorTotal := soma;
end;

end.

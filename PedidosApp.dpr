
program PedidosApp;

uses
  Vcl.Forms,
  uFrmPedidos in 'uFrmPedidos.pas' {FrmPedidos},
  dmConnection in 'dmConnection.pas' {DMConn: TDataModule},
  uConfig in 'uConfig.pas',
  Cliente in 'Cliente.pas',
  Produto in 'Produto.pas',
  Pedido in 'Pedido.pas',
  PedidoItem in 'PedidoItem.pas',
  ClienteDAO in 'ClienteDAO.pas',
  ProdutoDAO in 'ProdutoDAO.pas',
  PedidoDAO in 'PedidoDAO.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'Pedidos de Venda - WK Technology (Teste)';
  Application.CreateForm(TDMConn, DMConn);
  Application.CreateForm(TFrmPedidos, FrmPedidos);
  Application.Run;
end.

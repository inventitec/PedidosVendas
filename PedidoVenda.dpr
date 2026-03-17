
program PedidoVenda;

uses
  Vcl.Forms,
  System.SysUtils,
  View.PedidoVenda in 'View\View.PedidoVenda.pas' {FrmPedidoVenda},
  Controller.Pedido in 'Controller\Controller.Pedido.pas',
  DAO.Connection in 'DAO\DAO.Connection.pas',
  DAO.Interfaces in 'DAO\DAO.Interfaces.pas',
  DAO.Pedido in 'DAO\DAO.Pedido.pas',
  Model.Cliente in 'Model\Model.Cliente.pas',
  Model.Pedido in 'Model\Model.Pedido.pas',
  Model.PedidoItem in 'Model\Model.PedidoItem.pas',
  Model.Produto in 'Model\Model.Produto.pas',
  DAO.PedidoItem in 'DAO\DAO.PedidoItem.pas',
  DAO.Cliente in 'DAO\DAO.Cliente.pas',
  DAO.Produto in 'DAO\DAO.Produto.pas',
  Funcoes in 'Util\Funcoes.pas',
  View.ConsultaPedidos in 'View\View.ConsultaPedidos.pas' {FrmConsultaPedidos};

{$R *.res}

begin
  TConnectionFactory.InicializarBanco;
  TConnectionFactory.PopularDadosTeste;

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmPedidoVenda, FrmPedidoVenda);
  Application.Run;

  TConnectionFactory.Finalizar;
end.

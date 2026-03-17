unit View.ConsultaPedidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Grids, FireDAC.Comp.Client, DAO.Connection, Vcl.ExtCtrls;

type
  TFrmConsultaPedidos = class(TForm)
    pnlCliente: TPanel;
    edtCodigoCliente: TEdit;
    edtNomeCliente: TEdit;
    lblCodCliente: TLabel;
    lblNome: TLabel;
    pnlItens: TPanel;
    gridPedidos: TStringGrid;
    btnConsultar: TButton;

    procedure FormCreate(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);

  private
    FRowEditando : Integer;

    procedure ConfigurarGrid;
    procedure LimparDados;

  public

  end;

var
  FrmConsultaPedidos: TFrmConsultaPedidos;

implementation
uses Funcoes, Model.Cliente, DAO.Pedido, DAO.Cliente;

{$R *.dfm}

procedure TFrmConsultaPedidos.FormCreate(Sender: TObject);
begin
  ConfigurarGrid;
end;

procedure TFrmConsultaPedidos.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    SelectNext(ActiveControl, True, True);
  end;
end;

procedure TFrmConsultaPedidos.LimparDados;
begin
  // cliente
  edtCodigoCliente.Clear;
  edtNomeCliente.Clear;

  // grid
  gridPedidos.RowCount := 1;

  // foco inicial
  SetarFoco(edtCodigoCliente);
end;

procedure TFrmConsultaPedidos.ConfigurarGrid;
begin
  gridPedidos.ColCount := 5;
  gridPedidos.RowCount := 1;

  gridPedidos.Cells[0, 0] := 'Nº pedido';
  gridPedidos.Cells[1, 0] := 'Emissão';
  gridPedidos.Cells[2, 0] := 'Código cliente';
  gridPedidos.Cells[3, 0] := 'Nome';
  gridPedidos.Cells[4, 0] := 'Total';

  gridPedidos.ColWidths[0] := 100;
  gridPedidos.ColWidths[1] := 120;
  gridPedidos.ColWidths[2] := 100;
  gridPedidos.ColWidths[3] := 340;
  gridPedidos.ColWidths[4] := 120;
end;

procedure TFrmConsultaPedidos.edtCodigoClienteExit(Sender: TObject);
var
  ClienteDAO : TClienteDAO;
  Cliente    : TCliente;
begin

  if edtCodigoCliente.Text = '' then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;

  ClienteDAO := TClienteDAO.Create(TConnectionFactory.GetConnection);

  try
    Cliente := ClienteDAO.BuscarCliente(StrToIntDef(edtCodigoCliente.Text, 0));

    if Assigned(Cliente) then
    begin
      edtNomeCliente.Text := Cliente.Nome;
    end
    else
    begin
      ShowMessage('Cliente não encontrado');
      edtNomeCliente.Clear;

      SetarFoco(edtCodigoCliente);
    end;
  finally
    if Assigned(ClienteDAO) then
      ClienteDAO.Free;

    if Assigned(Cliente) then
      Cliente.Free;
  end;
end;

procedure TFrmConsultaPedidos.btnConsultarClick(Sender: TObject);
var
  PedidoDAO : TPedidoDAO;
  qry       : TFDQuery;
begin
  try
    PedidoDAO := TPedidoDAO.Create(TConnectionFactory.GetConnection);
    qry       := PedidoDAO.ListarPedidos(StrToIntDef(edtCodigoCliente.Text, 0));

    if not qry.IsEmpty then
    begin
      gridPedidos.RowCount := qry.RecordCount + 1;

      qry.First;

      while not qry.Eof do
      begin
        gridPedidos.Cells[0, qry.RecNo] := qry.FieldByName('NUMERO_PEDIDO').AsString;
        gridPedidos.Cells[1, qry.RecNo] := qry.FieldByName('DATA_EMISSAO').AsString;
        gridPedidos.Cells[2, qry.RecNo] := qry.FieldByName('CODIGO_CLIENTE').AsString;
        gridPedidos.Cells[3, qry.RecNo] := qry.FieldByName('NOME').AsString;
        gridPedidos.Cells[4, qry.RecNo] := FormatFloat('0.00', (qry.FieldByName('VALOR_TOTAL').AsCurrency));

        qry.Next;

      end;
    end
    else
    begin
      ShowMessage('Não foram encontrados pedidos.');
      gridPedidos.RowCount := 1;
      SetarFoco(edtCodigoCliente);
    end;
  finally
    qry.Free;

    if Assigned(PedidoDAO) then
      PedidoDAO.Free;
  end;

end;

end.

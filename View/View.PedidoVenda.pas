unit View.PedidoVenda;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs,
  Vcl.StdCtrls, Vcl.Grids, FireDAC.Comp.Client, DAO.Connection, Vcl.ExtCtrls,
  Vcl.Mask;

type
  TFrmPedidoVenda = class(TForm)
    pnlCliente: TPanel;
    edtCodigoCliente: TEdit;
    edtNomeCliente: TEdit;
    lblCodCliente: TLabel;
    lblNome: TLabel;
    pnlItens: TPanel;
    edtCodigoProduto: TEdit;
    edtValorUnitario: TEdit;
    gridItens: TStringGrid;
    btnAdicionar: TButton;
    btnExcluir: TButton;
    lblCodProduto: TLabel;
    edtDescricaoProduto: TEdit;
    lblDescricao: TLabel;
    lblQtd: TLabel;
    lblUnitario: TLabel;
    btnEditar: TButton;
    pnlSalvar: TPanel;
    btnSalvar: TButton;
    edtTotal: TEdit;
    lblTotalProduto: TLabel;
    lblTotal: TLabel;
    btnConsultar: TButton;
    edtQuantidade: TEdit;
    btnCancelar: TButton;

    procedure FormCreate(Sender: TObject);
    procedure btnAdicionarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnEditarClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure edtCodigoProdutoExit(Sender: TObject);
    procedure edtQuantidadeExit(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure gridItensDblClick(Sender: TObject);
    procedure btnConsultarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);

  private
    FRowEditando : Integer;

    procedure ConfigurarGrid;
    procedure AtualizarTotal;
    procedure AtualizarTotalProduto;
    procedure LimparDados;

  public

  end;

var
  FrmPedidoVenda: TFrmPedidoVenda;

implementation
uses Funcoes, DAO.Pedido, DAO.PedidoItem, DAO.Cliente, DAO.Produto,
  Model.Pedido, Model.PedidoItem, Model.Cliente, Model.Produto, View.ConsultaPedidos;

{$R *.dfm}

procedure TFrmPedidoVenda.FormCreate(Sender: TObject);
begin
  ConfigurarGrid;
  FRowEditando := -1;
end;

procedure TFrmPedidoVenda.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    SelectNext(ActiveControl, True, True);
  end;
end;

procedure TFrmPedidoVenda.gridItensDblClick(Sender: TObject);
begin
  btnEditar.Click;
end;

procedure TFrmPedidoVenda.LimparDados;
begin
  // cliente
  edtCodigoCliente.Clear;
  edtNomeCliente.Clear;

  // produto
  edtCodigoProduto.Clear;
  edtDescricaoProduto.Clear;
  edtQuantidade.Text    := '1,00';
  edtValorUnitario.Text := '0,00';
  edtTotal.Text         := '0,00';

  // grid
  gridItens.RowCount := 1;

  // total
  lblTotal.Caption := 'Total do pedido: 0,00';

  // foco inicial
  SetarFoco(edtCodigoCliente);

  // voltar o botão cancelar pra visivel
  btnCancelar.Visible := True;
end;

procedure TFrmPedidoVenda.ConfigurarGrid;
begin
  gridItens.ColCount := 5;
  gridItens.RowCount := 1;

  gridItens.Cells[0,0] := 'Código';
  gridItens.Cells[1,0] := 'Descrição';
  gridItens.Cells[2,0] := 'Quantidade';
  gridItens.Cells[3,0] := 'Valor Unitário';
  gridItens.Cells[4,0] := 'Total';

  gridItens.ColWidths[0] := 80;
  gridItens.ColWidths[1] := 350;
  gridItens.ColWidths[2] := 100;
  gridItens.ColWidths[3] := 120;
  gridItens.ColWidths[4] := 120;
end;

procedure TFrmPedidoVenda.edtCodigoClienteExit(Sender: TObject);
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
      btnCancelar.Visible := False;
    end
    else
    begin
      ShowMessage('Cliente não encontrado');
      edtNomeCliente.Clear;

      SetarFoco(edtCodigoCliente);
      btnCancelar.Visible := True;
    end;
  finally
    if Assigned(ClienteDAO) then
      ClienteDAO.Free;

    if Assigned(Cliente) then
      Cliente.Free;
  end;
end;

procedure TFrmPedidoVenda.edtCodigoProdutoExit(Sender: TObject);
var
  ProdutoDAO : TProdutoDAO;
  Produto    : TProduto;
begin

  if edtCodigoProduto.Text = '' then
  begin
    edtDescricaoProduto.Clear;

    edtQuantidade.Text    := '1,00';
    edtValorUnitario.Text := '0,00';
    edtTotal.Text         := '0,00';

    Exit;
  end;

  ProdutoDAO := TProdutoDAO.Create(TConnectionFactory.GetConnection);
  try

    Produto := ProdutoDAO.BuscarProduto(StrToIntDef(edtCodigoProduto.Text, 0));

    if Assigned(Produto) then
    begin
      edtDescricaoProduto.Text := Produto.Descricao;
      edtValorUnitario.Text    := FormatFloat('0.00', Produto.PrecoVenda);
    end
    else
    begin
      ShowMessage('Produto não encontrado');
      edtDescricaoProduto.Clear;

      SetarFoco(edtCodigoProduto);
    end;
  finally
    if Assigned(ProdutoDAO) then
      ProdutoDAO.Free;

    if Assigned(Produto) then
    Produto.Free;
  end;
end;

procedure TFrmPedidoVenda.edtQuantidadeExit(Sender: TObject);
begin
  AtualizarTotalProduto;
end;

procedure TFrmPedidoVenda.AtualizarTotalProduto;
var
  qtd   : Currency;
  valor : Currency;
  total : Currency;
begin

  qtd   := StrToFloatDef(edtQuantidade.Text, 0);
  valor := StrToFloatDef(edtValorUnitario.Text, 0);

  total := qtd * valor;

  edtTotal.Text := FormatFloat('0.00', total);
end;

procedure TFrmPedidoVenda.btnAdicionarClick(Sender: TObject);
var
  row   : Integer;
  qtd   : Currency;
  valor : Currency;
  total : Currency;
begin
  // validação extra para obrigar a preencher o campo codigo cliente
  if StrToIntDef(edtCodigoCliente.Text, 0) = 0 then
  begin
    ShowMessage('Preencha o campo código cliente.');

    SetarFoco(edtCodigoCliente);

    Exit;
  end;

  // validação extra para obrigar preencher codigo produto
  if StrToIntDef(edtCodigoProduto.Text, 0) = 0 then
  begin
    ShowMessage('Preencha o campo código produto.');

    SetarFoco(edtCodigoProduto);

    Exit;
  end;

  // validação extra para não permitir qtd negativa ou zerada
  if StrToFloatDef(edtQuantidade.Text, 0) <= 0 then
  begin
    ShowMessage('Quantidade inválida.');

    SetarFoco(edtQuantidade);

    Exit;
  end;

  // validação extra para não permitir unitario negativo ou zerado
  if StrToFloatDef(edtValorUnitario.Text, 0) <= 0 then
  begin
    ShowMessage('Valor unitário inválido.');

    SetarFoco(edtValorUnitario);

    Exit;
  end;

  qtd   := StrToFloatDef(edtQuantidade.Text, 0);
  valor := StrToFloatDef(edtValorUnitario.Text, 0);
  total := StrToFloatDef(edtTotal.Text, 0);

  if FRowEditando >= 1 then
  begin

    row := FRowEditando;

    gridItens.Cells[2, row] := FormatFloat('0.00', qtd);
    gridItens.Cells[3, row] := FormatFloat('0.00', valor);
    gridItens.Cells[4, row] := FormatFloat('0.00', total);

    FRowEditando := -1;

    btnAdicionar.Caption := '&Adicionar';

  end
  else
  begin

    row := gridItens.RowCount;

    gridItens.RowCount := row + 1;

    gridItens.Cells[0, row] := edtCodigoProduto.Text;
    gridItens.Cells[1, row] := edtDescricaoProduto.Text;
    gridItens.Cells[2, row] := FormatFloat('0.00', qtd);
    gridItens.Cells[3, row] := FormatFloat('0.00', valor);
    gridItens.Cells[4, row] := FormatFloat('0.00', total);

  end;

  AtualizarTotal;

  edtCodigoProduto.Enabled := True;
  edtCodigoProduto.Clear;
  edtDescricaoProduto.Clear;

  edtQuantidade.Text    := '1,00';
  edtValorUnitario.Text := '0,00';
  edtTotal.Text         := '0,00';

  SetarFoco(edtCodigoProduto);

end;

procedure TFrmPedidoVenda.btnEditarClick(Sender: TObject);
var
  row : Integer;
begin

  row := gridItens.Row;

  if row = 0 then
  begin
    ShowMessage('Selecione um item para editar');
    Exit;
  end;

  edtCodigoProduto.Text    := gridItens.Cells[0, row];
  edtDescricaoProduto.Text := gridItens.Cells[1, row];
  edtQuantidade.Text       := gridItens.Cells[2, row];
  edtValorUnitario.Text    := gridItens.Cells[3, row];

  FRowEditando := row;

  edtCodigoProduto.Enabled := False;

  btnAdicionar.Caption := '&Atualizar';

  SetarFoco(edtQuantidade);
end;

procedure TFrmPedidoVenda.btnExcluirClick(Sender: TObject);
var
  row: Integer;
  i: Integer;
begin

  row := gridItens.Row;

  if row = 0 then
  begin
    ShowMessage('Selecione um item para excluir');
    Exit;
  end;

  if MessageDlg('Deseja realmente excluir o item?',
     mtConfirmation, [mbYes, mbNo], 0) = mrNo then
     Exit;

  for i := row to gridItens.RowCount-2 do
    gridItens.Rows[i] := gridItens.Rows[i+1];

  gridItens.RowCount := gridItens.RowCount - 1;

  AtualizarTotal;
end;

procedure TFrmPedidoVenda.btnCancelarClick(Sender: TObject);
begin
  if MessageDlg('Deseja cancelar o pedido?',
     mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    LimparDados;
  end;
end;

procedure TFrmPedidoVenda.btnConsultarClick(Sender: TObject);
begin
  try
    FrmConsultaPedidos := TFrmConsultaPedidos.Create(Application);
    FrmConsultaPedidos.ShowModal;
  finally
    FrmConsultaPedidos.Release;
  end;
end;

procedure TFrmPedidoVenda.btnSalvarClick(Sender: TObject);
var
  Conn      : TFDConnection;
  PedidoDAO : TPedidoDAO;
  ItemDAO   : TPedidoItemDAO;

  Pedido    : TPedido;
  Item      : TPedidoItem;

  i         : Integer;
begin
  Conn := TConnectionFactory.GetConnection;

  PedidoDAO := TPedidoDAO.Create(Conn);
  ItemDAO   := TPedidoItemDAO.Create(Conn);

  try
    Conn.StartTransaction;
    try
      Pedido := TPedido.Create;

      Pedido.Numero        := PedidoDAO.GerarNumeroPedido;
      Pedido.Data          := Date;
      Pedido.CodigoCliente := StrToIntDef(edtCodigoCliente.Text, 0);
      Pedido.ValorTotal    := 0;

      for i := 1 to gridItens.RowCount-1 do
        Pedido.ValorTotal := Pedido.ValorTotal +
          StrToFloatDef(gridItens.Cells[4,i],0);

      PedidoDAO.InserirPedido(Pedido);

      for i := 1 to gridItens.RowCount-1 do
      begin

        Item := TPedidoItem.Create;

        Item.NumeroPedido  := Pedido.Numero;
        Item.CodigoProduto := StrToInt(gridItens.Cells[0, i]);
        Item.Quantidade    := StrToFloat(gridItens.Cells[2, i]);
        Item.ValorUnitario := StrToFloat(gridItens.Cells[3, i]);
        Item.ValorTotal    := StrToFloat(gridItens.Cells[4, i]);

        ItemDAO.InserirItem(Item);
      end;

      Conn.Commit;

      ShowMessage('Pedido salvo com sucesso.');

      LimparDados;
    except

      Conn.Rollback;
      raise;

    end;

  finally
    if Assigned(PedidoDAO) then
      PedidoDAO.Free;

    if Assigned(ItemDAO) then
      ItemDAO.Free;

    if Assigned(Pedido) then
      Pedido.Free;

    if Assigned(Item) then
      Item.Free;
  end;
end;

procedure TFrmPedidoVenda.AtualizarTotal;
var
  i: Integer;
  total: Currency;
begin

  total := 0;

  for i := 1 to gridItens.RowCount-1 do
    total := total + StrToFloatDef(gridItens.Cells[4, i],0);

  lblTotal.Caption := 'Total do pedido: ' + FormatFloat('0.00', total);

end;

end.

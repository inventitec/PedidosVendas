object FrmPedidoVenda: TFrmPedidoVenda
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Pedido de venda'
  ClientHeight = 600
  ClientWidth = 815
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Segoe UI'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object pnlCliente: TPanel
    Left = 0
    Top = 0
    Width = 815
    Height = 70
    Align = alTop
    TabOrder = 0
    object lblCodCliente: TLabel
      Left = 10
      Top = 10
      Width = 75
      Height = 13
      Caption = 'C'#243'digo cliente'
    end
    object lblNome: TLabel
      Left = 116
      Top = 10
      Width = 67
      Height = 13
      Caption = 'Nome cliente'
    end
    object edtCodigoCliente: TEdit
      Left = 10
      Top = 25
      Width = 100
      Height = 21
      TabOrder = 0
      OnExit = edtCodigoClienteExit
    end
    object edtNomeCliente: TEdit
      Left = 116
      Top = 25
      Width = 683
      Height = 21
      TabStop = False
      Enabled = False
      TabOrder = 1
    end
  end
  object pnlItens: TPanel
    Left = 0
    Top = 70
    Width = 815
    Height = 489
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 339
    object lblCodProduto: TLabel
      Left = 10
      Top = 10
      Width = 84
      Height = 13
      Caption = 'C'#243'digo produto'
    end
    object lblDescricao: TLabel
      Left = 116
      Top = 10
      Width = 49
      Height = 13
      Caption = 'Descri'#231#227'o'
    end
    object lblQtd: TLabel
      Left = 487
      Top = 10
      Width = 61
      Height = 13
      Caption = 'Quantidade'
    end
    object lblUnitario: TLabel
      Left = 593
      Top = 10
      Width = 70
      Height = 13
      Caption = 'Valor unit'#225'rio'
    end
    object lblTotalProduto: TLabel
      Left = 699
      Top = 10
      Width = 24
      Height = 13
      Caption = 'Total'
    end
    object lblTotal: TLabel
      AlignWithMargins = True
      Left = 4
      Top = 463
      Width = 795
      Height = 20
      Margins.Right = 15
      Margins.Bottom = 5
      Align = alBottom
      Alignment = taRightJustify
      Caption = 'Total do pedido: 0,00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ExplicitLeft = 651
      ExplicitTop = 313
      ExplicitWidth = 148
    end
    object edtCodigoProduto: TEdit
      Left = 10
      Top = 25
      Width = 100
      Height = 21
      TabOrder = 0
      OnExit = edtCodigoProdutoExit
    end
    object edtValorUnitario: TEdit
      Left = 593
      Top = 25
      Width = 100
      Height = 21
      TabOrder = 3
      Text = '0,00'
      OnExit = edtQuantidadeExit
    end
    object gridItens: TStringGrid
      Left = 1
      Top = 110
      Width = 813
      Height = 350
      TabStop = False
      Align = alBottom
      TabOrder = 8
      OnDblClick = gridItensDblClick
      ExplicitTop = 112
    end
    object btnAdicionar: TButton
      Left = 10
      Top = 65
      Width = 110
      Height = 30
      Caption = '&Adicionar'
      TabOrder = 5
      OnClick = btnAdicionarClick
    end
    object btnExcluir: TButton
      Left = 242
      Top = 65
      Width = 110
      Height = 30
      Caption = 'E&xcluir'
      TabOrder = 7
      OnClick = btnExcluirClick
    end
    object edtDescricaoProduto: TEdit
      Left = 116
      Top = 25
      Width = 365
      Height = 21
      TabStop = False
      Enabled = False
      TabOrder = 1
    end
    object btnEditar: TButton
      Left = 126
      Top = 65
      Width = 110
      Height = 30
      Caption = '&Editar'
      TabOrder = 6
      OnClick = btnEditarClick
    end
    object edtTotal: TEdit
      Left = 699
      Top = 25
      Width = 100
      Height = 21
      Enabled = False
      TabOrder = 4
      Text = '0,00'
    end
    object edtQuantidade: TEdit
      Left = 487
      Top = 25
      Width = 99
      Height = 21
      MaxLength = 9
      TabOrder = 2
      Text = '1,00'
      OnExit = edtQuantidadeExit
    end
  end
  object pnlSalvar: TPanel
    Left = 0
    Top = 559
    Width = 815
    Height = 41
    Align = alBottom
    TabOrder = 2
    ExplicitTop = 409
    object btnSalvar: TButton
      Left = 689
      Top = 6
      Width = 110
      Height = 30
      Caption = '&Salvar'
      TabOrder = 2
      OnClick = btnSalvarClick
    end
    object btnConsultar: TButton
      Left = 11
      Top = 6
      Width = 110
      Height = 30
      Caption = 'Consultar &pedidos'
      TabOrder = 0
      OnClick = btnConsultarClick
    end
    object btnCancelar: TButton
      Left = 573
      Top = 6
      Width = 110
      Height = 30
      Caption = '&Cancelar'
      TabOrder = 1
      OnClick = btnCancelarClick
    end
  end
end

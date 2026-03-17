object FrmConsultaPedidos: TFrmConsultaPedidos
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'Consulta de pedidos'
  ClientHeight = 500
  ClientWidth = 810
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
    Width = 810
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
      Width = 574
      Height = 21
      TabStop = False
      Enabled = False
      TabOrder = 1
    end
    object btnConsultar: TButton
      Left = 699
      Top = 25
      Width = 100
      Height = 30
      Caption = '&Consultar'
      TabOrder = 2
      OnClick = btnConsultarClick
    end
  end
  object pnlItens: TPanel
    Left = 0
    Top = 70
    Width = 810
    Height = 430
    Align = alClient
    TabOrder = 1
    ExplicitHeight = 331
    object gridPedidos: TStringGrid
      Left = 1
      Top = 1
      Width = 808
      Height = 428
      TabStop = False
      Align = alClient
      TabOrder = 0
      ExplicitHeight = 329
    end
  end
end

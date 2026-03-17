unit DAO.PedidoItem;

interface

uses
  FireDAC.Comp.Client,
  Model.PedidoItem;

type
  TPedidoItemDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(pConn: TFDConnection);

    procedure InserirItem(pItem: TPedidoItem);
  end;

implementation

uses
  FireDAC.Comp.DataSet, Funcoes;

constructor TPedidoItemDAO.Create(pConn: TFDConnection);
begin
  FConn := pConn;
end;

procedure TPedidoItemDAO.InserirItem(pItem: TPedidoItem);
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FConn;

    PreparaQry(qry,
      'INSERT INTO PEDIDO_ITEM '+
      '(NUMERO_PEDIDO, CODIGO_PRODUTO, QUANTIDADE, VALOR_UNITARIO, VALOR_TOTAL) '+
      'VALUES (:PEDIDO, :PRODUTO, :QTD, :VALOR, :TOTAL)');

    qry.ParamByName('PEDIDO').AsInteger  := pItem.NumeroPedido;
    qry.ParamByName('PRODUTO').AsInteger := pItem.CodigoProduto;
    qry.ParamByName('QTD').AsFloat       := pItem.Quantidade;
    qry.ParamByName('VALOR').AsCurrency  := pItem.ValorUnitario;
    qry.ParamByName('TOTAL').AsCurrency  := pItem.ValorTotal;

    qry.ExecSQL;
  finally
    qry.Free;
  end;

end;

end.

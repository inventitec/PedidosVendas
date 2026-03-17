unit DAO.Pedido;

interface

uses
  FireDAC.Comp.Client,
  Model.Pedido;

type
  TPedidoDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(pConn: TFDConnection);

    procedure InserirPedido(pPedido: TPedido);

    function GerarNumeroPedido: Integer;
    function ListarPedidos(pCodCliente: Integer): TFDQuery;
  end;

implementation

uses
  FireDAC.Comp.DataSet, Funcoes;

constructor TPedidoDAO.Create(pConn: TFDConnection);
begin
  FConn := pConn;
end;

function TPedidoDAO.GerarNumeroPedido: Integer;
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FConn;

    PreparaQry(qry,
      'UPDATE SEQUENCIA SET VALOR = VALOR + 1 '+
      'WHERE TABELA = ''PEDIDO''');
    qry.ExecSQL;

    PreparaQry(qry,
      'SELECT VALOR FROM SEQUENCIA '+
      'WHERE TABELA = ''PEDIDO''');
    qry.Open;

    Result := qry.FieldByName('VALOR').AsInteger;
  finally
    qry.Free;
  end;
end;

procedure TPedidoDAO.InserirPedido(pPedido: TPedido);
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := FConn;

    PreparaQry(qry,
      'INSERT INTO PEDIDO '+
      '(NUMERO_PEDIDO, DATA_EMISSAO, CODIGO_CLIENTE, VALOR_TOTAL) '+
      'VALUES (:NUMERO, :DATA, :CLIENTE, :TOTAL)');

    qry.ParamByName('NUMERO').AsInteger  := pPedido.Numero;
    qry.ParamByName('DATA').AsDate       := pPedido.Data;
    qry.ParamByName('CLIENTE').AsInteger := pPedido.CodigoCliente;
    qry.ParamByName('TOTAL').AsCurrency  := pPedido.ValorTotal;

    qry.ExecSQL;
  finally
    qry.Free;
  end;

end;

function TPedidoDAO.ListarPedidos(pCodCliente: Integer): TFDQuery;
begin
  Result := TFDQuery.Create(nil);

  Result.Connection := FConn;

  PreparaQry(Result,
    'SELECT P.NUMERO_PEDIDO, P.DATA_EMISSAO, P.CODIGO_CLIENTE, '+
    'C.NOME, P.VALOR_TOTAL '+
    'FROM PEDIDO P '+
    'LEFT JOIN CLIENTE C ON C.CODIGO = P.CODIGO_CLIENTE '+
    'WHERE (:CLIENTE = 0 OR P.CODIGO_CLIENTE = :CLIENTE) '+
    'ORDER BY P.NUMERO_PEDIDO');

  Result.ParamByName('CLIENTE').AsInteger := pCodCliente;

  Result.Open;
end;

end.

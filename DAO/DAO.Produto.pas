unit DAO.Produto;

interface

uses
  FireDAC.Comp.Client,
  Model.Produto;

type
  TProdutoDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(pConn: TFDConnection);

    function BuscarProduto(pCodigo: Integer): TProduto;
  end;

implementation

uses FireDAC.Comp.DataSet, Funcoes;

constructor TProdutoDAO.Create(pConn: TFDConnection);
begin
  FConn := pConn;
end;

function TProdutoDAO.BuscarProduto(pCodigo: Integer): TProduto;
var
  qry: TFDQuery;
begin
  Result := nil;
  qry    := TFDQuery.Create(nil);
  try
    qry.Connection := FConn;

    PreparaQry(qry,
      'SELECT * FROM PRODUTO WHERE CODIGO = :CODIGO');

    qry.ParamByName('CODIGO').AsInteger := pCodigo;

    qry.Open;

    if not qry.IsEmpty then
    begin
      Result := TProduto.Create;

      Result.Codigo     := qry.FieldByName('CODIGO').AsInteger;
      Result.Descricao  := qry.FieldByName('DESCRICAO').AsString;
      Result.PrecoVenda := qry.FieldByName('PRECO_VENDA').AsCurrency;
    end;
  finally
    qry.Free;
  end;
end;

end.

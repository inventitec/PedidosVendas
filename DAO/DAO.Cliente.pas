unit DAO.Cliente;

interface

uses
  FireDAC.Comp.Client,
  Model.Cliente;

type
  TClienteDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(pConn: TFDConnection);

    function BuscarCliente(Codigo: Integer): TCliente;
  end;

implementation

uses FireDAC.Comp.DataSet, Funcoes;

constructor TClienteDAO.Create(pConn: TFDConnection);
begin
  FConn := pConn;
end;

function TClienteDAO.BuscarCliente(Codigo: Integer): TCliente;
var
  qry: TFDQuery;
begin
  Result := nil;
  qry    := TFDQuery.Create(nil);
  try

    qry.Connection := FConn;

    PreparaQry(qry,
      'SELECT * FROM CLIENTE WHERE CODIGO = :CODIGO');

    qry.ParamByName('CODIGO').AsInteger := Codigo;
    qry.Open;

    if not qry.IsEmpty then
    begin
      Result := TCliente.Create;

      Result.Codigo := qry.FieldByName('CODIGO').AsInteger;
      Result.Nome   := qry.FieldByName('NOME').AsString;
      Result.Cidade := qry.FieldByName('CIDADE').AsString;
      Result.UF     := qry.FieldByName('UF').AsString;
    end;
  finally
    qry.Free;
  end;
end;

end.

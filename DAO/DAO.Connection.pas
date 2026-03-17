unit DAO.Connection;

interface

uses
  FireDAC.Comp.Client,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Def,
  FireDAC.Stan.Async,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.DApt,
  FireDAC.VCLUI.Wait,
  System.SysUtils;

type
  TConnectionFactory = class
  private
    class var FConn: TFDConnection;

  public
    class function GetConnection: TFDConnection;
    class procedure InicializarBanco;
    class procedure PopularDadosTeste;
    class procedure Finalizar;
  end;

implementation

uses FireDAC.Comp.DataSet, Funcoes;

class function TConnectionFactory.GetConnection: TFDConnection;
begin
  if not Assigned(FConn) then
  begin
    FConn := TFDConnection.Create(nil);

    FConn.DriverName      := 'SQLite';
    FConn.Params.Database := ExtractFilePath(ParamStr(0)) + 'pedido.db';
    FConn.LoginPrompt     := False;
    FConn.Connected       := True;

    FConn.ExecSQL('PRAGMA foreign_keys = ON');
  end;

  Result := FConn;
end;

class procedure TConnectionFactory.Finalizar;
begin
  if Assigned(FConn) then
  begin
    FConn.Free;
    FConn := nil;
  end;
end;

class procedure TConnectionFactory.InicializarBanco;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := GetConnection;

    // tabela cliente
    PreparaQry(qry,
      'CREATE TABLE IF NOT EXISTS CLIENTE ('+
      'CODIGO INTEGER PRIMARY KEY,'+
      'NOME TEXT,'+
      'CIDADE TEXT,'+
      'UF TEXT)');
    qry.ExecSQL;

    // tabela produto
    PreparaQry(qry,
      'CREATE TABLE IF NOT EXISTS PRODUTO ('+
      'CODIGO INTEGER PRIMARY KEY,'+
      'DESCRICAO TEXT,'+
      'PRECO_VENDA NUMERIC)');
    qry.ExecSQL;

    // tabela pedido
    PreparaQry(qry,
      'CREATE TABLE IF NOT EXISTS PEDIDO ('+
      'NUMERO_PEDIDO INTEGER PRIMARY KEY,'+
      'DATA_EMISSAO DATE,'+
      'CODIGO_CLIENTE INTEGER,'+
      'VALOR_TOTAL NUMERIC,'+
      ' FOREIGN KEY (CODIGO_CLIENTE)'+
      '   REFERENCES CLIENTE(CODIGO))');
    qry.ExecSQL;

    // tabela pedido item
    PreparaQry(qry,
      'CREATE TABLE IF NOT EXISTS PEDIDO_ITEM ('+
      'ID INTEGER PRIMARY KEY AUTOINCREMENT,'+
      'NUMERO_PEDIDO INTEGER,'+
      'CODIGO_PRODUTO INTEGER,'+
      'QUANTIDADE NUMERIC,'+
      'VALOR_UNITARIO NUMERIC,'+
      'VALOR_TOTAL NUMERIC,'+
      ' FOREIGN KEY (NUMERO_PEDIDO)'+
      '   REFERENCES PEDIDO(NUMERO_PEDIDO),'+
      ' FOREIGN KEY (CODIGO_PRODUTO)'+
      '   REFERENCES PRODUTO(CODIGO) )');
    qry.ExecSQL;

    // tabela sequencia pedidos
    PreparaQry(qry,
      'CREATE TABLE IF NOT EXISTS SEQUENCIA ('+
      'TABELA TEXT PRIMARY KEY,'+
      'VALOR INTEGER)');
    qry.ExecSQL;

    // criando indices
    PreparaQry(qry,
      'CREATE INDEX IF NOT EXISTS IDX_PEDIDO_CLIENTE '+
      ' ON PEDIDO(CODIGO_CLIENTE)');
    qry.ExecSQL;

    PreparaQry(qry,
      'CREATE INDEX IF NOT EXISTS IDX_ITEM_PEDIDO '+
      ' ON PEDIDO_ITEM(NUMERO_PEDIDO)');
    qry.ExecSQL;

    PreparaQry(qry,
      'CREATE INDEX IF NOT EXISTS IDX_ITEM_PRODUTO '+
      ' ON PEDIDO_ITEM(CODIGO_PRODUTO)');
    qry.ExecSQL;
  finally
    qry.Free;
  end;

end;

class procedure TConnectionFactory.PopularDadosTeste;
var
  qry: TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  try
    qry.Connection := GetConnection;

    // VERIFICA SE POSSUI CLIENTES
    PreparaQry(qry,  'SELECT COUNT(*) QT FROM CLIENTE');
    qry.Open;

    // CASO ESTEJA VAZIO INSERE PARA TESTE
    if qry.FieldByName('QT').AsInteger = 0 then
    begin
      PreparaQry(qry,
        'INSERT INTO CLIENTE (CODIGO, NOME, CIDADE, UF) VALUES '+
        '(1, ''JOÃO SILVA'',     ''BOM SUCESSO'', ''MG''),' +
        '(2, ''MARIA SOUZA'',    ''BOM SUCESSO'', ''MG''),' +
        '(3, ''JOSE LIMA'',      ''BOM SUCESSO'', ''MG''),' +
        '(4, ''CARLOS OLIVEIRA'',''BOM SUCESSO'', ''MG''),' +
        '(5, ''APARECIDA MAIA'', ''BOM SUCESSO'', ''MG''),' +
        '(6, ''ANA SANTOS'',     ''BOM SUCESSO'', ''MG'')'  );

      qry.ExecSQL;
    end;

    // VERIFICA SE POSSUI PRODUTOS
    PreparaQry(qry,  'SELECT COUNT(*) QT FROM produto');
    qry.Open;

    // CASO ESTEJA VAZIO INSERE PARA TESTE
    if qry.FieldByName('QT').AsInteger = 0 then
    begin

      PreparaQry(qry,
        'INSERT INTO PRODUTO (CODIGO, DESCRICAO, PRECO_VENDA) VALUES '+
        '(1, ''TECLADO'',    110.00),' +
        '(2, ''MOUSE'',      59.00),' +
        '(3, ''MONITOR'',    559.00),' +
        '(4, ''NOTEBOOK'',   2550.00),'+
        '(5, ''IMPRESSORA'', 350.00),'+
        '(6, ''WEBCAM'',     850.00),'+
        '(7, ''MOUSEPAD'',   15.00),'+
        '(8, ''HEADSET'',    180.00),'+
        '(9, ''MESA GAMER'', 950.00)');

      qry.ExecSQL;
    end;

    // VERIFICA SE EXISTE REGISTRO PARA A TABELA PEDIDO
    PreparaQry(qry,  'SELECT * FROM SEQUENCIA '+
      'WHERE TABELA = ''PEDIDO'' ');
    qry.Open;

    // CASO ESTEJA VAZIO INSERE VALOR INICIAL
    if qry.IsEmpty then
    begin
      PreparaQry(qry,  'INSERT INTO SEQUENCIA (TABELA, VALOR)'+
        'VALUES (''PEDIDO'', 0)');

      qry.ExecSQL;
    end;

  finally
    qry.Free;
  end;
end;

end.

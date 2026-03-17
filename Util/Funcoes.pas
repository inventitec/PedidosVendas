unit Funcoes;

interface

uses
  Vcl.Controls, FireDAC.Comp.Client;

procedure SetarFoco(pComponente: TWinControl);
procedure PreparaQry(pQry: TFDQuery; pSql: string);

implementation

procedure SetarFoco(pComponente: TWinControl);
begin
  if pComponente.CanFocus then
    pComponente.SetFocus;
end;

procedure PreparaQry(pQry: TFDQuery; pSql: string);
begin
  pQry.Close;
  pQry.SQL.Clear;
  pQry.SQL.Add(pSql);
end;

end.

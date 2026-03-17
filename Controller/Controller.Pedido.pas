
unit Controller.Pedido;

interface

uses
  System.Generics.Collections,
  Model.PedidoItem;

type
  TPedidoController = class
  private
    FItens: TObjectList<TPedidoItem>;
  public
    constructor Create;
    destructor Destroy; override;

    procedure AdicionarItem(pItem: TPedidoItem);
    function CalcularTotal: Currency;

    property Itens: TObjectList<TPedidoItem> read FItens;
  end;

implementation

constructor TPedidoController.Create;
begin
  FItens := TObjectList<TPedidoItem>.Create;
end;

destructor TPedidoController.Destroy;
begin
  if Assigned(FItens) then
    FItens.Free;

  inherited;
end;

procedure TPedidoController.AdicionarItem(pItem: TPedidoItem);
begin
  FItens.Add(pItem);
end;

function TPedidoController.CalcularTotal: Currency;
var
  Item: TPedidoItem;
begin
  Result := 0;
  for Item in FItens do
    Result := Result + Item.ValorTotal;
end;

end.

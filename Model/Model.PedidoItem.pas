
unit Model.PedidoItem;

interface

type
  TPedidoItem = class
  private
    FId            : Integer;
    FNumeroPedido  : Integer;
    FCodigoProduto : Integer;
    FQuantidade    : Currency;
    FValorUnitario : Currency;
    FValorTotal    : Currency;
  public
    property Id            : Integer  read FId            write FId;
    property NumeroPedido  : Integer  read FNumeroPedido  write FNumeroPedido;
    property CodigoProduto : Integer  read FCodigoProduto write FCodigoProduto;
    property Quantidade    : Currency read FQuantidade    write FQuantidade;
    property ValorUnitario : Currency read FValorUnitario write FValorUnitario;
    property ValorTotal    : Currency read FValorTotal    write FValorTotal;
  end;

implementation

end.

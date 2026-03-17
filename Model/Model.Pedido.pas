
unit Model.Pedido;

interface

type
  TPedido = class
  private
    FNumero        : Integer;
    FData          : TDate;
    FCodigoCliente : Integer;
    FValorTotal    : Currency;
  public
    property Numero        : Integer  read FNumero        write FNumero;
    property Data          : TDate    read FData          write FData;
    property CodigoCliente : Integer  read FCodigoCliente write FCodigoCliente;
    property ValorTotal    : Currency read FValorTotal    write FValorTotal;
  end;

implementation

end.

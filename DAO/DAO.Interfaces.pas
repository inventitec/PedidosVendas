
unit DAO.Interfaces;

interface

uses
  Model.Pedido, Model.PedidoItem;

type
  IPedidoDAO = interface
    procedure InserirPedido(pPedido: TPedido);
  end;

  IPedidoItemDAO = interface
    procedure InserirItem(pItem: TPedidoItem);
  end;

implementation

end.

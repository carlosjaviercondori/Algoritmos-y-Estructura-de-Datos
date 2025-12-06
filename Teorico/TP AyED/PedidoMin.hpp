#ifndef PEDIDOMIN_HPP_INCLUDED
#define PEDIDOMIN_HPP_INCLUDED

class PedidoMin{


    private:
	    int pera; //Kg de pera en el pedido
	    int manz; //Kg de manzana en el pedido
	    int bana; //Kg de banana en el pedido
        /*int nroPedido; agregar un numero de pedido para saber el orden de llegada*/
    public:
        PedidoMin(int p,int m,int b);
        ~PedidoMin();
        int getPera();
        int getManz();
        int getBana();
};

#endif // PEDIDOMIN_HPP_INCLUDED

#ifndef PEDIDOMAY_HPP_INCLUDED
#define PEDIDOMAY_HPP_INCLUDED

class PedidoMay{


    private:
	    int pera; //Kg de pera en el pedido
	    int manz; //Kg de manzana en el pedido
	    int bana; //Kg de banana en el pedido
        /*int nroPedido; agregar un numero de pedido para saber el orden de llegada*/

    public:
        PedidoMay(int p,int m,int b);
        ~PedidoMay();
        int getPera();
        int getManz();
        int getBana();
};

#endif // PEDIDOMAY_HPP_INCLUDED

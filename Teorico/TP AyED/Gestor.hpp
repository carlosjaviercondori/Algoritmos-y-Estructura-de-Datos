#ifndef GESTOR_HPP_INCLUDED
#define GESTOR_HPP_INCLUDED


class Gestor{
  /*const()
    destruc()*/

private:
	queue <int> May;
	queue <int> Min;
	queue <int>hold;
	int prioridad;

public:
	void crearPedido(int ,int ,int , int ); //Crea un pedido mayorista si recibe 1
	void aniadirAColaMay(PedidoMay ); //Coloca un pedido mayorista en una cola
	void aniadirAColaMin(PedidoMin ); //Coloca un pedido Minorista en una cola
    void quitarDeCola(/*COLADELAQUESEQUITA*/); //Quita el primer de una cola
	void siguientePedido(); //Muestra por pantalla el siguiente pedido
	bool hayStock(/*FRUTA*/); //Hay stock suficiente para un pedido
	void imprimirPedidos(); //Imprime los pedidos actuales
    void setPrioridad(int); //Establece la prioridad de atencion
};

#endif // GESTOR_HPP_INCLUDED

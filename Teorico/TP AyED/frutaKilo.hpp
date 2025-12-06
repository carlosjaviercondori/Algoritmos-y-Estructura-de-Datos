#ifndef FRUTAKILO_HPP_INCLUDED
#define FRUTAKILO_HPP_INCLUDED
#include "nodoFrutaKilo.hpp"
class frutaKilo{
public:

    frutaKilo(int tamaniomaximo=100); //tamaño maximo que
    //tendra la cola
    ~frutaKilo();//destructor
    const int &primerPedido();//devuelve el primer elemento de la cola
    void agregarPedidoManzana(const int &dt);//pone elemento a cola
    void entregarManzana();//desencolar. eliminar elemento frontal de la cola
    bool vacio() const; //devuelve true o false si esta vacia
    int tamanioPedido() const; //tamaño de la cola
private:
    Nodo *header;
    Nodo *trailer;//son 2 nodos centinelas
    int tamanioactual;//tamaño actual de la cola
    int tammax;//tamaño maximo que podra tener la cola


};

#endif // FRUTAKILO_HPP_INCLUDED

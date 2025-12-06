#include <iostream>

using namespace std;


/*
bueno aca cree una cola de pedidos de manzana
con metodos de primerpedido, cuantos pedidos tengo,
si sigo teniendo pedido, y entregar pedidos que va eliminando
*/



class Nodo{

private:
    Nodo *siguiente;
    Nodo *anterior;
    int dato;

    friend class frutaKilo;//PARA QUE LA CLASE   frutaKilo puede
    //acceder a elementos privados de Nodo

};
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

 frutaKilo::frutaKilo(int tamaniomaximo){//le pone por defecto 100 si no le paso nada como parametro
     header=new Nodo;
     trailer=new Nodo;
     header->siguiente=trailer;
     trailer->anterior=header;
     header->anterior=NULL;
     trailer->siguiente=NULL;

     tamanioactual=0;
     tammax=tamaniomaximo;

 }
    frutaKilo::~frutaKilo(){//para eliminar memoria que creamos dinamicamenta
        while(!vacio())
            entregarManzana();
        delete header;
        delete trailer;
    }
    const int & frutaKilo::primerPedido(){
       return header->siguiente->dato;
    }
    void frutaKilo::agregarPedidoManzana(const int &dt){
        if(tamanioactual<tammax){
            Nodo *nd=new Nodo;
            nd ->dato=dt;
            nd ->siguiente=trailer;
            nd->anterior=trailer->anterior;

            trailer->anterior->siguiente=nd;
            trailer->anterior=nd;
            tamanioactual++;
        }

    }
    void frutaKilo::entregarManzana(){
        if(!vacio()){
            Nodo *nd=header->siguiente->siguiente;
            delete header->siguiente;
            header->siguiente=nd;
            nd->anterior=header;

            tamanioactual--;
           }
    }
    bool frutaKilo::vacio() const{
        return (tamanioactual==0);
    }
    int frutaKilo::tamanioPedido() const{
        return tamanioactual;
    }



int main()
{
    frutaKilo q(5);
    frutaKilo p(5);
    frutaKilo ba(5);
    q.agregarPedidoManzana(1);
    p.agregarPedidoManzana(200);
    ba.agregarPedidoManzana(200);

    q.agregarPedidoManzana(20);
    p.agregarPedidoManzana(100);
    ba.agregarPedidoManzana(200);

    q.agregarPedidoManzana(34);
    p.agregarPedidoManzana(112);
    ba.agregarPedidoManzana(200);

    q.agregarPedidoManzana(4.5);
    p.agregarPedidoManzana(155);
    ba.agregarPedidoManzana(200);

    q.agregarPedidoManzana(4.5);
    p.agregarPedidoManzana(155);
    ba.agregarPedidoManzana(200);
    while(!q.vacio()){
        cout<<"tengo "<<q.tamanioPedido()<<" pedidos MINORISTAS"<<endl;
        cout<<"siguiente pedido es: "<<q.primerPedido()<<"kgs de manzanas, "
        <<p.primerPedido()<<"kgs de pera y "<<ba.primerPedido()<<"kgs de banana"<<endl;
        q.entregarManzana();
        p.entregarManzana();
        ba.entregarManzana();
        cout<<"pedido entregado"<<endl<<endl<<endl;
    }

    return 0;
}

#include "frutaKilo.hpp"
#include "nodoFrutaKilo.hpp"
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

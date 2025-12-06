#include "Deposito.hpp"
Deposito::Deposito(){
        /*CONSTRUCTOR*/
    }
Deposito::~Deposito(){
       /*DESTRUCTOR*/
    }
void Deposito::agregarManz(NodoManz*&,int n){
    NodoManz*nuevo_nodo=new NodoManz();
    nuevo_nodo->datom=n;
    nuevo_nodo->siguiente=pilaManz;
    pilaManz=nuevo_nodo;
    cout<<"\tSe agrego "<<n<<" kgs de Manzana a PILA correctamente"<<endl;
}
void Deposito::agregarPera(NodoPera*&,int n){
    NodoPera*nuevo_nodo=new NodoPera();
    nuevo_nodo->datop=n;
    nuevo_nodo->siguiente=pilaPera;
    pilaPera=nuevo_nodo;
    cout<<"\tSe agrego "<<n<<" kgs de Pera a PILA correctamente"<<endl;
}
void Deposito::agregarBana(NodoBana*&,int n){
    NodoBana*nuevo_nodo=new NodoBana();
    nuevo_nodo->datob=n;
    nuevo_nodo->siguiente=pilaBana;
    pilaBana=nuevo_nodo;
    cout<<"\tSe agrego "<<n<<" kgs de Banana a PILA correctamente"<<endl;
}
void Deposito::sacarManzana(NodoManz*&pila,int &n){
    NodoManz*aux=pila;
    n=aux->datom;
    pila=aux->siguiente;
    delete aux;
}
/*int Deposito::getPera(){
        return pera;//ARREGLAR PARA STACK
    } */
/*int Deposito::getManz(){
        return manz;//ARREGLAR PARA STACK
    }*/
/*int Deposito::getBana(){
        return bana;//ARREGLAR PARA STACK
    }*/
void Deposito::imprimirStock(){
    cout<<"\nSacando los elementos de la pila: ";
    while(pilaManz!=NULL){//mientras no sea el final de la pila
        sacarManzana(pilaManz,manz);
        if(pilaManz!=NULL){
            cout<<manz<<" , ";
        }
        else{
            cout<<manz<<".";
        }
    }

}

void Deposito::agregarPera(int a){
        /*Aumentar "a Kg" de peras del deposito*/
    }
void Deposito::agregarManz(int a){
        /*Aumentar "a Kg" de manzanas del deposito*/
    }
void Deposito::agregarBana(int a){
        /*Aumentar "a Kg" de bananas del deposito*/
    }
void Deposito::retirarPera(int a){
        /*Reducir "a Kg" de peras del deposito*/
    }
void Deposito::retirarManz(int a){
        /*Reducir "a Kg" de manzanas del deposito*/
    }
void Deposito::retirarBana(int a){
        /*Reducir "a Kg" de bananas del deposito*/
    }
int Deposito::getPera(){
    return pera;
}
int Deposito::getManz(){
    return manz;
}
int Deposito::getBana(){
    return bana;
}

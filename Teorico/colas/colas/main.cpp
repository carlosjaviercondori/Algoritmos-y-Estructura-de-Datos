#include <iostream>

using namespace std;
struct Nodo{
    int dato;
    Nodo*siguiente;
};
//prototipos de dunción
void insertarCola(Nodo*&,Nodo*&,int);
bool cola_vacia(Nodo*);

void suprimirCola(Nodo*&,Nodo*&,int&);
//void sacarPila(Nodo *&,int&);

int main()
{
    Nodo *frente=NULL;
    Nodo *fin=NULL;
    int dato;
    char rpt;

    do{
    cout << "Digite un numero" << endl;
    cin>>dato;
    insertarCola(frente,fin,dato);
    cout << "\nDesea agregar otro elemento a PILA(s/n):" << endl;
    cin>>rpt;
    }while((rpt=='s')||(rpt=='S'));


//Eliminar los elementos de la cola
    cout<<"\nSacando los elementos de la pila: ";
    while(frente!=NULL){//mientras no sea el final de la cola
        suprimirCola(frente,fin,dato);
        if(frente!=NULL){
            cout<<dato<<" , ";
        }
        else{
            cout<<dato<<".";
        }
    }
    return 0;
}
void insertarCola(Nodo*&frente,Nodo*&fin, int n){
    Nodo *nuevo_nodo=new Nodo();

    nuevo_nodo->dato=n;
    nuevo_nodo->siguiente=NULL;

    if(cola_vacia(frente)){
        frente=nuevo_nodo;
    }
    else{
        fin->siguiente=nuevo_nodo;
    }
    fin=nuevo_nodo;

    cout<<"\tElemento "<<n<<" insertado a cola correctamente"<<endl;
}
//funcion para determinar si la cola esta vacia o no
bool cola_vacia(Nodo*frente){
    return (frente==NULL)?true:false;

    /*if(frente == NULL){
        return true;
    }
    else{
        return false;
    }*/
}
//funcion para eliminar elementos de la cola
void suprimirCola(Nodo*&frente,Nodo*&fin,int &n){
    n=frente->dato;
    Nodo*aux=frente;

    if(frente==fin){
        frente=NULL;
        fin=NULL;
    }
    else{
        frente=frente->siguiente;
    }

    delete aux;
}

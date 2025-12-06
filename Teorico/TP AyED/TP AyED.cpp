
#include <iostream>

#include<stdlib.h>//new. //system("cls")
#include <Windows.h>//sleep

#include "frutaKilo.cpp"
#include "pilacajones.hpp"
#include "Nododeposito.hpp"


#include "lista.hpp"
#include "Cajon.hpp"
using namespace std;
//vendria a crear los cajones
int manzana=0;
int pera=0;
int banana=0;
//vendria a crear las colas de pediso
int cajonesmanzana;
int cajonespera;
int cajonesbanana;

//valores ingresados
int man;
    int per;
    int bana;



    //colas de los pedidos
    frutaKilo q(5);
    frutaKilo p(5);
    frutaKilo ba(5);

void menuPrincipal();
void hacerPedido();
void ingresarStock();
void hacerEntrega();




//lista

template <class T> class Nodo {
private:
    T dato;
    Nodo* next;
public:
    Nodo() { next = NULL; };
    Nodo(T a) { dato = a; next = NULL; };
    void set_dato(T a) { dato = a; };
    void set_next(Nodo* n) { next = n; };
    T get_dato() { return dato; };
    Nodo* get_next() { return next; };
    bool es_vacio() { return next == NULL; }
};

template <class T> class Lista {
private: Nodo<T>* czo;
       void addO(T d, Nodo<T>* ant);
       void borrarD(T d, Nodo<T>* ant);
public:
    Lista() { czo = new Nodo<T>(); };
    Lista(Nodo<T>* n) { czo = n; };
    //~Lista(void);
    void add(T d); //sumar nodos a la lista
    bool esvacia(void);
    T cabeza(void); //retorna el dato del primer nodo
    Lista* resto(void); //retorna el puntero al "resto" de la lista
                        //resto= lo que queda de la lista sin la cabeza
    string toPrint(string p);
    void impre(void);
    T suma(T i);
    int  size();
    bool esta(T d);// detecta si d esta en la lista
    void borrarDato(T d) { borrarD(d, NULL); }//borra el nodo que contiene d
    void borrar(void); //borra la cabeza
    void borrar_last();//borra el ultimo
    void concat(Lista<T>* l1);// le transfiere los datos de l1 a this
    Lista<T>* copy(void);// hace una copia de la lista
    void tomar(int n);//deja "vivos" los n primeros nodos y borra el resto
    void addOrdenado(T d) { addO(d, NULL); }; //sumar nodos a la lista Ordenados de menor a MAYOR
    T last(); //retorna el dato del ultimo nodo
};

template <class T>
T Lista<T>::last()
{
    if (!this->esvacia()) {
        if (this->resto()->esvacia())return this->cabeza();
        return this->resto()->last();
    }return 0;
}

template <class T>
void Lista<T>::add(T d) //100
{
    Nodo<T>* nuevo = new Nodo<T>(d);
    nuevo->set_next(czo);
    czo = nuevo;
}
template <class T>
bool Lista<T>::esvacia(void)
{
    return czo->es_vacio();
}
template <class T>
T Lista<T>::cabeza(void)
{
    if (this->esvacia()) {
        cout << " Error, Cabeza de lista vacia";
        return NULL;
    }
    return czo->get_dato();
}

template <class T>
Lista<T>* Lista<T>::resto(void)
{
    Lista* l = new Lista(czo->get_next());
    return (l);
}

template <class T>
string Lista<T>::toPrint(string p)
{
    if (this->esvacia()) {
        return p;
    }
    else {
        //std::ostringstream stm;
        ostringstream stm;
        stm << this->cabeza() << "-" << this->resto()->toPrint(p) << endl;
        //cout<<endl<<" stm.str()= "<<stm.str()<<endl;
        return stm.str();
    }
}

template <class T>
T Lista<T>::suma(T i)
{    //cout<<" i al entrar= "<<i<<endl;
    if (this->esvacia()) {
        return i;
    }
    else {

        //cout<<"this->cabeza()= "<<this->cabeza()<<endl;
        return this->resto()->suma(i + this->cabeza());
    }
}


template <class T> int Lista<T>::size()
{
    if (this->esvacia()) return 0;
    return 1 + this->resto()->size();
}



template <class T> void Lista<T>::borrar(void)
{ //borra el nodo cabeza
    if (!this->esvacia()) {
        Nodo<T>* tmp = czo;
        czo = czo->get_next();
        delete tmp;
    }
}

template <class T> void Lista<T>::borrar_last()
{ // borra el ultimo nodo
    if (!this->esvacia()) {
        if ((czo->get_next())->get_next() == NULL) {
            delete czo->get_next();
            czo->set_next(NULL);
        }
        else this->resto()->borrar_last();
    }
}

template <class T> void Lista<T>::concat(Lista<T>* l1)
{// le transfiere los datos de l1 a this
    if (!(l1->esvacia())) {
        this->concat(l1->resto());
        this->add(l1->cabeza());
    }
}

template <class T> Lista<T>* Lista<T>::copy(void)
{
    Lista<T>* aux = new Lista();
    aux->concat(this);
    return aux;
}

template <class T> void Lista<T>::tomar(int n)
{ //deja "vivos" los n primeros nodos y borra el resto
    if (this->size() > n) {
        this->borrar_last();
        this->tomar(n);
    }
}

template <class T> void Lista<T>::impre(void)
{
    Nodo<T>* aux;
    aux = czo;
    while (aux->get_next() != NULL) {
        cout << aux->get_dato() << endl;
        aux = aux->get_next();
    }
}

template <class T>
void Lista<T>::addO(T d, Nodo<T>* ant)
{
    if (this->esvacia()) {//el primero
        this->add(d);
    }
    else {
        if (d < czo->get_dato()) {
            if (ant == NULL) {//al principio
                this->add(d);
            }
            else {//entre medio
                Nodo<T>* nuevo = new Nodo<T>(d);
                nuevo->set_next(ant->get_next());
                ant->set_next(nuevo);
            }
        }
        else {
            if ((czo->get_next())->get_next() == NULL) {//al final
                Nodo<T>* nuevo = new Nodo<T>(d);
                nuevo->set_next(czo->get_next());
                czo->set_next(nuevo);

            }
            else this->resto()->addO(d, czo);

        }
    }
}

template <class T> bool Lista<T>::esta(T d)
{// busca d en la lista
    if (this->esvacia()) return false;
    if (this->cabeza() == d) return true;

    return this->resto()->esta(d);
}

template <class T>
void Lista<T>::borrarD(T d, Nodo<T>* ant)
{
    if (!this->esvacia()) {
        if (d == this->cabeza()) {
            if (ant == NULL) {//al principio
                this->borrar();
            }
            else {//entre medio
                ant->set_next(czo->get_next());
                delete czo;
            }
        }
        else  this->resto()->borrarD(d, czo);

    }
}


template <class T> class Pila :public Lista<T> {
public:
    Pila() { Lista<T>(); };
    void apilar(T d) { this->add(d); };
    T tope(void) { return this->cabeza(); };
    void desapilar(void) { this->borrar(); };
    bool pilavacia() { return this->esvacia(); };
};
template <class T> class Cola :public Lista<T> {
public:
    Cola(void) { Lista<T>(); };
    //~Cola(void);
    T tope() { return this->last(); };
    bool colavacia(void) { return this->esvacia(); };
    void encolar(T a) { this->add(a); };
    void desencolar(void) { this->borrar_last(); };
    T ultimo(void) { return this->cabeza(); };
    string imprimir(string s) { return this->toPrint(s); };
};


//fin lista
int main(){




menuPrincipal();



    system("pause");
    return 0;
}
void menuPrincipal(){
    cout<<"----------------------"<<endl;
    cout<<"VERDULERIA DON PEPE"<<endl;
    cout<<"----------------------"<<endl;
    cout<<"Digite un numero segun operacion a realizar"<<endl;
    cout<<"----------------------"<<endl;
    cout<<"1)Hacer pedido "<<endl;
    cout<<"2)Hacer entrega "<<endl;
    cout<<"3)Ingresar stock "<<endl;
    cout<<"4)Imprimir deposito "<<endl;
    cout<<"5)Imprimir pedidos "<<endl;
    cout<<"----------------------"<<endl;
    int opcion;
    cin>>opcion;
    switch(opcion) {
      case 1:
          system("cls");
          hacerPedido();
        break;
      case 2:
          system("cls");
          hacerEntrega();
      case 3:
          system("cls");
          ingresarStock();

        break;
      case 4:
          system("cls");
          cout<<"----------------------"<<endl;
          cout<<"El deposito cuenta con la siguiente informacion: "<<endl;
          cout<<"bueno aca muestra lo que hay "<<endl;
          cout<<"----------------------"<<endl;
          Sleep(4000);
          system("cls");
          menuPrincipal();
      case 5:
          system("cls");
          cout<<"----------------------"<<endl;
          cout<<"Tenemos los siguientes pedidos: "<<endl;
          cout<<"bueno aca muestra los pedidos "<<endl;
          cout<<"----------------------"<<endl;
          Sleep(4000);
          system("cls");
          menuPrincipal();

        break;
      default:
        system("cls");
        cout<<"!!!!!OPCION NO VALIDA　　"<<endl;
        menuPrincipal();
    }

}
void hacerPedido(){

    int kilomanzana;
    int kilopera;
    int kilobanana;
    //esto es de prueba nomas

    cout<<"----------------------"<<endl;
    cout<<"a)Pedido Mayorista "<<endl;
    cout<<"b)Pedido Minorista "<<endl;
    cout<<"c)Volver al menu principal"<<endl;
    cout<<"----------------------"<<endl;
    char opcion;
    cin>>opcion;
    switch(opcion) {
      case 'a':

            cout<<"Ingrese cajones de manzana: "<<endl;
            cin>>cajonesmanzana;
            cout<<"Ingrese cajones de manzana: "<<endl;
            cin>>cajonespera;
            cout<<"Ingrese cajones de manzana: "<<endl;
            cin>>cajonesbanana;
            system("cls");
            menuPrincipal();
        break;
      case 'b':

            cout<<"Ingrese kilo de manzana: "<<endl;
            cin>>kilomanzana;
            cout<<"Ingrese kilo de manzana: "<<endl;
            cin>>kilopera;
            cout<<"Ingrese kilo de manzana: "<<endl;
            cin>>kilobanana;
            q.agregarPedidoManzana(kilomanzana);
            p.agregarPedidoManzana(kilopera);
            ba.agregarPedidoManzana(kilobanana);
            system("cls");
            menuPrincipal();

        break;
      case 'c':
        system("cls");
        menuPrincipal();
        break;
      default:
        system("cls");
        cout<<"!!!!!OPCION NO VALIDA　　"<<endl;

        hacerPedido();
    }
}


// Inicializamos la variable estática a 0
int Cajon::nextId = 0;

// Prototipo de la función stockear
void stockear(Pila<Cajon*>* seccionFruta, string fruta, int c);

Lista<Pila<Cajon*>*>* cajones = new Lista<Pila<Cajon*>*>();
Pila<Cajon*>* seccionManzana = new Pila<Cajon*>();
Pila<Cajon*>* seccionPera = new Pila<Cajon*>();
Pila<Cajon*>* seccionBanana = new Pila<Cajon*>();

void hacerEntrega(){
    cout<<"----------------------"<<endl;
    cout<<"Elegir orden de prioridad: "<<endl;
    cout<<"1)Entregar mayoristas primero "<<endl;
    cout<<"2)Entregar minoristas primero"<<endl;
    cout<<"3)Entregar por orden llegada"<<endl;
    cout<<"----------------------"<<endl;
    int prioridad;
    cin>>prioridad;
        switch(prioridad) {
      case 1:
          /* aca llamaria a la funcion mayorista
           y le pasaria como parametro 1 o 0
           segun orden de prioridad */

            cout<<"Se eligio prioridad mayorista"<<endl;
            Sleep(1200);
            system("cls");
            menuPrincipal();
        break;
      case 2:
          /* aca llamaria a la funcion mayorista
           y le pasaria como parametro 1 o 0
           segun orden de prioridad */

            cout<<"Se eligio prioridad minorista"<<endl;
            while(!q.vacio()){
                cout<<"tengo "<<q.tamanioPedido()<<" pedidos MINORISTAS"<<endl;
                cout<<"siguiente pedido es: "<<q.primerPedido()<<"kgs de manzanas, "
                <<p.primerPedido()<<"kgs de pera y "<<ba.primerPedido()<<"kgs de banana"<<endl;
                q.entregarManzana();
                p.entregarManzana();
                ba.entregarManzana();
                Sleep(8000);
                system("cls");
                cout<<"----------------------"<<endl;
                cout<<"pedido entregado"<<endl<<endl<<endl;
                cout<<"----------------------"<<endl;
                Sleep(4000);
                system("cls");

            }

            system("cls");
            menuPrincipal();
        break;
      case 3:
            cout<<"Se eligio entregar por orden de llegada"<<endl;
            Sleep(1200);
            system("cls");
            menuPrincipal();
        break;
      default:
        system("cls");
        cout<<"!!!!!OPCION NO VALIDA　　"<<endl;

        hacerPedido();
    }
}
void ingresarStock(){
        cout<<"Que fruta deasea almacenar?"<<endl;
        cout<<"----------------------"<<endl;
        cout<<"1)Manzana"<<endl;
        cout<<"2)Pera"<<endl;
        cout<<"3)Banana"<<endl;
        cout<<"4)Volver al menu principal"<<endl;
        cout<<"----------------------"<<endl;
        int fruta;
        cin>>fruta;
        cout<<"A continuacion ingrese la cantidad de kg que dease almacenar de esa fruta"<<endl;
        cout<<"----------------------"<<endl;
        int cant;
        cin>>cant;
        switch (fruta){
        case 1:
            if(cajones->size() == 0) cajones->add(seccionManzana);
            stockear(seccionManzana, "manzana", cant);
            cout << "Se agrego "<<cant<<" kg de Manzana" <<endl;
            Sleep(2000);
            system("cls");
            menuPrincipal();
            break;
        case 2:
            if(cajones->size() == 0) cajones->add(seccionPera);
            stockear(seccionPera, "pera", cant);
            cout << "Se agrego "<<cant<<" kg de Pera" <<endl;
            Sleep(2000);
            system("cls");
            menuPrincipal();
            break;
        case 3:
            if(cajones->size() == 0) cajones->add(seccionBanana);
            stockear(seccionBanana, "Banana", cant);
            cout << "Se agrego "<<cant<<" kg de Banana" <<endl;
            Sleep(2000);
            system("cls");
            menuPrincipal();
            break;
        case 4:
            system("cls");
            menuPrincipal();
            break;
        default:
            system("cls");
            cout<<"!!!!!OPCION NO VALIDA����"<<endl;
            ingresarStock();
            break;
        }
}

void stockear(Pila<Cajon*>* seccionFruta, string fruta, int c){
    if(seccionFruta->size() < 10){
        if (seccionFruta->pilavacia() ){
            if(c<=20){
                 seccionFruta->apilar(new Cajon(fruta, c));
            }else{
                seccionFruta->apilar(new Cajon(fruta, 20));
                int cRestante = c - 20;
                stockear(seccionFruta, fruta, cRestante);
            }
        }else if(seccionFruta->tope()->estaLleno()){ //si esta lleno
            if(c<=20){
                 seccionFruta->apilar(new Cajon(fruta, c));
            }else{
                seccionFruta->apilar(new Cajon(fruta, 20));
                int cRestante = c - 20;
                stockear(seccionFruta, fruta, cRestante);
            }
        }else if(seccionFruta->tope()->espacioLibre() > c){
                seccionFruta->tope()->setCantidad(c);
        }else{ //si no hay suficiente espacio libre
            int llenar = seccionFruta->tope()->espacioLibre();
            seccionFruta->tope()->setCantidad(llenar);
            int cRestante = c - llenar;
            stockear(seccionFruta, fruta, cRestante);
        }
        }else{
        system("cls");
        cout<<"La seccion de "<<seccionFruta->tope()->getTipo()<<"s llena."<<endl;
        ingresarStock();
    }
        cout<<"Tamanio de seccion de "<<fruta<<"s: "<<seccionFruta->size()<<endl;
};

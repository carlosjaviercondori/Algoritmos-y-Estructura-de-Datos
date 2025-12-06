// Listas_01.cpp 
//
#include <cstdlib>
#include <iostream>
#include <sstream>

using namespace std;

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
public:
    Lista() { czo = new Nodo<T>(); };
    Lista(Nodo<T>* n) { czo = n; };
    //~Lista(void);
    void add(T d);
    bool esvacia(void);
    T cabeza(void);
    Lista* resto(void);
    string toPrint(string p);//metodo recursivo para mostrar la lista
    T suma(T i);
    void mostrar();//metodo iterativo para mostrar la lista
};
template <class T> void Lista<T>::add(T d)
{
    Nodo<T>* nuevo = new Nodo<T>(d);
    nuevo->set_next(czo);
    czo = nuevo;
}
template <class T> bool Lista<T>::esvacia(void)
{
    return czo->es_vacio();
}
template <class T> T Lista<T>::cabeza(void)
{
    if (esvacia()) 
    {
        cout << " Error, Cabeza de lista vacia";
        return (T)NULL;
    }
    return czo->get_dato();
}

template <class T> Lista<T>* Lista<T>::resto(void)
{
    Lista* l = new Lista(czo->get_next());
    return (l);
}

template <class T> string Lista<T>::toPrint(string p)
{
    if (this->esvacia()) {
        return p;
    }
    else {
        //std::ostringstream stm;
        ostringstream stm;// el objeto ostreamstream crea un buffer de memoria por lo que cuando yo hago uso de esta funcion, todo lo que quiera imprimir lo va a guardar este buffer(stm) 
                          //funciona similar que un cout. Aun no se cual seria la diferencia o las ventajas que tiene esto.
        stm << this->cabeza() << "-" << this->resto()->toPrint(p) << endl;
        //cout<<endl<<" stm.str()= "<<stm.str()<<endl;
        return stm.str();// El metodo str() convierte todo lo que fue acumulando el buffer en una cadena de texto que despues se muestra con el cout en el main
    }
}

template <class T> T Lista<T>::suma(T i)
{    //cout<<" i al entrar= "<<i<<endl;
    if (this->esvacia()) {//this es un puntero que existe siempre y que apunta al objeto en donde estoy parado 
        return i;
    }
    else {

        //cout<<"this->cabeza()= "<<this->cabeza()<<endl;   
        return this->resto()->suma(i + this->cabeza());
    }
}

template <class T> void Lista<T>:: mostrar()
{
    Nodo<T>* aux=czo;
    while (aux->get_next()!= NULL) 
    {
        cout << aux->get_dato() << endl;
        aux = aux->get_next();
    }
}

int main()
{
    Lista<string>* l = new Lista<string>();
    Lista<int>* r = new Lista<int>(); 
    Lista<string>* l2 = new Lista<string>();
    l->add(" 11x");
    l->add(" 22y");
    l->add(" 33z");
    l2=l->resto();
    r->add(100);
    r->add(22);
    cout << "l= "<<l->toPrint("<<<<------") << endl;
    cout << "l2= "<<l2->toPrint("<<<<------") << endl;
    cout << "r= " << r->toPrint("fin") << endl;
    cout << "suma:" << r->suma(0) << endl;

    system("PAUSE");
    return EXIT_SUCCESS;

}

/*
int size();// cantidad de nodos de la lista
void borrar(void); //borra la cabeza
void borrar_last();//borra el ultimo
void concat(Lista* l1);// le transfiere los datos de l1 a this
Lista* copy(void);// hace una copia de la lista
void tomar(int n);//deja "vivos" los n primeros nodos y borra el resto
*/
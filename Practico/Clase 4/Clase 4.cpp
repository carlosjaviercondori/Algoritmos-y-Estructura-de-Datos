//27-03-2025
// Listas_01 2025.cpp 

#include <cstdlib>
#include <iostream>
#include <sstream>

using namespace std;

template <class T> class Nodo {// la clase se convierte en una plantilla para soportar distintos tipos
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

template <class T> class Lista 
{
private: 
	Nodo<T>* czo;
	
public:
    Lista() { czo = new Nodo<T>(); };
    Lista(Nodo<T>* n) { czo = n; };
    //~Lista(void);
    void add(T d);
    bool esvacia(void);
    T cabeza(void);//El primer nodo de la lista
    Lista* resto(void);
    string toPrint(string p);
    T suma(T i);
    void mostrar(void);
    
    int size();// cantidad de nodos de la lista
    void borrar(void); //borra la cabeza de la lista
    void borrar_last();//borra el ultimo nodo de la lista
	void concat(Lista* l1);// le transfiere los datos de l1 a this
	Lista* copy(void);// hace una copia de la lista
	void inicio(int n);//deja "vivos" los n primeros nodos y borra el resto
	void final(int n);// borra los n primeros nodos de la lista
	void insertar(T d,int n);//inserta el dato d en la posicion n // se crea un nuevo nodo en la posicion siguiente a la que se le pasa 	


};

template <class T> void Lista<T>::mostrar(void)
{
    Nodo<T>* aux;
    aux=czo;
    while (aux->get_next()!=NULL){
        cout<<aux->get_dato()<<endl;
        aux=aux->get_next();
    }
    
}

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
        return T(NULL);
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
    if (this->esvacia()) 
	{
        return p;
    }
    else {
        ostringstream stm;
        stm << this->cabeza() << "-" << this->resto()->toPrint(p) << endl;
        
        return stm.str();
    }
}

template <class T> T Lista<T>::suma(T i)
{    //cout<<" i al entrar= "<<i<<endl;
    if (this->esvacia()) {
        return i;
    }
    else {

        cout<<"this->cabeza()= "<<this->cabeza()<<endl;   
        return this->resto()->suma(i + this->cabeza());
    }
}

template <class T> int Lista<T>::size()
{
	int cont=0;
	if(this->esvacia())
	{
		return 0;
	}
	else
	{
		
		return cont+= this->resto()->size()+1;
	}
}

template <class T> void Lista<T>::borrar()
{
	this->czo->set_next(this->czo->get_next());
}

template <class T> void Lista<T>::insertar(T d,int n)
{
	
	if(n==1)
	{
		Nodo<T>* nuevo_nodo = new Nodo<T>(d);
		nuevo_nodo->set_next(this->czo->get_next());// se crea un nuevo nodo, le cambia el puntero de comienzo al nodo del siguiente elemento de la lista
		
		this->czo->set_next(nuevo_nodo);
	}
	else
	{
		if(n==0)
		{
			Nodo<T>* nuevo_nodo = new Nodo<T> (d);
			nuevo_nodo->set_next(this->czo->get_next());
			
			this->czo=nuevo_nodo;
		}
		else
		{
			this->resto()->insertar(d,n-1);
		}
	
	}
}

int main()
{
    Lista<string>* l = new Lista<string>();//maneja datos de tipo string 
    Lista<int>* r = new Lista<int>();
    Lista<string>* l2 = new Lista<string>();
    l->add(" 11x");
    l->add(" 22y");
    l->add(" 33z");
    l->insertar("hola",2);
    l2=l->resto();
    
    r->add(100);
    r->add(22);
    r->add(15);
    
    cout << "l= "<<l->toPrint("<<<< ----") << endl;
    cout << "l2= "<<l2->toPrint("<<<< ----") << endl;
    cout << "r= " << r->toPrint("fin") << endl;
    cout << "suma:" << r->suma(0) << endl;
    cout<<"------------------------"<<endl;
    r->mostrar();
        l->mostrar();

	cout<<"la cantidad de elementos de la lista es: "<<l->size()<<endl;
    system("PAUSE");
    return EXIT_SUCCESS;

}


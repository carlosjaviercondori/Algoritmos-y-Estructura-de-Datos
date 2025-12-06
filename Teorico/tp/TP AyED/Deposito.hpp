#ifndef DEPOSITO_HPP_INCLUDED
#define DEPOSITO_HPP_INCLUDED

class Deposito{
    /*const()
    destruc()*/

    private:
        NodoManz*pilaManz=NULL;
        NodoPera*pilaPera=NULL;
        NodoBana*pilaBana=NULL;
	   /* stack<int> pera;
	    stack<int> manz
	    stack<int> bana;  // asi se declara la pila pero tengo error en los getter en retornar la pila*/
	    int pera;//borrar esto es de prueba seria la pila aca escrito arriba
        int manz;//borrar esto es de prueba seria la pila aca escrito arriba
        int bana;//borrar esto es de prueba seria la pila aca escrito arriba

    public:

         Deposito (); //Constructor de cajon. recibe un tipo de fruta y el peso
        ~Deposito ();

	    int getPera(); //Kg de pera en stock
	    int getManz(); //Kg de manzana en stock
	    int getBana(); //Kg de banana en stock
	    void imprimirStock(); //Imprimir el total de fruta en stock
	    void agregarPera(int); //Agregar pera al stock
        void agregarManz(int); //Agregar manzana al stock
        void agregarBana(int); //Agregar banana al stock
        void retirarPera(int); //Retirar pera del stock
        void retirarManz(int); //Retirar manzana del stock
        void retirarBana(int); //Retirar banana del stock
        void agregarManz(NodoManz*&,int);
        void agregarPera(NodoPera*&,int);
        void agregarBana(NodoBana*&,int);
        void sacarManzana(NodoManz*&,int&);
};

#endif // DEPOSITO_HPP_INCLUDED

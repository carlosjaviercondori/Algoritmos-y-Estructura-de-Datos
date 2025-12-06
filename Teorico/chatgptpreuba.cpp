#include <iostream>

using namespace std;

class Nodo {
public:
    int dato;
    Nodo* siguiente;
    Nodo(int d): dato(d), siguiente(nullptr) {}
};

class Pila {
private:
    Nodo* pila;
public:
    Pila(): pila(nullptr) {}
    void agregar(int dato) {
        Nodo* nuevo_nodo = new Nodo(dato);
        nuevo_nodo->siguiente = pila;
        pila = nuevo_nodo;
        cout << "\tElemento " << dato << " ha sido agragado a PILA correctamente" << endl;
    }
    void sacar(int& dato) {
        Nodo* aux = pila;
        dato = aux->dato;
        pila = aux->siguiente;
        delete aux;
    }
    bool vacia() {
        return pila == nullptr;
    }
};

int main() {
    Pila pila;
    int dato;
    char rpt;

    do {
        cout << "Digite un numero" << endl;
        cin >> dato;
        pila.agregar(dato);
        cout << "\nDesea agregar otro elemento a PILA(s/n):" << endl;
        cin >> rpt;
    } while((rpt == 's') || (rpt == 'S'));

    cout << "\nSacando los elementos de la pila: ";
    while (!pila.vacia()) {
        pila.sacar(dato);
        if (!pila.vacia()) {
            cout << dato << " , ";
        } else {
            cout << dato << ".";
        }
    }
    return 0;
}

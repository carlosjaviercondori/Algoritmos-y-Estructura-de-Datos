#ifndef CAJON_HPP_INCLUDED
#define CAJON_HPP_INCLUDED
#include <string>
class Cajon {
private:
    static int nextId; // variable estática que llevará la cuenta del próximo id a asignar
    int id; // identificador del cajón
    string tipo; // tipo de fruta del cajón
    int cantidad; // cantidad de fruta en kg del cajón
    static const int capacidadMaxima = 20; // capacidad máxima del cajón

public:
    // Constructor de la clase Cajon
    Cajon(string tipo_, int cantidad_) :
        id(nextId++), tipo(tipo_), cantidad(cantidad_) {};

    string getTipo(){return tipo;};
    int getCantidad(){return cantidad;};
    void setCantidad(int cant){cantidad += cant;};

    // Método que devuelve la cantidad de espacio libre en el cajón
    int espacioLibre() const {
        return capacidadMaxima - cantidad;
    };

    // Método que indica si el cajón está lleno
    bool estaLleno() const {
        return cantidad >= capacidadMaxima;
    };
};
#endif // CAJON_HPP_INCLUDED

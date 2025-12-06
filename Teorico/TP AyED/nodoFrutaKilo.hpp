#ifndef NODOFRUTAKILO_HPP_INCLUDED
#define NODOFRUTAKILO_HPP_INCLUDED

class Nodo{

private:
    Nodo *siguiente;
    Nodo *anterior;
    int dato;

    friend class frutaKilo;//PARA QUE LA CLASE   frutaKilo puede
    //acceder a elementos privados de Nodo

};



#endif // NODOFRUTAKILO_HPP_INCLUDED

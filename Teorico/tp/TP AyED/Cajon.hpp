#ifndef CAJON_HPP_INCLUDED
#define CAJON_HPP_INCLUDED

class Cajon{


    private:
	    string fruta; //Tipo de fruta guardado en la caja
	    int cantidad; //Cantidad de fruta guardada

    public:
        Cajon (string f,int c); //Constructor de cajon. recibe un tipo de fruta y el peso
        ~Cajon (); //Destructor de cajon
	    bool lleno(); //Devuelve true si tiene 20 Kg
};

#endif // CAJON_HPP_INCLUDED

#include "PedidoMay.hpp"

PedidoMay::PedidoMay(int p,int m,int b){
        pera=p*20; //Multiplicado *20 para guardar el dato como Kg
        manz=m*20;
        bana=b*20;
    }
PedidoMay::~PedidoMay(){
    }
PedidoMay::getPera(){
        return pera;
    }
PedidoMay::getManz(){
        return manz;
    }
PedidoMay::getBana(){
        return bana;
    }

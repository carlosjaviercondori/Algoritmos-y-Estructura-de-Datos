#include "gestor.hpp"

void Gestor::crearPedido(int a,int p,int m, int b){
    if(a==1){
        PedidoMay* pedido=new PedidoMay( p, m,  b);
        //aniadirAColaMay(pedido*);
        //me da error esta parte
    }
    else{
        PedidoMin* pedido=new PedidoMin( p, m,  b);
        //aniadirAColaMin(pedido*);
        // me da error esta parte
    }
}
void Gestor::aniadirAColaMay(PedidoMay pedido){

}
void Gestor::aniadirAColaMin(PedidoMin pedido){

}
void Gestor::quitarDeCola(){

}
void Gestor::siguientePedido(){

}
/*bool Gestor::hayStock(){

}*/
void Gestor::imprimirPedidos(){

}
void Gestor::setPrioridad(int c){

}

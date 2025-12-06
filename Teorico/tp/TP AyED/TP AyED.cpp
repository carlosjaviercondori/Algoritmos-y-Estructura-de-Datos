
#include <iostream>

#include<stdlib.h>//new. //system("cls")
#include <Windows.h>//sleep

#include "frutaKilo.cpp"
#include "pilacajones.hpp"
#include "Nododeposito.hpp"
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
            cout<<"Ingrese cajones de pera: "<<endl;
            cin>>cajonespera;
            cout<<"Ingrese cajones de banana: "<<endl;
            cin>>cajonesbanana;
            q.agregarPedidoManzana(cajonesmanzana);
            p.agregarPedidoManzana(cajonespera);
            ba.agregarPedidoManzana(cajonesbanana);
            system("cls");
            menuPrincipal();
        break;
      case 'b':

            cout<<"Ingrese kilo de manzana: "<<endl;
            cin>>kilomanzana;
            cout<<"Ingrese kilo de pera: "<<endl;
            cin>>kilopera;
            cout<<"Ingrese kilo de banana: "<<endl;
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
            while(!q.vacio()){
                cout<<"tengo "<<q.tamanioPedido()<<" pedidos Mayorista"<<endl;
                cout<<"siguiente pedido es: "<<q.primerPedido()<<"cajones de manzanas, "
                <<p.primerPedido()<<"cajones de pera y "<<ba.primerPedido()<<"cajones de banana"<<endl;
                q.entregarManzana();
                p.entregarManzana();
                ba.entregarManzana();
                Sleep(4000);
                system("cls");
                cout<<"----------------------"<<endl;
                cout<<"pedido entregado"<<endl<<endl<<endl;
                cout<<"----------------------"<<endl;
                Sleep(2000);
                system("cls");

            }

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
                Sleep(4000);
                system("cls");
                cout<<"----------------------"<<endl;
                cout<<"pedido entregado"<<endl<<endl<<endl;
                cout<<"----------------------"<<endl;
                Sleep(2000);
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

    cout<<"Ingrese kilo de manzana: "<<endl;
    cin>>man;
    cout<<"Ingrese kilo de manzana: "<<endl;
    cin>>per;
    cout<<"Ingrese kilo de manzana: "<<endl;
    cin>>bana;
    manzana+=man;
    pera+=per;
    banana+=bana;
    system("cls");
    menuPrincipal();

}

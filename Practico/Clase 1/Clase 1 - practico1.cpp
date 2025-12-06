#include <iostream>
using namespace std;

void modificar_por_valor(int valor)
{
	valor=20;
	cout<<"Dentro de esta funcion hay: "<<valor<<endl;
}

void modificar_por_puntero(int *puntero)
{
	*puntero=30;
	cout<<"Dentro de esta funcion hay: "<<*puntero<<endl;
}

void modificar_por_referencia(int &referencia)
{
	referencia=40;
	cout<<"Dentro de esta funcion hay: "<<referencia<<endl;	
}
int main()
{
	int valor=10;
	
	//Putero
	int *puntero = &valor;
	*puntero=20;//Modifica el valor original
	cout<<"Valor (Puntero) "<< valor<<endl;
	 
	//Referencia
	int &referencia=valor;// la referencia es un alias a una variable "normal"
	
	referencia=30;//Modifica el valor original
	cout<<"Valor (Referencia) "<<valor;
	
	/*
	el nombre de una arreglo es un puntero permanente al primer elemento de un arreglo
	*/
}

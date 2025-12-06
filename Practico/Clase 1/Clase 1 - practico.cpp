#include <iostream>
using namespace std;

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

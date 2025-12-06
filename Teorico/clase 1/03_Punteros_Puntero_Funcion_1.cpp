#include <iostream>
#include <cstdlib>

using namespace std;

void f2(int);

int main()
{
	void (*pf)(int);//se crea un puntero de una funcicon con un parametro entero
	pf=f2;//se le asigna la posicion en memoria de la funcion f2
	pf(5);//llama a la funcion f2 pasandole como argumento 5
	cout<<endl;
	
	f2(5);//hace usao de la funcion f2 para evidenciar que es lo mismo que con punteros 
	cout<<endl<<endl;
	
	system("pausa");
	return 0;
}

void f2(int n)
{
	for(int i=0;i<n;i++)
		cout<<"soy el numero 2"<<endl;
}

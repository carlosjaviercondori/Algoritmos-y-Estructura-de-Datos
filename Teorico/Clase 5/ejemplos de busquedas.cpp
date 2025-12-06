#include <iostream>

using namespace std;

const int N=10;

//busqueda de orden n

//ya que si crece el tama�o del arreglo crece el tiempo que tarda en encontrar el target
int serch(int x[], int x_length, int target)
{
	for(int i=0;i<x_length;i++)
	{
		if(x[i]==target)
			return i;
		else
			return -1;
	}
}

//busqueda de onden n^2

//esta funcion sirve para buscar elementos que esten repetidos en el arreglo	.
//al tener un for dentro de otro, los ciclos se multiplican por eso es n^2. 
bool are_unique(int x[],int x_length)
{
	for(int i=0;i<x_length;i++)
	{
		for(int j=0;j<x_length;j++)
		{
			if(i!=j && x[i]==x[j])
				return false;
		}
	}
	return true;
}
int main() 
{
	int x[N];
	int posicion;

	for(int i=0;i<N;i++)
	{
		x[i]=rand()%100;
		cout<<x[i]<<" ";
	}
	posicion=serch(x,N,5);

	for(int i=0;i<N;i++)
	{
		cout<<x[i]<<" ";
	}

	cout<<posicion<<endl;
}

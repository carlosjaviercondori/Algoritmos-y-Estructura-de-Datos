#include <iostream>

using namespace std;

const int N=10;
void buscar(int V[N], int t,int n)
{
	if(t==0)//caso base --> se asegura de que se termine el ciclo 
	{
		cout<<"no se encuentra el numero en el vector";		
	}
	
	else if(V[t-1]==n)
		cout<<"el numero esta en el vector";
	else
		buscar(V,t-1,n);

}


void rellenar_vector(int V[N], int t)
{
	if(t==0)
	{
		cout<<"Elemento "<<t<<" del vector: ";
		cin>>V[t];
	}
	else
	{
		rellenar_vector(V,t-1);
		cout<<"Elemento "<<t<<" del vector: ";
		cin>>V[t];
	}
	
}


int main()
{
	int n,t,vec[N];
	cout<<"Ingrese el tamanio del vector :";
	cin>>t;
	rellenar_vector(vec,t);

	cout<<endl<<"Ingrese el numero a buscar: ";
	cin>>n;
	
	buscar(vec,t,n);
}


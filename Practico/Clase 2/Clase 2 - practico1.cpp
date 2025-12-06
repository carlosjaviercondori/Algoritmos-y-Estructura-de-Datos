#include <iostream>

using namespace std;

int factorial(int n)
{
	int f_anterior,f_actual;
	if(n==0)//caso base --> se asegura de que se termine el ciclo 
	{
		return 1;		
	}
	else
	{
		f_anterior = factorial(n-1); 
		f_actual = f_anterior*n;
		return f_actual; 
	}
}

int main()
{
	cout<<factorial(5);
}

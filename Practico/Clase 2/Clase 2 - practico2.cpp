#include <iostream>

using namespace std;

int fibonacci(int n)
{
	int f_actual;
	if(n==1)//caso base --> se asegura de que se termine el ciclo 
	{
		return 1;		
	}
	else if(n==0)//caso base --> se asegura de que se termine el ciclo 
	{
		return 0;
	}
	else
	{
		
		f_actual = fibonacci(n-1) + fibonacci(n-2);
		return f_actual;
	}
}

int main()
{
	int N;
	cin>>N;
	cout<<fibonacci(N);
}

#include <cstdlib>
#include <iostream>

using namespace std;

void impre(int v[],int n);

int main()
{   
    int v[6]={17,15,-8,30,5,-2};
    
	cout<<"impre vector"<<endl; impre(v,5);  
	/*cout<<"suma vec="<<suma(v,5)<<endl; 
	cout<<"mayor vec="<<mayor(v,5)<<endl;
	cout<<"multiplicacion de 8x7="<<multi(8,7)<<endl;   
   */
    system("PAUSE");
    return EXIT_SUCCESS;
}

void impre(int v[],int n) // int *v, int n
{  
	if(n==0)
 		cout<<v[n]<<endl;
	
	else
	{ 
        cout<<"estoy yendo "<<n<<endl;
        //cout<<v[n]<<endl;
        impre(v,n-1);
        //cout<<"estoy retornando "<<n<<endl;
        cout<<v[n]<<endl;       
    } 
}

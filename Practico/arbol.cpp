// metodo de ordenamiento Quick Sort y Merge Sort
// comparando m�todos
// N=5000 elementos
//        Insercion  Seleccion  Burbuja  Shell    QS     MS   Heap
//Compara    6M       12M        12M       96K   53K    55K   107K
//Movimie    6M       50K        18M      140K   46K   123K    72K

#include <cstdlib>
#include <iostream>
#include <sstream>

#define MAX 10
 
using namespace std;

void ordenaQS(int v[], int primero, int ultimo);
int ordenaMS(int a[], int low, int high);
void merge(int a[], int low, int high, int mid);
void impre(int v[], int n);
int cc,cm;



void ordenaQS(int v[], int primero, int ultimo)
{ int i,j,k,pivot,aux;
      if(ultimo>primero){
             pivot=v[ultimo];cm++;
             //printf("\n -> %d  %d <-%4i",primero,ultimo,pivot);
             i=primero-1; j=ultimo;      
             for(;;){
                     while(v[++i]<pivot)cc++;
                     while(v[ --j ] >pivot)cc++;
                     if(i>=j)break;
                     aux=v[i];v[i]=v[j];v[j]=aux; cm=cm+3;     
             }// fin for
             aux=v[i];v[i]=v[ultimo];v[ultimo]=aux;cm=cm+3;
             //for(k=0;k<10;k++)printf("\n a[%d]=%d",k,v[k]);
             //printf("\n ------------------------------------");
             ordenaQS(v,primero,i-1);
             ordenaQS(v,i+1,ultimo);
             //printf("\nRETORNO -> %d  %d <-",primero,ultimo);
      } //fin if 
}// fin ordena

int ordenaMS(int a[], int low, int high)
{   int mid;
    if(low<high){
                 mid=(low+high)/2;
                 //cout<<"\n llamo a ordenaMS(1) con low= "<<low<<" mid= "<<mid<<endl;
                 ordenaMS(a,low,mid);
                 //cout<<"\n llamo a ordenaMS(2) con mid+1= "<<mid+1<<" high= "<<high<<endl;
                 ordenaMS(a,mid+1,high);
                 merge(a,low,high,mid);
    }
    return(0);
}

void merge(int a[], int low, int high, int mid)
{   int i, j, k, c[MAX];
    //cout<<"\n Estoy en merge() con low= "<<low<<" high= "<<high<<" mid= "<<mid<<endl;
    //system("PAUSE");
    i=low; j=mid+1; k=low;
    
    while((i<=mid)&&(j<=high)){
         cc++;cm++;                      
         if(a[i]<a[j]){
                
                c[k]=a[i];
                k++; i++;
         }
         else{  
                c[k]=a[j];
                k++; j++;
         }
    }
    while(i<=mid){ c[k]=a[i]; k++; i++; cm++; }
    while(j<=high){c[k]=a[j]; k++; j++; cm++;}
    for(i=low;i<k;i++) 
    {a[i]=c[i];cm++;}
    //impre(a,MAX);
} 

void impre(int v[], int n)
{  
     for(int i=0;i<n;i++) cout<<endl<<v[i];
}


template <class T> class nodo {
public:
    T info;
    nodo* der, * izq;
};

template <class T> class arbol {
private:
    nodo<T>* raiz, * q;
    void ArbolBusq(T x, nodo<T>*& nuevo);
    void CargaNodoBal(nodo<T>*& nod,T* vec, int low, int high);
    void rid(nodo<T>* aux);
    void ird(nodo<T>* aux);
    void idr(nodo<T>* aux);
    void show(nodo<T>* aux, int n);


public:
    arbol() { raiz = NULL; };
    ~arbol() {};
    void CreaArbolBus(T x);
    void CargaArbolBal(T* vec,int lenArr);
    void RID() { rid(raiz); }
    void IRD() { ird(raiz); }
    void IDR() { idr(raiz); }
    void VerArbol() { show(raiz, 0); }

};

template <class T> void arbol<T>::CargaArbolBal(T* vec, int lenArr)
{
    CargaNodoBal(this->raiz, vec, 0, lenArr-1);
}
template <class T> void arbol<T>::CargaNodoBal(nodo<T>*& nod,T* vec, int low, int high)
{
    if (low > high)
    {
        return;
    }
    if (low == high)
    {
        nod = new nodo<T>;
        nod->info = vec[low];
    }
    else
    {
        nod = new nodo<T>;
        nod->info = vec[(high+low)/2];
    
        CargaNodoBal(nod->der,vec, ((high+low)/2)+1, high);
        
        CargaNodoBal(nod->izq,vec, low,((high+low)/2)-1);        

    }
}
template <class T> void arbol<T>::CreaArbolBus(T x)
{
    ArbolBusq(x, raiz);
}
template <class T> void arbol<T>::ArbolBusq(T x, nodo<T>*& nuevo)
{
    if (nuevo == NULL) {
        nuevo = new nodo<T>;
        nuevo->info = x; nuevo->der = nuevo->izq = NULL;
    }
    if (x > nuevo->info) ArbolBusq(x, nuevo->der);
    if (x < nuevo->info) ArbolBusq(x, nuevo->izq);
}
template <class T> void arbol<T>::ird(nodo<T>* aux)
{
    if (aux != NULL) {
        ird(aux->izq);
        cout << "\n" << aux->info;
        ird(aux->der);
    }
}
template <class T> void arbol<T>::rid(nodo<T>* aux)
{
    if (aux != NULL) {
        cout << "\n" << aux->info;
        rid(aux->izq);
        rid(aux->der);
    }
}
template <class T> void arbol<T>::idr(nodo<T>* aux)
{
    if (aux != NULL) {
        idr(aux->izq);
        idr(aux->der);
        cout << "\n" << aux->info;
    }
}
template <class T> void arbol<T>::show(nodo<T>* aux, int n)
{
    int i;
    if (aux != NULL) {                      //OjO este es un recorrido dri
        show(aux->der, n + 1);
        for (i = 1; i <= n; i++) cout << "     ";
        cout << aux->info << "\n";
        show(aux->izq, n + 1);
    }
}


//-------------------------------------------------------
int main(int argc, char* argv[])
{
    int i,x;
    arbol<int> A;
    int vec[10] = { 50,12,18,240,222,45,410,325,38,95 };
    impre(vec,MAX);
    
    ordenaMS(vec,0,MAX-1);

    impre(vec,MAX);
    cout <<endl <<"fin vec" << endl;
    A.CargaArbolBal(vec,MAX-1);
    A.VerArbol();
    
    cout << "\n IRD--------------------------------";
    A.IRD();
    cout << "\n RID--------------------------------";
    A.RID();
    cout<<"\n IDR--------------------------------";
    A.IDR();
   
    cout << endl << endl;
    //system("PAUSE");
    return 0;
}

/*
Realizar los siguientes metodos de la clase arbol
void MostrarHojas() //muestra todas las hojas del arbol
bool Esta(x) //retorna true si x esta en el arbol
T Menor() // retorna el menor valor del arbol
T Mayor() // retorna el mayor valor del arbol
void Borrar(x) // elimina el nodo que contiene el dato x

*/


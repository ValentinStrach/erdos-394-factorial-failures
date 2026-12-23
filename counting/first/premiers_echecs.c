// Pour chaque n, premier echec (k, m) de la propriete t_k(n!) < t_(k-1)(n!) - 1, jusqu'a s = L.
// gcc -O3 -fopenmp premiers_echecs.c -o /tmp/pe && /tmp/pe 18 100 1000000
#include <stdio.h>
#include <stdlib.h>
static long leg(long n,int p){long v=0;while(n){n/=p;v+=n;}return v;}
int main(int c,char**a){int A=atoi(a[1]),B=atoi(a[2]);long L=atol(a[3]);static char out[4000][60];
 #pragma omp parallel for schedule(dynamic)
 for(int n=A;n<=B;n++){int P[600],np=0;long V[600];
  for(int p=2;p<=n;p++){int ok=1;for(int q=2;q*q<=p;q++)if(p%q==0)ok=0;if(ok){V[np]=leg(n,p);P[np++]=p;}}
  int cur=1;long fs=0;int fj=0; // S(1)=0 ; S(j) <= s ssi n! divise (j+s+1)...(n+s)
  for(long s=1;s<=L&&!fj&&cur<n-1;s++){int neufs=0;
   while(cur<n-1){int j=cur+1,ok=1;for(int i=np-1;i>=0&&ok;i--)if(leg(n+s,P[i])-leg(j+s,P[i])<V[i])ok=0;
    if(!ok)break;cur++;if(j>=2&&++neufs==2){fj=j-1;fs=s;break;}}}
  if(fj)sprintf(out[n],"echec k=%d : t_%d=%ld, t_%d=%ld",n-fj,n-fj,fj+1+fs,n-fj-1,fj+2+fs);
  else sprintf(out[n],cur==n-1?"propriete vraie":"aucun echec vu");}
 int vus=0;for(int n=A;n<=B;n++){if(B<=200)printf("%d %s\n",n,out[n]);vus+=out[n][0]=='e';}
 printf("echecs : %d / %d\n",vus,B-A+1);}

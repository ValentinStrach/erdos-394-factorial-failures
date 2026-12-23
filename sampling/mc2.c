// Monte Carlo for the Haar measure of {n in Zhat : two consecutive strict records of X_l = l - U_l at l, l+1 (l>=2)}
// U_l = min{h >= 0 : l! | (n+1)...(n+h)}. Exact Haar sampling of the p-adic data needed up to length L.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
static uint64_t s[4];
static inline uint64_t rotl(uint64_t x,int k){return (x<<k)|(x>>(64-k));}
static uint64_t nxt(void){uint64_t r=rotl(s[1]*5,7)*9,t=s[1]<<17;s[2]^=s[0];s[3]^=s[1];s[1]^=s[2];s[0]^=s[3];s[2]^=t;s[3]=rotl(s[3],45);return r;}
static uint64_t unif(uint64_t m){ // unbiased
  uint64_t lim = UINT64_MAX - UINT64_MAX % m, x; do x = nxt(); while (x >= lim); return x % m; }
int main(int argc,char**argv){
  int L=atoi(argv[1]); long N=atol(argv[2]); uint64_t seed=atoll(argv[3]);
  s[0]=seed^0x9E3779B97F4A7C15ULL; s[1]=seed*0xBF58476D1CE4E5B9ULL+1; s[2]=0x94D049BB133111EBULL; s[3]=seed+7;
  for(int i=0;i<20;i++) nxt();
  char *comp=calloc(L+2,1); int *ps=malloc(sizeof(int)*(L+1)), np=0;
  for(int i=2;i<=L;i++){ if(!comp[i]){ps[np++]=i; for(long j=(long)i*i;j<=L;j+=i) comp[j]=1;} }
  int *U=malloc(sizeof(int)*(L+2)); int *v=malloc(sizeof(int)*(L+2)); long *req=malloc(sizeof(long)*(L+2));
  long *hist=calloc(L+2,sizeof(long)); // hist[l] = number of samples whose first certificate has top length l+1
  for(long it=0; it<N; it++){
    for(int l=0;l<=L;l++) U[l]=0;
    for(int pi=0;pi<np;pi++){
      int p=ps[pi];
      // q = p^a smallest >= L
      uint64_t q=p; int a=1; while(q<(uint64_t)L){q*=p;a++;}
      uint64_t r=unif(q);
      // n = r mod q ; n+h divisible by q iff h == q - r (mod q), h in 1..L
      uint64_t j = q - r; // in 1..q
      int t=0; if(j<= (uint64_t)L){ // extra valuation beyond a: geometric
        while(unif(p)==0) t++; }
      // req[l] = v_p(l!)
      req[0]=0; for(int l=1;l<=L;l++){ long c=0; int x=l; while(x%p==0){c++;x/=p;} req[l]=req[l-1]+c; }
      // cumulative valuations of (n+1)...(n+h)
      long cum=0; int h=0;
      for(int l=p;l<=L;l++){
        while(cum<req[l]){ h++; uint64_t x=(r+h)%q; int c; if(x==0) c=a+t; else {c=0; while(x%p==0){c++;x/=p;}} cum+=c; }
        if(h>U[l]) U[l]=h;
      }
    }
    // records of X_l = l - U_l, l = 1..L, U_1 = 0 so X_1 = 1
    int best=1, last=0, fl=0;
    for(int l=2;l<=L;l++){ int X=l-U[l]; int rec = X>best; if(rec && last){ fl=l; break;} last=rec; if(X>best) best=X; }
    hist[fl]++;
  }
  for(int l=0;l<=L;l++) if(hist[l]) printf("%d %ld\n",l,hist[l]);
  return 0;
}

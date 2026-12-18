// Sanity check (enumeration only): over F_q (q = 3, 5), every 2x2x2 tensor has rank <= 3,
// and for tensors with Delta != 0 (Delta = discriminant of det(xA + yB)), rank <= 2 iff Delta is a square.
// Build: g++ -O2 -std=c++17 rank222.cpp -o rank222 ; run: ./rank222 5
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
using namespace std;
int q;
int enc(const int* t){int c=0;for(int i=7;i>=0;--i)c=c*q+t[i];return c;}
void dec(int c,int* t){for(int i=0;i<8;++i){t[i]=c%q;c/=q;}}
int main(int argc,char**argv){
  q = argc>1?atoi(argv[1]):5;
  int N=1;for(int i=0;i<8;++i)N*=q;
  // rank-one tensors (including zero), index t[i*4+j*2+k]
  vector<int> r1;
  for(int a=0;a<q*q;++a)for(int b=0;b<q*q;++b)for(int c=0;c<q*q;++c){
    int u[2]={a%q,a/q},v[2]={b%q,b/q},w[2]={c%q,c/q},t[8];
    for(int i=0;i<2;++i)for(int j=0;j<2;++j)for(int k=0;k<2;++k)t[i*4+j*2+k]=u[i]*v[j]%q*w[k]%q;
    r1.push_back(enc(t));
  }
  sort(r1.begin(),r1.end()); r1.erase(unique(r1.begin(),r1.end()),r1.end());
  auto add=[&](int x,int y){int a[8],b[8],c[8];dec(x,a);dec(y,b);for(int i=0;i<8;++i)c[i]=(a[i]+b[i])%q;return enc(c);};
  vector<char> rk(N,9);
  for(int x:r1) rk[x]=(x==0?0:1);
  for(int it=2;it<=4;++it){
    vector<int> cur; for(int x=0;x<N;++x) if(rk[x]==it-1) cur.push_back(x);
    for(int x:cur) for(int y:r1){int z=add(x,y); if(rk[z]>it) rk[z]=it;}
  }
  vector<char> sq(q,0); for(int x=1;x<q;++x) sq[x*x%q]=1;
  long bad=0,maxr=0,cnt[10]={0};
  for(int x=0;x<N;++x){
    int t[8];dec(x,t);
    // slices A = t[0..3] (first index 0), B = t[4..7]; det(xA+yB) = a x^2 + b xy + c y^2
    int A[4]={t[0],t[1],t[2],t[3]},B[4]={t[4],t[5],t[6],t[7]};
    int a=((A[0]*A[3]-A[1]*A[2])%q+q)%q, c=((B[0]*B[3]-B[1]*B[2])%q+q)%q;
    int b=((A[0]*B[3]+B[0]*A[3]-A[1]*B[2]-B[1]*A[2])%q+q*q)%q;
    int D=((b*b-4*a*c)%q+q*q)%q;
    cnt[(int)rk[x]]++; if(rk[x]>maxr)maxr=rk[x];
    if(D!=0){ bool r2 = rk[x]<=2; if(r2!=(bool)sq[D]) bad++; }
  }
  printf("q=%d tensors=%d max rank=%ld counts r0..r4: %ld %ld %ld %ld %ld; Delta-criterion violations=%ld\n",
         q,N,maxr,cnt[0],cnt[1],cnt[2],cnt[3],cnt[4],bad);
}

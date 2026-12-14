#ifdef NDEBUG
#error Run with assertions enabled.
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <cstdlib>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Z=int64_t;
using Row=array<Z,12>;
const int D=10;
using Series=array<Z,D+1>;
// v is a normalized binary word. sg stores sign bits and log the coefficients of T d(log U)/dT.
struct Chart{
 Row E,sg;
 array<Row,D+1> log{};
 Chart(int w){
   int a[6];
   for(int i=0;i<6;i++)a[i]=1-2*((w>>i)&1);
   Series y[6]={};
   for(int k=1;k<=D;k++)for(int i=0;i<6;i++){
      int j=(i+1)%6;
      y[i][k]=(k==1?(a[j]-a[1])/2:a[j]*y[j][k-1]-a[1]*y[1][k-1]);
      for(int u=1;u<k;u++)y[i][k]-=y[i][u]*y[i][k-u];
   }
   auto A=[&](int i,int d){
      Series u{},z{};
      for(int k=1;k<=D;k++){
         u[k]=y[i%6][k]+y[(i+d)%6][k];
         z[k]=k*u[k];
         for(int j=1;j<k;j++)z[k]-=u[j]*z[k-j];
      }
      return z;
   };
   int r=0;
   for(int d=1;d<=3;d++)for(int i=0;i<(d==3?2:5);i++){
       auto same=[&](int j){return a[j%6]==a[(j+d)%6];};
       int j=i,sign=a[i];
       auto z=A(i,d);
       if(same(i))E[r]=-1;
       else{
         j++;
         while(same(j)){
            sign*=a[j%6]; auto v=A(j++,d);
            for(int k=1;k<=D;k++)z[k]+=v[k];
         }
         sign*=a[j%6];auto v=A(j,d);
         for(int k=1;k<=D;k++)z[k]=v[k]-z[k];
         E[r]=j-i-1;
       }
       sg[r]=sign<0;
       for(int k=1;k<=D;k++)log[k][r]=z[k];
       r++;
   }
 }
};
vector<int> words;
vector<Chart> charts;
Z dot(const Row&a,const Row&b){
 Z x=0;for(int i=0;i<12;i++)x+=a[i]*b[i];return x;
}
Z den;
// Bareiss elimination. The primitive normal is h. The unscaled cofactor vector is den*h up to sign.
bool normal(unsigned mask,Row& h){
 Row a[11];int m=0;
 for(unsigned x=mask;x;x&=x-1)a[m++]=charts[__builtin_ctz(x)].E;
 int piv[12];bool used[12]={};Z last=1;
 int r=0;
 for(int i=0;i<12&&r<11;i++){
   int t=r;
   while(t<11&&!a[t][i])t++;
   if(t==11)continue;
   if(t!=r)swap(a[t],a[r]);
   piv[r]=i;used[i]=true;
   for(int k=r+1;k<11;k++){
     for(int j=i+1;j<12;j++)a[k][j]=(a[k][j]*a[r][i]-a[k][i]*a[r][j])/last;
     a[k][i]=0;
   }
   last=a[r][i]; r++;
 }
 if(r<11)return false;
 int f=0;while(used[f])f++;
 h.fill(0);h[f]=last;
 for(int k=10;k>=0;k--){
   Z d=-dot(a[k],h);
   assert(d%a[k][piv[k]]==0);h[piv[k]]=d/a[k][piv[k]];
 }
 Z g=0;for(Z x:h)g=gcd(g,x);
 den=g;for(Z &x:h)x/=g;
 return true;
}
struct Prime {
 int two;int q;vector<Row>targets;
 Prime(int p):q(p){
   // Table of discrete logs for all units.
   vector<int>log(p,-1);
   for(int g=2;g<p;g++){
      int a=1,k=0;
      do{log[a]=k++;a=a*g%p;}while(a!=1);
      if(k==p-1)break;
   }
   two=log[2];
   assert(log[1]==0 && log[p-1]==(p-1)/2);
   for(int c=0;c<p;c++)for(int x=0;x<p;x++){
      int a[7]={x};int mu=1,m=0;
      while(m<6){
        mu=2*mu*a[m]%p;
        a[m+1]=(a[m]*a[m]+c)%p; m++;
        if(a[m]==x)break;
      }
      if(a[m]!=x||6%m)continue;
      if(m!=6){
        if(!mu)continue;
        int r=1,b=mu;while(b!=1){b=b*mu%p;r++;}
        if(m*r!=6)continue;
      }
      for(int j=m;j<6;j++)a[j]=a[j-m];
      Row z{};int r=0;
      for(int d=1;d<=3;d++)for(int i=0;i<(d==3?2:5);i++){
        int x=log[(a[i]+a[(i+d)%6])%p];assert(x>=0);z[r++]=x;
      }
      targets.push_back(z);
   }
 }
 bool hit(const Row& h,int neg)const{
    for(auto &z:targets)if((dot(h,z)+neg*(q-1)/2)%(q-1)==0)return true;
    return false;
 }
};
vector<Prime> primes;
map<int,int> death;
int counts[4]={};

// A signed monomial identity for all primes. Only odd primes enter this test.
void constant_case(const Row&h){
  vector<Z> A[2];int size=0;
  for(auto &c:charts)if(dot(h,c.E)==0){
     size++;
     Z x=0;
     for(int k=1;k<=D;k++){
       x=dot(h,c.log[k]);
       if(x){assert(x%k==0);x/=k;break;}
     }
     A[abs(dot(h,c.sg))%2].push_back(abs(x));
  }
  assert(size>=11);
  for(int j=0;j<2;j++){
    auto bad=[&](int p){
      for(auto x:A[j])if(x%p==0)return true;
      return false;
    };
    if(!bad(3)||!bad(5))continue;
    counts[1]++;
    bool ok=true;
    for(auto &p:primes)if(!bad(p.q)&&!p.hit(h,j)){ok=false;break;}
    if(!ok)continue;
    assert(false);
  }
}
struct Cand{Z k;int neg;};
int phase[5000]={};
// Isolating the prime 2. For each possible word try every allowed exponent and both signs.
void dyadic_case(const Row&h){
  Cand a[2000];
  int num=0;
  for(auto &w:charts){
     Z e=dot(h,w.E);
     if(!e)continue;
     int lim=7+__builtin_ctzll(abs(den*e));
     assert(abs(den*e)<=3010936384LL);
     for(int b=1;b<=lim;b++){
         Z k=b*e;
         a[num++]={k,0};
         a[num++]={k,1};
     }
  }
  counts[0]++;counts[2]+=num;
  for(auto &p:primes){
     int m=p.q-1;
     for(int i=0;i<m;i++)phase[i]=0;
     phase[0]=phase[m/2]=1;
     for(auto &z:p.targets){
        Z d=dot(h,z)%m;
        phase[d<0?d+m:d]=2;
     }
     int nkeep=0;
     for(int i=0;i<num;i++){
        int residue=(Z(a[i].k)*p.two+a[i].neg*(m/2))%m;
        int t=phase[residue<0?residue+m:residue];
        if(!t)continue;

        a[nkeep++]=a[i];
     }
     num=nkeep;
     if(!num){death[p.q]++;return;}
  }
  assert(false);
}
int main(){
 for(int v=0;v<64;v+=2){
    bool ok=true;
    for(int i=1;i<6;i++)if((((v>>i)|(v<<(6-i)))&63)==v)ok=false;
    if(!ok)continue;
    words.push_back(v);charts.emplace_back(v);
 }
 assert(words.size()==27);
 for(auto &w:charts){
    assert(dot(w.E,w.E)<=38);
    for(int k=1;k<=D;k++)for(auto z:w.log[k])assert(abs(z)<10000000);
 }
 for(int p=7;p<=239;p+=2){
    bool ok=true;for(int i=2;i*i<=p;i++)if(p%i==0)ok=false;
    if(ok)primes.emplace_back(p);
 }
 int perm[27];
 for(int i=0;i<27;i++){
   int v=words[i]>>1;if(v&1)v^=63;
   perm[i]=find(words.begin(),words.end(),v)-words.begin();assert(perm[i]<27);
 }
 int n=0;
 for(unsigned mask=(1u<<11)-1;mask<(1u<<27);){
   unsigned old=mask,low=mask&-mask,tmp=mask+low;
   mask=tmp+(((tmp^mask)/low)>>2);
   unsigned r=old;bool canon=true;
   for(int j=0;j<5;j++){
       unsigned nxt=0;
       for(unsigned t=r;t;t&=t-1)nxt|=1u<<perm[__builtin_ctz(t)];
       if(nxt<old){canon=false;break;}
       r=nxt;
   }
   if(!canon)continue;
   n++;
   Row h;
   if(normal(old,h)){
      for(unsigned t=old;t;t&=t-1)assert(dot(h,charts[__builtin_ctz(t)].E)==0);
      constant_case(h);
      dyadic_case(h);
   }
 }
 cout<<"Representatives "<<n<<", independent "<<counts[0]<<endl;
 cout<<"Constant candidates after 3 and 5: "<<counts[1]<<endl;
 cout<<"Dyadic candidates: "<<counts[2]<<endl;
 cout<<"Last dyadic obstruction prime: "<<death.rbegin()->first<<endl;
 assert(n==2173461 && counts[0]==2036343 && counts[1]==2461537 && counts[2]==562353204);
 cout<<"All exclusions passed."<<endl;
}

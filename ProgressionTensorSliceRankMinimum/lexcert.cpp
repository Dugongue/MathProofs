// Exact check of the lexicographic order certificate for the relabelled three-term support on a 2-group
// Q = Z/2^{k_1} x ... x Z/2^{k_r}: positions R x 2Q x R, support x+y+z=0, matching (a,-2a,a), a in R.
// Orders: positions 0,2 lex by natural order of the representative in [0,2^{k-1}); position 1 lex by DEcreasing s(z),
// where s(z) in {0,2,...,2^k-2} with z = -s mod 2^k. Lex compares the first factor first.
#include <bits/stdc++.h>
using namespace std;
vector<int> K; int r;
int main(int argc,char**argv){
  for(int i=1;i<argc;i++) K.push_back(atoi(argv[i])); r=K.size();
  // enumerate R and 2Q as vectors
  vector<vector<int>> R(1), T(1);
  for(int j=0;j<r;j++){ int N=1<<K[j]; vector<vector<int>> R2,T2;
    for(auto&v:R) for(int a=0;a<N/2 || (N==2&&a<1);a++){ auto w=v; w.push_back(a); R2.push_back(w);} 
    for(auto&v:T) for(int z=0;z<N;z+=2){ auto w=v; w.push_back(z); T2.push_back(w);} 
    R=R2; T=T2; }
  auto key0=[&](const vector<int>&x){ return x; };                 // lex natural
  auto key1=[&](const vector<int>&z){ vector<int> k; for(int j=0;j<r;j++){int N=1<<K[j]; int s=(N-z[j])%N; k.push_back(-s);} return k; }; // larger = higher; decreasing s
  long long bad=0, checked=0;
  for(auto&a:R){ vector<int> za(r); for(int j=0;j<r;j++){int N=1<<K[j]; za[j]=((-2*a[j])%N+N)%N;}
    for(auto&x:R) if(key0(x)>=key0(a)) for(auto&y:R) if(key0(y)>=key0(a)){
      vector<int> z(r); bool inT=true; for(int j=0;j<r;j++){int N=1<<K[j]; z[j]=((-(x[j]+y[j]))%N+N)%N; if(z[j]%2) inT=false;}
      if(!inT) continue; checked++;
      if(key1(z)>=key1(za)){ if(!(x==a&&y==a)) bad++; }
    }
  }
  printf("Q=");for(int k:K)printf("Z/%d ",1<<k); printf(" |R|=%zu |2Q|=%zu dominating-nonmatching=%lld (checked %lld)\n",R.size(),T.size(),bad,checked);
}

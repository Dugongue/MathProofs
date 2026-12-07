// Exact check of the OEIS statements proved in Proofs.md, written from the OEIS definitions.
// Build: g++ -O3 -std=c++17 -o verify verify.cpp && ./verify
// All arithmetic is on integers; nothing here is part of the proofs, it is a sanity check.
#include <cstdio>
#include <cstdint>
#include <vector>
#include <string>
using namespace std;
typedef long long ll;

static string replaceLR(const string& w, const string& pat, const string& r){ // left-to-right, non-overlapping
  string o; o.reserve(w.size()); size_t i=0;
  while(i<w.size()){ if(i+pat.size()<=w.size() && w.compare(i,pat.size(),pat)==0){ o+=r; i+=pat.size(); } else o.push_back(w[i++]); }
  return o;
}
int main(){
  const int K=22; const size_t N=(size_t)1<<K;
  string tm(N,'0'); for(size_t i=0;i<N;i++) tm[i]= (__builtin_popcountll(i)&1)?'1':'0';   // A010060, offset 0
  // the last few letters of a finite prefix may be wrongly transformed; drop a margin
  const size_t MARGIN=16;
  string s285972=replaceLR(tm,"10","1"), s285960=replaceLR(tm,"01","1"), s286044=replaceLR(tm,"011","0");
  // (1) Mathar: A285972(n) = A285960(n-1), offsets 1
  size_t L1=min(s285972.size(),s285960.size()+1)-MARGIN, bad1=0;
  for(size_t n=2;n<=L1;n++) if(s285972[n-1]!=s285960[n-2]) bad1++;
  printf("(1) A285972(n)=A285960(n-1), 2<=n<=%zu: failures %zu\n",L1,bad1);
  // A003160 by its defining recurrence
  size_t L=s286044.size()-MARGIN;
  vector<ll> a3160(L+8); a3160[1]=a3160[2]=1; for(size_t n=3;n<a3160.size();n++) a3160[n]=(ll)n-a3160[a3160[n-1]]-a3160[a3160[n-2]];
  // (2) Yanev: A286044(n) = b(b(n-2)) - b(b(n-3)), n>3
  size_t bad2=0; for(size_t n=4;n<=L;n++){ ll v=a3160[a3160[n-2]]-a3160[a3160[n-3]]; if(v!=(ll)(s286044[n-1]-'0')) bad2++; }
  printf("(2) A286044(n)=b(b(n-2))-b(b(n-3)), 4<=n<=%zu: failures %zu\n",L,bad2);
  // A003159: numbers whose binary expansion ends in an even number of zeros, offset 1
  vector<ll> a3159(1,0); for(ll m=1;a3159.size()<L+8;m++){ int z=0; ll t=m; while(!(t&1)){t>>=1;z++;} if(z%2==0) a3159.push_back(m); }
  // (3) A003160(n) = A003159(n+1)-(n+1)
  size_t bad3=0; for(size_t n=1;n+1<a3159.size() && n<a3160.size();n++) if(a3160[n]!=a3159[n+1]-(ll)(n+1)) bad3++;
  printf("(3) A003160(n)=A003159(n+1)-(n+1), n<=%zu: failures %zu\n",min(a3159.size()-2,a3160.size()-1),bad3);
  // Carlitz-Scoville-Hoggatt triple via mex (Sloane's definition in A003156)
  size_t T=L+8; vector<char> used(4*T+64,0); vector<ll> A(1,0),B(1,0),C(1,0);
  A.push_back(1);B.push_back(3);C.push_back(2); used[1]=used[2]=used[3]=1; ll mex=1;
  for(size_t n=2;n<T/2;n++){ while(used[mex]) mex++; ll a=mex,b=a+2*(ll)n,c=b-1; if((size_t)b>=used.size()) break; A.push_back(a);B.push_back(b);C.push_back(c); used[a]=used[b]=used[c]=1; }
  // (4) positions of 1 in A286044 are A003157 (B); positions of 0 are A286045 (complement)
  size_t k=1,bad4=0,ones=0; ll lastpos=0;
  for(size_t n=1;n<=L && k<B.size();n++) if(s286044[n-1]=='1'){ if((ll)n!=B[k]) bad4++; k++; ones++; lastpos=n; }
  printf("(4) positions of 1 in A286044 = A003157, first %zu ones: failures %zu; A003157(n)/n at n=%zu: %lld/%zu\n",ones,bad4,ones,lastpos,ones);
  // (5) Arndt: indices n>=2 with A003160(n-1)<A003160(n) are A003156(2), A003156(3), ...
  size_t j=2,bad5=0,cnt5=0; for(size_t n=2;n<a3160.size() && j<A.size();n++) if(a3160[n-1]<a3160[n]){ if((ll)n!=A[j]) bad5++; j++; cnt5++; }
  printf("(5) ascent indices of A003160 = A003156 (from 2nd term), first %zu: failures %zu\n",cnt5,bad5);
  // (6) Deleham's closed forms A003156(n)=2*A003159(n)-n, A003157(n)=2*A003159(n)+n
  size_t bad6=0,cnt6=0; for(size_t n=1;n<A.size() && n<a3159.size();n++){ cnt6++; if(A[n]!=2*a3159[n]-(ll)n || B[n]!=2*a3159[n]+(ll)n || C[n]!=B[n]-1) bad6++; }
  printf("(6) A003156=2*A003159-n, A003157=2*A003159+n, n<=%zu: failures %zu\n",cnt6,bad6);
  return 0;
}

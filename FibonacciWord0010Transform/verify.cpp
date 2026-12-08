// Exact check for the {0010->2}-transform of the Fibonacci word (OEIS A285677).
// Build: g++ -O3 -std=c++17 -o verify2 verify2.cpp && ./verify2
// Checks, from the OEIS definitions:
//  (a) positions of 1 in A285677 equal A182761(n) = floor(n*(7-sqrt(5))/2)   [integer-exact floor]
//  (b) consecutive positions of 0 in A285677 (A285678) differ by 2, 3, 4 or 5 (in fact only 2, 3, 5 occur)
//  (c) the block decomposition used in the proof: A285677 = 01212 . lambda(x_F), lambda(0)=01012, lambda(1)=12
#include <cstdio>
#include <cmath>
#include <string>
#include <set>
using namespace std;
typedef long long ll;
static bool le_floor(ll n, ll m){ // is m <= n*(7-sqrt5)/2 ?  <=> 7n-2m >= n*sqrt5
  ll d=7*n-2*m; if(d<0) return false; return (__int128)d*d >= (__int128)5*n*n; }
static ll beatty(ll n){ ll m=(ll)floor(n*(7.0-sqrt(5.0))/2.0); while(!le_floor(n,m)) m--; while(le_floor(n,m+1)) m++; return m; }
int main(){
  string f="0"; while(f.size()<20000000){ string g; g.reserve(f.size()*2); for(char c:f){ if(c=='0') g+="01"; else g+="0"; } f.swap(g); } // A003849
  string w; w.reserve(f.size()); size_t i=0;
  while(i<f.size()){ if(i+4<=f.size() && f.compare(i,4,"0010")==0){ w+='2'; i+=4; } else w+=f[i++]; }   // StringReplace, left to right
  size_t L=w.size()-64;
  ll n=0,bad=0; for(size_t p=0;p<L;p++) if(w[p]=='1'){ n++; if((ll)p+1!=beatty(n)) bad++; }
  printf("(a) positions of 1 vs floor(n(7-sqrt5)/2): %lld ones checked, failures %lld\n",n,bad);
  ll prev=-1; set<ll> gaps; ll zc=0; for(size_t p=0;p<L;p++) if(w[p]=='0'){ zc++; if(prev>=0) gaps.insert((ll)p-prev); prev=p; }
  printf("(b) %lld zeros; gap set:",zc); for(ll g:gaps) printf(" %lld",g); printf("\n");
  string v="01212"; for(size_t k=0;v.size()<L+16;k++) v+= (f[k]=='0')?"01012":"12";
  ll badc=0; for(size_t p=0;p<L;p++) if(v[p]!=w[p]) badc++;
  printf("(c) A285677 = 01212.lambda(x_F) on %zu letters: mismatches %lld\n",L,badc);
}

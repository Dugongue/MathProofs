// Exact checks for three OEIS statements (see Proofs.md).
// Build: g++ -O3 -std=c++17 -o verify verify.cpp && ./verify
//  (A) A048715 (G. Detlefs, 2024): for x >= 1, the binary expansion of x matches (100(0)*)*(0|1|10)?
//      iff (x AND 5x) = x and (x OR 3x)/x = 3.  Membership is tested by matching the regular expression itself.
//  (B) A048716 (B. Cloitre, 2003): (k AND 4k) = 0 iff C(5k,k) is odd.  Parity of C(5k,k) computed from Pascal's
//      triangle mod 2 for k <= 2000, and by Lucas' theorem (C(n,m) odd iff m AND n = m) for k < 2^26.
//  (C) A001519 (B. Cloitre, 2004): the x > 0 with floor(x*phi*floor(x/phi)) = floor((x/phi)*floor(x*phi)) are
//      exactly the terms of A001519 (1 and the odd-indexed Fibonacci numbers).  floor(N*phi) is computed exactly as
//      floor((N + isqrt(5N^2))/2) for integers N >= 1.
#include <cstdio>
#include <cstdint>
#include <cmath>
#include <string>
#include <vector>
#include <bitset>
#include <set>
using namespace std;
typedef __int128 L;

static bool matchA048715(uint64_t x){            // x >= 1; regex (100(0)*)*(0|1|10)? on the binary expansion
  string s; for(int b=63;b>=0;b--) if(s.size() || ((x>>b)&1)) s.push_back(((x>>b)&1)?'1':'0');
  size_t i=0;
  while(true){
    string r=s.substr(i);
    if(r=="" || r=="0" || r=="1" || r=="10") return true;
    if(s.compare(i,3,"100")==0){ i+=3; while(i<s.size() && s[i]=='0') i++; continue; }
    return false;
  }
}
static L isq(L v){ if(v<=0) return 0; L r=(L)sqrtl((long double)v); while(r*r>v) r--; while((r+1)*(r+1)<=v) r++; return r; }
static L fphi(L N){ return N<=0?0:(N+isq(5*N*N))/2; }

int main(){
  // (A)
  uint64_t badA=0, memA=0; const uint64_t XA=1ull<<26;
  for(uint64_t x=1;x<XA;x++){ bool in=matchA048715(x); bool det=((x&(5*x))==x) && ((x|(3*x))==3*x); memA+=in; if(in!=det) badA++; }
  printf("(A) A048715 vs Detlefs criterion, 1 <= x < 2^26: %llu members, mismatches %llu\n",(unsigned long long)memA,(unsigned long long)badA);
  // (B) Pascal mod 2 up to row 10000
  const int KP=2000; uint64_t badB1=0;
  { static bitset<10001> row; row.reset(); row[0]=1; int n=0;
    vector<int> want(5*KP+1,-1); // row index 5k -> k
    for(int k=0;k<=KP;k++) want[5*k]=k;
    while(true){ if(want[n]>=0){ int k=want[n]; bool odd=row[k]; bool andz=((k&(4*k))==0); if(odd!=andz) badB1++; }
      if(n==5*KP) break; row ^= (row<<1); n++; } }
  uint64_t badB2=0; const uint64_t KB=1ull<<26;
  for(uint64_t k=0;k<KB;k++){ uint64_t n=5*k; bool odd=((k&n)==k); bool andz=((k&(4*k))==0); if(odd!=andz) badB2++; }
  printf("(B) C(5k,k) odd iff k AND 4k = 0: Pascal mod 2 for k <= %d mismatches %llu; Lucas for k < 2^26 mismatches %llu\n",KP,(unsigned long long)badB1,(unsigned long long)badB2);
  // (C)
  set<long long> A001519; { long long a=1,b=2; A001519.insert(1); while(b<=3000000){ A001519.insert(b); long long c=3*b-a; a=b; b=c; } }
  long long badC=0, solC=0;
  for(long long x=1;x<=3000000;x++){ L y=fphi(x), m=y-x;              // y = floor(x phi), m = floor(x/phi)
    L lhs=fphi((L)x*m);                                              // floor(x*phi*m)
    L B=(L)x*y; L rhs=fphi(B)-B;                                     // floor((x/phi)*y) = floor(B*phi) - B
    bool sol=(lhs==rhs); solC+=sol; if(sol != (A001519.count(x)>0)) badC++; }
  printf("(C) solutions of Cloitre's equation, 1 <= x <= 3000000: %lld solutions, mismatches with A001519: %lld\n",solC,badC);
}

// Sanity check of Theorem 3 (k = 3): psi_W(v) = Tr(v / sigma(W)) on GF(8) = GF(2)[x]/(x^3+x+1),
// psi_empty = 0. Checks that for every independent B, W subset B -> psi_W|_B is a bijection.
// Also checks the k = 2 table of Theorem 3 and fact (K): Tr(t) + Tr(1/t) = 1 for t not in GF(2).
#include <bits/stdc++.h>
using namespace std;
int mul8(int a,int b){int r=0; for(int i=0;i<3;i++) if(b>>i&1) r^=a<<i; for(int i=4;i>=3;i--) if(r>>i&1) r^=0xB<<(i-3); return r;}
int inv8(int a){for(int b=1;b<8;b++) if(mul8(a,b)==1) return b; return -1;}
int tr8(int a){int a2=mul8(a,a), a4=mul8(a2,a2); int t=a^a2^a4; return t; } // in {0,1}
bool indep(const vector<int>& s){vector<int> b; for(int v: s){int x=v; for(int y: b) x=min(x,x^y); if(!x) return false; b.push_back(x);} return true;}
int main(){
  bool K=true; for(int t=2;t<8;t++) if((tr8(t)^tr8(inv8(t)))!=1) K=false;
  printf("fact (K) in GF(8): %s\n",K?"holds":"FAILS");
  int bad=0, checked=0;
  for(int m=1;m<=3;m++){ vector<int> idx(m);
    function<void(int,int)> rec=[&](int i,int st){ if(i==m){ vector<int> B(idx); if(!indep(B)) return; checked++;
        set<int> pats; for(int mask=0;mask<(1<<m);mask++){ int s=0; for(int j=0;j<m;j++) if(mask>>j&1) s^=B[j];
          int pat=0; for(int j=0;j<m;j++){ int val = mask? tr8(mul8(B[j],inv8(s))) : 0; pat|=val<<j; } pats.insert(pat);} if((int)pats.size()!=(1<<m)) bad++; return; }
      for(int p=st;p<8;p++){ idx[i]=p; rec(i+1,p+1);} }; rec(0,1); }
  printf("k=3 trace map: %d independent sets checked, %d failures\n",checked,bad);
  // k = 2: points 1=e1, 2=e2, 3=e1+e2; functional f as bitmask, f(v)=parity(f&v)
  map<vector<int>,int> psi = {{{},0},{{1},3},{{2},2},{{3},1},{{1,2},1},{{1,3},2},{{2,3},3}};
  int bad2=0; vector<vector<int>> Bs={{1},{2},{3},{1,2},{1,3},{2,3}};
  for(auto& B: Bs){ set<int> pats; int m=B.size(); for(int mask=0;mask<(1<<m);mask++){ vector<int> W; for(int j=0;j<m;j++) if(mask>>j&1) W.push_back(B[j]);
      int f=psi[W], pat=0; for(int j=0;j<m;j++) pat|=__builtin_parity(f&B[j])<<j; pats.insert(pat);} if((int)pats.size()!=(1<<m)) bad2++; }
  printf("k=2 table: %d failures\n",bad2);
}

// Sanity check over F_2: is the bilinear rank (x/y split) of the edge-pairing
// space A_G = span{ x_a y_b + x_b y_a : ab in E } at most dim A + k ?
// Bilinear forms on F_2^n x F_2^n are n*n bit masks (bit a*n+b <-> x_a y_b).
// Usage: bilin2 n k a1 b1 a2 b2 ...
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <unordered_map>
#include <algorithm>
using namespace std;
typedef unsigned long long u64;
int n, K;
vector<u64> Abasis; // echelon (pivot = highest bit), fully reduced
u64 reduceA(u64 v){ for(u64 b: Abasis){ int p=63-__builtin_clzll(b); if(v>>p&1) v^=b; } return v; }
int rankOf(vector<u64> vs){ int r=0; vector<u64> basis; for(u64 v: vs){ for(u64 b: basis){ int p=63-__builtin_clzll(b); if(v>>p&1) v^=b; } if(v){ basis.push_back(v); sort(basis.rbegin(),basis.rend()); r++; } } return r; }
int main(int argc,char**argv){
  n=atoi(argv[1]); K=atoi(argv[2]);
  vector<u64> gens;
  for(int i=3;i+1<argc;i+=2){ int a=atoi(argv[i]),b=atoi(argv[i+1]); gens.push_back((1ULL<<(a*n+b))|(1ULL<<(b*n+a))); }
  // echelon form of A
  for(u64 g: gens){ u64 v=g; for(u64 b: Abasis){int p=63-__builtin_clzll(b); if(v>>p&1) v^=b;} if(v){ int p=63-__builtin_clzll(v); for(auto&b:Abasis) if(b>>p&1) b^=v; Abasis.push_back(v); sort(Abasis.rbegin(),Abasis.rend()); } }
  int dA=Abasis.size();
  // rank-one forms c d^T, c,d nonzero
  unordered_map<u64, vector<u64>> bucket; vector<u64> imgs;
  for(u64 c=1;c<(1ULL<<n);c++) for(u64 d=1;d<(1ULL<<n);d++){
    u64 m=0; for(int a=0;a<n;a++) if(c>>a&1) for(int b=0;b<n;b++) if(d>>b&1) m|=1ULL<<(a*n+b);
    u64 im=reduceA(m); if(im==0){ printf("rank-one inside A\n"); }
    auto &L=bucket[im]; if(L.empty()) imgs.push_back(im); L.push_back(m);
  }
  printf("dimA=%d rank-ones=%d distinct images=%zu, testing R<=%d\n",dA,(int)((1<<n)-1)*((1<<n)-1),imgs.size(),dA+K);
  size_t I=imgs.size(); long long tested=0;
  auto test=[&](vector<u64> Q)->bool{ // Q = all nonzero elements of subspace
    size_t cnt=0; vector<const vector<u64>*> hits;
    for(u64 q: Q){ auto it=bucket.find(q); if(it!=bucket.end()){ cnt+=it->second.size(); hits.push_back(&it->second);} }
    if((int)cnt < dA+(int)Q.size()/2+1 && (int)cnt < dA+1) return false;
    if((int)cnt < dA + (Q.size()==1?1:(Q.size()==3?2:3))) return false;
    vector<u64> vs; // rank-one forms lying in A + preimage(Q)
    for(auto h: hits) for(u64 m: *h) vs.push_back(m);
    return rankOf(vs)==dA+(int)rankOf(Q);
  };
  if(K==0){ printf("K=0: impossible unless A spanned by rank-ones inside A\n"); return 0; }
  for(size_t i=0;i<I;i++){
    if(K==1){ tested++; if(test({imgs[i]})){ printf("FOUND k=1\n"); return 0;} continue; }
    for(size_t j=i+1;j<I;j++){
      u64 a=imgs[i],b=imgs[j];
      if(K==2){ tested++; if(test({a,b,a^b})){ printf("FOUND k=2 with %llx %llx\n",a,b); return 0;} continue; }
      for(size_t l=j+1;l<I;l++){ u64 c=imgs[l]; if(c==(a^b)) continue; tested++;
        if(test({a,b,c,a^b,a^c,b^c,a^b^c})){ printf("FOUND k=3 with %llx %llx %llx\n",a,b,c); return 0;} }
    }
  }
  printf("NONE: bilinear rank over F2 > %d (tested %lld)\n",dA+K,tested);
}

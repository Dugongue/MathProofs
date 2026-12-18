// Singer-cycle-equivariant search for a proper non-clashing map psi on the
// independent subsets of F_2^k \ {0} (see REPORT.md, Section 3).
// Points are nonzero elements of GF(2^k) (bitmask in the polynomial basis);
// alpha = x. Equivariance: psi(alpha*W)(v) = psi(W)(alpha^{-1} v).
// Requirement: for every independent B, the map W subset B -> psi(W)|_B is injective.
// Usage: singer_search k seed maxnodes
#include <bits/stdc++.h>
using namespace std;
int k, N, POLY;
vector<vector<int>> sets; unordered_map<long long,int> idOf;
vector<vector<int>> supers, subsOf;
vector<int> orbitRep, shiftOf;   // set id -> rep id and exponent e with set = alpha^e * rep
vector<int> val;                 // functional on rep ids (as bitmask of values on basis vectors), -1 unknown
static inline int par(int x){return __builtin_parity(x);}
int mulx(int v){ v <<= 1; if (v >> k & 1) v ^= POLY; return v; }
int mulpow(int v, int e){ for(int i=0;i<e;i++) v = mulx(v); return v; }
long long enc(const vector<int>& s){ long long e=0; for(int x: s) e = e*64 + x; return e*8 + s.size(); }
bool indep(const vector<int>& s){ vector<int> b; for(int v: s){int x=v; for(int y: b) x=min(x,x^y); if(!x) return false; b.push_back(x);} return true; }
void gen(vector<int>& cur,int st){ idOf[enc(cur)]=sets.size(); sets.push_back(cur); if((int)cur.size()==k) return;
  for(int p=st;p<=N;p++){cur.push_back(p); if(indep(cur)) gen(cur,p+1); cur.pop_back();}}
// functional f given as values on basis vectors e_j = 1<<j : f(v) = parity(f & v)
// value of psi(set id) at point v: set = alpha^e rep  => psi(set)(v) = psi(rep)(alpha^{-e} v) = psi(rep)(alpha^{N-e} v)
int valueAt(int id, int v){ int r = orbitRep[id]; int e = shiftOf[id]; if (val[r] < 0) return -1; return par(val[r] & mulpow(v, (N - e) % N)); }
int pattern(int id, const vector<int>& B){ int m=0; for(size_t i=0;i<B.size();i++){ int x = valueAt(id,B[i]); if(x<0) return -1; if(x) m|=1<<i; } return m; }
bool consistentRep(int w){
  for(int b: supers[w]){ const auto& B = sets[b]; int mine = pattern(w,B);
    for(int s: subsOf[b]) if(s!=w){ int o = pattern(s,B); if(o>=0 && o==mine) return false; } }
  return true; }
vector<int> reps; long long nodes=0, maxNodes; mt19937 rng;
bool dfs(size_t i){ if(++nodes>maxNodes) return false; if(i==reps.size()) return true; int w=reps[i];
  vector<int> vals; for(int f=0;f<(1<<k);f++) vals.push_back(f); shuffle(vals.begin(),vals.end(),rng);
  for(int f: vals){ val[w]=f; if(consistentRep(w) && dfs(i+1)) return true; } val[w]=-1; return false; }
int main(int argc,char**argv){ k=atoi(argv[1]); rng.seed(atoi(argv[2])); maxNodes=atoll(argv[3]);
  POLY = (k==2)?0x7:(k==3)?0xB:(k==4)?0x13:(k==5)?0x25:0x43; N=(1<<k)-1;
  vector<int> cur; gen(cur,1); int M=sets.size(); supers.assign(M,{}); subsOf.assign(M,{});
  for(int b=0;b<M;b++){ const auto& B=sets[b]; int m=B.size(); for(int mask=0;mask<(1<<m);mask++){ vector<int> s; for(int i=0;i<m;i++) if(mask>>i&1) s.push_back(B[i]); int id=idOf[enc(s)]; subsOf[b].push_back(id); supers[id].push_back(b);} }
  orbitRep.assign(M,-1); shiftOf.assign(M,0);
  for(int s=0;s<M;s++) if(orbitRep[s]<0){ for(int e=0;e<N;e++){ vector<int> t; for(int x: sets[s]) t.push_back(mulpow(x,e)); sort(t.begin(),t.end()); int id=idOf[enc(t)]; if(orbitRep[id]<0){orbitRep[id]=s; shiftOf[id]=e;} } }
  val.assign(M,-1); val[0]=0;
  for(int s=1;s<M;s++) if(orbitRep[s]==s && (int)sets[s].size()<k) reps.push_back(s);
  sort(reps.begin(),reps.end(),[&](int a,int b){return sets[a].size()<sets[b].size();});
  bool r=dfs(0);
  if(!r){ printf("k=%d seed=%s no solution within %lld nodes (reps=%zu)\n",k,argv[2],nodes,reps.size()); return 0; }
  // top level: leftover value per orbit rep; then full verification
  for(int s=1;s<M;s++) if(orbitRep[s]==s && (int)sets[s].size()==k){ set<int> used; for(int t: subsOf[s]) if(t!=s) used.insert(pattern(t,sets[s]));
      int miss=-1; for(int p=0;p<(1<<k);p++) if(!used.count(p)){miss=p;break;}
      // find functional with pattern miss on basis sets[s]
      for(int f=0;f<(1<<k);f++){ val[s]=f; if(pattern(s,sets[s])==miss) break; } }
  bool good=true; for(int b=0;b<M;b++){ set<int> seen; for(int t: subsOf[b]) seen.insert(pattern(t,sets[b])); if((int)seen.size()!=(1<<sets[b].size())) good=false; }
  printf("k=%d seed=%s FOUND, full verification over all %d independent sets: %s, nodes=%lld\n",k,argv[2],M,good?"PASS":"FAIL",nodes);
  FILE* out=fopen(("psi_k"+to_string(k)+".txt").c_str(),"w");
  for(int s=0;s<M;s++) if(orbitRep[s]==s){ fprintf(out,"{"); for(int x: sets[s]) fprintf(out," %d",x); fprintf(out," } -> %d\n",val[s]); }
  fclose(out);
}

// Sanity check: value sets (|m|<=LIM) of the unimodular forms realised by smooth 4-manifolds.
#include <cstdio>
#include <vector>
#include <set>
#include <functional>
const int LIM=300; int R=40;
std::set<long> vals(std::vector<int> diag, bool hyper){
  std::set<long> s; int k=diag.size()+(hyper?2:0);
  std::vector<int> x(k,-R);
  while(true){ long v=0; for(size_t i=0;i<diag.size();i++) v+= (long)diag[i]*x[i]*x[i];
    if(hyper) v+=2L*x[k-2]*x[k-1];
    if(v>=-LIM && v<=LIM) s.insert(v);
    int j=0; while(j<k && x[j]==R){x[j]=-R;j++;} if(j==k)break; x[j]++; }
  return s; }
int main(){
  struct C{const char*name; std::vector<int> d; bool h; std::function<bool(long)> pred;};
  auto issq=[](long m){ if(m<0) return false; long r=0; while(r*r<m) r++; return r*r==m; };
  std::vector<C> cs={
   {"<1>",{1},false,[&](long m){return issq(m);}},
   {"<1,1>",{1,1},false,[&](long m){ if(m<0)return false; for(long a=0;a*a<=m;a++) if(issq(m-a*a)) return true; return false;}},
   {"<1,1,1>",{1,1,1},false,[&](long m){ if(m<0)return false; long t=m; if(t==0) return true; while(t%4==0) t/=4; return t%8!=7;}},
   {"<1,1,1,1>",{1,1,1,1},false,[&](long m){return m>=0;}},
   {"<1,-1>",{1,-1},false,[&](long m){ long r=((m%4)+4)%4; return r!=2;}},
   {"<1,1,-1>",{1,1,-1},false,[&](long m){return true;}},
   {"H",{},true,[&](long m){return m%2==0;}},
  };
  for(auto&c:cs){ R=(c.d.size()+(c.h?2:0)<=2)?200:40; auto s=vals(c.d,c.h); int bad=0; for(long m=-LIM/2;m<=LIM/2;m++) if((s.count(m)>0)!=c.pred(m)) bad++;
    printf("%-10s mismatches in [-150,150]: %d\n",c.name,bad);} }

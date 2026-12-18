// Cascade system test (enumeration only): l = wzw unique border, rho;
// rules l->rho and w z_i rho -> rho z_i w, z_0=z, z_{i+1}: z_i rho = z_{i+1} w.
#include <bits/stdc++.h>
using namespace std; typedef string S;
static vector<int> borders(const S& x){ vector<int> v; int n=x.size(); for(int k=1;k<n;k++) if(x.compare(0,k,x,n-k,k)==0) v.push_back(k); return v; }
static S reduce(const vector<pair<S,S>>& R, S w){ bool ch=true; while(ch){ ch=false; for(auto& r: R){ size_t p=w.find(r.first); if(p!=S::npos){ w=w.substr(0,p)+r.second+w.substr(p+r.first.size()); ch=true; break; } } } return w; }
static bool lc(const vector<pair<S,S>>& R){
    for(size_t i=0;i<R.size();i++) for(size_t j=0;j<R.size();j++){
        const S& x=R[i].first; const S& y=R[j].first;
        for(size_t k=1;k<x.size()&&k<y.size();k++) if(x.compare(x.size()-k,k,y,0,k)==0){
            if(reduce(R,R[i].second+y.substr(k))!=reduce(R,x.substr(0,x.size()-k)+R[j].second)) return false; }
        if(i!=j){ size_t p=x.find(y); while(p!=S::npos){ if(reduce(R,R[i].second)!=reduce(R,x.substr(0,p)+R[j].second+x.substr(p+y.size()))) return false; p=x.find(y,p+1);} }
    }
    return true;
}
int main(int argc,char**argv){ int ml=atoi(argv[1]); long tot=0,two=0,casc=0; map<int,long> bylen;
 for(int L=3;L<=ml;L++) for(long m=0;m<(1L<<(L-2));m++){ S u; for(int i=0;i<L-2;i++) u+=((m>>i)&1)?'b':'a'; S l="b"+u+"a";
  auto B=borders(l); if(B.size()!=1) continue; tot++; int k=B[0]; S w=l.substr(0,k), z=l.substr(k,L-2*k); S rho="a";
  vector<pair<S,S>> R={{l,rho}}; S zi=z; int steps=0;
  for(;;){ R.push_back({w+zi+rho, rho+zi+w}); steps++; S t=zi+rho; if(t.size()>=w.size() && t.compare(t.size()-w.size(),w.size(),w)==0) zi=t.substr(0,t.size()-w.size()); else break; if(steps>50) break; }
  if(lc(R)){ if(steps==1) two++; else { casc++; if(casc<=10) printf("casc %s steps=%d\n", l.c_str(), steps);} bylen[steps]++; }
 }
 printf("unique-border %ld, 2-rule LC %ld, cascade(>2 rules) LC %ld\n", tot, two, casc); for(auto&p:bylen) printf(" steps %d: %ld\n", p.first,p.second); }

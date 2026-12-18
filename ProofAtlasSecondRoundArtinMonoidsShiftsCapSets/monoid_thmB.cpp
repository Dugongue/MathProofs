// Sanity check of the cascade theorem (enumeration only).
// mode 0: all monadic l=bUa over {a,b}, |l|<=ml, rho=a.
// mode 1: random l over {a,b,c} starting with b, random rho starting with a or c, |rho|<=|l|.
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
long tot=0,condn=0,condlc=0,bad=0,lcnc=0; map<int,long> byN;
void test(const S& l, const S& rho){
    auto B=borders(l); if(B.size()!=1) return; int k=B[0]; S w=l.substr(0,k), z=l.substr(k,l.size()-2*k);
    if(rho.size()>l.size() || rho[0]==w[0]) return;
    tot++;
    vector<S> zs={z}; for(;;){ S t=zs.back()+rho; if(t.size()>=w.size() && t.compare(t.size()-w.size(),w.size(),w)==0){ zs.push_back(t.substr(0,t.size()-w.size())); if(zs.size()>60) return; } else break; }
    int N=zs.size()-1;
    vector<pair<S,S>> R={{l,rho}}; for(int p=0;p<=N;p++) R.push_back({w+zs[p]+rho, rho+zs[p]+w});
    // conditions
    bool ok=true;
    set<S> L; for(auto&r:R){ if(L.count(r.first)) { if(!(r.first==w+zs[0]+rho && false)) ; } L.insert(r.first);} 
    // distinct lhs (rules M_p, p<N equal X_{p+1}; those are listed once each since X_{p+1} is not separately listed)
    if(L.size()!=R.size()) ok=false;
    for(auto& X: L) for(auto& Y: L){
        for(size_t s=1;s<X.size()&&s<Y.size();s++) if(X.compare(X.size()-s,s,Y,0,s)==0){
            bool allowed = (s==w.size()) && X.compare(X.size()-s,s,w)==0; // Y starts with w always
            if(!allowed) ok=false; }
        if(X!=Y && X.find(Y)!=S::npos) ok=false;
    }
    bool LC=lc(R);
    if(ok){ condn++; byN[N]++; if(LC) condlc++; else { bad++; if(bad<5) printf("BAD %s = %s\n", l.c_str(), rho.c_str()); } }
    else if(LC) lcnc++;
}
int main(int argc,char**argv){ int mode=atoi(argv[1]), ml=mode==2?0:atoi(argv[2]);
 if(mode==2){ S t,w; int c0,c1; size_t n0,n1; while(cin>>t>>w>>c0>>n0>>c1>>n1) if(t==argv[2]) test(w,"a"); }
 else if(mode==0){ for(int L=3;L<=ml;L++) for(long m=0;m<(1L<<(L-2));m++){ S u; for(int i=0;i<L-2;i++) u+=((m>>i)&1)?'b':'a'; test("b"+u+"a","a"); } }
 else { mt19937 g(7); for(long it=0;it<atol(argv[3]);it++){ int L=3+g()%(ml-2); S l="b"; for(int i=1;i<L;i++) l+="abc"[g()%3]; int L2=1+g()%L; S r; r+=(g()%2)?'a':'c'; for(int i=1;i<L2;i++) r+="abc"[g()%3]; if(g()%3==0){ /* bias rho to end with w-suffix to trigger cascades */ auto B=borders(l); if(B.size()==1){ S w=l.substr(0,B[0]); if(r.size()+w.size()<=l.size() && w[0]!=r[0]) r=r+w; } } test(l,r);} }
 printf("unique-border %ld, cond %ld, cond&LC %ld, cond&notLC %ld, LC&notcond %ld\n", tot,condn,condlc,bad,lcnc);
 for(auto&p:byN) printf(" N=%d: %ld\n",p.first,p.second);
}

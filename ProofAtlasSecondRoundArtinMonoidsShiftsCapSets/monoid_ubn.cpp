// Unique-border test for bUa = a (monadic) and bUa = aVa.
// For each l = bUa with exactly one border w (l = w z w), rho given,
// check the combinatorial conditions of the two-rule theorem and compare with
// brute-force local confluence check of R = { l -> rho, w z rho -> rho z w }.
// Enumeration-only sanity check.
#include <bits/stdc++.h>
using namespace std;
typedef string S;
static vector<int> borders(const S& x){ vector<int> v; int n=x.size(); for(int k=1;k<n;k++) if(x.compare(0,k,x,n-k,k)==0) v.push_back(k); return v; }
static S reduce(const vector<pair<S,S>>& R, S w, int lim=100000){
    bool ch=true; int it=0;
    while(ch && it++<lim){ ch=false; for(auto& r: R){ size_t p=w.find(r.first); if(p!=S::npos){ w=w.substr(0,p)+r.second+w.substr(p+r.first.size()); ch=true; break; } } }
    return w;
}
// local confluence check (all critical pairs incl. inclusions)
static bool lc(const vector<pair<S,S>>& R){
    for(size_t i=0;i<R.size();i++) for(size_t j=0;j<R.size();j++){
        const S& x=R[i].first; const S& y=R[j].first;
        for(size_t k=1;k<x.size()&&k<y.size();k++) if(x.compare(x.size()-k,k,y,0,k)==0){
            if(reduce(R,R[i].second+y.substr(k))!=reduce(R,x.substr(0,x.size()-k)+R[j].second)) return false; }
        if(i!=j){ size_t p=x.find(y); while(p!=S::npos){ if(reduce(R,R[i].second)!=reduce(R,x.substr(0,p)+R[j].second+x.substr(p+y.size()))) return false; p=x.find(y,p+1);} }
    }
    return true;
}
int main(int argc,char**argv){
    int ml=atoi(argv[1]); bool monadic = (argc<3);
    // monadic: rho = "a". nonmonadic: argv[2] = max |aVa|, enumerate all aVa with |aVa|<=|bUa|
    long cnt=0, cond=0, condlc=0, lcnotcond=0;
    for(int L=3;L<=ml;L++) for(long m=0;m<(1L<<(L-2));m++){
        S u; for(int i=0;i<L-2;i++) u+=((m>>i)&1)?'b':'a';
        S l="b"+u+"a";
        auto B=borders(l); if(B.size()!=1) continue;
        int k=B[0]; S w=l.substr(0,k); S z=l.substr(k,L-2*k);
        vector<S> rhos;
        if(monadic) rhos.push_back("a");
        else { int mr=atoi(argv[2]); for(int L2=2;L2<=min(L,mr);L2++) for(long q=0;q<(1L<<(L2-2));q++){ S v; for(int i=0;i<L2-2;i++) v+=((q>>i)&1)?'b':'a'; rhos.push_back("a"+v+"a"); } }
        for(auto& rho: rhos){
            cnt++;
            S l2=w+z+rho, r2=rho+z+w;
            // conditions
            bool c3=true; for(size_t s=1;s<l2.size()&&s<l.size();s++) if(l2.compare(l2.size()-s,s,l,0,s)==0) c3=false; // suffix of l2 = prefix of l
            bool c2=true; for(size_t s=1;s<l.size()&&s<l2.size();s++) if(l.compare(l.size()-s,s,l2,0,s)==0 && s!=(size_t)k) c2=false; // suffix of l = prefix of l2, other than w
            bool c4=borders(l2).empty();
            bool c5=(l.find(l2)==S::npos) && (l2.find(l)==S::npos);
            bool C=c2&&c3&&c4&&c5;
            vector<pair<S,S>> R={{l,rho},{l2,r2}};
            bool L_=lc(R);
            { auto cnt_=[&](const S& s,char c){return (long)count(s.begin(),s.end(),c);}; bool og = cnt_(l,'a')==cnt_(rho,'a') || cnt_(l,'b')==cnt_(rho,'b'); static long newc=0; if(C && !og && !monadic) { newc++; if(newc<=3 || newc%5000==0) printf("NEWNM %ld %s = %s\n", newc, l.c_str(), rho.c_str()); } }
            if(C){cond++; if(L_) condlc++; else printf("COND but not LC: %s = %s\n", l.c_str(), rho.c_str());}
            else if(L_) { lcnotcond++; if(lcnotcond<=30) printf("LC without cond: %s = %s  c2%d c3%d c4%d c5%d\n", l.c_str(), rho.c_str(),c2,c3,c4,c5); }
        }
    }
    printf("unique-border pairs %ld, cond %ld, cond&LC %ld, LC-not-cond %ld\n", cnt, cond, condlc, lcnotcond);
}

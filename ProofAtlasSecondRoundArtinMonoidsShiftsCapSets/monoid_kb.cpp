// Knuth-Bendix completion for one-relation monoids over {a,b}, shortlex order.
// Usage: kb LHS RHS [order(ab|ba)] [maxrules] [maxlen] [print]
// or:    kb -scan maxlen  (enumerate monadic bUa=a, |bUa|<=maxlen, report completion result)
// Enumeration/sanity-check only.
#include <bits/stdc++.h>
using namespace std;
typedef string S;
static int ORD = 0; // 0: a<b ; 1: b<a
static bool lessW(const S& x, const S& y){
    if (x.size()!=y.size()) return x.size()<y.size();
    for (size_t i=0;i<x.size();i++) if (x[i]!=y[i]) {
        if (ORD==0) return x[i]<y[i]; else return x[i]>y[i];
    }
    return false;
}
struct Sys { vector<pair<S,S>> R; };
static S reduce(const vector<pair<S,S>>& R, S w){
    bool ch=true;
    while(ch){ ch=false;
        for (auto& r: R){ size_t p=w.find(r.first); if(p!=S::npos){ w=w.substr(0,p)+r.second+w.substr(p+r.first.size()); ch=true; break; } }
    }
    return w;
}
// returns 1 complete, 0 gave up
static int complete(vector<pair<S,S>>& R, size_t maxrules, size_t maxlen){
    // interreduce + critical pairs loop
    for(;;){
        // interreduce
        bool changed=true;
        while(changed){ changed=false;
            for(size_t i=0;i<R.size();i++){
                vector<pair<S,S>> others; for(size_t j=0;j<R.size();j++) if(j!=i) others.push_back(R[j]);
                S l=reduce(others,R[i].first);
                if(l!=R[i].first){ S r=reduce(R,R[i].second); S l2=reduce(R,l); R.erase(R.begin()+i);
                    if(l2!=r){ if(lessW(l2,r)) swap(l2,r); R.push_back({l2,r}); }
                    changed=true; break; }
                S r=reduce(R,R[i].second); if(r!=R[i].second){R[i].second=r; changed=true;}
            }
        }
        // find critical pairs
        bool added=false;
        size_t n=R.size();
        for(size_t i=0;i<n && !added;i++) for(size_t j=0;j<n && !added;j++){
            const S& x=R[i].first; const S& y=R[j].first;
            // overlap: suffix of x == prefix of y, proper
            for(size_t k=1;k<x.size() && k<y.size() ;k++){
                if(x.compare(x.size()-k,k,y,0,k)==0){
                    S w1 = R[i].second + y.substr(k);
                    S w2 = x.substr(0,x.size()-k) + R[j].second;
                    S r1=reduce(R,w1), r2=reduce(R,w2);
                    if(r1!=r2){ if(lessW(r1,r2)) swap(r1,r2); R.push_back({r1,r2}); added=true;
                        if(r1.size()>maxlen) return 0; break; }
                }
            }
            // inclusion: y factor of x (i!=j)
            if(!added && i!=j){ size_t p=x.find(y); if(p!=S::npos){
                S w1=R[i].second, w2=x.substr(0,p)+R[j].second+x.substr(p+y.size());
                S r1=reduce(R,w1), r2=reduce(R,w2);
                if(r1!=r2){ if(lessW(r1,r2)) swap(r1,r2); R.push_back({r1,r2}); added=true; }
            }}
        }
        if(!added) return 1;
        if(R.size()>maxrules) return 0;
    }
}
int main(int argc,char**argv){
    if(argc>=3 && S(argv[1])=="-scan"){
        int ml=atoi(argv[2]); size_t mr = argc>3?atoi(argv[3]):40;
        for(int L=3;L<=ml;L++){
            for(long m=0;m<(1L<<(L-2));m++){
                S u; for(int i=0;i<L-2;i++) u+= ((m>>i)&1)?'b':'a';
                S r="b"+u+"a";
                int res[2]; size_t sz[2];
                for(int o=0;o<2;o++){ ORD=o; vector<pair<S,S>> R={{r,"a"}}; res[o]=complete(R,mr,4*L); sz[o]=R.size(); }
                printf("%s %d %zu %d %zu\n", r.c_str(), res[0], sz[0], res[1], sz[1]);
            }
        }
        return 0;
    }
    S l=argv[1], r=argv[2]; if(r=="1") r="";
    ORD = (argc>3 && S(argv[3])=="ba")?1:0;
    size_t mr = argc>4?atoi(argv[4]):100, ml = argc>5?atoi(argv[5]):60;
    if(lessW(l,r)) swap(l,r);
    vector<pair<S,S>> R={{l,r}};
    int c=complete(R,mr,ml);
    printf("%s %zu rules\n", c?"COMPLETE":"GAVEUP", R.size());
    sort(R.begin(),R.end(),[](auto&p,auto&q){return lessW(p.first,q.first);});
    for(auto&x:R) printf("  %s -> %s\n", x.first.c_str(), x.second.empty()?"1":x.second.c_str());
}

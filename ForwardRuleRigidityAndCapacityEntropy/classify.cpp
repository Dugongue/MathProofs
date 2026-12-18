// Enumeration-only sanity check for the forward-rule classification.
// For every F : A^d -> A with |A| = q, classify:
//   ND  : F is dictatorial on no sub-alphabet B (|B|>=2, F(B^d)=B)   -> weak-closure rigidity applies
//   PD  : F has a permutation-dictator sub-alphabet                     -> rigidity fails in the weak closure
//   GAP : neither
// Also counts rules with no constant fixed point among ND (uniform error gap).
// g++ -O2 -std=c++17 classify.cpp -o classify && ./classify
#include <cstdio>
#include <vector>
#include <cstdint>
#include <functional>
using namespace std;

int q, d, N; // N = q^d
vector<int> F;

int idx(const vector<int>& a){ int r=0; for(int i=d-1;i>=0;--i) r=r*q+a[i]; return r; }

// iterate over tuples in B^d
template<class Fn> void forTuples(const vector<int>& B, Fn fn){
    int m=B.size(); vector<int> c(d,0), a(d);
    while(true){
        for(int i=0;i<d;i++) a[i]=B[c[i]];
        if(!fn(a)) return;
        int k=0; while(k<d && ++c[k]==m){ c[k]=0; k++; }
        if(k==d) return;
    }
}

bool closedOnto(const vector<int>& B){
    vector<int> inB(q,0), hit(q,0); for(int b:B) inB[b]=1;
    bool ok=true;
    forTuples(B,[&](const vector<int>& a){ int v=F[idx(a)]; if(!inB[v]){ok=false;return false;} hit[v]=1; return true;});
    if(!ok) return false;
    for(int b:B) if(!hit[b]) return false;
    return true;
}
bool closedInto(const vector<int>& B){
    vector<int> inB(q,0); for(int b:B) inB[b]=1;
    bool ok=true;
    forTuples(B,[&](const vector<int>& a){ if(!inB[F[idx(a)]]){ok=false;return false;} return true;});
    return ok;
}

// enumerate nontrivial partitions of B (restricted growth strings with >=2 blocks)
bool dictatorialOn(const vector<int>& B){
    int m=B.size(); vector<int> rg(m,0);
    // generate restricted growth strings
    vector<int> cls(q,-1);
    function<bool(int,int)> rec;
    bool found=false;
    rec=[&](int pos,int mx)->bool{
        if(pos==m){
            if(mx<1) return false; // single block
            for(int j=0;j<m;j++) cls[B[j]]=rg[j];
            for(int i=0;i<d;i++){
                // class of F(b) must depend only on b_i
                vector<int> seen(q,-1); bool ok=true;
                forTuples(B,[&](const vector<int>& a){
                    int c=cls[F[idx(a)]]; int key=a[i];
                    if(seen[key]==-1) seen[key]=c; else if(seen[key]!=c){ok=false;return false;}
                    return true;});
                if(ok) return true;
            }
            return false;
        }
        for(int c=0;c<=mx+1;c++){ rg[pos]=c; if(rec(pos+1, c>mx?c:mx)) return true; }
        return false;
    };
    rg[0]=0; found=rec(1,0);
    return found;
}

bool permDictatorOn(const vector<int>& B){
    if(!closedInto(B)) return false;
    for(int i=0;i<d;i++){
        vector<int> sig(q,-1); bool ok=true;
        forTuples(B,[&](const vector<int>& a){ int v=F[idx(a)];
            if(sig[a[i]]==-1) sig[a[i]]=v; else if(sig[a[i]]!=v){ok=false;return false;} return true;});
        if(!ok) continue;
        vector<int> used(q,0); bool bij=true;
        for(int b:B){ if(used[sig[b]]) bij=false; used[sig[b]]=1; }
        if(bij) return true;
    }
    return false;
}

#include <functional>
int main(){
    int cases[][2]={{2,2},{2,3},{3,2}};
    for(auto& cs:cases){
        q=cs[0]; d=cs[1]; N=1; for(int i=0;i<d;i++) N*=q;
        long long total=1; for(int i=0;i<N;i++) total*=q;
        F.assign(N,0);
        long long nd=0, ndNoFix=0, pd=0, gap=0, gapNoFix=0;
        for(long long code=0; code<total; ++code){
            long long c=code; for(int i=0;i<N;i++){ F[i]=c%q; c/=q; }
            bool anyDict=false, anyPD=false;
            for(int mask=1; mask<(1<<q); ++mask){
                vector<int> B; for(int b=0;b<q;b++) if(mask>>b&1) B.push_back(b);
                if(B.size()<2) continue;
                if(permDictatorOn(B)) anyPD=true;
                if(closedOnto(B) && dictatorialOn(B)) anyDict=true;
            }
            bool fix=false; for(int a=0;a<q;a++){ vector<int> t(d,a); if(F[idx(t)]==a) fix=true; }
            if(!anyDict){ nd++; if(!fix) ndNoFix++; }
            if(anyPD) pd++;
            if(anyDict && !anyPD){ gap++; if(!fix){ gapNoFix++; if(q==3 && (gapNoFix<=6 || gapNoFix%50==0)){ printf("gap rule F(b1,b2) rows b1=0..2: "); for(int a=0;a<3;a++){ for(int b=0;b<3;b++){ vector<int> t={a,b}; printf("%d",F[idx(t)]);} printf(" ");} printf("\n"); } } }
        }
        printf("q=%d d=%d total=%lld  nondictatorial=%lld (no fixed pt: %lld)  perm-dictator=%lld  gap=%lld (no fixed pt: %lld)\n",
               q,d,total,nd,ndNoFix,pd,gap,gapNoFix);
    }
}

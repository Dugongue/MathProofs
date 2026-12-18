// Explore SSE connectivity among 2x2 nonnegative integer matrices of fixed trace t and
// determinant D<0: edges = 2x2 ESSE, and lag-2 through a common 3x3 matrix.
// Usage: sse2 t D
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
typedef vector<int> Mat; // row-major n*n
int dimOf(const Mat& m){ int n=0; while(n*n<(int)m.size()) n++; return n; }
Mat canon(const Mat& m){
    int n=dimOf(m); vector<int> p(n); iota(p.begin(),p.end(),0); Mat best; bool f=true;
    do{ Mat x(n*n); for(int i=0;i<n;i++)for(int j=0;j<n;j++) x[i*n+j]=m[p[i]*n+p[j]];
        if(f||x<best){best=x;f=false;} }while(next_permutation(p.begin(),p.end()));
    return best;
}
// enumerate factor pairs (r,s) with r s^T == T exactly (T rank one, nonneg, nonzero)
void factorsOf(const Mat& T,int n,vector<pair<vector<int>,vector<int>>>& out){
    // find a nonzero entry
    int i0=-1,j0=-1; for(int i=0;i<n&&i0<0;i++)for(int j=0;j<n;j++) if(T[i*n+j]){i0=i;j0=j;break;}
    if(i0<0) return;
    // check rank one
    for(int i=0;i<n;i++)for(int j=0;j<n;j++) if((ll)T[i*n+j]*T[i0*n+j0]!=(ll)T[i*n+j0]*T[i0*n+j]) return;
    // row vector u = T[i0,*], col vector v=T[*,j0]; T = v u^T / T[i0,j0]
    int g=0; for(int j=0;j<n;j++) g=__gcd(g,T[i0*n+j]);
    // r = v*k / T[i0][j0]... r_i = T[i][j0]/x, s_j = T[i0][j]*x/T[i0][j0] ; choose s = u/ (gcd) * m
    // parametrize: s = (u/g)*m, r = v*g/(m*T[i0][j0])... general: s must be a positive multiple of primitive u/g
    vector<int> up(n); for(int j=0;j<n;j++) up[j]=T[i0*n+j]/g;
    int uj0=up[j0]; // T = r s^T, s = m*up, r_i = T[i][j0]/(m*uj0)
    for(int m=1;m<=g;m++){
        bool ok=true; vector<int> r(n),s(n);
        for(int i=0;i<n;i++){ if(T[i*n+j0]%(m*uj0)){ok=false;break;} r[i]=T[i*n+j0]/(m*uj0);} if(!ok) continue;
        for(int j=0;j<n;j++) s[j]=m*up[j];
        out.push_back({r,s});
    }
}
// all decompositions M = sum_{k<mm} r_k s_k^T ; return set of canonical mm x mm matrices N_{kl}=s_k.r_l
void rec(const Mat& rem,int n,int mm,vector<pair<vector<int>,vector<int>>>& cur,set<Mat>& out){
    if((int)cur.size()==mm-1){
        bool z=true; for(int x:rem) if(x) z=false; if(z) return;
        vector<pair<vector<int>,vector<int>>> fs; factorsOf(rem,n,fs);
        for(auto& f:fs){ cur.push_back(f);
            Mat N(mm*mm); for(int k=0;k<mm;k++)for(int l=0;l<mm;l++){ll s=0; for(int i=0;i<n;i++) s+=(ll)cur[k].second[i]*cur[l].first[i]; N[k*mm+l]=(int)s;}
            out.insert(canon(N)); cur.pop_back(); }
        return;
    }
    // choose r,s with r s^T <= rem, r,s nonzero
    vector<int> r(n),s(n);
    // enumerate r then s maximal bounds
    function<void(int)> er=[&](int i){
        if(i==n){ bool nz=false; for(int x:r) if(x) nz=true; if(!nz) return;
            function<void(int)> es=[&](int j){
                if(j==n){ bool nz2=false; for(int x:s) if(x) nz2=true; if(!nz2) return;
                    Mat R=rem; for(int a=0;a<n;a++)for(int b=0;b<n;b++) R[a*n+b]-=r[a]*s[b];
                    cur.push_back({r,s}); rec(R,n,mm,cur,out); cur.pop_back(); return; }
                int mx=INT_MAX; for(int a=0;a<n;a++) if(r[a]) mx=min(mx,rem[a*n+j]/r[a]);
                for(int v=0;v<=mx;v++){ s[j]=v; es(j+1);} s[j]=0; };
            es(0); return; }
        int mx=0; for(int b=0;b<n;b++) mx=max(mx,rem[i*n+b]);
        for(int v=0;v<=mx;v++){ r[i]=v; er(i+1);} r[i]=0; };
    er(0);
}
set<Mat> nbrs(const Mat& M,int mm){ int n=dimOf(M); set<Mat> out; vector<pair<vector<int>,vector<int>>> cur; rec(M,n,mm,cur,out); return out; }
bool similarZ(const Mat& A,const Mat& B){
    ll a=A[0],b=A[1],c=A[2],d=A[3], a2=B[0],b2=B[1];
    ll Del=(a+d)*(a+d)-4*(a*d-b*c);
    for(ll q=-400000;q<=400000;q++) for(int sg=-1;sg<=1;sg+=2){
        // b p^2 + (d-a) q p - c q^2 - sg*b2 = 0
        ll disc=Del*q*q+4*b*sg*b2; if(disc<0) continue; ll r=llround(sqrt((long double)disc)); while(r*r>disc) r--; while((r+1)*(r+1)<=disc) r++; if(r*r!=disc) continue;
        for(int e=-1;e<=1;e+=2){ ll num=-(d-a)*q+e*r; if(num%(2*b)) continue; ll p=num/(2*b);
            if((((a-a2)*p+c*q)%b2)==0 && ((b*p+(d-a2)*q)%b2)==0) return true; }
    }
    return false;
}
int main(int argc,char**argv){
    int t=atoi(argv[1]), D=atoi(argv[2]);
    vector<Mat> reps;
    for(int a=0;a<=t;a++){ int d=t-a; ll bc=(ll)a*d-D; for(ll b=1;b<=bc;b++) if(bc%b==0) reps.push_back(Mat{a,(int)b,(int)(bc/b),d}); }
    int R=reps.size();
    // similarity classes
    vector<int> cls(R,-1); int nc=0;
    for(int i=0;i<R;i++){ if(cls[i]>=0) continue; cls[i]=nc; for(int j=i+1;j<R;j++) if(cls[j]<0&&similarZ(reps[i],reps[j])) cls[j]=nc; nc++; }
    // union-find connectivity
    vector<int> par(R); iota(par.begin(),par.end(),0);
    function<int(int)> fd=[&](int x){return par[x]==x?x:par[x]=fd(par[x]);};
    vector<set<Mat>> n2(R),n3(R); map<Mat,int> idx; for(int i=0;i<R;i++) idx[canon(reps[i])]=i;
    for(int i=0;i<R;i++){ n2[i]=nbrs(reps[i],2); n3[i]=nbrs(reps[i],3);
        for(auto& N:n2[i]){ auto it=idx.find(N); if(it!=idx.end()) par[fd(i)]=fd(it->second);} }
    int c1=0; { set<int> s; for(int i=0;i<R;i++) s.insert(fd(i)); c1=s.size(); }
    map<Mat,int> owner;
    for(int i=0;i<R;i++) for(auto& N:n3[i]){ auto it=owner.find(N); if(it==owner.end()) owner[N]=i; else par[fd(i)]=fd(it->second); }
    set<int> s2; for(int i=0;i<R;i++) s2.insert(fd(i));
    printf("t=%d D=%d reps=%d simclasses=%d comps(2x2 only)=%d comps(+3x3 lag2)=%d\n",t,D,R,nc,c1,(int)s2.size());
    // report classes split
    for(int k=0;k<nc;k++){ set<int> cs; for(int i=0;i<R;i++) if(cls[i]==k) cs.insert(fd(i));
        if(cs.size()>1){ printf(" class %d split into %d comps:",k,(int)cs.size()); for(int i=0;i<R;i++) if(cls[i]==k) printf(" [%d %d %d %d]c%d",reps[i][0],reps[i][1],reps[i][2],reps[i][3],fd(i)); printf("\n"); } }
    // check no merging across classes (sanity)
    for(int i=0;i<R;i++)for(int j=0;j<R;j++) if(fd(i)==fd(j)&&cls[i]!=cls[j]) { printf(" ANOMALY merge across classes %d %d\n",i,j); return 0; }
}

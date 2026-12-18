// Sanity checks for REPORT.md (enumeration only, not proofs).
// (1) Wild Boolean section example: ranks, Boolean points, epsilon identity.
// (2) Edge count |E| = 32m^2 - 2m - 6e of the compatibility graph for small graphs.
// Build: g++ -O2 -std=c++17 checks.cpp -o checks
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
const ll P = 1000000007LL;
ll pw(ll a, ll e){ ll r=1; a%=P; if(a<0)a+=P; while(e){ if(e&1) r=r*a%P; a=a*a%P; e>>=1;} return r; }
int rankModP(vector<vector<ll>> M){
    int R=M.size(); if(!R) return 0; int C=M[0].size(); int rk=0;
    for(int c=0;c<C && rk<R;c++){
        int piv=-1; for(int i=rk;i<R;i++) if(((M[i][c]%P)+P)%P){piv=i;break;}
        if(piv<0) continue; swap(M[piv],M[rk]);
        ll inv=pw(((M[rk][c]%P)+P)%P,P-2);
        for(int i=0;i<R;i++) if(i!=rk){ ll f=((M[i][c]%P)+P)%P*inv%P; if(!f) continue;
            for(int j=0;j<C;j++) M[i][j]=((M[i][j]-f*M[rk][j])%P+P)%P; }
        rk++;
    }
    return rk;
}
const int n=5; // indices 0..4
typedef vector<ll> Mat; // n*n
Mat outer(const vector<ll>& z){ Mat M(n*n); for(int i=0;i<n;i++)for(int j=0;j<n;j++) M[i*n+j]=z[i]*z[j]; return M; }
int main(){
    // cube points z=(1,x1,x2,x3,0)
    vector<Mat> pts; vector<int> sgn; vector<vector<int>> xs;
    for(int m=0;m<8;m++){ vector<ll> z(n,0); z[0]=1; int s=0; for(int j=0;j<3;j++){ z[j+1]=(m>>j)&1; s+=(m>>j)&1;} pts.push_back(outer(z)); sgn.push_back(s%2?-1:1); }
    printf("rank of 8 cube points = %d (expect 7)\n", rankModP(vector<vector<ll>>(pts.begin(),pts.end())));
    Mat D(n*n,0); D[1*n+4]=1; D[4*n+1]=1;
    vector<vector<ll>> Wb(pts.begin(),pts.end()); Wb.push_back(D);
    int rW=rankModP(Wb); printf("dim W = %d (expect 8)\n", rW);
    // dependency check
    Mat S(n*n,0); for(int i=0;i<8;i++) for(int k=0;k<n*n;k++) S[k]+=sgn[i]*pts[i][k];
    bool zero=true; for(ll v:S) if(v) zero=false; printf("sum (-1)^|x| p_x = 0 : %s\n", zero?"yes":"NO");
    // Boolean points in L_4 lying in W
    int cnt=0;
    for(int m=0;m<16;m++){ vector<ll> z(n,0); z[0]=1; for(int j=0;j<4;j++) z[j+1]=(m>>j)&1; Mat M=outer(z);
        vector<vector<ll>> A=Wb; A.push_back(M); if(rankModP(A)==rW) cnt++; }
    printf("Boolean points in W = %d (expect 8)\n", cnt);
    // epsilon identity: Q - p0 - (R - pe1) = -eps*D for symbolic eps: check at eps=1..5
    bool ok=true;
    for(ll e=1;e<=5;e++){
        vector<ll> q(n,0); q[0]=1; q[4]=e; vector<ll> r(n,0); r[0]=1; r[1]=1; r[4]=e;
        Mat Q=outer(q), Rm=outer(r); Mat p0=pts[0], pe1=pts[1];
        for(int k=0;k<n*n;k++) if(Q[k]-p0[k]-(Rm[k]-pe1[k]) != -e*D[k]) ok=false;
        // rank of the eight rank-one matrices: six fixed, Q, R ; and D in their span
        vector<vector<ll>> B; for(int i=2;i<8;i++) B.push_back(pts[i]); B.push_back(Q); B.push_back(Rm);
        int rb=rankModP(B); B.push_back(D); int rbd=rankModP(B);
        if(rb!=8||rbd!=8) ok=false;
    }
    printf("epsilon identity and span checks: %s\n", ok?"ok":"FAIL");
    // (2) edge count of compatibility graph
    mt19937 rng(1);
    bool eok=true;
    for(int m=1;m<=6;m++) for(int trial=0;trial<20;trial++){
        vector<vector<int>> G(m,vector<int>(m,0)); int e=0;
        for(int u=0;u<m;u++)for(int v=u+1;v<m;v++) if(rng()%2){G[u][v]=G[v][u]=1;e++;}
        // vertices: (copy b, vertex u, symbol s in 0..3, 3=dummy), selectors
        struct V{int kind,b,u,s;}; vector<V> vs;
        for(int b=0;b<2;b++)for(int u=0;u<m;u++)for(int s=0;s<4;s++) vs.push_back({0,b,u,s});
        vs.push_back({1,0,-1,-1}); vs.push_back({1,1,-1,-1});
        ll E=0; int N=vs.size();
        for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){ V a=vs[i],c=vs[j]; bool adj=false;
            if(a.kind==0&&c.kind==0){
                if(a.b!=c.b) adj=true;
                else if(a.u!=c.u){ adj=true; if(a.s<3&&c.s<3&&a.s==c.s&&G[a.u][c.u]) adj=false; }
            } else if(a.kind==1&&c.kind==1) adj=false;
            else { V sel=a.kind==1?a:c; V sym=a.kind==1?c:a; adj=!(sym.s==3&&sym.b==sel.b); }
            if(adj) E++; }
        ll pred=32LL*m*m-2*m-6*e; if(E!=pred) eok=false;
        ll a=8*m+2,k=2*m+1, r=E+a-k+1; if(r!=32LL*m*m+4*m+2-6*e) eok=false;
    }
    printf("edge-count formula |E|=32m^2-2m-6e for m<=6 random graphs: %s\n", eok?"ok":"FAIL");
}

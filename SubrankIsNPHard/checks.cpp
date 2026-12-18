// Sanity checks for the subrank reduction (enumeration only, not a proof).
// g++ -O2 -std=c++17 checks.cpp -o checks
//
// Part 1. Random multicoloured-clique instances G (parts V_1..V_m) are turned into
// the graph A = G + universal vertex pi (part P_1 = {pi}).  Over F_p (p = 2,3,5)
// we enumerate every z in F_p^{1+a} with z != 0, test whether z z^T lies in the
// space W of the report (constraints (i)-(iii)), and compare:
//   (a) the set of such z (up to scalars) with the predicted set
//       {e_0} u {e_0+e_i : i != pi} u {(1,chi_S) : S transversal clique};
//   (b) the F_p-rank of the span of these z with 1+a  iff  G has a multicoloured clique.
// Part 2. The 3x3 space W0 = {[[a,0,0],[a+c,b,0],[b,a,c]]} has no rank-one matrix
// over F_p for p = 2,3,5,7,11 (brute force over all (a,b,c) != 0).
#include <bits/stdc++.h>
using namespace std;

int P;
int md(long long x){ x%=P; if(x<0)x+=P; return (int)x; }

int rankModP(vector<vector<int>> M){
    int r=0, rows=M.size(); if(!rows) return 0; int cols=M[0].size();
    for(int c=0;c<cols && r<rows;c++){
        int piv=-1; for(int i=r;i<rows;i++) if(M[i][c]){piv=i;break;}
        if(piv<0) continue; swap(M[piv],M[r]);
        int inv=1; for(int e=0;e<P-2;e++) inv=md((long long)inv*M[r][c]);
        for(int j=0;j<cols;j++) M[r][j]=md((long long)M[r][j]*inv);
        for(int i=0;i<rows;i++) if(i!=r && M[i][c]){int f=M[i][c]; for(int j=0;j<cols;j++) M[i][j]=md(M[i][j]-(long long)f*M[r][j]);}
        r++;
    }
    return r;
}

int main(){
    mt19937 rng(12345);
    int mismatchSet=0, mismatchSpan=0, trials=0, yes=0;
    for(int p : {2,3,5}){
        P=p;
        int T = (p==5)? 60 : 150;
        for(int tr=0; tr<T; tr++){
            int m = 2 + rng()%2;                 // number of parts of G
            vector<int> sz(m); int a=1;          // vertex pi counts as 1
            int maxa = (p==2)? 10 : (p==3? 9 : 7);
            for(int t=0;t<m;t++){ sz[t]=1+rng()%3; a+=sz[t]; }
            if(a>maxa){ tr--; continue; }
            // vertices: 0 = pi ; then parts. part[v] in 0..m (0 = P_1 = {pi})
            vector<int> part(a); part[0]=0; int idx=1;
            for(int t=0;t<m;t++) for(int s=0;s<sz[t];s++) part[idx++]=t+1;
            vector<vector<int>> adj(a, vector<int>(a,0));
            double dens = 0.3 + 0.6*(rng()%100)/100.0;
            for(int u=0;u<a;u++) for(int v=u+1;v<a;v++){
                if(part[u]==part[v]) continue;
                int e = (u==0) ? 1 : ((rng()%1000) < dens*1000);
                adj[u][v]=adj[v][u]=e;
            }
            int k=m+1, n=1+a;
            // predicted: multicoloured clique exists?
            bool hasMC=false;
            {
                vector<int> choice(m,0);
                function<void(int)> rec=[&](int t){
                    if(hasMC) return;
                    if(t==m){ hasMC=true; return; }
                    int start=1; for(int s=0;s<t;s++) start+=sz[s];
                    for(int s=0;s<sz[t];s++){ int v=start+s; bool ok=true;
                        for(int q=0;q<t;q++) if(!adj[v][choice[q]]) {ok=false;break;}
                        if(ok){ choice[t]=v; rec(t+1);} }
                };
                rec(0);
            }
            // enumerate z in F_p^n, z != 0, first nonzero coordinate = 1 (projective)
            long long total=1; for(int i=0;i<n;i++) total*=p;
            vector<vector<int>> pts;
            vector<int> z(n);
            for(long long code=1; code<total; code++){
                long long c=code; for(int i=0;i<n;i++){ z[i]=c%p; c/=p; }
                int f=0; while(z[f]==0) f++; if(z[f]!=1) continue;
                // index 0 of z = coordinate "0"; z[1+v] = vertex v
                bool ok=true;
                for(int v=0; v<a && ok; v++){ int zi=z[1+v]; if(md((long long)zi*zi - (long long)z[0]*zi)) ok=false; }
                for(int u=0; u<a && ok; u++) for(int v=u+1; v<a && ok; v++)
                    if(!adj[u][v] && md((long long)z[1+u]*z[1+v])) ok=false;
                if(ok){
                    int ref = md((long long)z[0]*z[1+0]);   // M_{0 pi}
                    for(int t=0;t<k && ok;t++) for(int u=t+1;u<k && ok;u++){
                        long long s=0;
                        for(int x=0;x<a;x++) if(part[x]==t) for(int y=0;y<a;y++) if(part[y]==u) s+= (long long)z[1+x]*z[1+y];
                        if(md(s-ref)) ok=false;
                    }
                }
                if(ok) pts.push_back(z);
            }
            // predicted set
            set<vector<int>> pred;
            { vector<int> e(n,0); e[0]=1; pred.insert(e); }
            for(int v=1; v<a; v++){ vector<int> e(n,0); e[0]=1; e[1+v]=1; pred.insert(e); }
            {
                vector<int> choice(m,0);
                function<void(int)> rec=[&](int t){
                    if(t==m){ vector<int> e(n,0); e[0]=1; e[1]=1; for(int q=0;q<m;q++) e[1+choice[q]]=1; pred.insert(e); return; }
                    int start=1; for(int s=0;s<t;s++) start+=sz[s];
                    for(int s=0;s<sz[t];s++){ int v=start+s; bool ok=true;
                        for(int q=0;q<t;q++) if(!adj[v][choice[q]]) {ok=false;break;}
                        if(ok){ choice[t]=v; rec(t+1);} }
                };
                rec(0);
            }
            set<vector<int>> got(pts.begin(), pts.end());
            if(got!=pred) mismatchSet++;
            int rk = rankModP(pts);
            if((rk==n) != hasMC) mismatchSpan++;
            trials++; if(hasMC) yes++;
        }
    }
    printf("Part 1: %d instances (%d with a multicoloured clique); rank-one set mismatches %d; span criterion mismatches %d\n",
           trials, yes, mismatchSet, mismatchSpan);
    // Part 2
    int bad=0;
    for(int p : {2,3,5,7,11}){
        P=p;
        for(int a=0;a<p;a++) for(int b=0;b<p;b++) for(int c=0;c<p;c++){
            if(!a&&!b&&!c) continue;
            vector<vector<int>> M={{a,0,0},{md(a+c),b,0},{b,a,c}};
            if(rankModP(M)<=1) bad++;
        }
    }
    printf("Part 2: rank-one matrices found in W0 over F_2..F_11: %d\n", bad);
    return 0;
}

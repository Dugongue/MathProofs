// Sanity check of Theorem 1: from a tricolored sum-free family {(x_i,y_i,z_i)} in F_3^n
// build a_i = e_{(x_i,0)} + e_{(y_i,1)},  c_i = e_{(z_i,2)}  in F_3^{F_3^{n+1}}
// and verify T_{n+1}(a_i,a_j,c_l) = 2*[i=j=l] for all i,j,l.
// Also finds a maximum tricolored sum-free family for n=1,2 by exhaustive search.
// Usage: partial_sym_check n
#include <bits/stdc++.h>
using namespace std;
int n,N;
int addv(int a,int b,int m){int r=0,p=1;for(int k=0;k<m;k++){r+=((a%3+b%3)%3)*p;a/=3;b/=3;p*=3;}return r;}
int main(int argc,char**argv){
    n=atoi(argv[1]); N=1; for(int k=0;k<n;k++) N*=3;
    // triples (x,y,z) with x+y+z=0: encode by (x,y)
    vector<pair<int,int>> P; for(int x=0;x<N;x++)for(int y=0;y<N;y++) P.push_back({x,y});
    auto zof=[&](int x,int y){ int s=addv(x,y,n); int r=0,p=1; for(int k=0;k<n;k++){ r+=((3-s%3)%3)*p; s/=3; p*=3;} return r; };
    int K=P.size(); vector<int> best,cur;
    auto zero3=[&](int a,int b,int c){ return addv(addv(a,b,n),c,n)==0; };
    function<void(int)> rec=[&](int s){
        if(cur.size()+ (K-s) <= best.size()) return;
        if(s==K){ if(cur.size()>best.size()) best=cur; return; }
        // try include P[s]
        bool ok=true; int i=s;
        vector<int> tryv=cur; tryv.push_back(i);
        for(int a:tryv)for(int b:tryv)for(int c:tryv){ if(a==b&&b==c) continue;
            if(a!=i&&b!=i&&c!=i) continue;
            if(zero3(P[a].first,P[b].second,zof(P[c].first,P[c].second))){ok=false;break;} }
        if(ok){ cur.push_back(i); rec(s+1); cur.pop_back(); }
        rec(s+1);
    };
    rec(0);
    int k=best.size(); printf("n=%d max tricolored family size M(n)=%d\n",n,k);
    // build vectors in dimension n+1: point (v, t) encoded v + N*t
    int N1=N*3; vector<vector<int>> A(k,vector<int>(N1,0)),C(k,vector<int>(N1,0));
    for(int i=0;i<k;i++){ int x=P[best[i]].first,y=P[best[i]].second,z=zof(x,y);
        A[i][x+N*0]+=1; A[i][y+N*1]+=1; C[i][z+N*2]+=1; }
    int bad=0;
    for(int i=0;i<k;i++)for(int j=0;j<k;j++)for(int l=0;l<k;l++){
        int s=0; for(int a=0;a<N1;a++) if(A[i][a]) for(int b=0;b<N1;b++) if(A[j][b]) for(int c=0;c<N1;c++) if(C[l][c]){
            if(addv(addv(a,b,n+1),c,n+1)==0) s+=A[i][a]*A[j][b]*C[l][c]; }
        s%=3; int want=(i==j&&j==l)?2:0; if(s!=want) bad++; }
    printf("violations: %d (expect 0)\n",bad);
}

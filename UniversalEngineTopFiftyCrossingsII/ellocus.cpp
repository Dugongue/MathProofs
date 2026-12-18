// Enumeration-only sanity check for the elliptic rank-one locus lemma.
// For E: y^2 = x^3 + a x + b over F_p and m >= 4, the space L_{E,m} of 3 x m matrices
// Omega(z)_{u,f} = z(u f), u in {1,x,y}, f in the monomial basis of H^0(mO),
// z a functional on H^0((m+3)O). The lemma says: Omega(z) has rank 1 iff z is (a multiple of)
// evaluation at a point of E (including O). We count projective z with rank(Omega(z)) = 1
// and compare with #E(F_p); we also check each such z is an evaluation functional.
// g++ -O2 -std=c++17 ellocus.cpp -o ellocus
#include <cstdio>
#include <vector>
#include <cstdlib>
using namespace std;
int p, A, B, m;
int md(long long v){ v%=p; if(v<0) v+=p; return (int)v; }
int main(int argc, char** argv){
    p = atoi(argv[1]); A = atoi(argv[2]); B = atoi(argv[3]); m = atoi(argv[4]);
    int disc = md(4LL*A*A%p*A + 27LL*B*B);
    if(disc==0){ printf("singular\n"); return 0; }
    int top = m+3;
    // pole orders 0,2,3,...,top -> index
    vector<int> idx(top+1,-1); int D=0;
    for(int k=0;k<=top;k++) if(k!=1) idx[k]=D++;
    // columns: monomials of H^0(mO): pole orders 0,2..m
    vector<int> cols; for(int k=0;k<=m;k++) if(k!=1) cols.push_back(k);
    int C = cols.size();
    // product u*f expressed as vector over monomials of H^0(topO)
    // rows u: 0 -> 1, 1 -> x (pole 2), 2 -> y (pole 3)
    vector<vector<vector<int>>> prod(3, vector<vector<int>>(C, vector<int>(D,0)));
    for(int j=0;j<C;j++){
        int k = cols[j];
        bool isY = (k%2==1); int i = isY ? (k-3)/2 : k/2; // f = x^i or x^i y
        prod[0][j][idx[k]] = 1;
        prod[1][j][idx[k+2]] = 1;               // x*f
        if(!isY) prod[2][j][idx[2*i+3]] = 1;     // y*x^i = x^i y
        else { // y * x^i y = x^{i+3} + A x^{i+1} + B x^i
            prod[2][j][idx[2*(i+3)]] = md(prod[2][j][idx[2*(i+3)]]+1);
            prod[2][j][idx[2*(i+1)]] = md(prod[2][j][idx[2*(i+1)]]+A);
            prod[2][j][idx[2*i]] = md(prod[2][j][idx[2*i]]+B);
        }
    }
    // count E(F_p)
    long long nE = 1;
    for(int x=0;x<p;x++) for(int y=0;y<p;y++) if(md((long long)y*y - ((long long)x*x%p*x + (long long)A*x + B))==0) nE++;
    // enumerate projective z in P^{D-1}(F_p)
    long long cnt=0, bad=0;
    vector<int> z(D);
    for(int lead=0; lead<D; lead++){
        long long tot=1; for(int t=lead+1;t<D;t++) tot*=p;
        for(long long c=0;c<tot;c++){
            for(int t=0;t<lead;t++) z[t]=0; z[lead]=1;
            long long cc=c; for(int t=lead+1;t<D;t++){ z[t]=cc%p; cc/=p; }
            int M[3][32];
            for(int u=0;u<3;u++) for(int j=0;j<C;j++){ long long s=0; for(int t=0;t<D;t++) if(prod[u][j][t]) s+= (long long)prod[u][j][t]*z[t]; M[u][j]=md(s);}
            bool r1=true;
            for(int u=0;u<3&&r1;u++) for(int v=u+1;v<3&&r1;v++) for(int j=0;j<C&&r1;j++) for(int k=j+1;k<C&&r1;k++)
                if(md((long long)M[u][j]*M[v][k]-(long long)M[u][k]*M[v][j])!=0) r1=false;
            if(!r1) continue;
            cnt++;
            // check evaluation functional: if z(1)!=0 (lead==0) then z(mono)=mono(q,s); else z must be top coordinate only
            if(lead==0){
                int q=z[idx[2]], s=z[idx[3]];
                bool ok = md((long long)s*s - ((long long)q*q%p*q + (long long)A*q + B))==0;
                for(int k=0;k<=top&&ok;k++) if(k!=1){ bool isY=(k%2==1); int i=isY?(k-3)/2:k/2; long long v=1; for(int e=0;e<i;e++) v=v*q%p; if(isY) v=v*s%p; if(md(v)!=z[idx[k]]) ok=false; }
                if(!ok) bad++;
            } else { if(lead!=D-1) bad++; }
        }
    }
    printf("p=%d a=%d b=%d m=%d  #rank-one points=%lld  #E(F_p)=%lld  non-evaluation=%lld\n", p,A,B,m,cnt,nE,bad);
}

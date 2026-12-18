// Brute-force subrank over F_2: does T (n1 x n2 x n3, 0/1) restrict to the unit tensor <r>?
// Enumerate A (r x n1) and B (r x n2); then solve for each row of C by linear algebra over F_2.
// Usage: subrank_f2 r n1 n2 n3 then list of triples i j k (0-based) terminated by EOF.
#include <cstdio>
#include <cstdint>
#include <vector>
using namespace std;
int n1,n2,n3,r;
vector<int> T; // T[(i*n2+j)*n3+k]
// solve linear system over F2: rows given as bitmask of n3 vars + rhs bit (bit n3). return true if solvable
bool solvable(vector<uint32_t> rows){
    int m=rows.size(); int rank=0;
    for(int c=0;c<n3 && rank<m;c++){
        int p=-1; for(int i=rank;i<m;i++) if(rows[i]>>c&1){p=i;break;}
        if(p<0) continue; swap(rows[p],rows[rank]);
        for(int i=0;i<m;i++) if(i!=rank && (rows[i]>>c&1)) rows[i]^=rows[rank];
        rank++;
    }
    for(int i=rank;i<m;i++) if(rows[i]==(1u<<n3)) return false;
    return true;
}
int main(int argc,char**argv){
    if(scanf("%d %d %d %d",&r,&n1,&n2,&n3)!=4) return 1;
    T.assign(n1*n2*n3,0); int i,j,k;
    while(scanf("%d %d %d",&i,&j,&k)==3) T[(i*n2+j)*n3+k]^=1;
    uint64_t NA=1ull<<(r*n1), NB=1ull<<(r*n2);
    vector<int> M(r*n2*n3); // slices after A: M[l][j][k]
    for(uint64_t a=0;a<NA;a++){
        // A row l = bits l*n1..; require rows nonzero
        bool ok=true; for(int l=0;l<r;l++) if(((a>>(l*n1))&((1u<<n1)-1))==0) ok=false;
        if(!ok) continue;
        for(int l=0;l<r;l++) for(int jj=0;jj<n2;jj++) for(int kk=0;kk<n3;kk++){
            int s=0; for(int ii=0;ii<n1;ii++) if(a>>(l*n1+ii)&1) s^=T[(ii*n2+jj)*n3+kk];
            M[(l*n2+jj)*n3+kk]=s; }
        for(uint64_t b=0;b<NB;b++){
            bool okb=true; for(int l=0;l<r;l++) if(((b>>(l*n2))&((1u<<n2)-1))==0) okb=false;
            if(!okb) continue;
            // functionals f[l][m] (vector over k) = b_m^T S_l
            vector<uint32_t> f(r*r);
            for(int l=0;l<r;l++) for(int m=0;m<r;m++){
                uint32_t v=0; for(int kk=0;kk<n3;kk++){int s=0; for(int jj=0;jj<n2;jj++) if(b>>(m*n2+jj)&1) s^=M[(l*n2+jj)*n3+kk]; if(s) v|=1u<<kk;}
                f[l*r+m]=v; }
            bool all=true;
            for(int mp=0;mp<r && all;mp++){
                vector<uint32_t> rows;
                for(int l=0;l<r;l++) for(int m=0;m<r;m++){ uint32_t rhs=(l==m&&m==mp)?1u:0u; rows.push_back(f[l*r+m]|(rhs<<n3)); }
                if(!solvable(rows)) all=false;
            }
            if(all){ printf("YES subrank>=%d  A=%llx B=%llx\n",r,(unsigned long long)a,(unsigned long long)b); return 0; }
        }
    }
    printf("NO subrank<%d over F2\n",r); return 0;
}

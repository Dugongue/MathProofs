// Exact check of the fourteen-block covering numbers F(k) for large k.
// F(k) = max number of points covered by 14 blocks of size <= k, every pair of points in a common block.
// Reduction (see README): for large k every optimum, and every solution with N >= floor(23k/7)-1,
// has all its patterns compatible with one Barker copy B. Price identity:
//   21*N + sum_extras (c(P)-21) + sum_v p_v s_v = 69 k,
// and the Barker multiplicities are m_B = k m^B/21 - M^{-1}(s + x)  (x = extra load vector).
// Integrality <=> u = s + x  ==  k*1  (mod M Z^14).
// All arithmetic is integer / exact rational.
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
typedef __int128 LL;

static const int NV = 14;
int Bm[NV] = {7680, 2209, 4152, 4544, 804, 2132, 1122, 1164, 9489, 658, 2314, 8777, 12295, 10400};
int price[NV];

struct Fr { LL n, d; };
LL gcdl(LL a, LL b){ if(a<0)a=-a; if(b<0)b=-b; while(b){LL t=a%b;a=b;b=t;} return a; }
Fr mk(LL n, LL d){ if(d<0){n=-n;d=-d;} LL g=gcdl(n,d); if(g==0) g=1; return {n/g,d/g}; }
Fr sub(Fr a, Fr b){ return mk(a.n*b.d-b.n*a.d, a.d*b.d); }
Fr mul(Fr a, Fr b){ return mk(a.n*b.n, a.d*b.d); }
Fr dv(Fr a, Fr b){ return mk(a.n*b.d, a.d*b.n); }

ll D;               // common denominator of M^{-1}
ll adjM[NV][NV];    // D * M^{-1}, integer

typedef array<int,NV> Res;
Res resid(const array<int,NV>& u){ // (D * M^{-1} u) mod D
    Res r; for(int i=0;i<NV;i++){ ll s=0; for(int j=0;j<NV;j++) s += adjM[i][j]*u[j]; s%=D; if(s<0)s+=D; r[i]=(int)s; } return r; }
Res addR(Res a, Res b){ for(int i=0;i<NV;i++){ a[i]=(int)((a[i]+b[i])%D);} return a; }
Res negR(Res a){ for(int i=0;i<NV;i++){ a[i]=(int)((D-a[i])%D);} return a; }
Res scal(Res a, ll k){ for(int i=0;i<NV;i++){ a[i]=(int)(((ll)a[i]*k)%D);} return a; }
struct RH { size_t operator()(const Res& r) const { size_t h=1469598103934665603ULL; for(int x: r){ h^=(size_t)x; h*=1099511628211ULL;} return h; } };

vector<int> comp;      // compatible non-Barker masks
vector<int> compCost;  // c(P) - 21
int cmask(int m){ int c=0; for(int v=0;v<NV;v++) if(m>>v&1) c+=price[v]; return c; }

// slack residues by budget R: map residue -> one witness slack vector
vector<unordered_map<Res,array<int,NV>,RH>> slackRes;
void enumSlack(int v, int R, int maxR, array<int,NV>& s){
    if(v==NV){ Res r=resid(s); if(!slackRes[R].count(r)) slackRes[R][r]=s; return; }
    for(int a=0; R + a*price[v] <= maxR; a++){ s[v]=a; enumSlack(v+1, R+a*price[v], maxR, s); }
    s[v]=0;
}

// DFS over multisets of extras
Res target; int budgetG; bool found; vector<int> chosen, witnessExtras; array<int,NV> witnessSlack;
ll leaves;
int maxExtrasG;
void dfs(int start, int used, array<int,NV>& x){
    // leaf test with current extras
    leaves++;
    int R = budgetG - used;
    Res need = addR(target, negR(resid(x)));
    auto it = slackRes[R].find(need);
    if(it!=slackRes[R].end()){ found=true; witnessExtras=chosen; witnessSlack=it->second; return; }
    if((int)chosen.size()>=maxExtrasG) return;
    for(int i=start;i<(int)comp.size();i++){
        if(used + compCost[i] > budgetG) continue;
        bool ok=true; for(int j: chosen) if(!(comp[i] & comp[j])){ ok=false; break; }
        if(!ok) continue;
        chosen.push_back(i); for(int v=0;v<NV;v++) if(comp[i]>>v&1) x[v]++;
        dfs(i, used+compCost[i], x);
        for(int v=0;v<NV;v++) if(comp[i]>>v&1) x[v]--; chosen.pop_back();
        if(found) return;
    }
}

ll mBg[NV];
// smallest k == k0 (mod 21) at which the witness (extras, slack) gives nonnegative integral Barker multiplicities
int threshold(int k0){
    array<int,NV> u = witnessSlack;
    for(int i: witnessExtras) for(int v=0;v<NV;v++) if(comp[i]>>v&1) u[v]++;
    for(int k=k0; k<=100000; k+=21){
        if(k==0) continue;
        bool ok=true;
        for(int i=0;i<NV;i++){ ll num = (ll)k*mBg[i]*(D/21); ll au=0; for(int j=0;j<NV;j++) au+=adjM[i][j]*u[j];
            ll m = num - au; if(m % D){ printf("[nonintegral!]"); return -1; } if(m<0){ ok=false; break; } }
        if(ok) return k;
    }
    return -1;
}
int main(int argc, char** argv){
    // Barker data checks
    for(int i=0;i<NV;i++) for(int j=0;j<NV;j++) if(!(Bm[i]&Bm[j])){ printf("not intersecting\n"); return 1; }
    for(int v=0;v<NV;v++) price[v]=5; price[0]=price[13]=3; price[5]=price[7]=price[11]=6;
    int ps=0; for(int v=0;v<NV;v++) ps+=price[v]; printf("price total %d\n", ps);
    for(int j=0;j<NV;j++) if(cmask(Bm[j])!=21){ printf("Barker price != 21\n"); return 1; }
    // M[v][j] = [v in B_j]; invert exactly
    Fr A[NV][2*NV];
    for(int v=0;v<NV;v++) for(int j=0;j<2*NV;j++){ if(j<NV) A[v][j]=mk((Bm[j]>>v)&1,1); else A[v][j]=mk(j-NV==v,1); }
    for(int c=0;c<NV;c++){
        int p=-1; for(int r=c;r<NV;r++) if(A[r][c].n!=0){p=r;break;} if(p<0){printf("singular\n");return 1;}
        for(int j=0;j<2*NV;j++) swap(A[c][j],A[p][j]);
        Fr piv=A[c][c]; for(int j=0;j<2*NV;j++) A[c][j]=dv(A[c][j],piv);
        for(int r=0;r<NV;r++) if(r!=c && A[r][c].n!=0){ Fr f=A[r][c]; for(int j=0;j<2*NV;j++) A[r][j]=sub(A[r][j],mul(f,A[c][j])); }
    }
    LL L=1; for(int i=0;i<NV;i++) for(int j=0;j<NV;j++){ LL d=A[i][NV+j].d; L = L/gcdl(L,d)*d; }
    D=(ll)L; printf("common denominator of M^-1: %lld\n", D);
    for(int i=0;i<NV;i++) for(int j=0;j<NV;j++) adjM[i][j]=(ll)(A[i][NV+j].n*(L/A[i][NV+j].d));
    // m^B = M^{-1} (21*1)
    printf("Barker multiplicities:");
    ll mB[NV];
    for(int i=0;i<NV;i++){ ll s=0; for(int j=0;j<NV;j++) s+=adjM[i][j]*21; if(s%D){printf(" nonint\n");return 1;} mB[i]=s/D; mBg[i]=mB[i]; printf(" %lld",mB[i]); }
    ll tot=0; for(int i=0;i<NV;i++) tot+=mB[i]; printf("  total %lld\n", tot);
    // compatible masks
    int nComp=0, minExtra=1000; map<int,int> costHist;
    for(int m=1;m<(1<<NV);m++){
        bool ok=true; for(int j=0;j<NV;j++) if(!(m&Bm[j])){ok=false;break;} if(!ok) continue; nComp++;
        bool isB=false; for(int j=0;j<NV;j++) if(m==Bm[j]) isB=true;
        int c=cmask(m); if(isB) continue;
        if(c<21){ printf("price violation\n"); return 1; }
        minExtra=min(minExtra,c); costHist[c-21]++;
        if(c-21<=39){ comp.push_back(m); compCost.push_back(c-21); }
    }
    printf("compatible masks %d, min non-Barker price %d\n", nComp, minExtra);
    printf("extra cost histogram (c-21:count) up to 18:"); for(auto& kv: costHist) if(kv.first<=18) printf(" %d:%d",kv.first,kv.second); printf("\n");
    // order of the all-ones residue
    array<int,NV> one; one.fill(1); Res r1=resid(one);
    for(int k=1;k<=200;k++){ Res z=scal(r1,k); bool zero=true; for(int x: z) if(x) zero=false; if(zero){ printf("order of 1 in Z^14/MZ^14: %d\n",k); break; } }
    int maxR=45;
    slackRes.assign(maxR+1, {});
    array<int,NV> s; s.fill(0); enumSlack(0,0,maxR,s);
    if(argc>3){ int k0=atoi(argv[1]); budgetG=atoi(argv[2]); maxExtrasG=atoi(argv[3]); target=scal(r1,k0); found=false; chosen.clear(); leaves=0; array<int,NV> x; x.fill(0); dfs(0,0,x); printf("single: k0=%d budget=%d maxExtras=%d -> %s leaves=%lld", k0, budgetG, maxExtrasG, found?"YES":"NO", leaves); if(found){ printf("  extras:"); for(int i: witnessExtras) printf(" %d(c+%d)",comp[i],compCost[i]); printf(" slack:"); for(int v=0;v<NV;v++) printf("%d,",witnessSlack[v]); printf("  valid from k=%d", threshold(k0)); } printf("\n"); return 0; }
    // ---- upper-bound test: can N = floor(23k/7) be attained, k mod 21 = k0 ? exhaustive ----
    printf("\nk mod 21 | t=2k mod 7 | floor attainable? (exhaustive over extras with total cost<=3t) | leaves\n");
    vector<int> excluded;
    for(int k0=0;k0<21;k0++){
        int t=(2*k0)%7; budgetG=3*t; target=scal(r1,k0); found=false; chosen.clear(); leaves=0; maxExtrasG=100;
        array<int,NV> x; x.fill(0); dfs(0,0,x);
        printf("  %2d | %d | %s | %lld", k0, t, found?"YES":"NO", leaves);
        if(found){ printf("  extras:"); for(int i: witnessExtras) printf(" %d(c+%d)",comp[i],compCost[i]); printf(" slack:"); for(int v=0;v<NV;v++) printf("%d,",witnessSlack[v]); printf("  valid from k=%d", threshold(k0)); }
        printf("\n");
        if(!found) excluded.push_back(k0);
    }
    printf("excluded residues:"); for(int e: excluded) printf(" %d",e); printf("\n");
    // ---- floor-1 attainability in excluded classes (existence search) ----
    printf("\nfloor-1 attainable in excluded classes? budget 3t+21\n");
    for(int k0: excluded){
        int t=(2*k0)%7; budgetG=3*t+21; target=scal(r1,k0); found=false; chosen.clear(); leaves=0; maxExtrasG=4;
        array<int,NV> x; x.fill(0); dfs(0,0,x);
        printf("  %2d | %s", k0, found?"YES":"not found with <=4 extras");
        if(found){ printf("  extras:"); for(int i: witnessExtras) printf(" %d(c+%d)",comp[i],compCost[i]); printf(" slack:"); for(int v=0;v<NV;v++) printf("%d,",witnessSlack[v]); printf("  valid from k=%d", threshold(k0)); }
        printf("\n");
    }
    return 0;
}

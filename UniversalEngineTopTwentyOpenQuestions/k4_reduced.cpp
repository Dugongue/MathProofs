// Anisotropic K_4 over F_3: is there a 9-product division-free algorithm for the six
// dot products q_ab = x_a x_b + y_a y_b (1 <= a < b <= 4)?
//
// Reduction used (proved in AnisotropicDotProductsKernelsAndDivisionEdgeDeterminants.md, section Q17):
//  If W (dim 9, over F_3) is spanned by 9 products and contains Y = span{q_ab}, then the
//  restriction R of W (x) F_9 to Omega = { z_a = t_a (1,i) } is a 3-dimensional space of
//  quadrics in t over F_9, spanned by the restricted products alpha_j beta_j, and the common
//  zero set of R in P^3 is finite and contained in the 16-point set
//      Acal = { e_a } u { e_a + i e_b, e_a - i e_b : a < b }.
//  Hence R has a basis of three restricted products pi_1, pi_2, pi_3 (pairs of planes) such
//  that for each of the 8 choices of one plane from each pair, the three planes are linearly
//  independent and meet in a point of Acal.
//
// Stage 1 enumerates all such triples (first pair up to the symmetry group G of Acal:
//  coordinate permutations, coordinate sign changes, Frobenius), and collects the nets R.
// Stage 2, for each net R, lists every real product L*M over F_3 whose restriction lies in R,
//  and tests whether nine of them span a 9-dimensional space containing Y.
#include <bits/stdc++.h>
using namespace std;

// ---------- F_9 = F_3[i], element a + b i encoded as a + 3b ----------
int MUL[9][9], ADD[9][9], NEG[9], INV[9], CONJ[9];
int f3(int x){ return ((x%3)+3)%3; }
void initF9(){
    for(int u=0;u<9;++u) for(int v=0;v<9;++v){
        int a=u%3,b=u/3,c=v%3,d=v/3;
        ADD[u][v]=f3(a+c)+3*f3(b+d);
        MUL[u][v]=f3(a*c-b*d)+3*f3(a*d+b*c);
    }
    for(int u=0;u<9;++u){ NEG[u]=f3(-(u%3))+3*f3(-(u/3)); CONJ[u]=(u%3)+3*f3(-(u/3)); INV[u]=-1;
        for(int v=0;v<9;++v) if(MUL[u][v]==1) INV[u]=v; }
}
const int I9=3; // i
typedef array<int,4> V4;

V4 normalize(V4 v){ int k=0; while(k<4 && v[k]==0) ++k; if(k==4) return v; int s=INV[v[k]]; for(int&x:v) x=MUL[x][s]; return v; }
int dot(const V4&a,const V4&b){ int s=0; for(int k=0;k<4;++k) s=ADD[s][MUL[a[k]][b[k]]]; return s; }

// rank of up to 4 vectors in F_9^4
int rank9(vector<V4> m){
    int r=0;
    for(int c=0;c<4 && r<(int)m.size();++c){
        int p=-1; for(int i=r;i<(int)m.size();++i) if(m[i][c]){p=i;break;}
        if(p<0) continue; swap(m[p],m[r]);
        int iv=INV[m[r][c]]; for(int&x:m[r]) x=MUL[x][iv];
        for(int i=0;i<(int)m.size();++i) if(i!=r && m[i][c]){ int f=m[i][c];
            for(int k=0;k<4;++k) m[i][k]=ADD[m[i][k]][NEG[MUL[f][m[r][k]]]]; }
        ++r;
    }
    return r;
}

// quadric in t: 10 coefficients, index of (a,b) a<=b
int QI[4][4];
typedef array<int,10> Q10;
Q10 prodq(const V4&a,const V4&b){ Q10 q{}; for(int x=0;x<4;++x) for(int y=x;y<4;++y){
    int c = (x==y)? MUL[a[x]][b[x]] : ADD[MUL[a[x]][b[y]]][MUL[a[y]][b[x]]]; q[QI[x][y]]=c; } return q; }

// RREF basis over F_9 for a subspace of F_9^10
struct Sub9 { vector<Q10> rows; vector<int> piv;
    bool reduce(Q10& v) const { for(size_t r=0;r<rows.size();++r){ int c=piv[r]; if(v[c]){ int f=v[c];
            for(int k=0;k<10;++k) v[k]=ADD[v[k]][NEG[MUL[f][rows[r][k]]]]; } }
        for(int k=0;k<10;++k) if(v[k]) return false; return true; }
    bool add(Q10 v){ if(reduce(v)) return false; int c=0; while(!v[c]) ++c; int iv=INV[v[c]]; for(int&x:v) x=MUL[x][iv];
        for(size_t r=0;r<rows.size();++r) if(rows[r][c]){ int f=rows[r][c]; for(int k=0;k<10;++k) rows[r][k]=ADD[rows[r][k]][NEG[MUL[f][v[k]]]]; }
        rows.push_back(v); piv.push_back(c);
        // keep sorted by pivot for canonical form
        vector<int> idx(rows.size()); iota(idx.begin(),idx.end(),0); sort(idx.begin(),idx.end(),[&](int a,int b){return piv[a]<piv[b];});
        vector<Q10> r2; vector<int> p2; for(int i:idx){ r2.push_back(rows[i]); p2.push_back(piv[i]); } rows=r2; piv=p2; return true; }
    string key() const { string s; for(auto&r:rows) for(int x:r) s.push_back('0'+x); return s; }
};

// ---------- real side: F_3 polynomials in v0..v7 = x1..x4,y1..y4 ----------
typedef array<int,8> R8;
R8 realForm(const V4& al){ R8 L{}; for(int a=0;a<4;++a){ L[a]=al[a]%3; L[4+a]=al[a]/3; } return L; } // alpha_a = p_a + i q_a
int RI[8][8];
typedef array<int,36> P36;
P36 prodr(const R8&L,const R8&M){ P36 p{}; for(int x=0;x<8;++x) for(int y=x;y<8;++y){
    int c=(x==y)? f3(L[x]*M[x]) : f3(L[x]*M[y]+L[y]*M[x]); p[RI[x][y]]=c; } return p; }
struct Sub3 { vector<P36> rows; vector<int> piv;
    bool reduce(P36& v) const { for(size_t r=0;r<rows.size();++r){ int c=piv[r]; if(v[c]){ int f=v[c];
            for(int k=0;k<36;++k) v[k]=f3(v[k]-f*rows[r][k]); } }
        for(int k=0;k<36;++k) if(v[k]) return false; return true; }
    bool add(P36 v){ if(reduce(v)) return false; int c=0; while(!v[c]) ++c; int iv=(v[c]==1)?1:2; for(int&x:v) x=f3(x*iv);
        rows.push_back(v); piv.push_back(c); return true; }
    int dim() const { return rows.size(); }
};

// ---- main for k4_reduced.cpp: reduced base loci (8 distinct points of Acal) ----
// A 9-product algorithm whose net R has reduced base locus Z (8 distinct points) has
// R = I_2(Z), every product of the algorithm restricts to a pair of planes splitting Z
// into two coplanar 4-sets, and the real products all lie over such pairs.
int main(){
    setvbuf(stdout,NULL,_IONBF,0); initF9();
    { int k=0; for(int a=0;a<4;++a) for(int b=a;b<4;++b) QI[a][b]=QI[b][a]=k++; }
    { int k=0; for(int a=0;a<8;++a) for(int b=a;b<8;++b) RI[a][b]=RI[b][a]=k++; }
    vector<V4> A;
    for(int a=0;a<4;++a){ V4 e{}; e[a]=1; A.push_back(e); }
    for(int a=0;a<4;++a) for(int b=a+1;b<4;++b) for(int s=0;s<2;++s){ V4 e{}; e[a]=1; e[b]= s? NEG[I9]:I9; A.push_back(e); }
    int nA=A.size();
    // collinear triples
    auto rk=[&](vector<int> idx){ vector<V4> m; for(int i:idx) m.push_back(A[i]); return rank9(m); };
    vector<V4> planes; for(int m=1;m<6561;++m){ V4 v; int t=m; for(int k=0;k<4;++k){ v[k]=t%9; t/=9; } if(normalize(v)==v) planes.push_back(v); }
    int NP=planes.size();
    vector<int> pmask(NP,0); for(int p=0;p<NP;++p) for(int j=0;j<nA;++j) if(dot(planes[p],A[j])==0) pmask[p]|=1<<j;
    Sub3 Ysp; vector<P36> Yv;
    for(int a=0;a<4;++a) for(int b=a+1;b<4;++b){ P36 p{}; p[RI[a][b]]=1; p[RI[4+a][4+b]]=1; Yv.push_back(p); Ysp.add(p);}
    long long cand8=0, nets=0, spanned=0, withY=0, found=0;
    for(int Zm=0; Zm<(1<<nA); ++Zm){ if(__builtin_popcount(Zm)!=8) continue;
        vector<int> Z; for(int j=0;j<nA;++j) if(Zm>>j&1) Z.push_back(j);
        // no three collinear
        bool ok=true; for(int a=0;a<8&&ok;++a) for(int b=a+1;b<8&&ok;++b) for(int c=b+1;c<8&&ok;++c) if(rk({Z[a],Z[b],Z[c]})<3) ok=false;
        if(!ok) continue; ++cand8;
        // I_2(Z)
        Sub9 Ev; // evaluation functionals as rows; I_2 = kernel. compute kernel dimension = 10 - rank
        for(int j:Z){ Q10 r{}; const V4& p=A[j]; for(int x=0;x<4;++x) for(int y=x;y<4;++y) r[QI[x][y]]=MUL[p[x]][p[y]]; Ev.add(r); }
        int dimI=10-(int)Ev.rows.size(); if(dimI!=3) continue; ++nets;
        // products: partitions of Z into two coplanar 4-sets
        vector<pair<int,int>> prs;
        for(int p=0;p<NP;++p){ int c=__builtin_popcount(pmask[p]&Zm); if(c!=4) continue;
            int rest=Zm&~pmask[p];
            for(int q=p+1;q<NP;++q) if((pmask[q]&Zm)==rest) prs.push_back({p,q}); }
        // span check over F_9 and finiteness via a basis triple
        Sub9 S; vector<int> basis; for(size_t t=0;t<prs.size();++t) if(S.add(prodq(planes[prs[t].first],planes[prs[t].second]))) basis.push_back(t);
        if(S.rows.size()<3) continue;
        { int h[3][2]; for(int u=0;u<3;++u){ h[u][0]=prs[basis[u]].first; h[u][1]=prs[basis[u]].second; }
          bool fin=true; for(int x=0;x<2;++x) for(int y=0;y<2;++y) for(int z=0;z<2;++z) if(rank9({planes[h[0][x]],planes[h[1][y]],planes[h[2][z]]})<3) fin=false;
          if(!fin) continue; }
        ++spanned;
        // real products over these pairs
        vector<P36> T; set<P36> Ts; vector<pair<R8,R8>> TF;
        for(auto pq:prs){ vector<R8> Ls,Ms;
            for(int c: {1, I9, ADD[1][I9], ADD[1][NEG[I9]]}){ V4 a=planes[pq.first], b=planes[pq.second]; for(int&x:a) x=MUL[x][c]; for(int&x:b) x=MUL[x][c]; Ls.push_back(realForm(a)); Ms.push_back(realForm(b)); }
            for(auto&L:Ls) for(auto&M:Ms){ P36 Pn=prodr(L,M); int k=0; while(k<36&&!Pn[k]) ++k; if(k<36&&Pn[k]==2) for(int&x:Pn) x=f3(2*x); if(!Ts.count(Pn)){Ts.insert(Pn); T.push_back(Pn); TF.push_back({L,M});} } }
        Sub3 Sp; for(auto&P:T) Sp.add(P);
        bool hasY=true; for(auto y:Yv){ P36 t=y; if(!Sp.reduce(t)) hasY=false; }
        if(!hasY) continue; ++withY;
        int n=T.size(); bool here=false;
        for(int a=0;a<n&&!here;++a) for(int b=a+1;b<n&&!here;++b) for(int c=b+1;c<n&&!here;++c){
            Sub3 Wb=Ysp; if(!Wb.add(T[a])||!Wb.add(T[b])||!Wb.add(T[c])) continue;
            Sub3 Sq; vector<int> chosen; for(int q=0;q<n;++q){ P36 t=T[q]; if(Wb.reduce(t) && Sq.add(T[q])) chosen.push_back(q);} if(Sq.dim()==9){ here=true; if(!found){ printf("ALGORITHM (L | M over vars x1..x4 y1..y4):\n"); for(int q:chosen){ printf("  ("); for(int v=0;v<8;++v) printf("%d",TF[q].first[v]); printf(")*("); for(int v=0;v<8;++v) printf("%d",TF[q].second[v]); printf(")\n"); } } } }
        if(here){ ++found; printf("FOUND: Z mask %d\n", Zm); }
    }
    printf("8-subsets of Acal with no 3 collinear: %lld; with dim I_2 = 3: %lld; spanned by products with finite base locus: %lld; real products span Y: %lld; 9-product algorithms: %lld\n", cand8, nets, spanned, withY, found);
    return 0;
}

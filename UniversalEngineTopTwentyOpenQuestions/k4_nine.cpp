// Verifies over Z the nine-product formula for the six dot products of four plane vectors
// (AnisotropicDotProductsKernelsAndDivisionEdgeDeterminants.md, Theorem Q17-B). Polynomials in x1..x4, y1..y4 are stored as integer
// coefficient arrays over the 36 monomials v_i v_j (i <= j), v = (x1..x4, y1..y4).
#include <bits/stdc++.h>
using namespace std;
typedef array<long long,36> P;
int RI[8][8];
P prod(const array<int,8>&L,const array<int,8>&M){ P p{}; for(int i=0;i<8;++i) for(int j=0;j<8;++j) p[RI[i][j]]+= (long long)L[i]*M[j]; return p; }
P lin(const vector<pair<long long,P>>& t){ P r{}; for(auto&c:t) for(int k=0;k<36;++k) r[k]+=c.first*c.second[k]; return r; }
int main(){
    { int k=0; for(int a=0;a<8;++a) for(int b=a;b<8;++b) RI[a][b]=RI[b][a]=k++; }
    auto X=[&](int a){ array<int,8> v{}; v[a-1]=1; return v; };
    auto Yv=[&](int a){ array<int,8> v{}; v[4+a-1]=1; return v; };
    // products 1-4
    P m12x=prod(X(1),X(2)), m12y=prod(Yv(1),Yv(2)), m34x=prod(X(3),X(4)), m34y=prod(Yv(3),Yv(4));
    // eta = (1,1,-1,-1); sign vectors eps = (1,e2,e3,e4)
    int E[5][3]={{1,1,1},{1,1,-1},{1,-1,1},{-1,1,1},{-1,1,-1}};
    int eta[4]={1,1,-1,-1};
    vector<P> D(5);
    for(int k=0;k<5;++k){ int eps[4]={1,E[k][0],E[k][1],E[k][2]}; array<int,8> L{},M{};
        for(int a=0;a<4;++a){ L[a]=eps[a]; M[a]=eps[a]; L[4+a]=eps[a]*eta[a]; M[4+a]=-eps[a]*eta[a]; }
        D[k]=prod(L,M);
        printf("D%d = (", k+1); for(int a=0;a<8;++a) printf("%+d",L[a]); printf(") * ("); for(int a=0;a<8;++a) printf("%+d",M[a]); printf(")\n"); }
    // r12 = x1x2 - y1y2, r34 = x3x4 - y3y4; G_k = D_k - 2 e1e2 r12 - 2 e3e4 r34
    P r12=lin({{1,m12x},{-1,m12y}}), r34=lin({{1,m34x},{-1,m34y}});
    vector<P> G(5);
    for(int k=0;k<5;++k){ int e2=E[k][0],e3=E[k][1],e4=E[k][2]; G[k]=lin({{1,D[k]},{-2*e2,r12},{-2*e3*e4,r34}}); }
    // 8*q14 = (G4-G2)+(G1-G5);  8*q23 = (G1-G5)-(G4-G2);  8*q24 = 2(G1-G2) - 8 q14;  8*q13 = 2(G1-G3) - 8 q23
    P q14x8=lin({{1,G[3]},{-1,G[1]},{1,G[0]},{-1,G[4]}});
    P q23x8=lin({{1,G[0]},{-1,G[4]},{-1,G[3]},{1,G[1]}});
    P q24x8=lin({{2,G[0]},{-2,G[1]},{-1,q14x8}});
    P q13x8=lin({{2,G[0]},{-2,G[2]},{-1,q23x8}});
    auto target=[&](int a,int b){ return lin({{8,prod(X(a),X(b))},{8,prod(Yv(a),Yv(b))}}); };
    bool ok = q14x8==target(1,4) && q23x8==target(2,3) && q24x8==target(2,4) && q13x8==target(1,3)
           && lin({{1,m12x},{1,m12y}})==lin({{1,prod(X(1),X(2))},{1,prod(Yv(1),Yv(2))}});
    printf("identities 8*q13, 8*q14, 8*q23, 8*q24 over Z, q12 = x1x2+y1y2, q34 = x3x4+y3y4: %s\n", ok?"VERIFIED":"FAILED");
    return ok?0:1;
}

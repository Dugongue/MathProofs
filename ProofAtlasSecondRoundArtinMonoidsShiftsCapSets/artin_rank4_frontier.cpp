// Enumeration-only: rank-4 connected Dynkin diagrams (complete Coxeter graphs, all
// labels finite) with labels in {2,...,LMAX}, up to relabelling of the 4 vertices,
// classified against the classes of Artin groups with a known solution to the word
// problem: spherical, affine, 2-dimensional, 3-free, cyclic type (Haettel-Huang),
// rank <= 3 pieces are not relevant here since the diagram is connected of rank 4.
// Prints the uncovered diagrams, and flags those that are "stars" (tripods).
#include <cstdio>
#include <cmath>
#include <vector>
#include <algorithm>
using namespace std;
static const int LMAX = 7;
static int L[4][4];
static double detk(vector<vector<double>> a){int n=a.size();double d=1;for(int i=0;i<n;i++){int p=i;for(int r=i+1;r<n;r++)if(fabs(a[r][i])>fabs(a[p][i]))p=r;if(fabs(a[p][i])<1e-12)return 0;if(p!=i){swap(a[p],a[i]);d=-d;}d*=a[i][i];for(int r=i+1;r<n;r++){double f=a[r][i]/a[i][i];for(int c=i;c<n;c++)a[r][c]-=f*a[i][c];}}return d;}
static vector<vector<double>> gram(const vector<int>&v){int n=v.size();vector<vector<double>> g(n,vector<double>(n));for(int i=0;i<n;i++)for(int j=0;j<n;j++)g[i][j]=(i==j)?1.0:-cos(3.14159265358979323846/L[v[i]][v[j]]);return g;}
// spherical: all leading principal minors > 0 (positive definite)
static bool spherical(const vector<int>&v){int n=v.size();auto g=gram(v);for(int k=1;k<=n;k++){vector<vector<double>> s(k,vector<double>(k));for(int i=0;i<k;i++)for(int j=0;j<k;j++)s[i][j]=g[i][j];if(detk(s)<=1e-9)return false;}return true;}
// affine (connected): det = 0 and every proper principal subset spherical
static bool affineConn(const vector<int>&v){auto g=gram(v);if(fabs(detk(g))>1e-9)return false;int n=v.size();for(int drop=0;drop<n;drop++){vector<int> w;for(int i=0;i<n;i++)if(i!=drop)w.push_back(v[i]);if(!spherical(w))return false;}return true;}
int main(){
  int total=0,unc=0;vector<int> seen;
  for(int a=2;a<=LMAX;a++)for(int b=2;b<=LMAX;b++)for(int c=2;c<=LMAX;c++)for(int d=2;d<=LMAX;d++)for(int e=2;e<=LMAX;e++)for(int f=2;f<=LMAX;f++){
    int lab[6]={a,b,c,d,e,f};// pairs 01 02 03 12 13 23
    // canonical form under S4
    int pr[6][2]={{0,1},{0,2},{0,3},{1,2},{1,3},{2,3}};
    int perm[4]={0,1,2,3};int best=1<<30;
    do{int M[4][4];for(int k=0;k<6;k++){M[perm[pr[k][0]]][perm[pr[k][1]]]=lab[k];M[perm[pr[k][1]]][perm[pr[k][0]]]=lab[k];}
       int code=0;for(int k=0;k<6;k++)code=code*10+M[pr[k][0]][pr[k][1]];best=min(best,code);}while(next_permutation(perm,perm+4));
    int code0=0;for(int k=0;k<6;k++)code0=code0*10+lab[k];if(code0!=best)continue;
    for(int k=0;k<6;k++){L[pr[k][0]][pr[k][1]]=lab[k];L[pr[k][1]][pr[k][0]]=lab[k];}
    for(int i=0;i<4;i++)L[i][i]=1;
    // connected Dynkin (edges with label>=3)
    int comp[4]={0,1,2,3};for(int it=0;it<4;it++)for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j&&L[i][j]>=3){int m=min(comp[i],comp[j]);comp[i]=comp[j]=m;}
    bool conn=true;for(int i=0;i<4;i++)if(comp[i]!=0)conn=false;if(!conn)continue;
    total++;
    vector<int> all={0,1,2,3};
    bool sph=spherical(all),aff=affineConn(all);
    bool twoD=true;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(spherical({i,j,k}))twoD=false;
    bool free3=true;for(int k=0;k<6;k++)if(lab[k]==3)free3=false;
    // cyclic type: Dynkin is a 4-cycle and all proper subsets spherical
    int deg[4]={0,0,0,0},ne=0;for(int k=0;k<6;k++)if(lab[k]>=3){deg[pr[k][0]]++;deg[pr[k][1]]++;ne++;}
    bool cyc=(ne==4);for(int i=0;i<4;i++)if(deg[i]!=2)cyc=false;
    if(cyc){for(int drop=0;drop<4;drop++){vector<int> w;for(int i=0;i<4;i++)if(i!=drop)w.push_back(i);if(!spherical(w))cyc=false;}}
    bool covered=sph||aff||twoD||free3||cyc;
    if(!covered){unc++;
      bool star=false;for(int i=0;i<4;i++)if(deg[i]==3&&ne==3)star=true;
      // locally reducible: only spherical triangles are 2-2-k
      bool lr=true;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(spherical({i,j,k})){int t=0;if(L[i][j]==2)t++;if(L[i][k]==2)t++;if(L[j][k]==2)t++;if(t<2)lr=false;}
      if(lab[0]+lab[1]+lab[2]+lab[3]+lab[4]+lab[5]<=24) printf("open: m01=%d m02=%d m03=%d m12=%d m13=%d m23=%d%s%s\n",a,b,c,d,e,f,star?" [tripod]":"",lr?" [locally reducible]":"");
    }
  }
  printf("connected rank-4 diagrams with labels <= %d: %d; not covered by spherical/affine/2-dim/3-free/cyclic: %d\n",LMAX,total,unc);
}

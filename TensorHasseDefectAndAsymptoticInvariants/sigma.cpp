// Numerical sanity check: sigma(Phi) = max_{P on Phi} min_i H(P_i)  (bits)
// via minimax: sigma = min_theta max_P sum_i theta_i H(P_i).
// Inner max: exponentiated-gradient ascent (concave objective). Outer: grid on the 2-simplex + refinement.
// Input: number of support triples m, then m lines "i j k" (labels arbitrary ints).
// Graph mode: "G nV nH nD E" then E lines "a b" with vertex ids 0..nV+nH+nD-1 (V first, then H, then D).
#include <cstdio>
#include <cmath>
#include <vector>
#include <map>
#include <string>
#include <algorithm>
#include <array>
#include <cstdlib>
using namespace std;
int m; vector<array<int,3>> phi; int dims[3];
double inner(const double th[3], vector<double>* Pout=nullptr){
    vector<double> P(m,1.0/m), g(m);
    vector<double> marg[3]; for(int i=0;i<3;i++) marg[i].assign(dims[i],0);
    double best=0;
    for(int it=0;it<6000;it++){
        for(int i=0;i<3;i++) fill(marg[i].begin(),marg[i].end(),0.0);
        for(int e=0;e<m;e++) for(int i=0;i<3;i++) marg[i][phi[e][i]]+=P[e];
        double val=0; for(int i=0;i<3;i++){double h=0; for(double x:marg[i]) if(x>0) h-=x*log2(x); val+=th[i]*h;}
        best=max(best,val);
        double gmax=-1e300;
        for(int e=0;e<m;e++){ double s=0; for(int i=0;i<3;i++) s+=th[i]*(-log2(marg[i][phi[e][i]])); g[e]=s; gmax=max(gmax,s);}
        double eta=0.5/(1+it*0.001); double Z=0;
        for(int e=0;e<m;e++){P[e]*=exp(eta*(g[e]-gmax)); Z+=P[e];}
        for(int e=0;e<m;e++){P[e]/=Z; if(P[e]<1e-300) P[e]=1e-300;}
    }
    if(Pout) *Pout=P;
    return best;
}
int main(int argc,char**argv){
    char mode[8]; if(scanf("%7s",mode)!=1) return 1;
    if(mode[0]=='G'){
        int nV,nH,nD,E; scanf("%d %d %d %d",&nV,&nH,&nD,&E);
        int col[1000]; int n=nV+nH+nD; for(int v=0;v<n;v++) col[v]= v<nV?0:(v<nV+nH?1:2);
        int priv[3]={n,n,n};
        for(int e=0;e<E;e++){int a,b; scanf("%d %d",&a,&b); array<int,3> t; int ca=col[a],cb=col[b]; if(ca==cb){printf("bad colouring\n");return 1;}
            t[ca]=a; t[cb]=b; int k=3-ca-cb; t[k]=priv[k]++; phi.push_back(t);}
    } else { m=atoi(mode); for(int e=0;e<m;e++){array<int,3> t; scanf("%d %d %d",&t[0],&t[1],&t[2]); phi.push_back(t);} }
    m=phi.size();
    // relabel each mode to 0..d-1
    for(int i=0;i<3;i++){ map<int,int> id; for(auto&t:phi){ if(!id.count(t[i])){int s=id.size(); id[t[i]]=s;} t[i]=id[t[i]]; } dims[i]=id.size(); }
    double bestv=1e9, bt[3];
    int G=30;
    for(int a=0;a<=G;a++) for(int b=0;a+b<=G;b++){ double th[3]={a/(double)G,b/(double)G,(G-a-b)/(double)G}; double v=inner(th); if(v<bestv){bestv=v; bt[0]=th[0];bt[1]=th[1];bt[2]=th[2];} }
    // local refinement
    double step=1.0/G;
    for(int r=0;r<12;r++){ step/=2; bool imp=true; while(imp){ imp=false; for(int d=0;d<6;d++){ double th[3]={bt[0],bt[1],bt[2]}; int i=d/2, j=(i+1+(d%2))%3; th[i]+=step; th[j]-=step; if(th[j]<0) continue; double v=inner(th); if(v<bestv-1e-12){bestv=v; bt[0]=th[0];bt[1]=th[1];bt[2]=th[2]; imp=true;} } } }
    printf("sigma=%.6f bits  2^sigma=%.6f  theta*=(%.4f,%.4f,%.4f)\n",bestv,pow(2,bestv),bt[0],bt[1],bt[2]);
}

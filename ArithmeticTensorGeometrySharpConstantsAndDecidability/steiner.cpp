// Enumeration-only check. Triangles normalised to half-perimeter 1.
// G_X(k) = min_P k|XP| + |PY| + |PZ| (weighted Fermat, weights k,1,1), exact via
// vertex optimality tests or the interior closed form.
// kappa(x) = min_X sup{k: G_X(k) < 1}. Report max over triangles.
#include <cstdio>
#include <cmath>
#include <algorithm>
struct V{double x,y;};
static V sub(V a,V b){return {a.x-b.x,a.y-b.y};}
static double nrm(V a){return std::hypot(a.x,a.y);}
static V unit(V a){double n=nrm(a);return {a.x/n,a.y/n};}
static double G(V A,V B,V C,double k){
  double AB=nrm(sub(B,A)),AC=nrm(sub(C,A)),BC=nrm(sub(C,B));
  V eAB=unit(sub(B,A)),eAC=unit(sub(C,A)),eBA=unit(sub(A,B)),eBC=unit(sub(C,B)),eCA=unit(sub(A,C)),eCB=unit(sub(B,C));
  if(nrm({eAB.x+eAC.x,eAB.y+eAC.y})<=k) return AB+AC;
  if(nrm({k*eBA.x+eBC.x,k*eBA.y+eBC.y})<=1) return k*AB+BC;
  if(nrm({k*eCA.x+eCB.x,k*eCA.y+eCB.y})<=1) return k*AC+BC;
  // interior: |k(M-A) + (sigma/2) n |BC||, n unit normal to BC away from A
  V M{(B.x+C.x)/2,(B.y+C.y)/2}; V d=sub(M,A); V t=unit(sub(C,B)); V n{-t.y,t.x};
  if(n.x*d.x+n.y*d.y<0){n.x=-n.x;n.y=-n.y;}
  double s=std::sqrt(4-k*k);
  V w{k*d.x+0.5*s*BC*n.x,k*d.y+0.5*s*BC*n.y};
  return nrm(w);
}
static double kap(V A,V B,V C){double lo=0,hi=2; if(G(A,B,C,0)>=1)return 0;
  for(int i=0;i<60;i++){double m=(lo+hi)/2;if(G(A,B,C,m)<1)lo=m;else hi=m;}return lo;}
static double tri(double x,double y,double &kA,double&kB,double&kC){
  double z=2-x-y; V B{0,0},C{x,0}; double ax=(z*z-y*y+x*x)/(2*x),ay2=z*z-ax*ax; if(ay2<0)ay2=0; V A{ax,std::sqrt(ay2)};
  kA=kap(A,B,C);kB=kap(B,C,A);kC=kap(C,A,B);return std::min({kA,kB,kC});}
int main(){
  double best=0,bx=0,by=0;int N=2000;
  for(int i=1;i<N;i++)for(int j=1;j<N;j++){double x=1.0*i/N,y=1.0*j/N,z=2-x-y;if(z<=0||z>0.999||x>0.999||y>0.999)continue;
    double a,b,c;double k=tri(x,y,a,b,c);if(k>best){best=k;bx=x;by=y;}}
  double a,b,c; tri(bx,by,a,b,c);
  printf("best kappa %.6f at sides x=%.4f y=%.4f z=%.4f  (per-vertex %.5f %.5f %.5f)\n",best,bx,by,2-bx-by,a,b,c);
  tri(2.0/3,2.0/3,a,b,c);printf("equilateral %.6f closed form %.6f\n",std::min({a,b,c}),(3*std::sqrt(3.0)-std::sqrt(7.0))/4);
  // also book packing value check: P=B route equals 1/2 on equilateral
}

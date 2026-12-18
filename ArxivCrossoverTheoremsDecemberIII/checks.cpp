// Sanity checks (enumeration only).
// (a) Kim-Tenie numerology: for 3<=n,d<=300, list pairs with floor(n/d) >= floor((n-1)/2),
//     and check d*(n-2q-2)>2 whenever q<floor((n-1)/2).
// (b) Ji-Payne: Poincare polynomials, tautological parts, Euler characteristics,
//     and the E-polynomial of H_c obtained by Poincare duality.
#include <cstdio>
#include <vector>
#include <map>
int main(){
  // (a)
  printf("Kim-Tenie pairs with q>=floor((n-1)/2):");
  int bad=0;
  for(int n=3;n<=300;n++)for(int d=3;d<=300;d++){
    int q=n/d; int h=(n-1)/2;
    if(q>=h) printf(" (%d,%d)",n,d);
    else { if(!(d*(n-2*q-2)>2)) bad++; if(!(n>=2*q+3)) bad++; }
  }
  printf("\ninequality failures among remaining pairs: %d\n",bad);
  // (b) weights: list of (degree k, weight w) of the graded pieces Q(-w/2) of H^k.
  std::vector<std::pair<int,int>> A4={{0,0},{2,2},{4,4},{6,6},{6,6},{8,8},{10,10},{12,12},{12,18}};
  std::vector<std::pair<int,int>> A5={{0,0},{2,2},{4,4},{6,6},{6,6},{8,8},{8,8},{10,10},{10,10},
    {12,12},{12,12},{14,14},{14,14},{15,30},{16,16},{18,18},{18,24},{20,20},{20,26},{20,30}};
  auto run=[&](const char* nm,std::vector<std::pair<int,int>>&H,int N,int g){
    std::map<int,int> P,E; int chi=0;
    for(auto&p:H){P[p.first]++; chi+=(p.first%2?-1:1);
      // H^k piece Q(-w/2) -> H_c^{2N-k} piece Q(w/2-N) = L^{N-w/2}, sign (-1)^k
      E[N-p.second/2]+=(p.first%2?-1:1);}
    printf("%s Poincare:",nm); for(auto&x:P) printf(" %d t^%d",x.second,x.first);
    printf("\n%s Euler char %d\n%s e_c:",nm,chi,nm);
    int ev=0; for(auto it=E.rbegin();it!=E.rend();++it){ if(it->second) printf(" %+d L^%d",it->second,it->first); ev+=it->second;}
    printf("   (at L=1: %d)\n",ev);
    // tautological Poincare prod_{i=1}^{g-1}(1+t^{2i})
    std::vector<int> T(1,1);
    for(int i=1;i<=g-1;i++){std::vector<int> U(T.size()+2*i,0);
      for(size_t a=0;a<T.size();a++){U[a]+=T[a];U[a+2*i]+=T[a];} T=U;}
    printf("%s tautological:",nm); for(size_t a=0;a<T.size();a++) if(T[a]) printf(" %d t^%zu",T[a],a); printf("\n");
  };
  run("A4",A4,10,4); run("A5",A5,15,5);
  return 0;
}

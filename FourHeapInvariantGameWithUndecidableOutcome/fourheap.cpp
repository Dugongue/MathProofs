// Sanity check for the four-heap invariant game built from a two-counter machine.
// Positions (S, S', C1, C2) with S+S' = k, plus the dead positions (0,0,C1,C2).
// Moves are the finite vector set M described in REPORT.md, Theorem 1.
// Retrograde analysis on the box C1,C2 <= B. A move leaving the box is treated as
// "unknown" (never certifies anything), so the computed P/N sets are sound subsets.
// Build: g++ -O2 -std=c++17 fourheap.cpp -o fourheap
#include <cstdio>
#include <vector>
#include <array>
#include <cstdint>
#include <string>
using namespace std;

struct Instr { int type; int c; int a; int b; }; // type 0 INC c -> a ; type 1 JZDEC c: pos->a zero->b ; type 2 HALT

struct Game {
  int N; long long k; vector<long long> code; // code[i] = 2^(i+1)
  vector<array<long long,4>> M;
};

// Build game from machine. Codes: machine state q -> index q; intermediates appended.
Game build(const vector<Instr>& P) {
  int nq = P.size();
  vector<array<int,3>> trans; // (from code, to code, kind) kind: 0 plain,1 inc c1,2 inc c2,3 dec c1,4 dec c2
  int next = nq;
  vector<int> zcode(nq,-1), zcounter(nq,-1);
  for (int q=0;q<nq;q++){
    const Instr& I=P[q];
    if(I.type==0){ int m=next++; trans.push_back({q,m,1+I.c}); trans.push_back({m,I.a,0}); }
    else if(I.type==1){ int pm=next++; trans.push_back({q,pm,3+I.c}); trans.push_back({pm,I.a,0});
      int z=next++; zcode[q]=z; zcounter[q]=I.c; trans.push_back({q,z,0}); trans.push_back({z,I.b,0}); }
  }
  Game G; G.N=next; G.k=1LL<<(next+1);
  for(int i=0;i<next;i++) G.code.push_back(1LL<<(i+1));
  for(auto&t:trans){ long long dv=G.code[t[1]]-G.code[t[0]]; array<long long,4> m={dv,-dv,0,0};
    if(t[2]==1) m[2]=1; if(t[2]==2) m[3]=1; if(t[2]==3) m[2]=-1; if(t[2]==4) m[3]=-1; G.M.push_back(m);}
  for(int q=0;q<nq;q++) if(zcode[q]>=0){ long long v=G.code[zcode[q]]; array<long long,4> m={-v,-(G.k-v),0,0}; m[2+zcounter[q]]=-1; G.M.push_back(m);} // challenge
  vector<char> isc(G.k+1,0); for(auto v:G.code) isc[v]=1;
  for(long long u=0;u<=G.k;u++) if(!isc[u]) G.M.push_back({-u,-(G.k-u),0,0}); // punish
  return G;
}

// outcome: 0 unknown/draw, 1 P (previous player wins), 2 N
vector<char> solve(const Game& G, int B, vector<char>& isdead_out){
  long long K=G.k; long long nS=K+1; long long W=(long long)(B+1)*(B+1);
  long long tot=(nS+1)*W; // index S in [0,K] for S+S'=K, plus slot nS for dead (0,0)
  auto idx=[&](long long s,int c1,int c2){return (s*(B+1)+c1)*(B+1)+c2;};
  vector<char> out(tot,0);
  // iterate to fixed point (finite box, monotone)
  bool ch=true; int it=0;
  while(ch){ ch=false; it++;
    for(long long s=0;s<=nS;s++) for(int c1=0;c1<=B;c1++) for(int c2=0;c2<=B;c2++){
      long long id=idx(s,c1,c2); if(out[id]) continue;
      long long S = (s==nS)?0:s, Sp=(s==nS)?0:K-s;
      bool anyP=false, allN=true, anyMove=false;
      for(auto&m:G.M){ long long a=S+m[0], b=Sp+m[1]; long long x=c1+m[2], y=c2+m[3];
        if(a<0||b<0||x<0||y<0) continue; anyMove=true;
        if(x>B||y>B){ allN=false; continue; }
        long long t; if(a==0&&b==0) t=idx(nS,x,y); else if(a+b==K) t=idx(a,x,y); else { allN=false; continue; }
        if(out[t]==1) anyP=true; if(out[t]!=2) allN=false; }
      if(anyP){out[id]=2;ch=true;} else if(allN){out[id]=1;ch=true;} // includes no-move => P
      (void)anyMove;
    }
  }
  return out;
}

int main(){
  // Machine A: move c1 into c2 then halt.  q0: JZDEC c1 pos->q1 zero->q2 ; q1: INC c2 -> q0 ; q2: HALT
  vector<Instr> A={{1,0,1,2},{0,1,0,0},{2,0,0,0}};
  // Machine B: never halts. q0: INC c1 -> q1 ; q1: JZDEC c1 pos->q0 zero->q2 ; q2: HALT
  vector<Instr> Bm={{0,0,1,0},{1,0,0,2},{2,0,0,0}};
  const char* names[2]={"A (halts)","B (loops)"};
  vector<Instr>* ms[2]={&A,&Bm};
  int Bx=6;
  for(int w=0;w<2;w++){
    Game G=build(*ms[w]); vector<char> dd; auto out=solve(G,Bx,dd);
    long long K=G.k; auto idx=[&](long long s,int c1,int c2){return (s*(Bx+1)+c1)*(Bx+1)+c2;};
    printf("Machine %s: codes=%d k=%lld |M|=%zu\n",names[w],G.N,K,G.M.size());
    for(int n=0;n<=4;n++){ char o=out[idx(G.code[0],n,0)]; printf("  start (q0,c1=%d,c2=0): %s\n",n,o==1?"P":o==2?"N":"undetermined"); }
    // every non-code S in (0,K) must be N
    long long bad=0; vector<char> isc(K+1,0); for(auto v:G.code) isc[v]=1;
    for(long long s=0;s<=K;s++) if(!isc[s]) for(int c1=0;c1<=Bx;c1++)for(int c2=0;c2<=Bx;c2++) if(out[idx(s,c1,c2)]!=2) bad++;
    printf("  non-code positions not N: %lld\n",bad);
  }
}

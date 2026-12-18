// Sanity check: binary-model highest weight space for margins (l, m, v) in a box.
// Prints dimension (should be g(l, m, v^t)) and minimum support over the kernel
// (exact for dim 1; for dim 2 over all projective combinations).
#include <bits/stdc++.h>
using namespace std;
typedef long long ll;
const ll P = 1000000007LL;
ll pw(ll a, ll e){ll r=1;a%=P;if(a<0)a+=P;while(e){if(e&1)r=r*a%P;a=a*a%P;e>>=1;}return r;}
int B[3]; vector<int> M[3]; int n, NC;
int cellid(int x,int y,int z){return (x*B[1]+y)*B[2]+z;}
vector<unsigned long long> tabs; map<unsigned long long,int> idx;
void gen(int c, int left, unsigned long long mask, array<vector<int>,3>& cnt){
  if(left==0){ for(int a=0;a<3;a++) for(int i=0;i<B[a];i++) if(cnt[a][i]!=M[a][i]) return; tabs.push_back(mask); return; }
  if(NC-c<left) return;
  int x=c/(B[1]*B[2]), y=(c/B[2])%B[1], z=c%B[2];
  if(cnt[0][x]<M[0][x]&&cnt[1][y]<M[1][y]&&cnt[2][z]<M[2][z]){
    cnt[0][x]++;cnt[1][y]++;cnt[2][z]++; gen(c+1,left-1,mask|(1ULL<<c),cnt); cnt[0][x]--;cnt[1][y]--;cnt[2][z]--; }
  gen(c+1,left,mask,cnt);
}
int main(int argc,char**argv){
  // args: three margins as comma lists, e.g. 2,2 2,2 2,2
  for(int a=0;a<3;a++){ string s=argv[1+a]; stringstream ss(s); string t; while(getline(ss,t,',')) M[a].push_back(stoi(t)); B[a]=M[a].size(); }
  n=0; for(int v:M[0]) n+=v; NC=B[0]*B[1]*B[2]; if(NC>64){puts("box too big");return 0;}
  array<vector<int>,3> cnt; for(int a=0;a<3;a++) cnt[a].assign(B[a],0);
  gen(0,n,0,cnt); int N=tabs.size(); for(int i=0;i<N;i++) idx[tabs[i]]=i;
  // rows: for each table T and each raise (axis a, level i<-i+1), image coefficient on target table
  map<pair<int,unsigned long long>, map<int,ll>> rows; // key (label, target mask) -> col->coef
  for(int j=0;j<N;j++){ unsigned long long T=tabs[j];
    for(int c=0;c<NC;c++) if(T>>c&1){ int co[3]={c/(B[1]*B[2]),(c/B[2])%B[1],c%B[2]};
      for(int a=0;a<3;a++) if(co[a]>0){ int d[3]={co[0],co[1],co[2]}; d[a]--; int c2=cellid(d[0],d[1],d[2]);
        if(T>>c2&1) continue; int lo=min(c,c2),hi=max(c,c2); int between=__builtin_popcountll(T & (((1ULL<<hi)-1) & ~((1ULL<<(lo+1))-1)));
        ll sg=(between&1)?P-1:1; unsigned long long T2=(T&~(1ULL<<c))|(1ULL<<c2);
        int label=a*64+co[a]; auto &r=rows[{label,T2}]; r[j]=(r[j]+sg)%P; } } }
  // dense elimination mod P
  vector<vector<ll>> A; for(auto &kv:rows){ vector<ll> v(N,0); for(auto &e:kv.second) v[e.first]=e.second; A.push_back(v);}
  int R=A.size(); vector<int> piv; int r=0; vector<int> pivcol(N,-1);
  for(int c=0;c<N&&r<R;c++){ int s=-1; for(int i=r;i<R;i++) if(A[i][c]){s=i;break;} if(s<0) continue; swap(A[s],A[r]);
    ll inv=pw(A[r][c],P-2); for(int k=0;k<N;k++) A[r][k]=A[r][k]*inv%P;
    for(int i=0;i<R;i++) if(i!=r&&A[i][c]){ ll f=A[i][c]; for(int k=0;k<N;k++) if(A[r][k]) A[i][k]=((A[i][k]-f*A[r][k])%P+P)%P; }
    pivcol[c]=r; r++; }
  vector<int> fr; for(int c=0;c<N;c++) if(pivcol[c]<0) fr.push_back(c);
  int g=fr.size(); printf("n=%d tables=%d dim=%d\n",n,N,g);
  vector<vector<ll>> K; for(int f:fr){ vector<ll> v(N,0); v[f]=1; for(int c=0;c<N;c++) if(pivcol[c]>=0) v[c]=(P-A[pivcol[c]][f])%P; K.push_back(v);}
  auto sup=[&](const vector<ll>&v){int s=0;for(ll x:v) if(x) s++; return s;};
  if(g==1) printf("support=%d\n",sup(K[0]));
  else if(g==2){ int best=sup(K[1]); for(int c=0;c<N;c++) if(K[1][c]){ ll t=(P-K[0][c])*pw(K[1][c],P-2)%P; vector<ll> w(N); for(int k=0;k<N;k++) w[k]=(K[0][k]+t*K[1][k])%P; best=min(best,sup(w)); }
    printf("min support=%d\n",best); }
  return 0; }

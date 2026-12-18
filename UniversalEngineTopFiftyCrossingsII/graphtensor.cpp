// Writes the graph tensor T_G of a properly 3-coloured graph (format of subrank_lm).
// Input (stdin): N M, then colours col[0..N-1] in {0,1,2}, then M edges u v.
// Mode of colour c holds the vertices of colour c and one private index per edge
// whose endpoints avoid colour c. Each edge contributes one entry equal to 1.
// Build: g++ -O2 -std=c++17 graphtensor.cpp -o graphtensor
#include <bits/stdc++.h>
using namespace std;
int main(){int N,M; cin>>N>>M; vector<int>col(N); for(auto&c:col)cin>>c;
 vector<pair<int,int>>E(M); for(auto&e:E)cin>>e.first>>e.second;
 int cnt[3]={0,0,0}; vector<int>idx(N); for(int v=0;v<N;v++)idx[v]=cnt[col[v]]++;
 vector<array<int,3>> out;
 for(auto&e:E){int u=e.first,v=e.second; if(col[u]==col[v]){cerr<<"improper\n";return 1;}
  int c=3-col[u]-col[v]; array<int,3> t; t[col[u]]=idx[u]; t[col[v]]=idx[v]; t[c]=cnt[c]++; out.push_back(t);}
 printf("%d %d %d %d\n",cnt[0],cnt[1],cnt[2],(int)out.size());
 for(auto&t:out)printf("%d %d %d\n",t[0],t[1],t[2]);}

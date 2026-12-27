#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
using Count = long long;
Count patterns[11][11][12][12], inventories, skeletons, admitted;
int corner[4][4], rows[4], cols[4], dataRow[14], r,c,k;
int pos(int i,int d) {return i<2?i:i+d;}
int bitcounts[2048];
int ones(int x) {return bitcounts[x];}
// Test gaps using one bit per optional break. A set bit inserts a blank line.
void check(){
    ++skeletons;
    int h=r+4,w=c+4,full=(1<<w)-1;
    for(int i=0;i<h;++i){
        int u=dataRow[i], near=(u<<1)|(u>>1);
        if(i)near|=dataRow[i-1];
        if(i+1<h)near|=dataRow[i+1];
        if(u&~near)return;
    }
    ++admitted;
    for(int gaps=0;gaps<(1<<(c+1));++gaps){
        int left=(full-1)&~(gaps<<2);
        int right=left>>1;
        // Determine the permitted pairs of row gaps for each retained row.
        int allowed[14]={};
        bool bad=false;
        for(int i=0;i<h;++i){
            int u=dataRow[i];
            int ok=(left&~(u^(u<<1))) | (right&~(u^(u>>1))) | ((gaps<<2|gaps<<1)&~u);
            for(int a=0;a<2;++a)for(int b=0;b<2;++b){
                int v=ok;
                if(i)v|=~(u^(a?0:dataRow[i-1]));
                if(i+1<h)v|=~(u^(b?0:dataRow[i+1]));
                if((v&full)==full)allowed[i]|=1<<(a+2*b);
            }
            if(!allowed[i]){bad=true;break;}
        }
        if(bad)continue;
        for(int g=0;g<(1<<(r+1));++g){
            int i=0;
            while(i<h && (allowed[i]&(1<<(((g<<2)>>i)&3))))++i;
            if(i==h)++patterns[r][c][ones(g)][ones(gaps)];
        }
    }
}
using Grid = array<int,14>;
vector<int> masks[11][11];
// Enumerate the four border strips parallel to one axis.
vector<Grid> allSides(int width,int totals[4], int center, bool vertical){
    vector<Grid> result;
    Grid v={};
    auto walk=[&](auto&& self,int line,int used)->void{
        if(line==4){
            if(width-ones(used)<=center)result.push_back(v);
            return;
        }
        for(int m:masks[width][totals[line]]){
            if(vertical){
                for(int i=0;i<width;++i)if((m>>i)&1)v[i+2]|=1<<pos(line,c);
            }else v[pos(line,r)]=m<<2;
            self(self,line+1,used|m);
            if(vertical)for(int i=0;i<width;++i)v[i+2]&=~(1<<pos(line,c));
        }
    };
    walk(walk,0,0);
    return result;
}
// Enumerate central cells in strictly increasing row-major order.
void middle(int start,int need,int usedRows,int usedCols){
    if(r-ones(usedRows)>need || c-ones(usedCols)>need)return;
    if(!need){check();return;}
    for(int t=start;t<=r*c-need;++t){
        int i=t/c,j=t%c;
        dataRow[i+2]|=1<<(j+2);
        middle(t+1,need-1,usedRows|(1<<i),usedCols|(1<<j));
        dataRow[i+2]&=~(1<<(j+2));
    }
}
// Try each possible number of retained inner rows and columns.
void layout(){
    ++inventories;
    int rr=k,cc=k;
    for(int i=0;i<4;++i){rr+=cols[i];cc+=rows[i];}
    assert(rr+cc<=10);
    for(r=0;r<=rr;++r)for(c=0;c<=cc;++c){
        if(k>r*c)continue;
        for(int i=0;i<4;++i)if(rows[i]>c || cols[i]>r)goto skip;
        {
            auto top=allSides(c,rows,k,false),side=allSides(r,cols,k,true);
            Grid base={};
            for(int i=0;i<4;++i)for(int j=0;j<4;++j)
                base[pos(i,r)]|=corner[i][j]<<pos(j,c);
            for(const auto& u:top)for(const auto& v:side){
                for(int i=0;i<r+4;++i)dataRow[i]=base[i]|u[i]|v[i];
                int a=0,b=0;
                for(int i=0;i<r;++i)if(v[i+2])a|=1<<i;
                for(int i=0;i<4;++i)b|=u[pos(i,r)]>>2;
                middle(0,k,a,b);
            }
        }
        skip:;
    }
}
// Solve the nine window equations given a corner mask and four strip totals.
void corners(int z){
    for(int i=0;i<4;++i)for(int j=0;j<4;++j)corner[i][j]=(z>>(4*i+j))&1;
    int rem=5;
    for(int i=0;i<2;++i)for(int j=0;j<2;++j){
        if(corner[i][j]+corner[i+2][j+2]!=corner[i+2][j]+corner[i][j+2])return;
        rem-=corner[i][j];
    }
    for(rows[0]=0;rows[0]<=rem;++rows[0])
    for(rows[1]=0;rows[1]<=rem-rows[0];++rows[1])
    for(cols[0]=0;cols[0]<=rem-rows[0]-rows[1];++cols[0])
    for(cols[1]=0;cols[1]<=rem-rows[0]-rows[1]-cols[0];++cols[1]){
        k=rem-rows[0]-rows[1]-cols[0]-cols[1];
        for(int i=0;i<2;++i){
            rows[i+2]=rows[i];cols[i+2]=cols[i];
            for(int j=0;j<2;++j){
                rows[i+2]+=corner[i][j]-corner[i+2][j];
                cols[i+2]+=corner[j][i]-corner[j][i+2];
            }
        }
        if(min({rows[2],rows[3],cols[2],cols[3]})>=0)layout();
    }
}
int main(){
    for(int i=1;i<2048;++i)bitcounts[i]=bitcounts[i/2]+i%2;
    for(int w=0;w<=10;++w)for(int m=0;m<(1<<w);++m)masks[w][ones(m)].push_back(m);
    for(int z=0;z<65536;++z)corners(z);
    cerr<<inventories<<" "<<skeletons<<" "<<admitted<<"\n";
    for(int i=0;i<=10;++i)for(int j=0;j<=10;++j)
    for(int u=0;u<=i+1;++u)for(int v=0;v<=j+1;++v)
      if(patterns[i][j][u][v])cout<<i<<" "<<j<<" "<<u<<" "<<v<<" "<<patterns[i][j][u][v]<<"\n";
}

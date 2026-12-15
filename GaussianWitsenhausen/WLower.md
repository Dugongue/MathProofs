# A four-point lower bound for the scalar Gaussian benchmark

For independent $X\sim N(0,25)$ and $V\sim N(0,1)$ the computer-assisted bound obtained here is

$$
 J_*=\inf_{f,g}\mathbb E[(f(X)-X)^2/25+(f(X)-g(f(X)+V))^2]>0.15618 .
$$

The infimum is over Borel policies. We build on [Gökhan Mergen, A Certified Lower Bound on the Optimal Cost of Witsenhausen's Counterexample, December 13 draft](https://www.gokhanmergen.com/agentic-information-theory/papers/witsenhausen-certified-lower-bound.pdf). That work reports 0.151612. We use its residue decomposition, neighboring binary losses, common rounding and overflow relaxation. We retain two further positive contributions, one from products of consecutive gaps and one from four observations of the source chain considered together. A sharper curvature estimate and a multiplicative correction allow direct midpoint integration. The calculation below starts from the Gaussian densities and does not import numerical tables from that work.

## 1. The finite chain

Use $h=1/80$, spacing $d=203h$, radius $n=9$. Write $x_i=r+id$, $w_i=\exp(-x_i^2/50)$ for $-n\le i\le n$. Drop the rest of the chain. Give the second controller the residue $r$ of $X$ modulo $d$, taken in $[-d/2,d/2]$. At a given residue minimize the unnormalized sum of weighted conditional costs, writing $s_i=x_i+u_i$ for the ordered intermediate states. We may restrict to ordered states. Indeed an optimal first response to a fixed continuous posterior decoder minimizes a coercive conditional objective, and adding the two comparisons for two inputs proves the ordering. Posterior replacement followed by this response cannot increase any pair's total cost.

Write $G(w)$ for that infimum on the chain. It is a concave, homogeneous and nondecreasing function of the weights, since it is an infimum of linear functions with nonnegative coefficients. Translating the grid translates the state and the decoder's input and output, so the set of possible coefficient vectors is independent of $r$. Reflection gives symmetry and hence
$$
 J_*\ge\frac{2}{5\sqrt{2\pi}}\int_0^{d/2}G(w(r))\,dr .
$$

At fixed observation $y$ put $W_i=w_i\phi(y-s_i)$, with $\phi$ the standard normal density, and let $t_i=s_{i+1}-s_i$. The optimal decoding loss density is the weighted variance. Expanding each pair distance as the sum of its intervening gaps gives the coefficient of $t_i^2$ as $\psi(\sum_{j\le i}W_j,\sum_{j>i}W_j)$ where $\psi(a,b)=ab/(a+b)$. The coefficient of $2t_{i-1}t_i$ is $(\sum_{j<i} W_j)(\sum_{j>i} W_j)/\sum_j W_j$. All other terms are nonnegative.

For a main link put $A=W_i,B=W_{i+1},U=W_{i-1},V'=W_{i+2}$ with missing terms zero. Lower bound the square coefficient by $\psi(A+U,B+V')$. Its parts are
$$
 \psi(A,B),\quad D_L=\frac{UB^2}{(A+B)(A+B+U)},\quad D_R=\frac{V'A^2}{(A+B)(A+B+V')},\quad M .
$$
Here $M$ is the rectangular mixed difference of $\psi$ from $(A,B)$ by $(U,V')$. It is nonnegative and increasing in either increment since $\psi_{ab}=2ab/(a+b)^3$. With $H=A+B$ it equals
$$
 \frac{UV'[2ABH+UB(B+2A)+V'A(A+2B)+UV'H]}
 {H(H+U)(H+V')(H+U+V')}.
$$
For the cross coefficient on the left use $C_L=UB/(U+A+B)$ by monotonicity in both outer sums. Its reflected version gives the identical cross term when the left gap is taken as the main link. We specify the allocation below to avoid counting it twice.

## 2. Rounding and the binary term

Round every $u_i$ to $h\lfloor u_i/h+Z\rfloor$ with the same uniform $Z\in[0,1)$. Both displacements and gaps are rounded without bias to neighboring multiples of $h$, since $d/h$ is integral. The errors have absolute value at most $h$ and variance at most $h^2/4$. In particular gaps remain nonnegative. Keep indices from $-360$ through $360$ and use a single overflow symbol otherwise. Charge overflow effort at $360h$ and drop every local loss involving its vertex.

For positive weights $a,b$, the binary loss $F(t)=t^2\int\psi(a\phi(y),b\phi(y-t))\,dy$ satisfies $|F''(t)|\le\sqrt{ab}$. Indeed with $\lambda=\log(a/b)/2$ it is
$$
 \frac{\sqrt{ab}}2\,t^2\int_{\mathbb R}
 \operatorname{sech}(\pi z)\cos(2\lambda z)\exp(-(1+4z^2)t^2/8)\,dz .
$$
Center the Gaussian at the midpoint and use the Fourier integral of $\operatorname{sech}(\pi z)$ at frequency $2x$, which equals $\operatorname{sech}x$. This identity follows by moving the contour up by $i$ and taking the residue at $i/2$. The weight integrates to one. The second derivative of $t^2 e^{-ct^2}/2$ equals $(1-5v+2v^2)e^{-v}$ at $v=ct^2$ and has absolute value at most one by checking zero and $(9\pm\sqrt{33})/4$. Differentiation is dominated on compact intervals. Taylor's theorem and $\sum_i\sqrt{w_iw_{i+1}}\le\sum_iw_i$ now bound the total expected excess of rounded effort and binary terms by
$$
 \epsilon_h\sum_i w_i,\qquad \epsilon_h=(1/100+1/8)h^2 .
$$

For the numerical integral of each binary term use midpoint cells of width $h$ from $-6$ to 6 relative to the link midpoint. For any positive integrand $p$ with $(\log p)''\ge-K$ on a cell of width $b_0$, its integral there is at least $b_0 p(\text{midpoint})(1-K b_0^2/24)$. Pair opposite offsets in the exponential tangent bound and use $e^{-x}\ge1-x$. For the binary term $K=1+t^2/4$, since the logarithmic curvature of a Gaussian mixture is $-1$ plus the posterior variance of its centers.


## 3. Triple corrections

Use observation coordinate $y$ relative to the left endpoint of the main link, increasing toward its right endpoint. Denote the true main and preceding gaps by $t,g$ and their rounded values by $x,z$. The densities $U,A,B$ have centers $-g,0,t$ respectively. Use the following two disjoint ranges for the rounded gaps.

* For $0\le z\le1.75$ and $3\le x\le9$, integrate $x^2D_L+2(z-h)_+(x-h)_+ C_L$ over $[0,7]$, with densities evaluated at rounded gaps.
* For $0\le z,x\le1.75$, integrate $(x-h)_+^2D_L+(z-h)_+(x-h)_+ C_L$ over $[-4,4]$.

Else use zero. Apply the reflected rule for $D_R$. The two small gaps use half of the cross term each. If one gap is large, only that orientation can charge the cross term. Even across all possible roundings of the same true gaps these alternatives cannot overlap. Use midpoint cells of width $0.05$ with
$$
 K=1+((x+z)^2+x^2)/4 .
$$
For $D_L$ this follows by logarithmic differentiation of its two mixture denominators, whose posterior variances are bounded by one fourth the squared spans. For $C_L$ only the larger span is needed.

Divide each result by $1+0.000157+0.000027 B_0^2$, with $B_0=16$ for small gaps and otherwise
$$
 B_0=\max(2x+z,21-2x+z)+0.06+2/(x-h).
$$

**Justification of the divisor.** For terms with reduced prefactors, first replace those prefactors by the corresponding true products, an upper bound. Consider separately $p=D_L,C_L$ as functions of the gaps at fixed $y$, including the factor $t^2$ in $p$ only for the large main gap square. The sum of absolute values of the two first derivatives of $\log p$ at the true gaps is at most
$$
 2|y-t|+|y+g|+\mathbf1_{\{\text{large square}\}}\,2/t.
$$
Indeed the log derivatives with respect to the two moving log densities have magnitudes at most two and one. For the small range use $0\le g,t\le1.75+h$ to get a bound below 16. In the large range use the maximum at $y=0,7$. The resulting bound $B_*$ based on the true gaps, with $2/t$ included for both large terms, is at most the displayed $B_0$ for every active rounding and at most 21.

Let $\Delta$ be the vector of rounding errors, and let $L$ be the linear term in the log expansion. On the segment to the rounded gaps the second derivative with respect to the interpolation parameter is at most $2h^2$. Each negative log mixture contributes at most $h^2$ since differentiating a log sum adds a nonnegative variance to the mean log curvature. The numerator and the optional log square contribute nonpositive curvature. Thus the ratio of rounded to true integrand is at most $\exp(L+h^2)$. Here $\mathbb E L=0$, $|L|\le21h$ and $\mathbb E L^2\le B_*^2h^2/4$ by the triangle inequality in mean square. It follows that
$$
 \mathbb E e^{L+h^2}\le e^{h^2}(1+e^{21h}B_*^2h^2/8)
 \le 1+0.000157+0.000027 B_*^2.
$$
This estimate averages over **all** outcomes. One can first use the common smaller divisor based on $B_*$ and extend the same positive integrand to inactive outcomes, so dropping those outcomes is harmless. The argument bounds the expected corrected integral at rounded gaps by the true integral. No independence of adjacent gap errors was used.

## 4. Four-point correction

For a rounded main gap $x\in[4,9]$, place each neighboring rounded gap in the first bin with upper endpoint at least that gap, in units of $h$,
$$
 7,\ 10,\ 13,\ 16,\ 20,\ 27,\ 40,\ 72 .
$$
If either is outside all bins take zero. Otherwise integrate on $[-1.5,1.5]$ relative to the **true** main midpoint in cells of width $h$. At each cell midpoint the nominal distances to the two main endpoints are $x/2$ plus or minus the cell midpoint. The true distances anywhere in the cell are within $h$ of these positive numbers. Bound each of $A,B$ below by increasing its distance by $h$, and above by decreasing it by $h$. For $U,V'$ use lower values by adding to the corresponding nominal distance the neighboring bin upper endpoint in physical units and $2h$.

By monotonicity reduce the increments first. Keep those reduced increments throughout the positive formula for $M$, using the lower main weights in the numerator and the upper ones in the denominator. Multiply by $(x-h)^2$ and the cell width. This is a pointwise lower construction valid before taking expectations.

## 5. Integer minimization and assembly

The code stores nonnegative costs in units of $10^{-12}$. A message for the last two displacement symbols stores a base minimum and eight nonnegative additions indexed by the **next** gap bin. For a transition from symbols $(a,b)$ to $(b,c)$ the next gap is now known, so add the applicable old addition, both triple terms, the new binary term and the new effort. Minimize over $a$. A four-point term for the link $(b,c)$ also needs the gap after $c$. For each possible future bin minimize again with that extra term and store the difference from the base minimum. With no future vertex the base minimum suffices.

The code sometimes drops a four-point term entirely, which only lowers the certificate. It computes the additions when the predecessor minimizing the incoming base has a preceding gap in the bins and the new main gap lies in $[4,9]$ with a future vertex. In that case it examines every feasible predecessor, including overflow. For the base, if the incoming minimum has an overflow endpoint, a gap exceeding 9, or both relevant gaps exceeding 1.75, no triple or old addition is needed there, so that minimum suffices. The same holds for the first link. Otherwise individual predecessors can be skipped for the base if their incoming cost already exceeds the best feasible cost. Negative gaps between regular symbols are forbidden. This proves the lower-bound direction by induction. Every pair of regular symbols with nonnegative gap is reachable via earlier overflow symbols. The sentinel $10^{17}$ exceeds every relevant cost since fewer than 100 local entries of size below $200\cdot10^{12}$ enter a path.

Let $\Phi_j$ denote the integer minimum divided by $10^{12}$ at $r_j=jq$, where $q=d/80$ and $0\le j\le40$. The preceding argument gives
$$
 G(w(r_j))\ge\Phi_j-\epsilon_h\sum_i w_i(r_j).
$$
To pass between nodes, write $\bar w$ for the linear interpolation. At any $r$ in one cell the interpolation is the expectation of $w(r+\delta)$ at its endpoints with $\mathbb E\delta=0$. Since $|x_i|\le9.5d<25$, the ratio to $w_i(r)$ is bounded above in expectation by $\mathbb E\exp(-x_i\delta/25)\le e^{q^2/8}$ by Hoeffding's lemma. Thus $(1-q^2/8)\bar w\le w(r)$. Apply concavity, homogeneity and monotonicity to $G$, and use the same weight comparison on the error. The integral of the weight sum with both signs and Gaussian normalization is at most one. We get
$$
 J_*\ge \frac{(1-q^2/8)q}{5\sqrt{2\pi}}
 \left(2\sum_{j=0}^{40}\Phi_j-\Phi_0-\Phi_{40}\right)-\epsilon_h
 >0.15618 .
$$


## 6. Arithmetic and replay

Use IEEE binary64 round-to-nearest with no fast math or fused contraction, and signed 64-bit integers. The positive table calculations include a relative safety deduction of $10^{-7}$ before conversion to integer units by truncation. Here are explicit error margins for the specified run.

* The largest noise argument actually used is $(959+203+720)/160=11.7625$ in absolute value. The source argument is bounded by $9.5d/5$. Unused entries in the normal lookup array have no effect. All used Gaussian exponents $z$ lie in $[0,70]$. The reciprocal of the degree 240 positive exponential sum overestimates $e^{-z}$ by a relative factor at most $1/(1-70^{241}/241!)$, by Taylor's theorem. The code below checks the omitted fraction is below $10^{-20}$.
* With unit roundoff less than $1.12\cdot10^{-16}$, the absolute error in a used linear argument before squaring is below $10^{-13}$ by summing the absolute operands of the grid products and translations. Consequently the exponent error is below $2\cdot10^{-12}$. In the positive Horner sum the rounding factors along any monomial path number at most $3\cdot240+2$. Positive addition preserves the larger relative bound before rounding. Together with the reciprocal and the normal constant, each used density or weight has relative error below $4\cdot10^{-12}$. The normal constant is within $10^{-15}$ relative by the alternating arctangent bounds for Machin's formula.
* A weighted density therefore has relative error below $10^{-11}$. In the rational integrands a positive sum inherits the maximum input error and multiplication and division add absolute log errors before rounding. The largest combined numerator and denominator degree, counting repeated density factors, is nine in the mixed term. Fewer than 100 arithmetic roundings along the expanded paths beyond the weighted densities suffice per integrand, and at most 960 terms are summed per integral. These bounds give relative error below $2\cdot10^{-10}$ before the grid factors. Used weighted densities exceed $10^{-40}$ and intermediate nonzero values in these formulas are in the normal range. In particular the small Gaussian arguments in the mixed term have absolute value below 7. No subtraction of two close density products is used.
* The remaining multipliers use fewer than 50 operations each on grid data. A positive reduced gap is at least $h$ and subtraction of $h$ from its identical floating representation gives zero exactly at the first positive grid point. The maximum cancellation factor in those differences is three. The midpoint factors exceed $0.99$, the divisor is at least one and the term $21-2x+z$ is at least three. These bounds give relative error below $10^{-11}$ for nonzero multipliers. Thus the safety deduction dominates all errors including the final multiplication. Integer minimization and the rational assembly require no further rounding allowance.

The code uses the same variable names for some local indices and mathematical quantities. In the program the spacing argument is the integer $d/h$. The last floating printout called raw is diagnostic only. Run the C++17 source below with arguments **203 9 40**. For example compile with GCC using the command in its first line and run the resulting program with those three arguments. Compare the 41 integers with the Python list and run the rational check with assertions on. The extended precision cross-check, using a library exponential instead of the polynomial and disabling the individual predecessor skip, reproduced all 41 integers. This is a reproducibility check on a shared recurrence.

### Calculator

~~~cpp
// g++ -std=c++17 -O3 -ffp-contract=off -fopenmp cert.cpp -o cert
#include <algorithm>
#include <cstdio>
#include <cmath>
#include <vector>
#include <cassert>
#include <cstdlib>
using namespace std;
constexpr int S=360, A=2*S+1, N=A+1, P=140, Q=720;
constexpr double h=.0125;
using I=long long;
constexpr I inf=100000000000000000LL;
I lower(double x){
    assert(x>=0 && x<200.);
    return I(999999900000.0*x);
}
double ph[3201];
// exp(-z) via the degree 240 Taylor polynomial at positive z
double gaussian(double x){
    double s=1, z=x*x*.5;
    for(int i=240;i>0;--i)s=1+s*z/i;
    return 1/s;
}
double phi(int i){assert(abs(i)<=3200);return ph[abs(i)];}
constexpr int bins[]={7,10,13,16,20,27,40,72};
constexpr int M=8;
int bin(int g){
    for(int i=0;i<M;i++)if(g<=bins[i])return i;
    return M;
}
struct Chain{
    vector<I> bonus=vector<I>(N*N*M),add=bonus;
    I mix[Q+1][M][M]={};
    // Positive fourth difference integrated on a box
    void mixed(double l,double a,double b,double r){
        for(int t=320;t<=Q;t++){
            for(int p=0;p<M;p++)for(int q=0;q<M;q++){
                double total=0;
                for(int i=-239;i<=239;i+=2){
                    int x=t+i,y=t-i;
                    double u=l*phi(x+2*bins[p]+4),v=r*phi(y+2*bins[q]+4);
                    double A0=a*phi(x+2),B0=b*phi(y+2);
                    double H=A0+B0;
                    double top=2*A0*B0*H+u*B0*(B0+2*A0)+v*A0*(A0+2*B0)+u*v*H;
                    double Z=a*phi(x-2)+b*phi(y-2);
                    total+=u*v*top/(Z*(Z+u)*(Z+v)*(Z+u+v));
                }
                mix[t][p][q]=lower(h*(t-1)*h*(t-1)*h*total);
            }
        }
    }
    int d,n;
    vector<double> w; vector<I> prev,next,F,U,L,R;
    Chain(int spacing,int radius,double r):d(spacing),n(radius),prev(N*N,inf),next(N*N),F(d+2*S+1),U(N),L((P+1)*(Q+1)),R(L.size()){
        for(int i=-n;i<=n;i++)w.push_back(gaussian((i*d*h+r)/5.));
    }
    I term(double a,double b,int t){
        double sum=0;
        for(int i=-959;i<960;i+=2){
            double u=a*phi(i+t),v=b*phi(i-t);
            sum+=u*v/(u+v);
        }
        double x=t*h;
        return lower(sum*h*x*x*(1-h*h*(1+x*x/4)/24));
    }
    // middle point at 0, neighbor on the left, main link to the right
    void triple(double ell,double a,double b,vector<I>& T){
        for(int g=0;g<=P;g++)for(int t=0;t<=Q;t++){
            if(t>P && t<240){T[g*(Q+1)+t]=0;continue;}
            bool big=t>=240;
            double x=h*t,z=h*g;
            double delta=0,cross=0;
            for(int i=big?4:-636;i<(big?1120:640);i+=8){
                double u=ell*phi(i+2*g),v=a*phi(i),s=b*phi(i-2*t);
                double common=u*s/(u+v+s);
                delta+=common*(s/(v+s));
                cross+=common;
            }
            double poly=big?x:max(0.,x-h);
            double val=poly*poly*delta+(big?2.:1.)*max(0.,z-h)*max(0.,x-h)*cross;
            double cell=1-.05*.05*(1+((x+z)*(x+z)+x*x)/4)/24;
            // worst derivative sum for the true gaps, over the integration range
            double bound=big?max(2*x+z,3*7.0-2*x+z)+.06+2/(x-h):16.;
            double loss=.000157+.000027*bound*bound;
            T[g*(Q+1)+t]=lower(val*.05*cell/(1+loss));
        }
    }
    I run(){
        for(int j=0;j<=2*n;j++){
            for(int a=0;a<N;a++)U[a]=lower(.04*w[j]*h*h*(a==A?S*S:(a-S)*(a-S)));
            if(j==0){
                for(int a=0;a<N;a++)prev[a*N+A]=U[a];
                continue;
            }
            for(int t=0;t<=d+2*S;t++)F[t]=term(w[j-1],w[j],t);
            if(j>=2){
                triple(w[j-2],w[j-1],w[j],L);
                triple(w[j],w[j-1],w[j-2],R);
            }
            if(j>=2 && j<2*n)mixed(w[j-2],w[j-1],w[j],w[j+1]);
            fill(add.begin(),add.end(),0.);
            fill(next.begin(),next.end(),inf);
            for(int b=0;b<N;b++){
                const I* row=&prev[b*N];
                int best=int(min_element(row,row+N)-row);
                // layout: last coordinate first, previous coordinate second
                int gb=(best==A||b==A)?Q+1:d+b-best;
                for(int c=0;c<N;c++){
                    int t=(b==A||c==A)?Q+1:d+c-b;
                    if(t<0)continue;
                    I low=row[best];
                    int bucket=bin(t);
                    bool special=j>=2 && j<2*n && t>=320 && t<=Q && bin(gb)<M;
                    I vals[M];
                    if(special)fill(vals,vals+M,row[A]);
                    if(j>=2 && t<=Q && gb<=Q && min(gb,t)<=P){
                        low=row[A];
                        int imax=min(A,d+b+1);
                        for(int a=0;a<imax;a++){
                            if(!special && row[a]>=low)continue;
                            int g=d+b-a;
                            I v=row[a];
                            if(bucket<M && g>=320 && g<=Q)v+=bonus[(b*N+a)*M+bucket];
                            if(g<=P)v+=L[g*(Q+1)+t];
                            if(t<=P && g<=Q)v+=R[t*(Q+1)+g];
                            low=min(low,v);
                            if(special){
                                int p=bin(g);
                                for(int q=0;q<M;q++)vals[q]=min(vals[q],v+(p<M?mix[t][p][q]:0LL));
                            }
                        }
                    }
                    if(special)for(int q=0;q<M;q++)add[(c*N+b)*M+q]=max(0LL,vals[q]-low);
                    next[c*N+b]=low+U[c]+((b==A||c==A)?0LL:F[t]);
                }
            }
            prev.swap(next);bonus.swap(add);
        }
        return *min_element(prev.begin(),prev.end());
    }
};
int main(int argc,char**argv){
    static_assert(sizeof(double)==8);
    for(int i=0;i<=3200;i++)ph[i]=gaussian(.00625*i)*.3989422804014327;
    int spacing=argc>1?atoi(argv[1]):203;
    int n=argc>2?atoi(argv[2]):8;
    int m=argc>3?atoi(argv[3]):32;
    assert(spacing>=198 && spacing<=210 && n>=6 && n<=9 && m>=1 && m<=128);
    I ans[129];
    #pragma omp parallel for num_threads(6) schedule(dynamic)
    for(int j=0;j<=m;j++){
        Chain test(spacing,n,j*spacing*h/(2*m));
        ans[j]=test.run();
    }
    double tot=0;
    for(int j=0;j<=m;j++){
        printf("%d %lld\n",j,ans[j]);
        tot+=ans[j]*((j==0||j==m)?.5:1.);
    }
    printf("raw %.12f\n",1.e-12*tot*spacing*h/(m*5*sqrt(2*acos(-1.))));
}
~~~

### Rational assembly

~~~python
from fractions import Fraction as F
from math import factorial
# Integer dynamic-program outputs, in order of increasing residue.
values = [771673203085,771666902392,771662246804,771659200416,771654417102,771651379767,771645503498,771640184017,771636987756,771635744704,771632524823,771627659100,771621547206,771617578591,771615768787,771615595595,771612576805,771605995562,771601588275,771599360424,771599316992,771599583713,771594453074,771589438359,771586621252,771586006071,771587596633,771586384939,771581057827,771577941503,771577038794,771578352117,771579989092,771576412418,771573301771,771571914137,771572749372,771575807936,771574614536,771571689709,771570559867]
assert len(values)==41
h=F(1,80)
d=203*h
q=d/80
assert F(19,2)*d<25
root=F(25066283,10**7)
def atan(n):return sum(F((-1)**j,(2*j+1)*n**(2*j+1)) for j in range(31))
assert root**2>2*(16*atan(5)-4*(atan(239)-F(1,63*239**63)))
assert F(5,2)<root
assert F(70**241,factorial(241))<F(1,10**20)
weighted=q*(2*sum(values)-values[0]-values[-1])/10**12
low=(1-q*q/8)*weighted/(5*root)-(F(1,100)+F(1,8))*h*h
print(low, float(low))
assert low>F(15618,10**5)
~~~

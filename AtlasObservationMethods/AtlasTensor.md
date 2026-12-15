# Dyadic separation for composite indices in Maeda’s conjecture

[ProofAtlas, edition 36 correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), problem 438, asks for irreducibility and full symmetric Galois group of the characteristic polynomial of every $T_m$, $m>1$, on every nonzero level-one cusp space. We prove both conclusions for an infinite family of composite indices. The full problem remains open.

**Theorem.** Let $d=\dim S_k(\mathrm{SL}_2(\mathbb Z))\ge2$ and $k\ne30$. Assume the characteristic polynomial of $T_2$ is irreducible with Galois group $S_d$. Suppose
$$
m=2^a u,\qquad a\ge1,\quad u\text{ odd}.
$$
If every prime $\ell\equiv-1\pmod{128}$ occurs to **even exponent** in $u$, then the characteristic polynomial of $T_m$ is irreducible with Galois group $S_d$. It has the same splitting field as that of $T_2$.

By [Ghitza and McAndrew, Theorem 1.5](https://arxiv.org/pdf/1207.3480#page=3), the hypothesis on $T_2$ holds for every such weight up to $12{,}000$. This application relies on their published computation. In particular, all even indices supported on primes below 127 work in those weights. The theorem allows arbitrarily many primes of arbitrarily large size. Dimension one satisfies the original question immediately at every index. Section 6 treats weight 30 by a different test, including all the stated odd parts whenever the exponent of two is not divisible by six.

The earlier propagation results and prime and bounded-index families are described by Ghitza and McAndrew, Theorems 1.2–1.5. The observation on Hecke polynomials in *Spherical curvature, limit shapes and algebraic witnesses* reduces the question to excluding scalars. We show that $T_2$ has two different dyadic slopes under our hypotheses. The allowed odd factors preserve the resulting separation on every eigenline.

## 1. Recovering the eigenlines

Use the Fourier normalization of the Atlas question, so that on a normalized eigenform $f=\sum_{j\ge1} a_j(f)q^j$ the eigenvalue of $T_m$ is $a_m(f)$. We use the classical level-one structure, Euler products and trace formula as in [Zagier, *Elliptic modular forms and their applications*](https://people.mpim-bonn.mpg.de/zagier/files/tex/UtrechtLectures/UtBook.pdf).

Since $T_2$ has an irreducible polynomial of degree $d$, its centralizer is the degree-$d$ field $\mathbb Q[T_2]$ by taking a cyclic vector. It contains every $T_m$. After extending to the splitting field, the simultaneous lines are images of the rank-one projections
$$
E_i=\prod_{j\ne i}\frac{T_2-\lambda_j I}{\lambda_i-\lambda_j},
$$
where $\lambda_i$ are the $T_2$ eigenvalues. The labels form the natural $S_d$-set. Equality of two distinct entries in the tuple $(\operatorname{tr}(E_iT_m))_i$ forces equality of all by double transitivity. Otherwise the $d$ entries are distinct, form one orbit, and the action on them is faithful. This gives both conclusions and equality of splitting fields. It suffices to distinguish two entries by their valuations at one extension $v$ of the 2-adic valuation, normalized by $v(2)=1$.

This separation is also a rank-one recovery test. For a rational cyclic vector $w$ of $T_2$ take the symmetric slice space
$$
\left\langle \sum_i \lambda_i^j (E_iw)(E_iw)^t\mid 0\le j<d\right\rangle.
$$
These slices are rational by permutation of the labels. The vectors $E_iw$ form a basis, so Vandermonde inversion shows that the only geometric rank-one lines of this space are their individual squares. Replacing the powers of $\lambda_i$ by the corresponding powers of $a_m(f_i)$ retains this whole space exactly when the observation separates the labels. This is the singleton-block case of *Detecting hidden monomial slices and the fields their rank certificates require*. The proof here is independent of any recognition algorithm.

## 2. A small slope from a trace

We have even $k\ge24$. Put $P_0(t)=1$, $P_1(t)=t$ and $P_j(t)=tP_{j-1}(t)-4P_{j-2}(t)$. Write $j=k-2$. The [level-one Eichler–Selberg formula](https://people.mpim-bonn.mpg.de/zagier/files/tex/UtrechtLectures/UtBook.pdf#page=55) at index four gives
$$
\operatorname{tr}(T_4)=
\frac{(k-1)2^{k-2}}{12}-1-2^{k-2}
-\tfrac34P_j(0)-2P_j(1)-\tfrac43P_j(2)-P_j(3).
$$
The Hurwitz numbers at $16,15,12,7$ are respectively $3/2,2,4/3,1$. The two even arguments contribute multiples of $2^{14}$ in the 2-adic integers since $P_j(2t)$ is divisible by $2^j$. As $T_2^2=T_4+2^{k-1}I$,
$$
\operatorname{tr}(T_2^2)\equiv -1-2P_j(1)-P_j(3)\pmod{2^{14}}.
$$

The right side never vanishes modulo $2^{14}$ for even $j\ge22$. In order $t=1,3$, the residue pairs $(P_{22},P_{23})$ are $(7501,13257)$ and $(4389,10787)$. Both pairs repeat 4096 steps later, so the recurrence proves periodicity starting at index 22. The following finite check counts the valuations in one period.

~~~python
from collections import Counter

def sequence(t):
    p = [1, t]
    while len(p) <= 4119:
        p.append((t*p[-1] - 4*p[-2]) % 16384)
    assert p[22:24] == p[4118:4120]
    return p

u, w = sequence(1), sequence(3)
def valuation(x):
    assert x % 16384
    return (x & -x).bit_length() - 1

assert Counter(valuation(-1 - 2*u[j] - w[j])
               for j in range(22, 4118, 2)) == {
                   6: 1024, 8: 512, 10: 256, 12: 128, 13: 128}
~~~

Since $\operatorname{tr}(T_2^2)=\sum_i\lambda_i^2$, some slope $v(\lambda_i)$ is at most $13/2$.

## 3. A larger slope from period polynomials

For a cusp form let
$$
R_f(X,Y)=\int_0^{i\infty} f(z)(X-Yz)^{k-2}\,dz.
$$
On homogeneous degree $k-2$ polynomials consider the integral operator
$$
\mathcal A R=R(2X,Y)+R(X,2Y)+R(X+Y,2Y)-R(X+Y,-2X).
$$
It satisfies $R_{T_2 f}=\mathcal A R_f$. Indeed $T_2 f(z)=2^{k-1}f(2z)+(f(z/2)+f((z+1)/2))/2$. The first two substitutions give the first two terms. For the last integral split the path from $1/2$ to infinity at zero. The portion from $1/2$ to zero uses $z\mapsto z/(2z+1)$ in reverse, giving the last, negative term by modularity. The path splitting follows by holomorphy and cusp decay. Compare [Zagier, *Hecke operators and periods of modular forms*](https://people.mpim-bonn.mpg.de/zagier/files/scanned/HeckeOperatorsAndPeriodsModForms/fulltext.pdf).

For each normalized eigenform, the real and imaginary parts of $R_f$ are independent real eigenvectors with eigenvalue $a_2(f)$. Indeed the Fourier coefficients are real by self-adjointness. The even and odd powers of $Y$ separate the two parts. The coefficients with $Y$ exponents $k-2,k-3$ are nonzero by the Mellin formula and the absolutely convergent Euler product at $k-1,k-2$. For convergence here even the elementary cusp coefficient bound $a_n=O_f(n^{k/2})$ suffices, by bounding $|f(z)|(\operatorname{Im}z)^{k/2}$ on a fundamental domain and extracting coefficients at height $1/n$. Thus the distinct roots of the Hecke polynomial each occur at least twice for $\mathcal A$.

Each of the four substitutions is induced by an integer matrix of determinant of absolute value two. Its Smith form is $\operatorname{diag}(1,2)$, so its action on homogeneous polynomials has integral Smith factors $2^i$ for $0\le i\le k-2$. In particular the sum $\mathcal A$ is a sum of rank-one integral matrices multiplied by $2^i$, four for each $i$. By multilinearity in columns, a nonzero minor of size $h$ needs distinct rank-one terms. Consequently every such minor is divisible by
$$ 2^{b_h},\qquad b_h=\sum_{i=0}^{h-1}\lfloor i/4\rfloor. $$
The matrix $2^{-b_h}\bigwedge^h\mathcal A$ is integral. Using $h=2d$ and choosing the two copies of each root gives
$$ 2v(\det T_2)\ge b_{2d}. $$
For $d\ge29$, $b_{2d}>13d$ by direct summation. Hence some slope exceeds $13/2$.

### Finite lower dimensions

For $3\le d\le28$ the same strict bound $2v(\det T_2)>13d$ follows from the short exact calculation below. We include the details to avoid assuming a slope conjecture. For $b\in\{0,1\}$ with $k\equiv 2b\pmod4$, a triangular basis with leading coefficients one consists of
$$
\Delta^j E_6^b E_4^{(k-6b-12j)/4},\quad 1\le j\le d.
$$
The determinant of the first $d$ coefficients of its $T_2$ images therefore has valuation $v(\det T_2)$. Modulo $2^L$ with $L=\lfloor13d/2\rfloor+1$ only coefficients at $2,4,\ldots,2d$ are needed since $k-1\ge L$. The largest weight with $d\le28$ is 350.

~~~python
N=56
def mul(a,b):
 c=[0]*(N+1)
 for i,u in enumerate(a):
  if u:
   for j,v in enumerate(b[:N+1-i]): c[i+j]+=u*v
 return c
e=[1]+[0]*N
def E(k,b):return [1]+[b*sum(t**(k-1) for t in range(1,n+1) if n%t==0) for n in range(1,N+1)]
A,B=E(4,240),E(6,-504)
D=[(x-y)//1728 for x,y in zip(mul(A,mul(A,A)),mul(B,B))]
def vp(x):
 if x==0:return 99999
 return (x&-x).bit_length()-1
def low(M,b):
 ans=0
 while M and ans<b:
  val,i,j=min((vp(x),i,j) for i,r in enumerate(M) for j,x in enumerate(r))
  ans+=val
  if ans>=b:break
  r=M.pop(i)
  m=2**b
  u=pow(r[j]>>val,-1,m)
  r.pop(j)
  for row in M:
   c=(row.pop(j)>>val)*u%m
   for h,x in enumerate(r):row[h]=(row[h]-c*x)%m
 return min(ans,b)

from functools import cache
@cache
def F(a,b,j):
 if j:return mul(F(a,b,j-1),D)
 if a:return mul(F(a-1,b,0),A)
 return B if b else e
def test():
 rows=[]
 for k in range(24,351,2):
  d=k//12-int(k%12==2)
  if d<2 or d>28:continue
  b=(k%4)//2
  M=[F((k-6*b-12*j)//4,b,j)[2:2*d+1:2] for j in range(1,d+1)]
  lim=13*d//2+1
  val=low(M,lim)
  if val<lim:rows.append((k,d,val,lim))
 assert rows==[(24,2,10,14),(28,2,11,14),(30,2,12,14),(32,2,10,14),(34,2,12,14),(38,2,13,14)]
test()
~~~

At each elimination step the pivot has minimum valuation $s$, so its odd part is invertible and every other entry in its column is divisible by $2^s$. The indicated row operations clear that column modulo $2^L$. Expanding by it adds $s$ to the determinant valuation truncated at $L$. This proves correctness of the check. For the six two-dimensional weights in the displayed order, the traces from the same two Fourier coefficients are $1080,-8280,8640,39960,-121680,-194400$. Except at weight 30, twice the trace valuation is strictly below the determinant valuation. The two slopes are then the trace valuation and its complement in the determinant valuation. In weight 30 they are both six. This completes the slope separation.

## 4. All exponents at once

Write $x_1,x_2$ for two $T_2$ eigenvalues with slopes $s_1<s_2$, taking $s_1$ minimal. Put $h=(k-1)/2$, so $s_1<h$. By the Hecke recurrence,
$$ a_{2^a}(f_i)=\sum_{j=0}^{\lfloor a/2\rfloor}(-1)^j\binom{a-j}{j}2^{(k-1)j}x_i^{a-2j}. $$
For $i=1$ the first term has strictly least valuation $as_1$. For $i=2$ every term has valuation at least $a\min(s_2,h)>as_1$. This also allows the second value to vanish.

For an odd prime $\ell$ put $x=a_\ell(f)$, $Q=\ell^{k-1}$. [Rustom, Theorem 8.1](https://arxiv.org/pdf/1710.00928#page=19) gives $x\equiv 1+Q\pmod{128\overline{\mathbb Z}_2}$. In particular $v(x)\ge1$. If $\ell\not\equiv-1\pmod{128}$, then $v(x)=v(1+\ell)$ since $k-1$ is odd.

Define $U_0=0,U_1=1,U_{j+1}=xU_j-QU_{j-1}$, so $a_{\ell^e}=U_{e+1}$. We claim
$$
v(a_{\ell^e})=
\begin{cases}
0 & e\text{ even},\\
v(x)+v((e+1)/2)& e\text{ odd}.
\end{cases}
$$
The even case follows by reduction. For odd $b$, the polynomial $U_{2b}/x$ has unit constant term $b(-Q)^{b-1}$ and all other terms divisible by $x^2$, by the same binomial formula. Each further doubling of the subscript adds one to the valuation. Indeed $U_{2j}=U_j V_j$ where $V_j$ is the sum of the $j$th powers of the two roots of $X^2-xX+Q$. For even $j$, $V_j=V_{j/2}^2-2Q^{j/2}$ has valuation one, since all $V_i$ are divisible by two by the recurrence. These polynomial identities include repeated roots, and the formula uses $v(0)=+\infty$.

It follows that $a_u$ has the same finite valuation on every eigenline under the stated parity condition. Multiplicativity gives different valuations for $a_m$ on the chosen pair. Section 1 proves the theorem.

## 5. Finite exceptional exponents for a fixed odd obstruction

Keep the hypotheses on the weight and $T_2$ from the theorem, including $k\ne30$. Fix the set $B$ of primes congruent to $-1$ modulo 128 occurring to odd exponent. Suppose $T_\ell\ne0$ for $\ell\in B$. This ensures all its eigenvalues are nonzero by the field property. For a given weight and this set $B$, only finitely many positive exponents $a$ can admit any failure, even allowing the odd part to vary freely subject to $B$.

Indeed put $c_i=\sum_{\ell\in B}v(a_\ell(f_i))$. The odd contribution on line $i$ is $c_i$ plus a common constant. Hence any failure requires
$$ 1\le a\le (c_1-c_2)/(\min(s_2,h)-s_1). $$
If $s_2<h$, the valuation on the second line at $2^a$ is exactly $as_2$ by the same least-term argument. In this case at most one positive integer survives, namely $(c_1-c_2)/(s_2-s_1)$. All pairs of slopes can be tested simultaneously. If $T_\ell=0$ for some $\ell\in B$, the recurrence makes the product operator zero and this prime is itself a failure of the original conjecture. No nonvanishing hypothesis on such primes was used in Sections 1–4.

## 6. The equal-slope case at weight 30

There is a second separation test even when the two slopes agree. Keep the theorem's condition on $u$ and put
$$
 r=\max\left(\{0\}\cup\{v(1+\ell):\ell\text{ occurs to odd exponent in }u\}\right)\le6 .
$$

**Proposition.** In weight 30 the same conclusion holds whenever $3\nmid a$ or $2+v(a)<9-r$. In particular it holds for every $a$ not divisible by six.

The triangular basis above at weight 30 gives the characteristic polynomial $X^2-8640X-454569984$ for $T_2$. Thus the scaled eigenvalues $\alpha_i=\lambda_i/64$ satisfy
$$
 Z^2-135Z-110979=0 .
$$
Their residues are distinct primitive cube roots over $\mathbb F_2$, also proving irreducibility over the rationals. The two normalized eigenforms differ by $(\lambda_1-\lambda_2)\Delta^2 E_6$, by comparing their first two coefficients. All odd coefficients of $\Delta^2 E_6$ are divisible by eight. Indeed $E_6\equiv1$ modulo eight and in $\Delta^2=q^2\prod_{j\ge1}(1-q^j)^{48}$ every odd power from one factor has coefficient divisible by sixteen, using $i\binom{48}{i}=48\binom{47}{i-1}$ for odd $i$. Thus at each odd prime the two eigenvalues differ by a multiple of $2^9$ in the local integers.

We claim the ratio of the two eigenvalues at $u$ is congruent to one modulo $2^{9-r}$. For even prime exponents the recurrence of Section 4 gives units congruent modulo $2^9$. For an odd exponent $e$ write $e+1=2^t b$ with $b$ odd. In the factorization of $U_{e+1}$, the factors $U_{2b}/x$ are units congruent modulo $2^9$ on the two lines. Each extra doubling introduces a factor $V_{2j}$ whose quotient by two is a unit congruent on the two lines modulo $2^9$, by $V_{2j}=V_j^2-2Q^j$ and evenness of both $V_j$ values. The remaining factor $x$ has valuation at most $r$. Taking ratios and multiplying proves the claim.

The recurrence at two gives $a_{2^a}(f_i)/64^a\equiv\alpha_i^a$ modulo $2^{17}$, since $29-12=17$. If $3\nmid a$ the residues already differ. Otherwise
$$
 v(\alpha_1^3-\alpha_2^3)=v(135^2+110979)=2 .
$$
Raising the ratio of cubes to an odd power preserves the valuation of its difference from one. Squaring raises it by exactly one, since the ratio is one modulo four. Thus $v(\alpha_1^a-\alpha_2^a)=2+v(a)$. Under the stated strict bound this difference survives both the recurrence correction and multiplication by the odd part. Section 1 finishes the proof.

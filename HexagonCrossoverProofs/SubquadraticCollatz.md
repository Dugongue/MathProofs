# A subquadratic stopping bound for binary-polynomial Collatz

Let $D=x(x+1)$ and $M=1+D=x^2+x+1$ in $\mathbb F_2[x]$. A polynomial is **odd** if it has value one at $0$ and $1$. For nonzero $B$, let $\operatorname{odd}(B)$ be the result of removing all factors $x$ and $x+1$. Start with an odd polynomial $A_0$, and iterate $A_{t+1}=\operatorname{odd}(1+MA_t)$.

**Theorem.** For $n=\deg A_0\ge 2$, let $P$ be the least power of two for which $2P>n$. The first hitting time $h=\min\{t\ge0:A_t=1\}$ satisfies, for every positive integer $k$,
$$
 h\le P\left\lceil \frac{n}{k}\right\rceil +(k-1)n.
$$
In particular, $h\le 2n\sqrt n+n$. The constant initial polynomial has $h=0$, and no odd polynomial has degree one. The same bound with $n=\deg A$ applies after taking the odd part of an arbitrary nonzero $A$ of degree $n\ge2$. The odd sequence length, counted through the first $1$, is $h+1$.

## 1. Remaining length at a fixed degree

Put $d_t=\deg A_t$. Write
$$
 1+MA_t=x^{a_t}(x+1)^{b_t}A_{t+1}.
$$
The factors $x,x+1$ both occur, so $a_t,b_t\ge1$, and $d_t-d_{t+1}=a_t+b_t-2\ge0$.

For $A_t\ne 1$, put $r_t=\min(v_x(A_t+1),v_{x+1}(A_t+1))\ge1$. The identity
$$
 1+MA_t=D\left(1+M(A_t+1)/D\right)
$$
determines the next step. If $r_t\ge2$, the parenthesized polynomial is odd, $d_{t+1}=d_t$, and $r_{t+1}=r_t-1$. The last identity follows because adding $1$ to the parenthesized polynomial gives $M(A_t+1)/D$ and $M$ is coprime to $D$. If $r_t=1$, the parenthesized polynomial vanishes at at least one of $0,1$, so $d_{t+1}<d_t$. Thus from time $t$ inclusive exactly $r_t$ consecutive terms have the positive degree $d_t$. Moreover $D^{r_t}\mid A_t+1$ implies $r_t\le\lfloor d_t/2\rfloor$. This proves finite termination by degree descent and gives the local estimate used below.

## 2. Compare reverse coefficients at equal residues of time

For the indeterminate $z$, set
$$
 F_t(z)=z^{d_t}A_t(1/z),\quad U(z)=1+z,\quad Q(z)=1+z+z^2,\quad B_t=\sum_{i<t} b_i,\quad c_t=B_t-t.
$$
The exact reversed identity and its iterated congruence are
$$
 U^{b_t}F_{t+1}=QF_t+z^{d_t+2},\qquad
 U^{B_t}F_t\equiv Q^t F_0\pmod {z^{d_t+1}}.
$$
Indeed the first identity is reversal at degree $d_t+2$. Multiplying it by $U^{B_t}$, discarding the high monomial and using $d_{t+1}\le d_t$ proves the second identity by induction. The degree loss also gives
$$
 0\le c_s-c_t=\sum_{t\le i<s}(b_i-1)\le d_t-d_s\qquad(t<s).
$$

Since $Q=U+z^2$ and $P$ is a power of two, $Q^P=U^P+z^{2P}$ in characteristic two. Hence if $s>t$ and $s\equiv t\pmod P$, comparing the two congruences modulo $z^{d_s+1}$ gives
$$
 F_t\equiv U^{c_s-c_t}F_s\pmod {z^{d_s+1}}.
$$
In detail, $Q^{s-t}\equiv U^{s-t}$ at that modulus because $2P>n\ge d_s$. Replace $Q^s F_0$ by $Q^{s-t}U^{B_t}F_t$ and cancel the unit $U^{s-t+B_t}$.

Suppose two such times have positive degrees $d_t>d_s$ with $g=d_t-d_s<\min(r_t,r_s)$. The coefficient of $z^{d_s}$ on the left is the coefficient of $x^g$ in $A_t$. It is zero because $0<g<r_t$ and $x^{r_t}\mid A_t+1$. On the right, the constant term of $U^{c_s-c_t}$ contributes $[z^{d_s}]F_s=A_s(0)=1$. Any other term in the product contributing to $z^{d_s}$ involves $[z^{d_s-j}]F_s=[x^j]A_s$ for $1\le j\le c_s-c_t\le g<r_s$, so contributes zero. This contradicts the congruence.

## 3. Count time residues across degrees

Split the positive degrees $1,\ldots,n$ into $\lceil n/k\rceil$ consecutive intervals of at most $k$ degrees. In each constant-degree plateau keep the times with $r_t\ge k$, discarding at most its last $k-1$ times. There are at most $n$ plateaus since positive degrees strictly decrease between them.

Within any one interval of degrees the retained times have distinct residues modulo $P$. Indeed if two are in the same plateau, the plateau length is at most $\lfloor n/2\rfloor<P$. If they lie in distinct plateaus, their degree difference is at most $k-1$, and the equal-residue contradiction from Section 2 applies. Thus each degree interval contributes at most $P$ retained times and the discarded states contribute at most $(k-1)n$. The preterminal time indices are exactly $0,\ldots,h-1$, proving the claimed bound.

Taking $k=\lceil\sqrt P\rceil$ gives $h\le2n\sqrt P+P$, using $k-1<\sqrt P$, $P/k\le\sqrt P$, and $\lceil n/k\rceil\le n/k+1$. For $n\ge 2$, $P\le n$, so $h\le2n\sqrt n+n$. For an arbitrary nonzero input, apply the last bound at the degree of its odd part, which is at most its original degree. The stated parameterized estimate is monotone in the degree and $P$ for a fixed $k$, so it too passes to the original degree.

## Context

Gallardo and Rahavandrainy prove termination, give an exponential upper bound, and ask for polynomial dependence on degree. Giraudin gives the exact plateau rule and uses it to resolve the two trinomial conjectures. Choi establishes a universal quadratic bound with Lean verification. Alon, Behajaina and Paran prove the same asymptotic exponent for the Hicks–Mullen–Yucas–Zavislak map, which multiplies by $1+x$ and removes powers of $x$ only. Their reversed-coefficient method and use of Frobenius precede the present argument. For the Gallardo–Rahavandrainy map the two removed factors contribute differently to the reversed polynomial. The congruence here tracks that cumulative imbalance and bounds it by degree loss. It then constrains distant plateaus in the same degree interval. The uniform linear bound for the two-factor map remains open.

- [Gallardo and Rahavandrainy, *A variant of Collatz's conjecture over binary polynomials*](https://inmabb.criba.edu.ar/revuma/pdf/v69n1/v69n1a20.pdf).
- [Giraudin, *The binary Collatz dynamics of the trinomials $x^n+x+1$*, Hexagon 2611.00031v2](https://hexagonmath.org/pdf/2611.00031v2).
- [Choi, *Exact lengths and a quadratic bound for a Collatz variant over binary polynomials*, Lean formalization](https://github.com/coo001/binpoly-collatz-lean).
- [Alon, Behajaina and Paran, *On the stopping time of the Collatz map in F₂[x]*, §§1–2](https://arxiv.org/abs/2401.03210).

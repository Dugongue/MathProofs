# Deciding multiplicative containment in projections with one integer witness

Let $F\in\mathbb Z[U,Y]$ be nonzero and let
$$
D=\{u\in\mathbb Z: \exists y\in\mathbb Z,\ F(u,y)=0\}.
$$
Put $r=\deg_Y F$. A multiplicative semigroup here consists of positive integers, and need not contain $1$.

**Theorem 1.** There are algorithms for the following questions.

1. Given $b,a_1,\ldots,a_h\ge1$, do **all** numbers $b\prod_i a_i^{e_i}$, $e_i\ge0$, belong to $D$?
2. Does $D$ contain any infinite multiplicative semigroup? If so one can produce an integer $a>1$ with every positive power in $D$.
3. Compute the entire set of bases $a>1$ such that $a^j\in D$ for all sufficiently large $j$. The output is a finite union of sets of the form
$$
\{d t^n:t\ge1,\ t\bmod M\in R,\ d t^n>1\},
$$
where $d$ is positive and $n$th-power-free. One can also compute a **uniform** $J$ such that every base in this output has every power of exponent at least $J$ in $D$.

If $D\subseteq\mathbb Z_{\ge0}$ then all exponents $n$ in this description are even. In that case **every** multiplicative semigroup in $D$ containing some element greater than one occupies at most $\lfloor r/2\rfloor$ rational square classes. In particular it occupies $2^k$ classes with $2^{k+1}\le r$, and this lower bound on auxiliary degree is attained for every $k$.

No assumption of nonnegativity is needed for the three algorithms. Neither an effective Siegel theorem nor an oracle for infinitude of the unrestricted projection is used.

The starting points are [D. Ganz, The decidability frontier of Diophantine problems, Theorem 11.6](https://hexagonmath.org/2612.00860v1) and [T. Zhu, Finite-fold representations with one square root, §5](https://hexagonmath.org/2612.09348v1). Counting estimates on square classes need not detect a single geometric progression. Here we remove the fibre over zero before applying Siegel. This gives one description that works even on arbitrarily sparse products.

## 1. A common description on all finite sets of primes

We construct a finite list of positive integer sets
$$
C_i=\{d_i t^{n_i}:t\ge1,\ t\bmod M_i\in R_i\},\qquad C=\bigcup_i C_i,
$$
with $d_i$ positive and $n_i$th-power-free, and $\sum_i n_i\le r$. Then

* $C\subseteq D$,
* for **every** finite set of primes $S$, only finitely many positive integers supported on $S$ belong to $D\setminus C$.

The list is independent of $S$. The exceptional set need not be computed.

Factor over $\mathbb Q$ and ignore multiplicities. Factors in $U$ alone contribute only finitely many values. For each irreducible factor $f$ with $n=\deg_Y f>0$, use the following test. For the factor $Y$ itself use $d=n=1$ and all residues.

Over $\overline{\mathbb Q}(T)$ list the polynomial roots $p(T)$ of $f(T^n,Y)$ by factorization. For each such root write $p(T)=\sum_j p_j T^j$. Unless $\gcd(n,\{j:p_j\ne0\})=1$, discard this root. Choose integers $h,h_j$ with $nh+\sum jh_j=1$ over its nonzero coefficients. Set $\lambda_0=\prod_j p_j^{-h_j}$. If $\lambda_0^n$ is not a positive rational discard the root. Otherwise choose the unique positive $n$th-power-free integer $d$ in the class of $\lambda_0^n$ modulo positive rational $n$th powers. Scale $\lambda_0$ by a positive rational to make its $n$th power $d$. Retain $d$ if $p(\lambda_0 T)$ has rational coefficients. These operations use finite algebraic number arithmetic.

To verify this test, if $p(\lambda T)$ is rational and $\lambda^n$ is positive rational, then
$$
\lambda/\lambda_0=(\lambda^n)^h\prod_j(p_j\lambda^j)^{h_j}\in\mathbb Q^\times.
$$
Thus no eligible class is missed. All roots are related by $T\mapsto\zeta T$ for $\zeta^n=1$ whenever one eligible root exists. Indeed the gcd test gives $n$ distinct such roots, exhausting the degree. If two eligible rescalings on the same root have quotient $\mu$, then $\mu^n$ and each $\mu^j$ for $p_j\ne0$ are rational, hence $\mu$ is rational. The same applies to different roots after absorbing $\zeta$. So at most one $d$ arises per factor.

For this $d$ list all polynomial roots over $\mathbb Q$ of $f(dT^n,Y)$ and take the union of their integral residue classes, using a common denominator as modulus. This gives one $C_i$ and proves $C\subseteq D$. If $D$ is nonnegative an odd $n$ is impossible for a nonempty residue list, since negative integers in any allowed class would give negative values.

Here is the reason for completeness. Infinitely many distinct positive $S$-supported values on a factor yield infinitely many rational integral points with $U$ an $S$-unit. The factor must be absolutely irreducible, since otherwise the rational points lie on intersections of distinct conjugate components. On its smooth projective normalization remove the poles of $U,Y$ and the zeros of $U$. The lifted points away from finitely many singularities are integral off a finite enlargement of $S$. Indeed the affine normalization of the curve with $U$ inverted is finite over its coordinate ring, so finitely many monic equations suffice to clear the extra primes.

By [Siegel's theorem, as recalled in Alvanos, Bilu and Poulakis, §1](https://arxiv.org/abs/0907.2097), the resulting curve has genus zero with at most two geometric points removed. There is at least one zero and one pole of $U$, so each is unique and rational. Choose a rational coordinate $T$ taking them to zero and infinity. We obtain
$$
U=cT^n,\qquad Y=P(T)\in\mathbb Q[T,T^{-1}],
$$
since $[\mathbb Q(U,Y):\mathbb Q(U)]=n$. A sign change when needed and rational rescaling put $c=d$ positive and $n$th-power-free. At positive integral values $T$ must be integral by valuations. Along an unbounded sequence of such $|T|$, the strictly negative-power part of $P$ tends to zero while the polynomial part has bounded denominator. Thus integrality forces the negative-power part to vanish identically. Also $\gcd(n,\{j:P_j\ne0\})=1$ since $U,Y$ generate $\mathbb Q(T)$.

The corresponding root $p(T)=P(d^{-1/n}T)$ therefore passes the rescaling test. When $n$ is even both signs of the parameter are covered by taking all polynomial roots. All but finitely many points are accounted for, as asserted.

## 2. Algorithms

In question 1 discard generators equal to one. For each $C_i$, membership of $b\prod a_j^{e_j}$ is an effectively eventually periodic test in each exponent separately, with thresholds and periods independent of the other exponents. Indeed the prime valuations must agree with those of $d_i$ modulo $n_i$, which already implies they are at least the required valuations. Split each exponent into its residue modulo $n_i$ and $n_i$ times a quotient. For a passing residue vector the positive root after division by $d_i$ is a fixed integer times the product of $a_j$ raised to those quotients. Its residues modulo $M_i$ are eventually periodic by iteration on a finite set. This also handles primes of $d_i$ outside the input supports by rejecting the residue vector.

Take common thresholds and periods and partition the exponent orthant into finitely many products of singletons and infinite arithmetic progressions. Each cell either maps into $C$ or misses it. A missed infinite cell has infinitely many distinct values supported on the given finite prime set, so at least one fails to belong to $D$. Missed singleton cells are checked directly by testing a univariate integer polynomial for an integer root, including the zero polynomial. This proves the first algorithm.

For question 3 write $N$ for the least common multiple of the $n_i$, using one for the empty list. If $a>1$ has all large powers in $D$, it has all large powers in $C$ by Section 1. At arbitrarily large exponents $1\bmod N$ it follows that $a=d_i t^{n_i}$ for some $i$. To handle all exponents at once, refine this observation as follows.

For each $0\le s<N$ choose a nonempty subset $I_s$ of branches intended to receive powers $a^{s+Nq}$ for infinitely many $q$. Enumerate all such choices, since several branches may alternate. Every successful base permits the choice of exactly those branches receiving infinitely many powers at each residue. Impose all congruences
$$
s\,v_p(a)\equiv v_p(d_i)\pmod {n_i},\qquad i\in I_s.
$$
Each congruence after dividing by the gcd specifies one residue modulo $n_i/\gcd(s,n_i)$ or is impossible. For each prime combine these by the generalized Chinese remainder theorem. The combined modulus $m$ is independent of the prime. Outside the finite list of primes dividing the $d_i$ the residue is zero. Thus the solutions are $a=D_0 v^m$, with $D_0$ positive and $m$th-power-free.

For each selected branch the root at $s+Nq$ now has the form
$$
\left(D_0^s/d_i\right)^{1/n_i} v^{ms/n_i}\,(D_0 v^m)^{Nq/n_i}.
$$
The first factor is an integer by the congruences and power-freeness. Also $ms/n_i$ is integral. For each residue of $v$ modulo the common multiple of the $M_i$ the tests are eventually periodic in $q$, effectively, including $s=0$ with the convention $v^0=1$. Require eventual coverage for every $s$ by the selected branches. The passing classes yield precisely the promised output, since a successful base has only finitely many exponents received by branches outside its infinite-occurrence subsets. The largest eventual threshold converted to the original exponent gives $J$. If $D$ is nonnegative, the choice at $s=1$ forces $m$ even. The empty-list case gives empty output immediately.

Any infinite semigroup contains an $a>1$ passing this test. Conversely any passing class contains a computable such $a$, and every positive power of $a^{\max(1,J)}$ lies in $D$. This proves question 2.

## 3. Sharp degree and a radical application

Suppose $D$ is nonnegative and $A\subseteq D$ is a multiplicative semigroup containing $a>1$. For every $b\in A$ the values $ba^{2j}$ are distinct, supported on a fixed finite set of primes and in one square class. Thus this class occurs in $C$. Each branch contributes at most one square class, proving the bound. The image of $A$ is a subgroup of the rational square-class group, since it contains the identity and every element is its own inverse.

Conversely take any finite subgroup of positive rational square classes of order $2^k$, with positive squarefree representatives $d$. The equation
$$
\prod_d(U-dY^2)=0
$$
has a multiplicatively closed positive projection after omitting zero and attains the bound. More generally, for an algebraic field $K$ in a fixed algebraic closure of $\mathbb Q$, let $A_K$ consist of the positive integers whose square root belongs to $K$. Then $A_K\cup\{0\}$ admits a one-witness integer equation precisely when the compositum of the real quadratic subfields of $K$ has finite degree, and the minimum auxiliary degree is twice that degree. Indeed finite multiquadratic extensions have degree equal to the size of their generating square-class subgroup by elementary Galois theory. The same lower bound applies even to **any nonnegative projection containing** $A_K$.

In particular for the infinite multiquadratic fields of [Zhu, Counting quadratic points over one ring of integers, Theorem 2.7](https://hexagonmath.org/2612.09324v1) and [Zhu, Finite-fold representations with one square root, Theorem 4.1](https://hexagonmath.org/2612.09348v1), no nonnegative projection with one integer witness can contain even the semigroup of squarefree generators and their products. This conclusion needs no density assumption on those products.

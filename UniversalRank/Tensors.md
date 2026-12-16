# Tensor optimality under arbitrary products over subrings of the rationals

One variable entry in a fixed binary array can prescribe two independent computably enumerable predicates on an arbitrarily large finite lattice of prime sets. The rank test survives multiplication by every auxiliary tensor attaining its split third flattening bound. The subrank test survives multiplication by every auxiliary tensor attaining the common size of its first two modes. Both tests survive every positive tensor power. There are no exceptional primes outside the programming lattice.

## Theorem

Write $D_U=\mathbb Z[1/p\mid p\in U]$ for any set of primes $U$. These exhaust the unital subrings of $\mathbb Q$ by Bézout on each reduced fraction. Rank $R$ is the minimum number of outer products summing to a three-tensor. Subrank $Q$ is the largest $d$ allowing three linear maps to take it to $\sum_{i=1}^d e_i^{\otimes3}$. All coefficients belong to the indicated ring.

There are absolute dimensions $n,r$ and an $n\times n\times r$ pencil

$$
T(e)=T_0+eE_*
$$

with $T_0$ binary and $E_*$ a coordinate unit at a zero of $T_0$. All three flattenings have integral left inverses with the selected mode indexing columns.

Choose any finite set $S$ of primes. For each $U\subseteq S$ choose two computably enumerable sets $A_U,B_U\subseteq\mathbb Z$, subject only to monotonicity in $U$ under inclusion. Put $A_U=B_U=\mathbb Z$ for $U\not\subseteq S$. There is a computable injection $x\mapsto e$ depending on the program data such that simultaneously for every $U$,

$$
R_{D_U}(T(e))=r+\mathbf1_{x\notin A_U},\qquad
Q_{D_U}(T(e))=n-\mathbf1_{x\notin B_U}.
$$

Computable enumerability and monotonicity on the finite lattice follow by enumeration of certificates and extension of scalars. Thus they are complete. For example one input can carry two independent halting questions on every subset of size $\lfloor |S|/2\rfloor$, with the decisions fixed below and above that layer. This number of questions is unbounded with the tensor format fixed. Encoding length is unrestricted.

On every encoded input both optima hold over every nonzero local or finite commutative ring. Over every $D_U$ the exponential rates of rank and subrank of grouped powers are $r,n$.

**Product law.** Group corresponding modes in all products. Fix an encoded input, write $T=T(e)$ and take any $D_U$. For any auxiliary tensor $Z$ whose $c$ third slices form a split independent list, and separately for any $Z'$ of format $m\times m\times c'$ without a splitness requirement, we have

$$
\begin{aligned}
R(T\otimes Z)=rc
&\iff x\in A_U\ \text{and}\ R(Z)=c,\\
Q(T\otimes Z')=nm
&\iff x\in B_U\ \text{and}\ Q(Z')=m .
\end{aligned}
$$

All dimensions are positive. Split means the matrix listing vectorized slices as columns admits a left inverse. In particular for any finite nonempty list of encoded tensors from this pencil, the tests at the two bounds $r^k,n^k$ on their $k$-fold product are exactly conjunctions of the respective predicates. The factors may even encode different prime sets. This follows by induction since splitness is preserved under tensor products.

[Shitov](https://arxiv.org/abs/1611.01559) established undecidability of integral tensor rank. The challenge here is to make the obstructions persist through products while allowing every prescribed set of denominators. A prime selected by the arithmetic of shifted sums of two squares forces all normalized first-pivot products to agree modulo that prime. Two rational solutions then yield an integral determinant supported only there. Inverting this very prime switches off the obstruction.

## 1. Encoding the programs

### One distinguished prime

Let $h\ge1$ be an injective effective tuple code of $S$, both lists of programs and $x$, with decidable syntax. Choose $r_0$ the least prime greater than 5 outside $S$. Form the odd integer $B$ with prime exponents

* one at each odd member of $S$,
* three at every other odd prime at most 5,
* $h+3$ at $r_0$, and zero elsewhere.

Put $b=2B$. Choose $u$ positive and form

$$
q=1+2B^2u,\qquad e=2uq,\qquad a=1+u b^2,\qquad
m_1=e-1,\qquad m_2=(e-1)^2+4.
$$

Take $u\equiv1\bmod8$ if $2\in S$ and $u\equiv5\bmod8$ otherwise. Then $e$ is respectively 6 or 14 modulo 16. At every odd $p\mid B$ prescribe $2u$ modulo $p$ to be a nonsquare $t$ with $(t-1)^2+4\ne0$. Use $2,3$ at $3,5$ respectively. At larger primes there are at least three nonsquares and at most two exclusions. Thus $e$ is nonsquare at every odd member of $S$. The odd integers $m_1,m_2$ are mutually coprime and prime to $e$ and all members of $S$, using $5\nmid e$.

In addition require $q$ prime and $u$ squarefree with every prime divisor one modulo four. The lemma below proves existence. Then $e$ is squarefree with exactly one prime factor three modulo four, namely $q$, outside $S$. Take the first such $u$ large enough for $2\le a<e$, by exhaustive search.

### A shifted-prime lemma

Let $C=2B^2$, $D=8\prod_{p\mid B}p$ and take any reduced class $a_*\bmod D$ with $a_*\equiv1\bmod4$. There are arbitrarily large squarefree $u\equiv a_*\bmod D$ with every prime divisor one modulo four and $1+Cu$ prime.

**Proof.** Write $\chi$ for the nonprincipal character modulo four and $\rho(v)=\sum_{d\mid v}\chi(d)$. This is a nonnegative multiplicative function vanishing precisely when some prime three modulo four occurs to odd exponent. In particular $\rho(C)>0$. For $X/2<u\le X$ in the specified class and $p=1+Cu$ prime, use weight $\rho(p-1)=\rho(C)\rho(u)$. Write $N=1+CX$ and $L=\log N$. All constants may depend on $B$.

We use two classical estimates. The [Bombieri–Vinogradov theorem](https://personal.science.psu.edu/rcv4/Bombieri.pdf#page=3) gives for every fixed $A>0$ a $J$ such that the sum over moduli $h\le\sqrt N/L^J$ of

$$
\max_{y\le N,\ (b',h)=1}
\left|\pi(y;h,b')-\operatorname{Li}(y)/\phi(h)\right|
$$

is $O_A(N/L^A)$, with $y\ge2$. Here $\pi(y;h,b')$ counts primes through $y$ in the class $b'\bmod h$, $\phi$ is Euler’s totient and $\operatorname{Li}$ integrates $1/\log t$ from two. This prime-counting version follows also by partial summation from the weighted version, increasing $J$ to absorb prime powers. For any fixed $\omega>0$, put $Y=\sqrt N/L^\omega$. By [Hooley's estimates as stated in Dimitrov, Lemmas 15–16](https://arxiv.org/pdf/2011.03967#page=9), the middle sum

$$
M(p)=\sum_{\substack{d\mid p-1\\ Y<d<N/Y}}\chi(d)
$$

has second moment over $p\le N$ at most $O(N(\log L)^7/L)$ and is supported on at most $O(N(\log L)^3/L^{1+\delta})$ primes for some $\delta>0$. Thus its total absolute value is $o(N/L)$. Below choose $A=10$ and $\omega>J+6$.

For a fixed squarefree $\ell$ prime to $D$ impose also $\ell^2\mid u$. Denote the total weight by $W_\ell$. For the short divisors $d\le Y$ contributing to the weight write $d=d_1d_2$ with $d_1\mid B^2$ and $(d_2,D)=1$. This is exact for odd divisors since $(u,D)=1$. The prime is in one reduced class modulo $CD[d_2,\ell^2]$, where brackets mean lcm. Indeed $u$ is in one class modulo $D[d_2,\ell^2]$ by CRT and $1+Cu$ is prime to this enlarged modulus and to $C$.

For the long odd divisors $d\ge N/Y$ replace $d$ by $(p-1)/(2d)$. This preserves $\chi$ since $B^2u\equiv1\bmod4$. The new divisor is short with cutoff $(p-1)Y/(2N)$. For each fixed new divisor the cutoff imposes only a lower bound on $p$, so the maximal endpoint version of Bombieri–Vinogradov applies to both short sums. A modulus occurs at most $3^{\nu(\ell)}$ times per $d_1$ per sum, where $\nu$ counts distinct prime factors, by the possible exponents in $d_2$.

Consequently, writing $I_X=(1+CX/2,N]$, the two main terms together are

$$
\frac1{\phi(CD)}\int_{I_X}
\sum_{d_1\mid B^2}\chi(d_1)
\left(F_\ell(Y/d_1)+F_\ell((t-1)Y/(2Nd_1))\right)
\frac{dt}{\log t},
\quad
F_\ell(H)=\sum_{\substack{d\le H\\(d,D)=1}}
\frac{\chi(d)}{\phi([d,\ell^2])}.
$$

Here $W_\ell$ equals this expression up to $o(N/L)$ including the middle range. Endpoint equalities in prime counts are handled by left limits.

We detail the convergence used in evaluating this integral. For $\ell=1$, use $d/\phi(d)=\sum_{j\mid d}\mu^2(j)/\phi(j)$. The partial sums of $\chi(k)/k$ restricted to $(k,D)=1$ are bounded and converge to a positive constant by finite inclusion-exclusion and the alternating series for $\pi/4$. Hence $F_1(H)$ tends to a positive limit $F$ by absolute convergence of the outer series with weights $\mu^2(j)\chi(j)/(j\phi(j))$, whose product has positive factors. Excluding finitely many additional primes has the same effect as dividing the limit by their local factors

$$
f_p=\sum_{i\ge0}\chi(p)^i/\phi(p^i).
$$

Indeed the ratio follows from the two preceding series, or by summing first over powers of the excluded primes. When excluding just one further prime $p$, the bound for the partial sums is uniform in $p$ by subtracting the multiples of $p$ from the inner character series.

Splitting off powers of primes dividing $\ell$ now gives

$$
F_\ell(\infty)=F\prod_{p\mid\ell}g_p/f_p,\qquad
g_p=\sum_{i\ge0}\chi(p)^i/\phi(p^{\max(i,2)}).
$$

For odd $p$, $0<g_p<f_p$ and $g_p\ll p^{-2}$ by the geometric tails. In fact the first three terms in $g_p$ sum to $(2+\chi(p))/\phi(p^2)$, and $f_p-g_p=1-1/\phi(p^2)+\chi(p)(1/\phi(p)-1/\phi(p^2))$. The uniform partial sum bound also gives $|F_p(H)|\ll p^{-2}$ for every $p\nmid D$ by summing the absolute local coefficients. Both cutoffs in the integral tend uniformly to infinity. Hence

$$
W_\ell\sim \frac{2\rho(C)F}{\phi(CD)}
\left(\int_{I_X}\frac{dt}{\log t}\right)
\prod_{p\mid\ell}g_p/f_p .
$$

By finite inclusion-exclusion the weight avoiding all prime squares in $u$ through any fixed bound $P$ has a main coefficient bounded below independently of $P$, since $\prod_{p\nmid D}(1-g_p/f_p)>0$.

For clarity we bound the square tail without assuming uniformity of this asymptotic. Sum $W_\ell$ over primes $P<\ell\le L^2$, $\ell\nmid D$. The integrals above total $O((N/L)\sum_{\ell>P}\ell^{-2})$ by the uniform bound. The progression errors total $O(N/L^8)$ since there are at most $L^2$ choices and all moduli are at most $CD Y L^4\le\sqrt N/L^J$. To bound the repeated middle ranges let $h(p)$ count primes $\ell\le L^2$ with $\ell^2\mid p-1$. Then $\sum_{p\le N}h(p)^4\ll N/L$. Indeed expand over ordered quadruples. Their lcm of squares is at most $L^{16}$, and the count in the class one modulo each such $h$ is $O(N/(\phi(h)L))$ by the same theorem with, for example, $A=20$. Summation converges after grouping repetitions since $\sum_\ell1/\phi(\ell^2)<\infty$. Hölder with exponents $2,4,4$ on $|M|,h$ and the support indicator gives $\sum |M(p)|h(p)=o(N/L)$.

Finally $\rho(\ell^2v)\le3\rho(v)$ for primes $\ell$, and $\sum_{v\le H}\rho(v)\ll H$ by summing the divisor formula with the bounded character sums on the inner divisors. Thus squares of primes above $L^2$ cost $O_B(X/L^2)$ even without primality. Take $P$ large and then $X$ large to retain positive weight on squarefree $u$. Such $u$ have only the required prime factors. This proves the lemma.

### Recovering the second integer

Impose

$$
a^2-eb^2=1,\qquad a\ge2,\qquad a<e,\qquad b\ge1 .
\tag{1}
$$

Encode the inequalities by four-square sums for $a-2,e-1-a,b-1$. In $D_U$ for $U\subseteq S$, $a,b$ must be integers. At odd primes allowed in denominators this follows by nonsquareness of $e$ and at two by its odd valuation. In either case negative valuation of a term would be impossible in the norm equation. Thus the witnesses to inequalities need only certify the indicated real signs. Integral values satisfying the bounds admit integral witnesses.

There is a unique positive integral pair in these bounds. The positive norm-one units greater than one are powers of the smallest such unit, by division between consecutive powers. The smallest has first coordinate $a_0$ satisfying $a_0^2\ge e+1$, so its square already has first coordinate $2a_0^2-1>e$. Our chosen pair satisfies (1) by expansion. From $B=b/2$ one recovers $h$ by its unique exponent above three, proving injectivity.

### Denominators with controlled witnesses

We need an equation giving nonzero denominators divisible by arbitrary integers, while keeping every rational witness integral at certain primes. For a positive even squarefree integer $N$ use

$$
A^2-Nd^2=1,\qquad z_1^2+z_2^2+Nz_3^2+Nz_4^2=1+8N(A-2).
\tag{2}
$$

Every rational solution has $d\ne0$ by positivity. At every prime $q\mid N$ with $q\equiv3\bmod4$ all six coordinates are integral. Indeed the two terms of the first norm have different valuation parity, and the second form groups into pairs with different valuation parity since $-1$ is nonsquare.

For any positive integer $m$ there are integral solutions with $m\mid d$. Take arbitrarily high powers of a nontrivial positive Pell unit greater than one that reduce to one modulo $m$, using Pell's theorem and the finite unit group modulo $m$. The target of the second form tends to infinity and is a unit square at every prime dividing $2N$. At other primes the first three terms already represent every residue primitively. Fix the third variable to one and intersect two translated square sets of size $(p+1)/2$, then lift by a nonzero derivative. The [primitive quaternary representation theorem, Schulze-Pillot, slides 4–5](https://www.math.uni-sb.de/ag/schulze/Talks/schulzepillot_beijing_2012_handout.pdf#page=2) gives integral representation for all sufficiently large such targets.

Consequently a test

$$
F(l,m,n)=d^2 H(v)
\tag{3}
$$

with fresh witnesses of (2) admits integral auxiliary coordinates whenever the ternary form represents $H(v)$ rationally, by clearing a common denominator. Conversely a rational test solution gives rational representation.

### Main predicates

Use one fixed polynomial per direction $C=A,B$. On input $(e,m)$ recover the integral pair of (1) by bounded search, rejecting failure. Decode the tuple and check the encoding. Require $m$ to be the product of a subset $V\subseteq S$, and accept if the program for $C_V$ accepts $x$. This is one computably enumerable relation per direction, so by [Davis–Putnam–Robinson–Matiyasevich](https://math.mit.edu/~poonen/papers/aws2003.pdf) it is $\exists z\in\mathbb Z^j,\ f_C(e,m,z)=0$ for a fixed polynomial. Signs and four squares convert the natural-number formulation to integers.

Both main systems impose (1). Use (3) with $N=e$ for the following two tests on a scalar $v$.

$$
\begin{array}{ll}
 l^2-e m^2+b n^2,& H(v)=1+64 b e^3 v^2,\\
 l^2+m^2+n^2,& H(v)=1+7v^4.
\end{array}
\tag{4}
$$

In the first line $b$ is the recovered Pell coordinate. At odd $p\in S$ it has valuation one. If $v$ has negative valuation, the target has odd valuation with leading unit the leading unit of $b$ times a nonsquare. The binary part of the form has even valuation when nonzero, so an odd valuation on the left requires the leading unit of $b$ times a square. Thus the first test forces integrality at those primes. The second forces integrality at two. Otherwise dividing by $v^4$ gives a sum of three rational squares equal to seven modulo eight. A minimal power-of-two denominator would give a sum divisible by four with some odd term, impossible, and three integral squares cannot give seven modulo eight.

Both tests admit integral witnesses for integral $v$ and also for $v$ with denominator an odd prime $t\notin S$. For the first form the target is a unit square at primes dividing $2eb$. Indeed if $t$ divides $e$ or $b$, the exponent three on $e$ or the valuation at least three of $b$ suffices. At all other primes the form is isotropic by the finite-field argument above, so represents everything by a hyperbolic plane. For the second form only two needs checking. For even $v$ the target is a square there. For odd $v$ it is eight modulo sixteen. Every $2$-adic integer of valuation one is a sum of three squares by subtracting one or one and four to leave a unit square, and multiplication by four covers valuation three. Real solvability is immediate. Hasse–Minkowski gives rational representation in each case. For the indefinite form, if the homogenized solution has last coordinate zero then the form itself is isotropic, which also suffices.

Use the disjunction of these clauses.

1. Impose $f_C(e,m,z)=0$ and $my=1$. Test $m$ and every coordinate of $z$ by both lines of (4).
2. Impose $2\sum_{i=1}^4 v_i^2+3\sum_{i=5}^8 v_i^2=1$ and test each $v_i$ by both lines.
3. Impose $2y=1$ and $16v=e-14$, testing $v$ by the second line only.

Use zero-one selectors summing to one, multiplying residuals by the active selector and forcing inactive variables to zero. Over $D_U$ for $U\subseteq S$, the first clause requires integral $m,z$, and an accepted product is invertible exactly when $V\subseteq U$. This gives $C_U$ by monotonicity. The second clause has no integral solution. The third fails either because two is not inverted or because $e\equiv6\bmod16$ and $v$ cannot be integral at two.

For an odd prime $t$ outside $S$ use the second clause over $D_{\{t\}}$. Write $(t^2-3)/2$ as four squares, set the next four coordinates to $(1,0,0,0)$ and divide all eight by $t$. For two outside $S$ use the third clause with integral $v$. In these positive instances always take the intended integral pair in (1).

### Making one prime control every rational solution

For the first system, apply an additional test (3) to **every** main unknown $v$, including selectors and all witnesses introduced so far. Keep these additional tests active throughout the entire main alternative, even for an unknown set to zero by an inactive inner clause. Use $N=e$ and

$$
F=l^2+m^2+en^2,\qquad H(v)=1+64e(8e-1)v^2.
\tag{5}
$$

Every rational solution has $v$ integral at $q$. Otherwise the target has odd valuation and leading unit that of $e$ times a nonsquare, whereas the form after division by $d^2$ could have odd valuation only with leading unit that of $e$ times a square. Here $-1$ is nonsquare at $q$. Once $v$ is integral there, (2) and the same minimum valuation argument show that every auxiliary coordinate is integral at $q$ as well.

Conversely (5) admits integral auxiliary coordinates for **any** rational $v$ integral at $q$. There the target is a unit square. At all other odd factors of $e$, $-1$ is a square so the form is isotropic. At two, $-e$ is a sum of two squares since $-e/2$ is one or five modulo eight, hence a square or four plus a square, and two is itself a sum of two squares. Elsewhere use isotropy as before. Positivity, Hasse–Minkowski and (2) give the assertion. Thus all intended positive instances still lift for $U\subseteq S$ and for $U=\{t\}$ with $t\notin S$, $t\ne q$.

Each system has three alternatives, its main part and either of two extra choices $m_j d=1$ for $j=1,2$, with a fresh common variable $d$, distinct from the witnesses in (2), set to zero in the main part. The first system also has three free variables $v_0,v_1,v_2$ on either extra choice, each with a test (5). They and their test witnesses are set to zero in the main part. Call these three variables tags. Use three idempotent activation flags with pairwise products zero and sum one. Force inactive coordinates to zero and impose equations only on the active alternative.

In the second system use the main part without (5) and no scaling anywhere. In the first system store **every** unknown, including activation flags, tags and final witnesses, multiplied by $e$. For the main unknowns, including their tests but excluding the three outer flags, also store $Y=ev^4$ for each $X=ev$ by imposing $e^3Y=X^4$. These fourth-power equations are not used for tags or their witnesses. Substitute all divided variables and clear denominators before making gates.

Over a subring of the rationals we can read the alternatives over the fraction field. The actual activation flags are zero or one. In the main alternative the fourth-power equations force each recovered main unknown to lie in the subring, since $e$ is squarefree. For $U\subseteq S$ neither additional choice can occur even with scaling, because $e/m_j$ is unavailable. Over every local ring one $m_j$ is a unit, so the corresponding choice with tags zero and integral witnesses gives both solutions by base change from $\mathbb Z[1/m_j]$.

On every rational solution of the first system, **all stored coordinates vanish modulo the same prime $q$**, by (5), the zero rules and $(m_j,q)=1$. All computed wires therefore have identical residues across these solutions. The freedom to choose the tags integral only at $q$ will permit a determinant supported on $q$ alone.

### Circuit

Use a selector wire $j$ with value zero for system $A$ and one for $B$. Impose $j^2=j$. Multiply residuals by $1-j$ and $j$ respectively and force all inactive unknowns to zero. Use an input wire $\iota=e$ and a literal wire $v$ fixed by fresh wires $z,w$ through

$$
v-1+zw=0,\qquad w=0,\qquad zv=0.
$$

Thus $v=1,z=w=0$. Use only addition, subtraction, multiplication and zero tests. The input enters only via $\iota v$ and the only bare constant is the displayed one. These identities over the rationals hold for the constructed solutions over each localization and persist under base change.

Define three distinguished wires $Z,H_1,H_2$ in each system. In the first they are the stored tags $ev_0,ev_1,ev_2$. In the second they are $d$ and the activation flags of the two additional choices. Put $R_0=e/q$. Index the two extra choices here by $\lambda=1,2$ independently of the system selector. The following formulas specify rational points of the first system.

$$
d=1/m_\lambda,\qquad v_0=1/(R_0m_\lambda),\qquad
v_k=\mathbf1_{k=\lambda}/R_0\quad(k=1,2).
$$

Choose integral witnesses of (5), possible since these tags are integral at $q$. At either point the only potentially nonintegral **stored** inputs are $ed$ and $Z$, both with denominator dividing $m_\lambda$. In the corresponding second-system point only $d$ may have such a denominator.

Choose a fixed $K\ge2$ bounding the total formal degree of every computed wire in the three inputs first-system $ed,Z$ and second-system $d$, all other inputs treated as coefficients. Adjoin powers through $Z^K$ by successive multiplication in each system and include fresh terminal copies $i,l,l'$ per system of

$$
Z^K,\qquad Z^K H_1,\qquad Z^K H_2
$$

respectively. These copies have no further uses. Assign fresh copies to gate arguments as needed, tying copies by equalities along paths. Thus products have distinct inputs and no ordered product repeats. Linear terms within a gate involve distinct wires. Keep the special equations for $v,z,w$ unchanged and use the original input wire in $\iota v$. These operations preserve the degree bound and agreement of residues. In either specified point every wire becomes integral on multiplication by $m_\lambda^K$.

## 2. A matrix space with two pivots

Use ordinary row and column indices consisting of the wires and an extra index $u$. Use the following linear forms $F_h$ on this block.

* Include $M_{qu}-M_{uq}$ for every wire $q$.
* Translate circuit equations by replacing a product $q q'$ by $M_{qq'}$, a linear term $q$ by $M_{qu}$, and the literal constant in the special equation by $M_{uu}$.

All coefficients are $0,\pm1$. Adjoin a pair of slack indices $h+,h-$ on both sides per form. Add two rows $a,b$ and one column $0$. Write $\alpha=M_{a0},\ \beta=M_{b0}$. Impose

$$
\begin{aligned}
M_{u0}&=\alpha+\beta,& M_{\iota0}&=e(\alpha+\beta),\\
M_{au}&=\alpha,&M_{bu}&=\beta,\\
M_{aj}&=0,&M_{bj}&=\beta,\\
M_{s0}&=M_{as}=M_{bs}=0 &&(s\text{ slack}),\\
M_{h+,h+}-M_{h-,h-}&=F_h(M).
\end{aligned}
$$

Call this rectangle the core. For each core row $q\ne b$ add a private column $\bar q$ supported only at $q$. For each core column $q\ne0$ add a private row $\bar q$ supported only at $q$. All these allowed positions are independent. Finally add one isolated row and column with just their intersection allowed, freely. Call this extra index $\star$. The resulting matrices are square of size $n$ equal to the sum of the two core dimensions. Call their module $W$.

With $e_i$ denoting coordinate vectors on the appropriate side, put

$$
D_a=e_a(e_0+e_u)^t+(e_u+e\,e_\iota)e_0^t,\qquad
D_b=e_b(e_0+e_u+e_j)^t+(e_u+e\,e_\iota)e_0^t.
$$

They give the two pivot directions. The kernel of both pivots has the following simple basis.

1. Use the isolated unit, the private units and every free unit in rows $a,b$ or column $0$.
2. Away from these rows and column in the core use every unit involving slack except the slack diagonal. For each pair add the outer square of $e_{h+}+e_{h-}$.
3. For ordinary indices $q,q'$ use $(e_q+p)(e_{q'}+p)^t$, where $p$ sums the slack vectors $e_{h+}$ or $e_{h-}$ matching the positive or negative occurrences of $M_{qq'}$ in the forms.

These products satisfy the equations. Eliminate the pivots, then the ordinary block, then equal residual slack diagonals and finally the free units. This gives unique coefficients by integral linear operations on the entries, hence a split basis after every base change. Let $r$ be its length including the pivots.

Use these matrices as third slices, replacing $D_b$ by $D_b-D_a$ and then applying the row change $e_b\mapsto e_b+e_a$, fixing other vectors. The difference becomes $e_b(e_0+e_u)^t+(e_a+e_b)e_j^t$. All fixed simple slices remain binary, since those involving row $b$ are units. Only $D_a$ contains $e$, in one position. Both changes are unimodular and we undo them for the proof. Private and isolated units give all row directions except $b$ and all column directions except $0$. The slice $D_b$ supplies the missing directions by projection and subtraction, proving splitness in the other modes.

## 3. Normalized products

Over the rationals let $xy^t\in W$ have $\alpha\ne0$. Normalize the vectors by $x_a=y_0=1$, dividing the product by its pivot. Then $y_u=1,y_j=0$, so $M_{bj}=\beta$ forces $x_b=0$. Hence $x_u=1,x_\iota=e$. All slack components vanish by the zero conditions. The isolated components vanish by support. Private rows vanish since column zero is nonzero. Private columns vanish since the left vector has at least two nonzero core coordinates. The ties now identify the wire values on both sides and the circuit enforces the first system.

For $\beta\ne0$ normalize $x_b=y_0=1$. Now $y_u=y_j=1$, forcing $x_a=0$. The same equations give the second system. Conversely either system produces the corresponding normalized product by these formulas, also over any ring. For $U\subseteq S$ a normalized product of the respective type over $D_U$ therefore exists exactly when $x\in A_U$ or $x\in B_U$, respectively, with $x$ now denoting the encoded input.

For either normalized pair, keeping one vector fixed forces the other up to scalar. Indeed if $hy^t\in W$, the equations at $j$ eliminate the opposite pivot row. Column zero fixes the unit and slack entries and kills the private and isolated rows. The ties fix the wires as multiples of the given ones. For $xk^t\in W$ the occupied pivot row fixes $k_u=k_0$ and kills the slack entries, the private and isolated columns vanish by support, and the ties give the result.

## 4. Completing two columns by one simple matrix

Rank is the minimum length of a list of simple matrices whose span over the coefficient ring contains all slices. The third factors give exactly the required coefficients. For a split list of $r$ slices, attainment at $r$ is equivalent to a simple basis of the slice module. Indeed write the flattening as $LY$, where $L$ lists the simple matrices and $Y$ is square. A left inverse of the flattening gives a left inverse of $Y$, so $Y$ is invertible by determinants. The lower bound follows by passage to a residue field.

Consider either system, with its pivot $\alpha$ or $\beta$, and put $s=q$ for the first and $s=1$ for the second. Set aside the corresponding $D_a$ or $D_b$ and the two units $E_{il},E_{il'}$ from that system's terminal copies. The units occur since the terminal copies participate in no products with each other. The three vacated coefficients are read by the pivot and $M_{il},M_{il'}$.

Take the two normalized solutions at the named choices $d=1/m_j$ for $j=1,2$. The distinguished values are $Z=s/m_j$ and $H_k=s\mathbf1_{k=j}$. Multiplying each normalized vector by $m_j^K$ gives integral vectors by the degree bound. The two resulting outer products have vacated coefficient columns

$$
\begin{pmatrix}
m_1^{2K}& m_2^{2K}\\
s^{2K+1}&0\\
0&s^{2K+1}
\end{pmatrix}.
$$

These products belong to the integral slice module since its defining equations hold over the rationals and have integer coefficients. The two minors involving the first row have gcd $s^{2K+1}$. By Bézout append $(0,h,h')^t$ to make this the determinant. The corresponding matrix $hE_{il}+h'E_{il'}$ is simple because the units share a row.

For the second system this gives an integral simple basis of $\ker(\alpha|_W)$, retaining all other pivot-zero generators. Thus splitting $D_a$ into two terms always gives rank at most $r+1$. A normalized first solution gives rank $r$ by adjoining its product instead. This proves rank optimality when any prime outside $S$ other than $q$ is inverted. If $q$ is inverted the determinant $q^{2K+1}$ from the first system is itself a unit. Apply both completions at once, with disjoint sets of three vacated coordinates. Their off-diagonal blocks vanish because the opposite system is inactive and its terminal values are zero. This proves optimality also in the last case.

Over a local ring both normalized solutions exist by Section 1 and can directly replace $D_a,D_b$. This also works over finite commutative rings by their decomposition into local factors.

## 5. The first pivot under arbitrary split products

Take any $D=D_U$ and let the split third slices of $Z$ span $V$. A decomposition at length $rc$ gives a split simple basis of $W\otimes V$. Every basis product nonzero in the isolated $(\star,\star)$ block must be supported entirely on that block by the forbidden cross entries, working over the fraction field. The nonzero projections therefore give a simple basis of $V$, forcing $R(Z)=c$.

It remains to prove necessity of $x\in A_U$ when $U\subseteq S$. Write a basis product $fg^t$ in blocks. Whenever $H=f_a g_0^t$ is nonzero, fix auxiliary row and column indices giving a nonzero entry there. The corresponding evaluation belongs to $W$ and normalizes over the rationals to a first-system product $xy^t$. Varying just the auxiliary row and then just the auxiliary column, Section 3 gives $f_i=x_i f_a,\ g_j=y_j g_0$. Thus the whole product is $xy^t\otimes H$.

Modulo $q$ all basis products having nonzero $H$ belong to one fixed line tensored with the reduction of $V$, by Section 1. Hence at most $c$ have nonzero $H$ before reduction, since the entire basis is split. Projection onto that block surjects onto $V$, so exactly $c$ occur and the blocks form a basis of $V$. Each block is primitive by splitness, meaning its entries generate $D$. As the product has entries in $D$, taking a Bézout combination shows that $xy^t$ has entries in $D$ as well. This gives a normalized solution over $D$, forcing acceptance by the first system. Taking $Z$ to be a scalar unit proves the one-copy necessity, and tensoring witnesses proves sufficiency in the product law.

**Why splitness matters.** Take an encoded failure of $A_\varnothing$ over the integers. The scalar auxiliary $[m_1^{2K}]$ has rank one. Nevertheless $m_1^{2K}T$ has rank $r$. Use the simple basis of $\ker\alpha$ from Section 4 and just the first cleared first-system product, with pivot $m_1^{2K}$. They span the scaled slices since subtraction of this product from $m_1^{2K}D_a$ leaves an integral element of that kernel. Rational flattening gives the matching lower bound. Thus even independent auxiliary slices of optimal rank can erase a failure when the inclusion does not split.

## 6. The second pivot in every full restriction

Full subrank of a tensor with square slices of side $N$ means the slice module contains $N$ products $f_tg_t^t$ with the two lists of vectors unimodular bases. Indeed if the first two restriction maps are $L,R$ and the selected slice combinations are $H_t$, then $LH_tR^t=E_{tt}$. Sum and take determinants to get invertibility, then undo the maps. Conversely use the inverse basis matrices and the indicated slice combinations.

The private and isolated slices together give a coordinate restriction to $\Delta_{n-1}$. A normalized second-system solution gives the missing term, since its two vectors have unit entries precisely where needed to complete both coordinate bases. Thus $x\in B_U$ suffices for full subrank over $D=D_U$, and the same construction always works locally, over finite rings and over all $D_U$ with $U\not\subseteq S$.

For necessity take **any** auxiliary $Z$ of format $m\times m\times c$, with $m\ge1$, and suppose the product has subrank $nm$. Use the two bases above, again suppressing the column label and writing vectors in blocks. Every auxiliary row and column evaluation belongs to $W$.

For each private row the corresponding $m$ rows of the left basis matrix are independent over the rationals. Pick $m$ columns with independent blocks there. In each such column the right vector can only be supported at the unique core column paired to this private row. Likewise each private column forces $m$ choices with left vector supported at its paired core row. These classes are disjoint. Two distinct private rows would force incompatible right supports, and a private row and a private column cannot both occur in the same pair since their intersection is forbidden. The analogous assertion holds for two private columns.

The isolated left block similarly forces $m$ further choices with both vectors supported on the isolated blocks. Their right and left vectors exhaust both isolated spaces over the rationals, and no other position can have an isolated component. The two isolated diagonal blocks are unimodular by taking determinants. Delete these choices and the isolated rows from the two basis matrices.

There are now $(n-2)m$ chosen positions. The private column choices span exactly the left core rows other than $b$, while the private row choices are the only positions with a nonzero left private block. Indeed all the right directions on each forced core column are already exhausted by its $m$ independent basis columns. Thus any further left private block would force dependence. The same argument applies with the sides exchanged.

Order the left rows by private blocks, then $b$, then the remaining core rows. Order its columns by private row choices, then the $m$ unchosen positions, then private column choices. This matrix is block lower triangular. The analogous right ordering exchanges private rows and columns and uses $0$ in place of $b$. Consequently on the unchosen positions both the left $b$ blocks and the right $0$ blocks form unimodular bases of $D^m$.

In each of these positions fix auxiliary row and column indices at which the $(b,0)$ block has nonzero entry. This evaluation belongs to $W$ and normalizes to a second-type product over the rationals. Varying first the auxiliary row alone and then the column alone, the final paragraph of Section 3 makes the corresponding vectors proportional to those normalized vectors, with scalars given by the entries in blocks $b,0$. The product factors as a normalized second-type matrix times $f_b g_0^t$. The latter matrix is primitive since both vectors are basis columns, forcing a normalized solution over $D$. Hence $x\in B_U$. Also the $m$ blocks $f_b g_0^t$ belong to the slice module of $Z$ and certify $Q(Z)=m$.

Taking the scalar unit as auxiliary proves necessity for one copy. Tensoring positive witnesses gives sufficiency in the subrank product law.

## 7. The two exponential rates

The following constructions are integral, so apply after extension to every coefficient ring in the theorem. For rank, keep the fixed simple basis of $\ker\alpha$ from Section 4. With a formal variable $s$ set

$$
X=e_z+s(e_a+e_u+e\,e_\iota)+s^2e_w,\qquad
Y=e_z+s(e_0+e_u+e\,e_\iota)+s^2e_w.
$$

In $XY^t=\sum_{i=0}^4 s^i H_i$ the matrices $H_0,H_1,H_2-D_a$ belong to $\ker\alpha$ inside $W$. Indeed the ordinary coordinates agree, the selector is zero, $zw$ cancels the constant through degree two, the zero test on $w$ begins at degree three, and the only use of $\iota$ multiplies by the vanishing literal wire. The remaining pivot constraints follow immediately.

In the basis presentation multiply the fixed simple slices by $s^2$ and replace $D_a$ by

$$
XY^t-H_0-sH_1-s^2(H_2-D_a).
$$

The corrections can be absorbed in the third factors of the fixed terms. Thus $r$ polynomial simple tensors have sum beginning with $s^2 T(e)$ up to an invertible change of slice basis. Extracting degree $2k$ in the grouped power distributes the degree among three vector factors, giving

$$
r^k\le R(T(e)^{\otimes k})\le \binom{2k+2}{2}r^k.
$$

For subrank take the private and isolated units and $D_b$, permuting to put these units and the pivot $(b,0)$ on the diagonal. The remaining entries in $D_b$ change at least one of its two distinguished coordinates to a different one. In the power retain in all three modes words with exactly $h$ distinguished coordinates. Every term containing a changed entry disappears since it has strictly fewer distinguished coordinates on at least one side than on the slice label. Thus

$$
n^k\ge Q(T(e)^{\otimes k})\ge
\max_h\binom{k}{h}(n-1)^{k-h}\ge n^k/(k+1).
$$

Taking roots gives both limits. Thus even simultaneous knowledge of both rates and every local answer leaves the full range of monotone computably enumerable choices on the prescribed finite lattice.

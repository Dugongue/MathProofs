# Local comparison, bounded errors and prime orders

[The first note](PrimeWindows.md) used order to recognize consecutive prime logarithms. On another sequence a single bounded interval suffices for an existential reduction. We also allow errors in the sparse successor relation and classify a family of prime divisor predicates. These are written proofs.

## 1. One interval suffices

There is a computable increasing sequence $P$ of prime logarithms with gaps tending to infinity and consecutive ratios tending to one for which, writing $I=(-1,1)$, we have:

* The full theories of $(\mathbb R,0,+,P,1)$ and $(\mathbb R,0,+,I)$ are decidable.
* The existential theory of $(\mathbb R,0,+,<,P)$ is decidable, including negated atoms.
* The primitive positive theory of $(\mathbb R,0,+,P,I)$ is computably enumerable complete. This uses only conjunctions of atoms and existential quantification. The same holds with $<$ and $1$ in place of $I$.

Put $M=10^9$ and $C_n=100^{n+2}$ for $n\ge1$. Form four integer centers per index:

$$
\begin{aligned}
 A_n&=M C_n+100,\\
 B_n&=M(C_n+n)+1000,\\
 D_n&=M(C_n+n^2)+10000,\\
 E_n&=A_n+2B_n+4D_n .
\end{aligned}
$$

Also use centers $M m^2+100000$ for positive integers $m$ unless $m^2$ lies within $10^n$ of $C_n$ or $7C_n$ for some $n$. For each center $t$ use the log of the least prime in $[e^t,e^{t+1})$, as in the first note.

Each excluded interval has length $2\cdot10^n$ while nearby squares have spacing above $100\cdot10^n$. Successive intervals are separated by increasingly many squares. Thus eventually at most one consecutive square is omitted at a time, giving the ratio limit, which persists on adding points. The four special centers divided by $M$ lie within $10^n/2$ of their respective reference centers for all sufficiently large $n$, since deviations are quadratic at most. Thus their separation from surviving squares tends to infinity. Within the triple near $C_n$ the gaps grow as $n$ and $n^2-n$, up to fixed scaling and bounded perturbation. Between groups the separations also diverge.

Use the test
$$x,y,z,w\in P,\qquad |x+2y+4z-w|<10.$$
Here $|L|<k$ for a positive integer $k$ means $\exists t\,(I(t)\land kt=L)$, moving negative terms across the equality. The integer centers satisfy exact equality since the error is below 8 and the center difference is divisible by 100. Reduce modulo $M$ and divide the residues by 100. The labels are $1,10,100,421,1000$, with no wrap. The weighted sum with weights $1,2,4$ can equal a label only as $1+2\cdot10+4\cdot100=421$. Indeed a summand 1000 is too large. Using 421 could only target 1000, with 421 occurring just once at weight 1 or 2, impossible modulo 10 since the units digit is between 1 and 7. With powers of ten there are no carries.

In $A_i+2B_j+4D_k=E_n$ an index exceeding $n$ is impossible since $E_n<8MC_n$ and $C_{n+1}=100C_n$. All three sequences increase strictly, forcing $i=j=k=n$. Every genuine quadruple passes.

For a certified quadruple put $u=y-x$, $v=z-x$. They differ from $Mn$ and $Mn^2$ by less than $M/1000$. Recognize one by $|u|<3M/2$. Test $i+j=k$ by $|u_i+u_j-u_k|<M/10$. For $s=i+j$, test $ij=k$ by
$$|v_s-v_i-v_j-2u_k|<M/10.$$
Errors are below $5M/1000$ and nonzero discrepancies cost at least $M$. This defines positive integer arithmetic, proving hardness by [DPRM](https://www.scholarpedia.org/article/Matiyasevich_theorem).

For the upper bound enumerate indices for all $P$ witnesses and eliminate remaining linear real constraints. Decide signs of rational linear forms in these points and 1 by combining repetitions, using independence to detect zero and approximating until any nonzero sign is certified. Independence including 1 follows by exponentiating a cleared relation and using transcendence of $e$ and unique factorization. Thus the unordered proof of Section 1 of the first note can keep 1 fixed as an auxiliary vector. The interval alone is definable in ordered additive reals with 1, whose linear theory is decidable. Section 2 of the first note applies by the ratio limit.

## 2. Recovering addition despite bounded signed errors

Fix an integer $K\ge1$. We construct a computable set $S$ of positive integers. On the multiplicative monoid of positive integers allow **any** binary predicate $R$ such that

$$x\in S\ \Longrightarrow\ R(x,x+1),\qquad R(x,y)\ \Longrightarrow\ 1\le |y-x|\le K.$$

Then ordinary addition is primitive positive definable, uniformly for that $K$. The relation may be multivalued and extra answers may occur everywhere. For computable $R$ the primitive positive theory is computably enumerable complete.

Define $F_0=R$ and
$$F_{j+1}(x,y)\iff R(x,y)\land\exists z\,[R(y,z)\land F_j(xz,y^2)].$$
Choose $J$ with $2^{2^J}>K$. For $x>2K^2$, $F_J(x,y)$ implies $|y-x|=1$. Indeed if $y=x+e$ and $z=y+f$, then
$$y^2-xz=x(e-f)+e^2.$$
Its magnitude is at most $K$, forcing $e=f$. The next error is $e^2$ and the input $xz$ stays above the threshold. Iterate. To ensure $F_J(x,x+1)$ include in $S$ the inputs $x_i=(x+1)^{2^i}-1$ for $0\le i\le J$ and $x_i+1$ for $0\le i<J$. Take $z=x_i+2$.

Start with the explicit sparse set in Section 4 of the first note, perform this enlargement on every input and include 1. The enlarged inputs are at least their starting value, so the same polylogarithmic counting bound holds with a constant depending on $K$.

One is the unique idempotent. Guess $t$ with $R(1,t)$, so $t\ge2$ and $t=2$ is available. Require $d=t^m l$ with positive variable $l$ and fixed $2^m>2K^2+2$. Define $H(a,b,c)$ by these conditions and
$$F_J(dac,u),\quad F_J(dbc,v),\quad F_J(dab,w),\quad F_J(dc^2w,uv).$$
Every $a+b=c$ passes by taking $t=2$ and $d=2^k$ sufficiently large. Conversely the four errors $\epsilon_i$ are signs. Expansion gives
$$dc(a\epsilon_2+b\epsilon_1-c\epsilon_3)=\epsilon_4-\epsilon_1\epsilon_2.$$
The right side has magnitude at most 2, so some signed sum of $a,b,c$ vanishes.

Force constants 2 and 4 by applying $H$ to two copies of 1 and two copies of 2 respectively. Force 3 by $H(2,1,r)\land H(r,1,4)$.

Use the domain $D(X):\iff\exists t\,H(3t,1,X)$. Exactly one of $\pm X$, written $X^*$, is 1 modulo 3. Decode $X$ as $u=(X^*-1)/3$. Every positive $u$ has a code $3u+1$. On domain elements use
$$A(X,Y,Z):\iff\exists W,s\,[H(X,Y,W)\land H(Z,1,W)\land H(W,1,3s)].$$
The last conjunct forces $3\nmid W$. Thus $W=|X^*+Y^*|=|Z^*+1|$, since the differences vanish modulo 3. Both signed sums are 2 modulo 3, so they agree. Hence $u+v=w$ on decoded values. For correct positive codes take $W=X+Y=Z+1$ and $s=(W+1)/3$.

To impose $uv=w$, use four $A$ gates to require the decoded sum of $X,Y,Z,Z,Z$ to be the decoding of the monoid product $XY$, requiring domain membership throughout. Indeed $(XY)^*=X^*Y^*$, so this product decodes to $u+v+3uv$. Again every correct positive computation has witnesses.

Finally link an actual input $x$ to $X$ by $H(3x,1,X)$ so its decoding is $\pm x$. Force positivity by the encoded circuit
$$1+\sum_{i=1}^4(a_i^2+b_i^2)=u+2\sum_{i=1}^4a_i b_i,$$
using code 4 for one. Soundness follows from $u=1+\sum(a_i-b_i)^2$. Conversely Lagrange's four-square theorem gives such a decomposition of $u-1$, and each difference has positive representatives. Link all inputs and use $A$ to define actual addition. All circuits expand to finite existential conjunctions.

## 3. Exactly what a family of prime divisors can encode

Write $U_Q$ as in Section 5 of the first note. For each $j\ge1$ choose an odd prime $q_j$ of order $2^j$ for the base 2. Any prime factor of $2^{2^{j-1}}+1$ works. For $A\subseteq\mathbb N$ (indices start at zero), take
$$Q=\{q_{2i+1}:i\ge0\}\ \cup\ \{q_{2i+2}:i\in A\}.$$

The first-order theory of multiplication with $U_Q$ and the weak monadic second-order theory of $(\mathbb N,<,A)$ effectively reduce to each other. Weak set quantifiers range over finite subsets.

**From sets to primes.** Use the definable exponent coordinates of the first note. The least exponent in each nonempty column is its period. Periods congruent to 2 modulo 3 are precisely $2^{2i+1}$, since powers of 2 alternate residues. They represent positions $i$ in order. Existence of a column with double that period tests $A(i)$. Products of the corresponding mandatory primes code all finite subsets by divisibility. Quantify over arbitrary products and interpret set equality extensionally on those primes.

**From primes to sets.** For a positive integer, store the binary bits of its 2-adic valuation in two finite sets, at position $i$ recording bits $2i,2i+1$. Store remaining valuations in three tracks of nonnegative integers of finite support, indexed by $i$:

1. the prime with mandatory period at $i$,
2. the optional prime there, with value forced to zero off $A$,
3. an enumeration of all remaining odd primes.

Infinitely many spare primes exist by considering odd orders greater than 6 in Bang–Zsigmondy. No individual odd prime is named. Multiplication is binary addition on the bit sets, expressed by finite sets of carry bits starting with zero carry, and coordinatewise addition on valuation tracks. For $U_Q$ require exactly one selected odd coordinate equal to 1, all other odd coordinates zero and positive 2-adic valuation. The valuation's bits below $2i+1$ or $2i+2$, according to the selected track, must vanish. These are order tests on paired bits.

To eliminate unbounded valuations represent a formula on a tuple by a weak monadic formula on its bit sets and a finite partition of positions by local Presburger conditions on its odd valuations. The all-zero tuple has one default color, so all other colors have finite support. The atomic tests above have this form, and common refinements handle Boolean operations. Keep restrictions on optional coordinates as separate conditions using $A$.

To project one integer with local triple $b$, refine the old-tuple colors on $a$ using, for every extended color $\tau$, the tests
$$\tau(a,0),\qquad \exists b\,\tau(a,b),\qquad \exists b\,(\tau(a,b)\land b_{\rm optional}=0).$$
These are Presburger tests. Guess the new bit sets, the extended coloring and a finite exception set by weak set quantifiers. Require local realizability, imposing the optional restriction off $A$, and require $\tau(a,0)$ away from the exceptions. This suffices by choosing witnesses only at the finitely many exceptions. Conversely the support of any witness supplies the exceptions. With no free integers the colors are computable by Presburger decision. This proves the reverse translation.

For periodic $A$ this gives decidability by [Büchi's theorem for weak monadic logic](https://traytel.bitbucket.io/papers/ffm15-ws1s/ws1s_derivatives.pdf). There are also computable undecidable examples. In an effective one-to-one enumeration of the infinite halting set, concatenate the words $1\,0^{e+1}\,1$ for enumerated $e$. Use the positions of ones as $A$. Each bit is computable by waiting for a long enough prefix. Two consecutive marked positions separated by exactly $e+1$ zeros detect halting. The prime set can be chosen computably by taking least prime factors, since a candidate prime determines its possible slot by its order. Both outcomes occur with computable predicates and identical mandatory columns.

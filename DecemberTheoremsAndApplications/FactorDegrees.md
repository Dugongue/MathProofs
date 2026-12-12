# Which extension degrees allow an integral matrix factorization?

**Every nonempty additive subsemigroup of the positive integers occurs, already for one $2\times2$ rank-one matrix over an imaginary quadratic ring of integers.** Thus a system of four product equations can admit integral solutions over some extension of each degree $3,5,6$ and every degree from $8$ onward, with exactly the degrees $1,2,4,7$ missing. It has solutions over the base field and over every completed local integer ring.

We give an exact test in the base class group, a construction realizing arbitrary such sets, and explicit bounds for both the input matrix and a field of solution. For every allowed degree $n\ge2$ the field can have normal closure with group $S_n$ linearly disjoint from any prescribed finite extension of the base. These are statements about the existence of a suitable extension in each degree. They do not assert solvability in all extensions of that degree.

**Status.** The algebraic results are unconditional. The two explicit size bounds use [OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). No independent certification or priority claim is made.

## The degree test

Let $K$ be a number field, $R=\mathcal O_K$ and $M\in R^{u\times v}$ of rank $r>0$. Write
$$
P=MR^v,\quad Q=(MK^v)\cap R^u,\quad
c=[\bigwedge^r Q]\in\mathrm{Cl}(R),\quad
\mathfrak d=(\text{all }r\text{-minors of }M).
$$
Let $S(M)$ consist of the positive integers $n$ for which some degree-$n$ extension $L/K$ admits $M=UV$ over $\mathcal O_L$, with $U$ of size $u\times r$ and $V$ of size $r\times v$. Prescribing every entry gives a special case of the bilinear equations of [Fedor Manin, §7](https://arxiv.org/pdf/2007.10632#page=17).

**Theorem.** One has
$$
\boxed{\quad n\in S(M)\ \Longleftrightarrow\
\exists\ \mathfrak a\mid\mathfrak d^{\,n}
\text{ integral with }[\mathfrak a]=c^{-n}.\quad}
$$
In particular this test needs no search over extensions of $K$.

First recall why the base-ring criterion is the case $n=1$. Such a factorization is equivalent to a free intermediate lattice $P\subseteq W\subseteq Q$ of rank $r$, by taking the columns of $U$ as its basis. The determinant line of $W$ is $\mathfrak b\bigwedge^r Q$ with $\mathfrak b\mid\mathfrak d$. Indeed local Smith form gives $\operatorname{length}(Q/P)_{\mathfrak p}=v_{\mathfrak p}(\mathfrak d)$, and $v_{\mathfrak p}(\mathfrak b)$ is the corresponding length for $Q/W$. Every intermediate length is achieved by a composition series, independently at each prime by primary decomposition. The Steinitz classification makes $W$ free precisely when $[\mathfrak b]c=1$, as in [Conrad, *Ideal classes and relative integers*, Theorems 6 and 10](https://kconrad.math.uconn.edu/blurbs/gradnumthy/relativeintandidealclasses.pdf). Locally $Q$ itself is free, so the factorization exists at every prime.

Base change to $\mathcal O_L$ preserves the saturation $Q$, since $R^u/Q$ is projective and $P$ has full rank in $Q$. The minors extend as ideals. If the required factorization exists, the base-ring criterion over $L$ gives $\mathfrak b\mid\mathfrak d\mathcal O_L$ with class inverse to the extended $c$. Taking ideal norms yields $\mathfrak a=N_{L/K}\mathfrak b$ as in the box.

Conversely choose an integral ideal $I$ in $c$ and write
$$
I^n\mathfrak a=(\gamma),\qquad
(I\mathfrak d)^n\subseteq(\gamma)\subseteq I^n.
$$
It suffices to find a degree-$n$ extension in which a principal ideal lies between $I\mathfrak d$ and $I$ after extension. For $n=1$ take $\gamma$. For $n\ge2$ consider the family
$$
f(X)=X^n+\gamma\big(1+z_1X+\cdots+z_{n-1}X^{n-1}\big),\qquad z_j\in R.
$$
For **every** choice of coefficients and any root $\alpha$ in $L=K(\alpha)$,
$$
I\mathfrak d\,\mathcal O_L\ \subseteq\ (\alpha)\ \subseteq\ I\mathcal O_L.
$$
Indeed $\alpha^n\in(\gamma)\mathcal O_L\subseteq I^n\mathcal O_L$, giving one inclusion by valuations. For $y\in I\mathfrak d$ the element $\beta=y/\alpha$ satisfies
$$
\beta^n+z_1y\beta^{n-1}+\cdots+z_{n-1}y^{n-1}\beta+y^n/\gamma=0
$$
with integral coefficients. This gives the other inclusion. Thus $\mathfrak b=(\alpha)(I\mathcal O_L)^{-1}$ is precisely a divisor of $\mathfrak d\mathcal O_L$ of the required class. It remains to ensure the degree.

## Choosing a field with disjoint normal closure

Let $T/K$ be any finite Galois extension, taking a normal closure first if needed. Choose three distinct primes of $K$ splitting completely in $T$, avoiding $(\gamma)$ and with residue field sizes at least $n$. Chebotarev gives infinitely many choices. The Chinese remainder theorem permits arbitrary nonconstant coefficients below the leading term at those primes, keeping constant coefficient $\gamma$.

Over $\mathbb F_q$ every degree $j\ge2$ has a monic irreducible with any prescribed nonzero constant $b$. The norm fiber of $(-1)^j b$ in $\mathbb F_{q^j}^\times$ has $1+q+\cdots+q^{j-1}$ elements, more than $\sum_{i=1}^{\lfloor j/2\rfloor}q^i$, an upper bound for the union of all proper subfields. Take the minimal polynomial of an element outside them.

For $n\ge3$ prescribe squarefree factor degrees
$$
(n),\qquad(n-1,1),\qquad(2,1,\ldots,1)
$$
at the three primes. Choose the linear factors distinct with nonzero roots and use the irreducible factor for the remaining constant. For $n=2$ prescribe irreducible quadratics. These reductions persist over $T$. The Galois group over $T$ contains an $n$-cycle, and for $n\ge3$ an $(n-1)$-cycle and a transposition. A transitive group with such a long point-stabilizer cycle is doubly transitive, so the conjugates of its transposition include every transposition. Thus the group over $T$ is $S_n$, also immediate for $n=2$. See [Milne, *Algebraic Number Theory*, Theorem 8.23, Lemma 8.26 and Example 8.27](https://www.jmilne.org/math/CourseNotes/ANT.pdf#page=148) for the cycle method.

Consequently $f$ is irreducible over $K$ and the splitting field over $K$ still has degree $n!$ after compositum with $T$, measured over $T$. This proves disjointness and finishes the degree test. Iterating with the previous normal closures in $T$ gives infinitely many suitable extensions for each $n\ge2$ in the set.

## The shape of the set

The test is closed under addition by multiplying the two witnessing ideals. It contains the order of $c$, by taking $\mathfrak a=R$. In the saturated case $\mathfrak d=R$ the allowed degrees are precisely multiples of this order. The elementary radical construction for principalization is recalled in [Milne, *Class Field Theory*, Remark 3.20](https://jmilne.org/math/CourseNotes/CFT.pdf#page=172). Here the freedom to use divisors of $\mathfrak d^n$ changes the answer.

More precisely, let $H$ be generated by the prime classes dividing $\mathfrak d$, let $e$ be its exponent, and let $\delta$ be the order of $c$ modulo $H$. All allowed degrees are divisible by $\delta$. For $n\ge e-1$, every positive multiple of $\delta$ is allowed, since each prime exponent representing $c^{-n}$ in $H$ can be reduced into $[0,e-1]$. This gives a finite algorithm for the entire set and shows that its gcd is $\delta$.

For a small example take $w^2=-14$, $R=\mathbb Z[w]$, $\mathfrak p=(3,1+w)$ and
$$
M=\begin{pmatrix}9&2-w\\3-3w&-4-w\end{pmatrix}
=\begin{pmatrix}1\\(1-w)/3\end{pmatrix}\begin{pmatrix}9&2-w\end{pmatrix}.
$$
The column entries generate $\mathfrak p^{-1}$ and the row entries generate $\mathfrak p^2$ since $2-w$ has norm $18$ and is prime to the conjugate of $\mathfrak p$. Thus $Q$ identifies with $\mathfrak p$ by the column map, and $\mathfrak d=\mathfrak p$. The ideal $\mathfrak p^4=(5+2w)$ by norm and reduction at the conjugate prime. Its square root ideal $\mathfrak p^2$ is nonprincipal since the only elements of norm nine are $\pm3$. Hence $n$ is allowed precisely when $[n,2n]$ contains a multiple of four. This gives every degree except one. In a cubic solution field the class of $\mathfrak p$ cannot become trivial by the norm test, so the factorization really can appear without principalizing that class.

## Realizing an arbitrary additive semigroup

Let $S\subseteq\mathbb Z_{>0}$ be nonempty and closed under addition. Choose distinct positive generators $a_1,\ldots,a_s$, write $g=\gcd(a_i)$ and choose $C\ge1$ such that every multiple of $g$ at least $C$ belongs to $S$. These choices always exist. Take the least element $a$ and a least representative in $S$ of each residue attained modulo $a$. These finitely many representatives together with $a$ generate $S$. The attained residues form a subgroup of the finite cyclic group and are exactly the multiples of $g$ there. Their largest least representative suffices for $C$.

Choose an even multiple $m$ of $g$ with
$$
m\ge20,\qquad m>C(1+\textstyle\sum_i a_i).
$$
Take an imaginary quadratic field with a prime ideal $\mathfrak p$ above two of class order exactly $m$. An elementary construction follows below. Choose distinct primes $\mathfrak q_i$ representing $[\mathfrak p]^{-a_i}$, possible by Chebotarev in the Hilbert class field. Put $\mathfrak d=\prod_i\mathfrak q_i$. Take a two-entry column generating the fractional ideal $\mathfrak p^{-1}$ and a two-entry row generating $\mathfrak p\mathfrak d$. Their outer product is an integral rank-one matrix $M$. Its entries generate $\mathfrak d$ and its saturated column lattice identifies with $\mathfrak p$.

The degree test now reads
$$
n\in S(M)\quad\Longleftrightarrow\quad
n\equiv\sum_i a_i b_i\pmod m,\qquad 0\le b_i\le n
\quad\text{for some integers }b_i .
$$
Every $n\in S$ has such a representation even with equality. Conversely the congruence implies $g\mid n$, enough if $n\ge C$. For $n<C$ both sides are nonnegative and strictly below $m$, so it is equality. This proves $S(M)=S$. The opening example uses generators 3 and 5.

### An explicit class of order $m$

There is a long literature on prescribing subgroups of quadratic class groups, including Yamamoto's result discussed in [Nakagawa, §Introduction](https://www.jstage.jst.go.jp/article/tmj1949/38/2/38_2_245/_pdf/-char/en). Here we also want a small prime representative.

Put $X=2^{m/2}$. Choose odd $t$ in $(X,2X)$ such that both $t$ and $4X-t$ are squarefree. Of the $X/2$ odd candidates, at most
$$
\sum_{\substack{p\le2\sqrt X\\p\ {\rm odd\ prime}}}
(X/p^2+2)\ <\ X/4+4\sqrt X\ <\ X/2
$$
are excluded. Indeed the two residue classes modulo $p^2$ each exclude at most $X/(2p^2)+1$ odd integers, and $\sum_{j\ge1}(2j+1)^{-2}<\sum_{j\ge1}(4j(j+1))^{-1}=1/4$. The last inequality uses $X\ge1024$.

The two factors are coprime. Hence $D=t(4X-t)$ is squarefree, $3X^2<D<4X^2$, and $-D\equiv1\bmod8$. In $K=\mathbb Q(\sqrt{-D})$ the prime two splits. The algebraic integer $(2X-t+\sqrt{-D})/2$ has norm $X^2=2^m$ and odd trace. Thus its ideal is the $m$-th power of one prime over two. Neither prime has a principal power of exponent $1\le j\le m/2$. A nonrational integer in $K$ has norm at least $D/4>X\ge2^j$, while a rational generator gives equal valuations at the two primes. As every proper divisor of $m$ is at most $m/2$, both classes have order $m$.

## Quantitative bounds from the Dedekind zeta statement

Use [Grenié and Molteni, theorem on p. 2](https://arxiv.org/pdf/1906.01994#page=2) with the stated ERH input.

**Size of the realizing matrix.** Write $h=h_K$ in the quadratic construction. The Hilbert class field has absolute discriminant $D^h$ and degree $h$ over $K$. Each prescribed class therefore has a prime representative of norm at most
$$
B_0=(1.075h\log D+2h+15)^2 .
$$
The classes of the $\mathfrak q_i$ are distinct since the $a_i$ are distinct and smaller than $m$. Thus $N\mathfrak d\le B_0^s$. Write $\omega=(1+\sqrt{-D})/2$, $J=(1+D)/4$, and choose $\mathfrak p=(2,\omega)$. Use the column $(1,(1-\omega)/2)^{\mathsf T}$ generating $\mathfrak p^{-1}$ and a Hermite normal form basis of $\mathfrak p\mathfrak d$ for the row. The basis coordinates in $1,\omega$ are bounded by its index $2N\mathfrak d$. Multiplication of $a+b\omega$ by $(1-\omega)/2$ gives $(a+bJ-a\omega)/2$. Every matrix coordinate is therefore at most $(1+J)B_0^s$ in absolute value.

**Discriminant of a solution field.** Return to arbitrary $K$, a feasible $n\ge2$, and the chosen $\gamma,T$ from the proof. Write $u_K=[K: \mathbb Q]$, $b=[T:K]$, $D_F=|\operatorname{disc} F|$, and $k=2+u_K(n-1)+\#\{\mathfrak p: \mathfrak p\mid(\gamma)\}$. The three completely split primes can all be taken of norm at most
$$
B=\left(1.075\log D_T+\sqrt{2bk\log(bk)}+2b+15\right)^2.
$$
Indeed among $k+1$ split primes at most $u_K(n-1)$ have norm below $n$, and the other exclusions divide $(\gamma)$.

Fix an integral basis $\eta_i$ of $K$, set $C_K=\max_\sigma\sum_i|\sigma\eta_i|$, and put $H=\max_\sigma|\sigma\gamma|\max(1,C_K B^3)$ over complex embeddings. The Chinese remainder modulus has norm at most $B^3$. Its norm annihilates the quotient of $R$ by the modulus, so one can reduce each integral basis coordinate of every $z_j$ into the range from zero to that norm minus one. Every conjugate of each coefficient below the leading term is bounded by $H$. The root bound $1+H$ and the product of squared root differences now give
$$
D_L\ \le\ D_K^n\,[2(1+H)]^{u_K n(n-1)}.
$$
Here the relative field discriminant divides the polynomial discriminant by the order-index formula. The bound depends on the chosen generator $\gamma$ and the field to be avoided. The criterion for which degrees occur uses neither of these choices.

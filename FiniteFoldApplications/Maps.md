# Finite multiplicities of mapping degrees on one hyperbolic three-manifold

We count distinct pullback pairs along a free cohomology orbit. We do not count homotopy classes of lifts. The difference matters because the lift itself need not be unique.

Our arithmetic input is the finite-fold theorem for rings of integers of totally real fields from Truth Mines, *Prove finite-fold Diophantine representation over all totally real integer rings*, contribution 404, theorem `finite_fold`, merged 14 December 2026. We take this theorem as given. It addresses the problem in [Ganz, Remark 11.11](https://hexagonmath.org/pdf/2612.00860v1#page=161). We combine it with the unipotent orbit construction suggested by [Ganz, §§3.1–3.2](https://hexagonmath.org/pdf/2612.00539v1) and [Goel, Theorem 4.9](https://hexagonmath.org/pdf/2612.00876v2#page=20), and with [Peng, Lemma 2.1 and Proposition 3.2](https://hexagonmath.org/pdf/2612.03117v1#page=5).

Write $\mathbb N=\{0,1,\ldots\}$ and let $W_e$ run through the computably enumerable subsets of $\mathbb N$. Write $r_4(n)$ for the number of ordered signed representations of $n$ by four squares, including $r_4(0)=1$.

## Theorem 1. Finite fibers with arbitrary omissions among the squares

There exist a closed connected oriented hyperbolic three-manifold $M$ with vanishing triple cup form and fixed commuting unipotent graded cohomology ring automorphisms generating a free abelian action on each of a family of orbits indexed by $e\in\mathbb N$. A starting pair of integral one-classes depends polynomially on $e$ in the integer-valued sense. Every pair on every orbit is the pair of pullbacks of the base coordinate classes under a map to the Euler-one circle bundle over the two-torus. All these maps induce surjections on fundamental groups.

Every degree has **finite** multiplicity on every orbit. The degree set is exactly

$$
\{m\ge 0:m\text{ is not a square}\}\cup\{n^2:n\in W_e\}.
$$

On every orbit the degree polynomial on exponents has image $\mathbb Z_p$ over each $\mathbb Z_p$ and image $[0,\infty)$ over the reals.

### Realizing the polynomial observation

For any fixed integer-valued polynomial $D(e,x)$ on the integral lattice we describe such an orbit with degree $D(e,x)$ for every integral exponent vector $x$. By Peng's prescription we can take free first homology $L$, zero triple cup form and any finite signed sum of squares of minors as degree. Here $a,b$ are the one-classes, $w_u=(a(u),b(u))^\top$ and $[u,v]=\det(w_u,w_v)$ for $u,v\in L$. All pairs lift since the cup product vanishes, and the prescribed degree is common to all lifts.

Reserve coordinates $r,s$ with $w_r,w_s$ the two standard columns. Elements projecting to these two generators in the torus have images whose commutator generates the central fiber by the Euler-one presentation. This gives the surjectivity assertion.

In $L^*$ use two further summands of integer-valued polynomials in $x$ of degree at most twice the total degree of $D$, with the bound raised to at least one. These are finite free lattices by the basis of products of binomial polynomials, whose expansion coefficients are successive differences evaluated at zero. Translate by one in each variable, simultaneously on both summands. The operators commute and are unipotent by the degree filtration. Include one additional degree-one summand for each variable, translated in the same manner. Fix the reference coordinates. These automorphisms extend to the graded ring by the dual inverse in degree two and the identity in degrees zero and three by Poincaré duality and vanishing of products of one-classes.

Start $a$ on the first two summands at $D$ and $G=-D(D-1)/2$ specialized at $e$, and on the extra summands at their respective variables. Their constant terms after translation distinguish every exponent vector. Start $b$ at zero on all these summands. The initial coordinates are integer-valued polynomials in $e$ by the difference formula. With $u,v$ the two evaluation-at-zero functionals on the first two summands prescribe

$$
[u,s]^2+[v+r,s]^2-[v,s]^2-[r,s]^2=D^2+2G=D.
$$

All these data except the starting pair are fixed. The automorphisms are algebraic actions on cohomology, with no requirement that they come from homeomorphisms.

### A finite-fiber polynomial

Use the finite-fold theorem on the single enumerable relation $e,n\in\mathbb N,\ n\in W_e$. We obtain an integral polynomial $F(e,n,w)$ with finitely many integral witness tuples $w$ for each $e,n$, and at least one precisely on the relation. In fact we may take the theorem over any fixed totally real integer ring. Embed $e,n$ as rational integers in the ring and regard the relation as supported there. In integral basis coordinates this is still enumerable. Expand the resulting polynomial by the integral multiplication table, then sum the squares of its coordinate polynomials. Each ring witness gives exactly one tuple of integral coordinates.

Let $a,u,v$ be three lists of four integer variables each, and let $z,h$ be single variables. Write $\|v\|^2$ for a sum of coordinate squares. Set

$$
A=\|a\|^2,\quad C=\|u\|^2+\|w\|^2+z^2,\quad g(z)=(z^2-13)(z^2-17)(z^2-221),
$$

$$
B_0=C,\qquad B_1=(1+C)g(z)^2\big(F(e,A,w)^2+z^2+\|u\|^2\big),\qquad B_2=1+C.
$$

Let $l_i(h)=\prod_{0\le j\le 2,\ j\ne i}(h-j)/(i-j)$ be the three integer-valued interpolation polynomials. Use

$$
B=\sum_{i=0}^2 l_i(h)^2 B_i + h^2(h-1)^2(h-2)^2,\qquad
E=\|v\|^2+l_0(h)^2,\qquad
D=(A+B+E)^2+2B+E.
$$

For integral variables $0\le 2B+E\le 2(A+B+E)$, so $D$ is a square exactly when $B=E=0$. A prescribed degree bounds $A,B,E$ and therefore $a,v,h$. If $h\ne1$ it bounds $C$ as well, since at least one of $l_0,l_2$ is nonzero. If $h=1$ and $B>0$, it again bounds $C$ since the remaining factors of $B_1$ are positive integers. If $B=0$, necessarily $h=1$, $u=0$, $z=0$ and $F(e,A,w)=0$ since $g$ has no integral root. Thus even when $E>0$ the remaining possible $w$ form a finite set. For a square one additionally needs $E=0$, equivalently $v=0$ here. This gives finite fibers and exactly the desired squares by the four-square theorem.

For a nonsquare $m=j^2+b$ with $1\le b\le 2j$, take $B=\lfloor b/2\rfloor$, $E=b-2B$, $A=j-B-E$. All three are nonnegative. For odd $b$ choose $h=0$ and for even $b$ choose $h=2$. With $w,z,v$ zero, use four squares each for $A$ and for the required $C$. This realizes $m$.

Every residue class modulo every positive integer contains a positive nonsquare since the squares have density zero. Continuity and compactness now give the asserted image over every $\mathbb Z_p$, since integer-valued polynomials extend continuously there by density. Over the reals the formula remains nonnegative. Taking $h=1$, $v=0$ and $z=\sqrt{13}$ gives $D=A^2$ with arbitrary $A\ge0$. This proves Theorem 1. ∎

## Theorem 2. Undecidable multiplicities with no missing degrees

On the same manifold and for the same generators one can choose a second family of starting pairs such that the degree set is always $\mathbb N$, each multiplicity is finite, and the count $m_e(n^2)$ at degree $n^2$ satisfies

$$
m_e(n^2)\ge r_4(n),\qquad m_e(n^2)>r_4(n)\iff n\in W_e.
$$

In particular one fixed orbit with full nonnegative spectrum has a multiplicity function of exactly the Turing degree of the halting problem.

**Proof.** Introduce an additional integral variable $q$ and replace $B_1$ by

$$
(1+C+q^2)g(z)^2
\left((1-q)^2 C+q^2\big(F(e,A,w)^2+z^2+\|u\|^2\big)+q^2(q-1)^2\right).
$$

Replace $B_0,B_2$ by $C+q^2,1+C+q^2$ respectively. At $h=1$ and positive $B$ the factor $1+C+q^2$ still bounds all auxiliary variables. Whenever $B=0$ the two branches are disjoint and each leaves only finitely many possibilities at fixed $A$, regardless of $E$. On squares we additionally set $v=0$. The choice $q=0$ gives exactly one zero auxiliary tuple per representation of $n$ by $a$. The choice $q=1$ gives exactly one further tuple per witness $w$ and per such representation. The nonsquare construction still works with $q=0$. The two versions use the same lattice by choosing the necessary degree and variable bounds in advance and adding $q^2$ to $E$ in Theorem 1 to keep the extra variable bounded and zero on squares. In that version no new squares can arise, and all previous degrees remain.

Choose $W_e$ complete. The comparison gives the lower Turing bound because $r_4(n)$ is determined by bounded search. Conversely whether any given finite number of distinct exponent vectors attain a prescribed degree is enumerable. A halting oracle thus finds the first unattainable count, which exists by finiteness. ∎

## Theorem 3. Uniformly enormous finite fibers on a single orbit

The common manifold and generators may further be chosen so that one fixed orbit with degree set $\mathbb N$ and finite fibers satisfies the following property. For every total computable function $f\colon\mathbb N\to\mathbb N$ and every sufficiently large $n$, the fiber of $n^2$ contains more than $f(n)$ distinct pairs and includes a pair whose integral coordinates exceed $f(n)$ in maximum absolute value in a fixed basis.

**Proof.** Fix an enumeration of partial recursive functions $\varphi_i$. Use the finite-fold theorem for the enumerable relation

$$
R(n,i,t,j)\iff 0\le i\le n,\quad \varphi_i(n)=t,\quad 0\le j\le t,
$$

supported on natural numbers. For each fixed $n$ there are finitely many such triples since each $i$ returns at most one value. The representing polynomial, viewed with $i,t,j$ among its witnesses, therefore still has finite fibers at fixed $n$. Use this polynomial in Theorem 2 in place of $F$. Choosing an index for $f$ yields at least $f(n)+1$ different tuples for every $n$ at least this index. Taking an index for $f+1$ gives an exponent $t>f(n)$, recorded as a constant coordinate of a degree-one summand in the orbit construction.

To realize all three theorems simultaneously choose the maximum polynomial degree and number of variables after writing all three formulas. In any shorter list add the sum of the unused variable squares to $E$ before forming $D$. This preserves finiteness, leaves the square counts unchanged and allows the same nonsquare choices. The same evaluation functionals, signed pairs and shifts now serve every family. ∎

# Smoothable covers, from quadratic defects to arbitrary tensor order

Let $K$ be algebraically closed of any characteristic. For a finite commutative unital algebra $A$, let $s(A)$ be the least dimension of a smoothable commutative algebra surjecting onto $A$ as a unital algebra. Smoothable means a flat limit of split reduced algebras. Finite covers exist since each Artinian local factor is a quotient of a polynomial algebra truncated by sufficiently high pure powers of the variables. These truncations are products in the tensor sense of univariate truncations, each smoothable by separating the roots. Direct products of smoothings give smoothings of products.

## 12. Exact characterization by a Grassmannian of quadratic defects

**Theorem.** Let $A=K\oplus V\oplus W$ be standard graded with radical cube zero. Write $d=\dim V$, $N=\dim\operatorname{Sym}^2 V$, and let $U\subseteq(\operatorname{Sym}^2 V)^*$ be the image of the dual of multiplication onto $W$. For an affine basis $p_0,\ldots,p_d$ of $V^*$ let $\lambda_i(p)$ be the affine barycentric coordinates and put

$$
D(p)=\operatorname{ev}^{(2)}_p-\sum_{i=0}^d\lambda_i(p)\operatorname{ev}^{(2)}_{p_i},
$$

where evaluation is on quadratic polynomials. Let $\mathcal G_q$ be the Grassmannian closure of spans of $q$ independent such defects with a shared, variable affine basis. Then

$$
s(A)=1+d+\min\{q \mid \exists L\in\mathcal G_q,\ U\subseteq L\}.
$$

In particular there is always an optimal local cover generated in degree one with radical cube zero.

**Proof.** With independent defects, evaluation on the $1+d+q$ points is already onto in polynomial degree at most two. Filter their coordinate algebra by degree and take its associated graded. This is smoothable by the Rees construction: in a basis respecting the filtration, multiply each basis element by the parameter to its filtration degree. The product constants then have nonnegative powers and specialize to the graded products. The resulting Hilbert function is $(1,d,q)$, and the dual quadratic space is precisely the defect span since subtracting the affine interpolant kills degrees below two.

For any $q$-plane $L$ the corresponding algebra is $K\oplus V\oplus L^*$ with multiplication dual to the inclusion. These algebras form a locally trivial family of vector spaces with algebraic multiplication laws on Grassmannian charts. Smoothability is closed there by the orbit-closure definition. Thus every $L$ in the closure gives a smoothable algebra, which surjects onto $A$ whenever $U\subseteq L$. In particular $q=N$ works, since evaluations span the dual of polynomials of degree at most two over an infinite field.

Conversely let $C$ be a minimum cover of length $s=1+d+q$, so $q\le N$. Lift a basis of $V$ into $C$ with the unit. In a smoothing over a discrete valuation ring lift these elements as sections. One can take such a smoothing by passing to a curve through the given point in the orbit closure meeting the split locus, normalizing, splitting the generic algebra by a finite field extension and completing locally. The $1+d$ sections span a direct summand by independence modulo the parameter.

In the generic split algebra the sections specify $s$ points of $V^*$. They may be perturbed by multiples of the parameter so degree-at-most-two evaluations have rank $s$. Indeed this rank condition is a nonempty open by interpolation, and the allowed perturbations form a Zariski dense lattice in the generic vector space. They leave the special lifts fixed. Quotient the family linearly by the unit and these $d$ sections, and take the map from $\operatorname{Sym}^2 V$ given by products modulo this summand. Its generic row space is a $q$-plane spanned by defects, upon selecting any affine basis from the points.

Take its Grassmannian limit $L$. The special row space lies in $L$ since every integral row specializes inside the limiting subbundle, even if rank drops. The cover map to $A$ induces the map of quotients to $W$, so the special row space contains $U$. This gives the opposite inequality. $\square$

## 13. Generic quadratic cover cost and separation from multiplication rank

**Theorem.** For generic $e$-planes $U$ in Theorem 12, with $1\le e\le N$,

$$
s(A)\ge \left\lceil\frac{e(N+d+1)+d+1}{d+e}\right\rceil .
$$

For $e=d$ the ratio to the asymptotic rank of multiplication is at least $d^{2-2/\sqrt3-o(1)}$. When $e/d\to\infty$ and $e\le N$, generic cover dimension is $(1+o(1))d^2/2$.

**Proof.** The defect span from $s$ points has at most $ds-d-1$ parameters. Indeed translation of all the points leaves the defects unchanged since the affine terms cancel. Simultaneous scalar dilation multiplies all defects by the same square. Fix the first point at zero and normalize a nonzero coordinate of the second, using finitely many charts. This dimension bound survives closure. Choosing an $e$-plane inside the resulting $q$-plane costs at most $e(q-e)$ more parameters. To dominate the Grassmannian of dimension $e(N-e)$ requires

$$
ds-d-1+e(s-d-1-e)\ge e(N-e).
$$

The incidence projects from projective Grassmannians, so the excluded lower lengths form a finite union of proper closed sets. Rearrangement gives the lower bound. At $e=d$ this has leading term $d^2/4$, while the cubic theorem bounds asymptotic multiplication rank by $(1+2d)^{2/\sqrt3}$. In the second range compare to the full quadratic interpolation cover of length $1+d+N$. $\square$

## 14. Exact additivity and persistence under split semisimple extension

**Theorem.** For finite commutative algebras $s(A\times B)=s(A)+s(B)$. In particular $s(A\otimes K[G])=|G|s(A)$ for finite abelian $G$ of order invertible in $K$.

**Proof.** The direct product of optimal covers gives the upper bound. Conversely lift the idempotent $(1,0)$ through any cover $C\to A\times B$ using the decomposition of the Artinian algebra $C$ into local factors. Quotients of each local factor are local or zero, so one can select precisely the factors belonging to the first summand. The two resulting factors of $C$ are smoothable. Indeed lift the idempotent through a smoothing over a complete discrete valuation ring by Hensel's lemma applied to $x^2-x$, whose derivative at an idempotent squares to one. The lifted summands are finite free and have reduced split generic fibers. Their dimensions bound the two minimum cover dimensions from below. The group algebra assertion follows by splitting into the character factors. $\square$

## 15. Arbitrary-order rank as the growth of Gorenstein cover dimensions

**Theorem.** For each nonzero concise multilinear form $T$ of order $b\ge2$ on $V_1,\ldots,V_b$ there is a standard graded local Gorenstein algebra $A_T$ of socle degree $b$ with

$$
R(T)\le s(A_T)\le 1+(2^b-1)\mathrm{rk}(T),\qquad
\lim_{k\to\infty}s(A_{T^{\boxtimes k}})^{1/k}=R(T).
$$

Here $R$ denotes asymptotic rank of the same order $b$. The construction avoids division by factorials even in small characteristic. The algebra is formed after powering.

**Proof.** Put $V=\bigoplus_i V_i$. Define a functional $\Lambda$ on $\operatorname{Sym}V$ supported on multidegree $(1,\ldots,1)$ by the given form there. Quotient by the radical of the pairing $(f,g)\mapsto\Lambda(fg)$. This radical is a graded ideal, and the induced perfect complementary pairings give a local Gorenstein algebra with socle degree $b$. Conciseness ensures no degree-one directions are lost.

For each pure summand $a_1\otimes\cdots\otimes a_b$ in a minimum decomposition extend the covectors by zero to $V$, and take all subset sums $\sum_{i\in S}a_i$ in $V^*$. Their union $P$ has size at most the stated upper bound because all share zero. The alternating evaluation sum with signs $(-1)^{b-|S|}$ annihilates every polynomial of degree less than $b$. On degree $b$ only terms using every index survive, giving exactly that summand on the specified multidegree and zero on every other multidegree. Sum these functionals over all summands, retaining multiplicities at coincident points.

Take the associated graded of $K^P$ for the degree filtration as in Theorem 12. The evaluation sum descends to degree $b$ since it kills lower degrees. Extend by zero elsewhere. Its pullback to $\operatorname{Sym}V$ is $\Lambda$, so the associated graded surjects onto $A_T$ and is smoothable.

Finally a smoothable cover of length $s$ expresses $T$ as a limit of at most $s$ pure terms. Lift the degree-one inputs to the cover and the socle functional by composition with the quotient. The value of the functional on a product of the $b$ inputs recovers $T$. In the split generic algebra of a smoothing it is a sum of $s$ coordinate products. This implies $R(T)\le s$: clear poles in a one-parameter expression and truncate to obtain a polynomial sum of $s$ pure terms with leading coefficient $T$ at degree $a$. In the $k$th power interpolate the coefficient at $ka$ using $O(k)$ evaluations, each of rank at most $s^k$. Taking roots gives the bound. Apply the two inequalities to grouped powers and take roots again to conclude. $\square$

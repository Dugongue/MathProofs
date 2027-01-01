# A monochromatic system extendible to a basis of the positive rationals

Assume the measurable recurrence statement of [Partition regularity of Pythagorean triples, communicated by James Leng, Theorem 1.1](https://hexagonmath.org/pdf/2612.11841v3). The positive lower average in that assertion will be used.

**Theorem.** Fix a finite colouring of the positive integers and integers $d,H\ge2$. There are infinitely many right triangles $(a_i,b_i,c_i)$ with the following simultaneous properties.

1. All nonempty products selecting at most one entry per row have one colour.
2. The full sequence of entries extends to a **free abelian basis** of $\mathbb Q_{>0}$ under multiplication. The complementary basis may consist entirely of primes. Thus for every $m\ge2$ the entries freely generate a direct summand modulo $m$th powers.
3. Reduce integral polynomials by $Z_i^2=X_i^2+Y_i^2$ to their unique forms of $Z_i$-degree at most one. For **normal forms** of coefficient height at most $H$ and total degree at most $d$ in each row separately, evaluation is zero only for the zero form. The number of rows and monomials is unrestricted. For sums of at most $H$ signed squared products from item 1 the reduction automatically satisfies these bounds.

One can also require the entries in each successive row to be divisible by any assigned positive integer, chosen after seeing earlier rows.

In particular the only right triangles among the selected products are the rows multiplied by a common allowed background omitting that row. Indeed after squaring, the variables $X_i^2,Y_i^2$ are algebraically independent and $Z_i^2$ becomes their sum. A product square expands to the indicator of a Boolean subcube of monomials on its set of used rows. A disjoint partition of one such subcube into two nonempty subcubes fixes exactly one previously free bit in opposite ways, by comparing powers of two. This gives precisely the stated triangles.

## Keeping a new prime in the multiplier

For finite sets $D$ of primes let $B_D$ be the integers with a prime of valuation exactly one outside $D$. In the compact ultrafilter semigroup of the multiplicative positive integers use
$$
 S\in qp\quad\Longleftrightarrow\quad\{n:n^{-1}S\in p\}\in q,\qquad n^{-1}S=\{x:nx\in S\}.
$$
This operation is associative by substitution and continuous in $q$. The ultrafilters containing every $B_D$ form a nonempty compact **left ideal** by finite intersection and the inclusion $B_{D\cup\operatorname{supp}n}\subset n^{-1}B_D$. Choose a minimal compact left ideal $L$ inside it and an idempotent $p\in L$. For existence take intersections of chains, then a minimal compact nonempty subsemigroup $K$ of $L$. For $u\in K$ we have $Ku=K$ by minimality, hence $\{v\in K:vu=u\}=K$ by minimality again.

For any $S\in p$ there is a finite set $F$ of positive integers such that for **every** $j\ge1$ some $f\in F$ satisfies $(fj)^{-1}S\in p$. Indeed every $q\in L$ generates $L$ as a left ideal by compactness and minimality. Some $f^{-1}S$ therefore belongs to $q$. Take a finite subcover of $L$ by these membership sets and apply it to $jp$. Colour $j$ by a successful $f$. This colouring retains the freedom to choose a common final multiplier in a member of $p$ even after finding a monochromatic configuration.

## A supply of primitive directions

For any finite colouring just obtained and any finite set $D$ of primes we can find a monochromatic dilate of
$$
 (P_1,P_2,P_3)=(2uv,u^2-v^2,u^2+v^2),\qquad 1\le v<u ,
$$
avoiding any finite list of ratios $u/v$, with a distinct prime outside $D$ dividing each $P_i$ to exponent one and neither other form.

Here is the density check needed for recurrence. Fix the gcd $g$ of $u,v$ and enlarge $D$ by two and the prime factors of $g$. On the coprime pair after division by $g$, distinct forms share no odd prime. Among integers up to $X$, those having no prime of exponent one outside a fixed finite list number $O_D(\sqrt X)$. Indeed the part off the list is powerful and hence $a^2 b^3$, giving the bound by summing $b^{-3/2}$. Summing the inverse square roots of the parts supported on the list costs a finite Euler product. For any one form with value $k\ll N^2$ the number of representations with positive ordered parameters up to $N$ is $O_\epsilon(k^\epsilon)$, by factorization for the first two and the sum-of-two-squares divisor bound for the last. Thus failures for fixed $g$ have density zero among pairs up to $N$. The tail $g>G$ costs $O(N^2/G)$ by summing over divisors. Each excluded ratio costs at most $N$ pairs.

To apply the cited assertion, take a subsequential limit in $F^{\mathbb Q_{>0}}$ of the colourings $x_l(q)=\operatorname{colour}(l!q)$, with arbitrary values off integral arguments. The multiplicative shift orbit closure carries an invariant probability by averaging on boxes of exponents $[-k,k]$ of the first $k$ primes and taking a weak limit. The relative boundary for each fixed multiplier tends to zero. Colour this system by the coordinate at one. The positive lower average of the measure of agreement at the three shifts $P_i$ survives deletion of the density-zero exceptional pairs. For a remaining pair the finite agreement pattern occurs in a rational translate of the limit, and thus in a sufficiently late factorial colouring with that translate cleared. This gives a monochromatic integral dilate $l_0 P_i$ as required.

## Simultaneous induction

Take an original colour $C\in p$ and $C^*=\{x\in C:x^{-1}C\in p\}$. Idempotence gives $C^*\in p$ and $x^{-1}C^*\in p$ for $x\in C^*$ by applying it to $x^{-1}C$. If $W$ consists of the old products including one, with nonempty products in $C^*$, apply the auxiliary colouring to
$$
 S=\bigcap_{w\in W} w^{-1}C^*\in p .
$$
Include in $D$ every prime dividing any old entry, any member of $F$ or the prescribed divisor. At the direction-selection step the common dilate $l_0$ might contain some of the chosen primes. This is harmless. With common auxiliary colour $f$, choose a final $t$ in the intersection of the three $(fl_0P_i)^{-1}S$, requiring a prime of exponent one outside all old and currently used primes. Require divisibility by the prescribed integer as well. The chosen idempotent contains the set of its multiples, as follows. The left ideal of multiples contains $L$ since multiplying any member of $L$ by that integer and then taking its generated left ideal gives $L$. Every finite exclusion of $t$ is possible since $p$ contains all $B_D$. Use the row $tfl_0P_i$.

At the three selected form primes the valuation rows on these three entries are the three standard rows plus integer multiples of $(1,1,1)$. The extra prime gives precisely $(1,1,1)$. Use this last prime and the first two form primes as pivots. Their determinant is a unit over $\mathbb Z$. They never divide earlier entries. Adjoin all primes never selected as pivots to the array of entries. They and the array freely generate by triangular elimination. For spanning, solve for each successive pivot triple using earlier pivots and nonpivot primes, since no future pivot occurs in that row. For independence, use the latest row in a finite relation and inspect its three pivot valuations.

It remains to specify the finite exclusions. At stage $k$ list all nonzero normal forms in the bounded box on the first $k$ rows. Each has a nonzero coefficient in the monomials of the new row that is itself an old normal form with the original bounds. By induction, after specializing old rows there remains a nonzero polynomial on the new cone. Indeed reduction by the monic relation gives a free basis $1,Z$ over the polynomial ring in $X,Y$. The scaled parametrization
$$
 (\lambda,r)\longmapsto \lambda(2r,r^2-1,r^2+1)
$$
is dominant by the inverse $r=X/(Z-Y)$ and $\lambda=(Z-Y)/2$. For each test only finitely many ratios make the resulting polynomial in the scale identically zero. Exclude those ratios in advance, then the finitely many forbidden values of the final multiplier. This completes the induction.

## Sharpness of the coefficient convention

A uniform height bound before reduction would be false even for height one and degree two per row. In each of $k$ fresh rows write either $Z_i^2$ or $X_i^2+Y_i^2$. The $2^k$ products of these choices have disjoint monomial supports and all reduce to the same nonzero monomial $M$. For any previously chosen entry $a$ of variable $X$, take $2^k\ge a$. Multiply one such product by $X$ and subtract $a$ distinct products. The resulting height-one polynomial evaluates to zero, but its normal form is $(X-a)M$. Thus the normal-form threshold distinguishes a genuine obstruction from a bound lost in the induction.

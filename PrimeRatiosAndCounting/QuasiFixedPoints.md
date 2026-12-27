# Quasi-fixed points and the indices with infinitely many solutions

Let $k=\overline{\mathbb F}_q$, let $X$ be a separated scheme of finite type over $\mathbb F_q$, and let $F$ be its $q$-power Frobenius on $X_k$. Take any two morphisms $a,b:C\to X_k$ from a separated scheme of finite type over $k$. Write

$$S_n=\{z\in C(k)\mid F^n a(z)=b(z)\},\qquad n\ge 0.$$

**Theorem.** The set of indices with infinite $S_n$ is eventually periodic. Set $u_n=0$ at these indices and $u_n=|S_n|$ elsewhere. Then $\sum_{n\ge 0}u_n t^n$ belongs to $\mathbb Q(t)$. If either $a$ or $b$ is quasi-finite, every sufficiently late $S_n$ is finite.

This addresses Mark Sapir's [question on quasi-fixed points](https://mathoverflow.net/questions/50672) and the case of arbitrary correspondences mentioned there. The allowance for infinity matters even for a closed correspondence. Taking $C=X_k\times X_k$ with its projections gives infinitely many solutions at every index when $X$ has positive dimension.

The main input is K. V. Shuddhodan, [*The (non-uniform) Hrushovski–Lang–Weil estimates*](https://arxiv.org/abs/1901.02827), Advances in Mathematics 410 (2022), 108753, Theorem 1.0.3. That theorem already gives eventual finiteness and rationality when **the second map** is quasi-finite. It also gives eventual nonemptiness when both maps are dominant, the source and target are irreducible, and the second map is quasi-finite. We explain how to remove the hypothesis on the second map. The argument uses finite-field descent for image closures and a local dimension bound for excess-dimensional components.

## Reduction by dimension

We can change any finite initial segment of the counts. The asserted properties also pass from finitely many disjoint locally closed pieces of $C$ to $C$ itself. Indeed the infinite indices form a union. Add the finite-count sequences and then set the entries on this union to zero. Restricting a rational sequence to residue classes preserves rationality, since an eventual linear recurrence can be represented by powers of a matrix over $\mathbb Q$, and taking every $h$-th term replaces that matrix by its $h$-th power. To interlace sequences on progressions use $t^r G(t^h)$ for the sequence with generating function $G$ on indices $r+hj$. These observations also apply when some progressions are discarded altogether.

Proceed by induction on $\dim C$, with the empty source immediate. We can take $C$ reduced and irreducible by a finite disjoint stratification. Let $A,B$ be the reduced closures of $a(C),b(C)$. Choose $h>0$ so both are defined over $\mathbb F_{q^h}$, possible since all coefficients lie in a finite extension. On the progression $n=r+hj$ with $0\le r<h$, the image closure of $F^n a$ is $F^r A$.

If $F^r A\ne B$, every solution lies in the fixed closed subset

$$a^{-1}((F^r)^{-1}B)\ \cap\ b^{-1}(F^r A).$$

Here inverse images can be taken set-theoretically, since $F^h$ permutes the geometric points of each of $F^r A$ and $B$ bijectively. The subset is proper, as otherwise we would have both inclusions of the image closures. Apply induction there and restrict the outcome to the specified progression.

Suppose $F^r A=B$. Regard $Y=B$ as a variety defined over $\mathbb F_{q^h}$ and use the two dominant maps $a'=F^r a,b:C\to Y_k$. The equation on the progression becomes

$$F_Y^j a'(z)=b(z)$$

where $F_Y$ is the $q^h$-power Frobenius. Write $d=\dim B$ and $m=\dim C$. We have $m\ge d$. If $m=d$, then $b$ is generically finite. On a dense open of $C$ it is quasi-finite, so Shuddhodan's theorem gives eventual finiteness and rationality on that open. The complement is handled by induction with the original two maps. When either original map is quasi-finite we necessarily have $m=d$ in this matched case, and its restriction to every piece remains quasi-finite. This proves the eventual finiteness assertion by the same induction.

## The case of excess dimension

Suppose $m>d$. For $d=0$ both maps to $Y_k$ are constant with the same value and the whole source contributes. Otherwise restrict to a dense affine open $U$ of $C$ mapping by both maps into the smooth locus of $Y_k$. Both maps remain dominant there. Apply the Hrushovski nonemptiness result in Shuddhodan's Corollary 1.0.2 to the correspondence from $U$ to $Y_k\times Y_k$. It requires no quasi-finiteness and gives a solution in $U$ for every sufficiently large $j$. At this solution the equation in $U$ is locally given by $d$ equations, by pulling back the diagonal of the smooth target locus along $(F_Y^j a',b)$. The dimension theorem gives local dimension at least $m-d>0$ at the closed point. Thus there are infinitely many solutions in $C(k)$ for every sufficiently large $j$ on this progression. This finishes the induction.

## Polynomial maps

Take $X=\mathbb A^2_{\mathbb F_p}$, $C=X_k$, $a$ the identity, and $b=(f,g)$ after reduction of the given integral polynomials. The equations become exactly $f(x,y)=x^{p^n}$ and $g(x,y)=y^{p^n}$. The first map is quasi-finite, so the series of numbers of distinct geometric solutions is rational from some index on, for every prime. Deleting and reindexing an initial segment preserves rationality and a rational power series admits a denominator with nonzero constant term. The same argument works in any dimension and for any morphism from $X_k$ to itself.

The [Left to Solve formulation](https://lefttosolve.com/p/mo-50672) uses this tail convention. Its [first reduction](https://lefttosolve.com/p/mo-50672.R1.H1) and sibling steps record partial formal work, including steps credited to bigdegenenergy. The proof here treats the whole geometric counting problem directly and does not require the remaining formal steps.

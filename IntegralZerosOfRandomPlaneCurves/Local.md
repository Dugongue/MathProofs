# Conditioning on local solubility

Keep the coefficient box of the [main theorem](README.md). Write $I$ for existence of an integral zero, and $L$ for existence of a real zero and a zero in $\mathbb Z_p^2$ for every prime $p$.

**Corollary.** For every fixed $d\ge3$,

$$
 \Pr(L)\gg_d 1,\qquad
 \Pr(I\mid L)\asymp_d H^{-1}.
$$

In particular, among everywhere locally soluble equations the proportion with no integral point tends to one. This concerns integral points in the chosen affine chart.

The positive lower bound uses the geometric sieve, as in [Poonen and Voloch, *Random Diophantine Equations*](https://math.mit.edu/~poonen/papers/random.pdf). We give the details needed to ensure affine lifts.

For each prime let $U_p$ be the set of residue coefficient vectors giving a smooth affine zero modulo $p$. It has positive proportion, since the polynomial $X$ is an example. For large enough $p$ depending on $d$, every geometrically integral projective plane curve obtained by degree-$d$ homogenization has a smooth point off the line at infinity. Indeed its normalization has genus at most $(d-1)(d-2)/2$, so the Hasse–Weil bound gives at least $p+1-(d-1)(d-2)\sqrt p$ rational points. The preimages of the line at infinity and the singular points together have bounded cardinality. For $p>d$, a nonzero partial derivative of degree $d-1$ cuts out a divisor of degree $d(d-1)$ on the normalization containing all branches over singular points. The line gives at most $d$ more points.

The excluded coefficient vectors therefore lie in the cone of geometrically reducible forms, including zero. The locus of products of degrees $e,d-e$ in projective coefficient space has codimension at least $e(d-e)$ by adding the dimensions of the two source projective spaces. The multiplication maps are projective, and the union has codimension at least two over $\mathbb Q$. Choose two relatively prime integer polynomials $R,S$ on the coefficient space vanishing on this cone. Indeed, choose a nonzero equation, then a second avoiding its finitely many irreducible factors by linear avoidance. Substituting products into either equation gives polynomial identities over $\mathbb Z$, valid after reduction.

Here is the needed large-prime estimate. After a fixed unimodular change of the $N$ coefficient coordinates, $R$ has a nonzero constant leading coefficient in the last variable, by choosing a primitive direction where its highest homogeneous part is nonzero. The resultant in that variable with $S$ is a nonzero polynomial $T$ in the other coordinates. The transformed box lies in a box of side $O_d(H)$. Away from finitely many primes the grid zero bound on $T$ and then the bounded number of last coordinates solving $R=0$ give $O_d(p^{N-2})$ simultaneous zeros modulo $p$. Thus the proportion failing at some $M<p\le H$ is $O_d(\sum_{p>M}p^{-2})$ for large $M$.

For $p>H$, discard the $O_d(H^{N-1})$ vectors where $T$ vanishes over the integers. For each remaining choice of the first $N-1$ coordinates, the nonzero value of $T$ is of size $H^{O_d(1)}$, hence has only $O_d(1)$ prime factors exceeding $H$. For each, the last coordinate has only $O_d(1)$ possibilities by the leading-coefficient condition. This contributes $O_d(1/H)$.

Finally take a fixed open subbox of the normalized real coefficients where the values at $(0,0)$ and $(1,0)$ have opposite signs. For each fixed $M$ the Chinese remainder theorem and lattice counting give a limiting proportion equal to its positive relative volume times the product of the proportions of $U_p$ for $p\le M$. The infinite product is positive by the $O_d(p^{-2})$ estimate. Taking $M$ large and using the tail bound preserves a positive lower limit. Hensel's lemma gives the required integral local lifts. Since $I\subset L$, the main theorem now proves the conditional probability estimate. $\square$

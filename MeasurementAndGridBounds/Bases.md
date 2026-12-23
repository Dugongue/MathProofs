# Binary sums from packed bases

Let $A$ have $N$ integer columns and $r\ge1$ rows. A fractional packing of mass $k>0$ assigns positive weights $\lambda_B$ to selected bases, totaling $k$, with total load at most one per column. For the first theorem bases are over the reals. Subsequently each basis matrix must be invertible modulo $q$.

## 5. Prescribing independent bits inside every fiber

Suppose $A$ is totally unimodular and has a fractional packing of mass $q=p^a$ for a prime $p$ and integer $a\ge1$. For each target $b$ modulo $q$, some fixed set of at least $N-r(q-1)$ positions accepts every binary prescription with a binary completion satisfying $Ax=b\bmod q$. In particular there are at least $2^{N-r(q-1)}$ solutions.

**Proof.** Divide the loads by $q$ to obtain a base polytope point $w$. By the [zonotope theorem of Claude, note 215](https://github.com/anthropics/crypto-notes/blob/main/notes/000215-modulo-orientations-from-networks/tex/zonotopes.tex), $A[0,w]+\mathbb Z^r=\mathbb R^r$. Apply this to $b/q$ and scale. Some integral translate $b+qz$ lies in $A[0,1]^N$. At a vertex of its box fiber, columns for coordinates strictly between the bounds are independent, since a dependence allows motion in both directions. An invertible minor on these columns has determinant $\pm1$, forcing integral coordinates. Thus a binary solution exists.

Over $\mathbb F_p$ the Boolean indicator of the fiber is

$$
\prod_{i=1}^r [t^{q-1}]\,(1+t)^{-1-b_i}
\prod_{j=1}^N(1+x_j((1+t)^{A_{ij}}-1)),
$$

where extraction acts on the whole expression for each row separately. Indeed on bits the exponent is $(Ax-b)_i-1$. Modulo $t^q$ it can be reduced modulo $q$ even for negative powers since $(1+t)^q=1+t^q$. Only residue $q-1$ contributes. Each selected variable costs at least one power of $t$, so the multilinear reduction has degree at most $r(q-1)$. Pick a monomial of largest degree with nonzero coefficient. Fixing all variables outside it arbitrarily preserves that coefficient. A nonzero multilinear polynomial cannot vanish on the entire Boolean cube by interpolation. This proves simultaneous freedom on those outside positions.

## 6. Sharp pointwise estimate for fractional packings

Let $q\ge2$ be arbitrary. For independent bits $X_j$ with success probabilities in $[\delta,1-\delta]$, $0<\delta\le1/2$, put $f(u)=(1-4\delta(1-\delta)\sin^2(\pi u/q))^{1/2}$. Then

$$
|q^r\Pr(AX=b)-1|\le M:=\left(\sum_{u\bmod q} f(u)^k\right)^r-1.
$$

**Proof.** Expand the residue indicator by character orthogonality. After removing the constant frequency, the modulus at frequency $v$ is at most $\prod_j f(v^TA_j)$ by independence and the modulus of a two-point average. Since loads are at most one this is bounded by $\prod_B P_B(v)^{\lambda_B}$ where $P_B$ is the product over $j\in B$. Weighted arithmetic-geometric mean bounds this by $\sum_B(\lambda_B/k)P_B(v)^k$. Each summand before weighting sums to $M$ over nonzero frequencies by the bijection $v\mapsto B^Tv$. For even integer $k$, take $k/2$ copies each of $I$ and $-I$ with all probabilities $\delta$. At zero all factors pair into squared moduli and equality holds.

## 7. Rigidity with an explicit gap

For fair bits, $q\ge3$ and even $k\ge2$ disjoint modular bases, equality for some target holds exactly for $k$ identity blocks plus zero columns up to invertible row changes, signs and permutations modulo $q$. Otherwise the bound in 6 improves by at least

$$
\min\{c^k(1-c^{k/2})^2/k,\ 2c^k(1-c)\},\qquad c=\cos(\pi/q).
$$

**Proof.** Use the indicated disjoint bases with unit weights. In each basis's frequency coordinates the nonzero maximizers are precisely signed unit vectors, of value $c$. Other values are at most $c^2$ by two nonzero entries or the double-angle formula for a single entry of least absolute residue at least two.

If two maximizer sets differ, at some opposite pair of frequencies one product is $c$ and the other at most $c^2$. The arithmetic-geometric deficit on the $k$ values $P_B^k$ dominates the variance of $P_B^{k/2}$ by applying arithmetic-geometric mean to the square roots. The two extreme squared deviations alone sum to at least half the squared range. Summing over the opposite pair gives the first gap.

Otherwise every transition preserves the signed unit vectors, hence is a signed permutation by invertibility. Normalize the first basis to identity. A nonzero extra column reduces the product by a factor at most $c$ on two opposite maximizing frequencies, giving the second gap. Finally a sign flip of a fair bit translates its law, so the equality construction in 6 proves the converse.

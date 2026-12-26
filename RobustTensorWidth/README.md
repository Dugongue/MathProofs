# Equivariant repair of tensor width with an unknown tree

Recovering each flattening separately need not give one tensor realizing all the bounds. We give a common repair using the deletion frequencies of minimal witnesses. The basic estimate charges a nonsingular minor by its **rank loss**, counting repeated appearances of a site with multiplicity.

## 1. A simultaneous rank bound

A slot is a direct sum of site spaces. The same site label may occur in several slots, with deletion always removing all occurrences. We work with dense multilinear forms with $k$ ordered slots. A site deletion zeros every block involving that site. Let $\mathcal C$ be a nonempty list of bipartitions with rank caps $r_c$ on the corresponding flattenings. Call a site set feasible if deleting it meets all these conditions.

**Theorem 1.** Suppose some feasible set has size at most $z$. For rational $0<\epsilon<1$ one can select an equivariant deletion of at most $kz/\epsilon$ sites giving simultaneously
$$\operatorname{rank}_c\le \left\lfloor\frac{r_c}{1-\epsilon}\right\rfloor.$$
The same selection controls all cuts without paying for their number in the deletion budget. The time is $(k(1+\max_c r_c))^{O(z+1)}$ times a polynomial in the explicit input, counting field and ordinary discrete operations.

*Proof.* Enumerate all inclusion-minimal feasible sets of size at most $z$. Choose a nonsingular minor of order $r_c+1$ in any violating flattening. Branch on deleting any site used in the row and column indices of this minor. There are at most $k(r_c+1)$ choices since each index on a side names one site for each slot on that side. The surviving witness must be hit, so each minimal solution is found by following choices inside it. Stop a path at feasibility, test minimality by single restorations and remove duplicates. Feasibility is monotone and the resulting family is independent of search order or local bases. If no set exists the search reports that fact.

Choose uniformly from this family for the analysis. Let $P_i$ be the exact fraction of sets containing site $i$. Delete all sites with $P_i\ge\epsilon/k$. Since $\sum_iP_i\le z$, the size guarantee follows.

On a remaining cut of rank $R>0$ choose a nonsingular $R$-rowed minor. Deleting a sampled feasible set erases an expected number of rows and columns strictly below $R\epsilon$, by summing over all $kR$ slot occurrences in those indices. The same site may be counted many times. Every sample must erase at least $R-r_c$ rows and columns together, since removing one row or column lowers rank by at most one. Thus $R-r_c<R\epsilon$, proving the claim. $\square$

For an **exact** cap take $\epsilon=1/(1+\max_c r_c)$ when the maximum is positive. The strict inequality excludes an extra unit even at the largest cap. For all caps zero take $\epsilon=1/2$.

**Proposition 2.** The tradeoff is sharp up to constants already for two scalar slots. Take the identity matrix of order $m$ with separate row and column sites. For a target rank $r<m$ the optimum deletion size is $m-r$. All simultaneous permutations of the two copies of the index set preserve the input, so an equivariant deletion bringing the rank strictly below $m$ must delete at least $m$ sites. For exact repair at $m=r+1$ the loss factor is at least $r+1$. For a relaxed target of $(1+\delta)r$, take $m=\lfloor(1+\delta)r\rfloor+1$. For $0<\delta\le1$ and $r\ge1/\delta$ the loss is at least $1/(2\delta)$. These lower bounds concern equivariant choice of deleted sites. They do not assert lower bounds for arbitrary editing. $\square$

## 2. Hidden tree width under sparse errors

Each slot now has its own disjoint list of sites. A hidden ideal tensor has width at most $r\ge1$ on some binary leaf tree, meaning that every tree cut has flattening rank at most $r$, including the singleton cuts. The observed tensor differs on a set of site tuples inducing at most $d|X|$ errors inside every set $X$ of sites. Coordinates are over $\mathbb F_q$.

**Theorem 3.** Without a supplied tree one can equivariantly produce a tensor and a tree of width at most $(1+\delta)r$ for the output, agreeing with every admissible ideal outside an ideal-dependent set of
$$O\left(k(1+\delta^{-1})r(1+kd)\right)$$
sites, for $0<\delta\le1$. For exact width $r$ the cost is $O(k(r+1)r(1+kd))$ sites. The deterministic time is $f(q,k,r,d)N^{O(1)}$ for fixed rational $\delta$, and local dimensions are unrestricted.

*Proof.* Use [block recovery, Theorem 3](../LocalTensorRecovery/BlockRecovery.md) at the first singleton cut. It applies to every admissible ideal since that cut occurs in every tree. Its output $T$ agrees with each such ideal outside $O(r(1+kd))$ sites. Thus some site deletion of that size brings $T$ to width at most $r$ on some tree, since zeroing sites is a product of slot projections and cannot increase a cut rank.

Try budgets from zero upwards. For each try every binary leaf tree on the ordered slot labels, in fixed order. Use the feasibility search in Theorem 1 on its cuts. At the first successful tree and budget, apply Theorem 1 with $\epsilon=\delta/(1+\delta)$ or the exact-cap choice. Add the selected sites to each ideal's original exception set. The tree choice is invariant, since feasibility at each budget is intrinsic. The number of trees depends only on $k$ and the successful budget satisfies the displayed parameter bound. $\square$

## 3. Choosing actual coordinates for the recovered form

**Theorem 4.** In the same time regime one can return a canonical tree representation of the repaired tensor and a witnessing site permutation and local basis change. Fixed site colors may be respected. This canonizes the output of recovery. The original noisy input need not be recoverable from it.

*Proof.* Let $a$ be the output width bound rounded down. The support in each slot, obtained by contracting against all other slots, is a subspace of the direct sum of the site's dual spaces of dimension at most $a$. The tensor lies in the product of these supports by adapted bases. Try every ordered basis of each support, at most $q^{a^2}$ choices per slot. Write the tensor in their product coordinates.

At each site the restriction of its slot basis specifies a map from the support coordinate space to the local dual. Record the site dimension, color and kernel of this map in reduced coordinates. Two such maps with identical records are related by a local invertible transformation, since passing to the common quotient gives two injections related by extending bases. Sort the records inside each slot. Reconstruct canonical injections by sending the first independent quotient basis elements in coordinate order to the first dual basis vectors. Take the least record list and coordinate tensor together over all trials. Allowed equivalences carry the trial families bijectively and the reconstructed data are actual representatives. Keeping the chosen permutations and basis extensions gives witnesses.

Choose the first tree realizing minimum width of the repaired form itself. On each descendant set take the support obtained by contracting against the remaining slots of the canonical tensor. Choose its reduced basis, using the tensor itself at the root. Each parent support lies in the product of the child supports by the same adapted-basis argument. Express those inclusions in the chosen bases. Their contraction recovers the form with bond dimensions equal to the respective ranks. Use a zero flag for the zero tensor. $\square$

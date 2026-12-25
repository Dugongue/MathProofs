# Sharp entropy bounds for union-closed families

Let $S$ be a finite union-closed family on a finite ground set, with $m=|S|\ge2$. For a random member $X$ write $p=\max_i\Pr(i\in X)$ and let $h$ be binary entropy in nats. The sharp entropy question asks whether

$$
H(X)\le (\log_2 m)h(p)\qquad (p\le1/2)
$$

for every law, allowing zero masses. See [The residual entropy curve of union-closed families, §9](https://hexagonmath.org/abs/2612.07043v1) for the question and its relation to Frankl's conjecture. Independent Bernoulli bits on a Boolean cube attain equality. For a uniform law the inequality precludes $p<1/2$, giving Frankl's conclusion.

These are mathematical proofs for specified classes. The general entropy question and the general frequent-element assertion remain unresolved here.

## Main results

* [A generated cube with extra rows](Cube.md). Suppose $k\ge2$ members each have an element private among those members. If the size after including the empty set is at most $3\cdot 2^{k-1}$, some element occurs in at least half the rows. Disjoint members give the full sharp law in this range. The extra rows may cut through the blocks, and may contain elements outside them.
* [Block substitution](Blocks.md). Start with disjoint families each satisfying the law and containing the empty set. Permit any increasing collection of nonempty activation patterns, with all nonempty choices available in each active block. The sharp law survives, with or without an additional empty row. Block sizes need not be powers of two.
* [Increasing families](Increasing.md). The bit case of block substitution admits a single coordinate weighting valid at every entropy tangent. Its proof includes the link comparison used for general blocks.
* [Serial activation](Serial.md). Allow all input patterns, then enable an additional family by any increasing Boolean function of which inputs are nonempty. The conclusion is strict at interior caps for a nontrivial gate and output.
* [Synchronization](Synchronization.md). Requiring every block to be active together or all to be empty preserves the law. A normalized entropy comparison also permits removing the empty row from any family satisfying the law.
* [Adaptive exposure](Activation.md). A law-specific result for many overlapping activation events with recursive conditional estimates, including equality cases.
* [Certificates](Certificates.md). Fractional covers, second moments and successive growth give three sufficient conditions. In particular the law holds for every finite family closed under both unions and intersections, by the order ideal proof when the empty row is present and the common point bound otherwise.

For example, take several disjoint families satisfying the disjoint case of the cube theorem. Allow at least two to be nonempty, or all empty. Take Cartesian products of such constructions and enable an additional order ideal family when a prescribed increasing condition on the nonempty product factors holds. The laws on the resulting rows can have arbitrary dependencies. These combinations use the universal results for the blocks, without imposing an exposure order on their laws.

## A common formulation

For $a=\log_2 m$ the full entropy law for a given family is equivalent to the following. For every $t\ge0$ there is a probability vector $v$ on the ground set, possibly depending on $t$, with

$$
\sum_{A\in S}\exp(-t v(A))\le(1+\exp(-t/a))^a,\qquad v(A)=\sum_{i\in A}v_i.
$$

Indeed the logarithm of the sum is the maximum over laws $P$ of $H(P)-t\sum_i v_i P(i\in X)$ by relative entropy. Minimize over $v$ and interchange by compact convex minimax, since the objective is continuous, concave in $P$ and affine in $v$. This gives $\max_P(H(P)-tp)$. The infimum over $t$ of $a\ln(1+\exp(-t/a))+tp$ equals $a h(p)$ below half and $\ln m$ otherwise by differentiation. For the uniform law alone, a sequence of such bounds with positive $t$ tending to zero suffices, since $a\ln(1+\exp(-t/a))=\ln m-t/2+o(t)$.

## A small-frequency interval for every fixed family

Here is an elementary bound complementary to the structural results. Choose an inclusion-minimal transversal of the nonempty rows of size $k$. Each chosen point has a witness meeting the transversal only there. Unions give every nonempty pattern, so $m\ge2^k-1$. If the empty row is present then $m\ge2^k$. In that case write $E=m-2^k$. For $E=0$ the transversal identifies every row and subadditivity suffices at all caps. Otherwise the sharp law holds whenever $0<p\le1/2$ and

$$
\frac{p}{1-p}\le (1+E/k)^{-k/(a-k)}.
$$

Indeed distribute total weight $a$ evenly among the transversal points and put $q=p/(1-p)$, $x=q^{a/k}$. One representative per pattern contributes $(1+x)^k$ to the sum of $q$ raised to the row weight, and the others contribute at most $Ex$. By hypothesis $Ex\le k(q-x)\le(1+q)^k-(1+x)^k$. This proves the tangent bound. At $p=0$ the law is deterministic. Without an empty row we have $p\ge1/k$ by the union bound and $H(X)\le\ln m$ always. The small-frequency interval for families with an empty row depends on size and need not approach half.

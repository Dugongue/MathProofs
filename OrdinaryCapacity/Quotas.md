# Removing quotas when phases are distinguishable

Consider nonempty finite graphs $`G_1,\ldots,G_d`$ and an auxiliary graph $`B`$, possibly one vertex. At each time a phase $`i`$ is chosen. The letter in phase $`i`$ passes through $`G_i`$ and the receiver learns $`i`$ without error. The auxiliary graph is available once per time. The unrestricted graph is
```math
 B\boxtimes \left(\bigsqcup_i G_i\right).
```
We constrain the frequencies of the phases but permit every ordering of each allowed multiset. The order itself carries information. In [schedules with blanks](Schedules.md) different schedules need not be distinguishable.

For a nonempty rational polytope $`K`$ in the probability simplex, let $`A_n(K)`$ be the independence number on words of empirical phase distribution in $`K`$. Write $`L(K)=\limsup_n A_n(K)^{1/n}`$, with zero at empty lengths. The auxiliary graph is implicit in this notation.

**Theorem 1.** Suppose the affine hull of each nonempty face of $`K`$, including $`K`$, is obtained by fixing sums over the blocks of a partition of the coordinates. Then for each instance there are a positive integer $`D`$, a positive rational $`c`$ and one ordinary finite graph $`J`$ with
```math
 L(K)^D=c\,\Theta(J).
```
A finite menu of triples is determined from the faces before any capacity is known. The choice of a maximizing face can depend on the capacities. With equality quotas on disjoint blocks alone there is just one required construction, valid for all $`G_i,B`$. In particular an individual noncomputable value, or one of halting degree, transfers to a single ordinary graph of exactly the same Turing degree.

The theorem applies to rational base polytopes of nondecreasing submodular functions normalized to total mass one, including normalized matroid base polytopes of positive rank, and to rational laminar upper and lower quotas. A related uniform reduction for arbitrary rational polytopes is given below.

## Mixed products and ordering entropy

For a nonnegative integer vector $`u`$ put $`|u|=\sum_i u_i`$ and
```math
 P(u)=B^{\boxtimes |u|}\boxtimes\mathop{\boxtimes}_i G_i^{\boxtimes u_i},
 \qquad F(u)=\log_2\Theta(P(u)).
```
The empty product has one vertex. The function $`F`$ is homogeneous on integer multiples by passing to subsequences of powers. If $`u\le v`$, fixing extra letters below and grouping by extra letters above gives
```math
 0\le F(v)-F(u)\le M|v-u|,
 \qquad M=\max_i\log_2(|V(B)|\,|V(G_i)|).
```
Here distances use the sum of absolute coordinate differences. Passing through the coordinatewise minimum gives a Lipschitz bound for unrelated vectors. Clearing denominators and taking limits gives a continuous homogeneous extension to the nonnegative orthant. Products of independent sets show $`F(u+v)\ge F(u)+F(v)`$, hence concavity after extension.

Write $`H(p)=-\sum_i p_i\log_2 p_i`$, with zero terms omitted. Then
```math
 \log_2 L(K)=\max_{p\in K}\big(H(p)+F(p)\big).
 \tag{1}
```
Indeed different phase words are completely distinguishable. Thus
```math
 A_n(K)=\sum_{|u|=n,\ u/n\in K}
    \binom{n}{u_1,\ldots,u_d}\alpha(P(u)).
```
There are at most $`(n+1)^d`$ terms. The multinomial coefficient is at most $`2^{nH(u/n)}`$ by sampling from that distribution. Together with $`\alpha\le\Theta`$ this gives the upper bound. On multiples of a fixed integral vector representing a rational point of $`K`$, the normalized log of the multinomial coefficient tends to its entropy by Stirling's formula and the other factor tends in normalized log to $`F`$ at that point. Rational points are dense by the rational vertex description. This proves (1).

## Equality quotas and optimal faces

Partition the indices into blocks $`C_j`$ with prescribed masses $`b_j\ge0`$ summing to one. Remove zero blocks. Choose the least positive $`D`$ with $`d_j=Db_j`$ integral, and take
```math
 J=B^{\boxtimes D}\boxtimes
     \mathop{\boxtimes}_j\left(\bigsqcup_{i\in C_j}G_i\right)^{\boxtimes d_j}.
```
All legal lengths are multiples of $`D`$. At length $`mD`$ there are $`\binom{mD}{(md_j)_j}`$ distinguishable words of block names. Conditioned on each, the induced graph is $`J^{\boxtimes m}`$ up to reordering. Thus the value for this equality problem satisfies
```math
 L^D=2^{D H(b)}\Theta(J)
   =\frac{D^D}{\prod_j d_j^{d_j}}\Theta(J).
 \tag{2}
```
This is also an exact finite-length identity before taking roots, with the multinomial in place of its exponential rate.

For the general face hypothesis let $`p`$ maximize (1). Take the face containing $`p`$ in its relative interior. Impose only the partition sums cutting out the affine hull of that face and nonnegativity. If a point of this larger slice had higher objective, the segment from $`p`$ toward it would give strictly larger values arbitrarily near $`p`$ by concavity. Its initial portion stays in the face by relative interior. Thus the equality slice has exactly the same maximum. Apply (2). Rationality gives rational block masses. This proves Theorem 1.

For example, with four phases required to use the first pair half the time, the graph is
```math
 B^{\boxtimes 2}\boxtimes (G_1\sqcup G_2)\boxtimes(G_3\sqcup G_4).
```
Its ordinary capacity is $`L^2/4`$. No assumption of additivity on disjoint unions or multiplicativity across different factors is involved.

## Checking the face hypothesis

For laminar quotas the sets with upper or lower constraints are nested or disjoint. At a relative interior point take all tight sets, the full set and zero-coordinate singletons. Their sums generate the affine equations of the face, since all other constraints have slack. Subtracting maximal proper tight subsets from each set gives a partition after empty differences are discarded. The resulting block equations are equivalent.

For the submodular case write $`p(S)=\sum_{i\in S}p_i`$. Use a nondecreasing set function $`r`$ with $`r(\varnothing)=0`$, $`r([d])=1`$ and
```math
 r(A)+r(B)\ge r(A\cup B)+r(A\cap B).
```
Impose $`p(S)\le r(S)`$ and $`p\ge0`$ with total mass one. At a relative interior point any two tight upper sets have tight union and intersection by modularity of $`p`$. Choose a maximal chain of tight sets from empty to full. Each successive difference is either contained in or disjoint from every tight set $`T`$. Otherwise, between consecutive $`A\subsetneq C`$ one could insert $`A\cup(C\cap T)`$. Hence chain differences already generate all tight upper equations. Refine by splitting out each zero singleton to cover the nonnegativity equations as well. This proves the assertion.

Equivalently for the face condition it suffices that each edge be parallel to some $`e_i-e_j`$. Indeed for a face build a graph on the coordinates with one edge for each such direction within the face. The span of its differences is the subspace summing to zero on each component, by summing along paths. The edge directions span the direction space of the face since its one-skeleton is connected and its vertices span it. Conversely a one-dimensional face with partition-sum equations has exactly one block of size two and the others singleton.

## Arbitrary rational phase polytopes

Even without the face hypothesis, uniform approximation reduces to ordinary capacity by a finite batch of queries chosen in advance. Take rational convex combinations of the vertices with coefficients on a mesh of denominator $`m`$. For $`h`$ vertices, rounding coefficients down and redistributing the residual units gives distance at most $`2h/m`$ in the simplex. The $`F`$ error is at most $`2Mh/m`$. Entropy has an effective modulus, for instance with $`\delta=2h/m\le1/4`$ the error is at most $`d\delta\log_2(1/\delta)`$. Indeed for $`g(t)=-t\log_2 t`$ the increment over an interval of length $`a`$ lies between $`-g(1-a)`$ and $`g(a)`$ by concavity, both bounded in absolute value by $`g(\delta)`$ for $`0\le a\le\delta`$. At each mesh point clearing denominators leaves a single ordinary product query for $`F`$. Apply (1). Uniform approximation in the other direction holds by taking a single phase and trivial auxiliary graph.

The mesh argument alone allows the output graph to depend on precision. The face argument is what eliminates that dependence in Theorem 1.

# Generic tensors with prescribed support over arbitrary intermediate fields

Let $k$ be an infinite field, $L/k$ finite Galois with group $G$, and $\mathcal H$ a finite $d$-partite $d$-uniform hypergraph with vertex classes $X_1,\ldots,X_d$, $d\ge2$. Assume $G$ acts on each class and preserves the edge set. For $H\le G$ write $\tau_H$ for the least cardinality of an $H$-invariant vertex cover, counting individual vertices. Put $\tau=\tau_1$.

Use as the $i$-th space the finite étale algebra with embeddings labelled by $X_i$. After splitting, consider $d$-linear forms with one coefficient per edge and zero coefficients off the edges. This linear space of forms descends to $k$ since the edge set is stable. Its rational parameters have conjugate coefficients on conjugate edges. They are Zariski dense in the full split parameter space by linear descent.

**Theorem.** A nonempty Zariski open set of parameters gives tensors $T$ with all the following properties, simultaneously.

1. The geometric rank is $\tau$.
2. For **every** field extension $F/k$, let $H$ be the image in $G$ of the absolute Galois group of $F$ after choosing an embedding of $L$ in an algebraic closure of $F$. Then
$$
 \operatorname{SR}_F(T)=\tau_H .
$$
In particular all intermediate fields, including those with noncyclic fixing subgroup, are treated by the same tensor.
3. If $k=\mathbb Q$, take an integral multiple in rational bases. For all sufficiently large primes $p$, every $q=p^f$ and $C=\langle g_p^f\rangle$ with $g_p$ a Frobenius representative,
$$
 \operatorname{SR}_{\mathbb F_q}(T)=\tau_C,\qquad
 \operatorname{AR}_{\mathbb F_q}(T)=\tau_C+O_{\mathcal H}(1/\log q).
$$
The geometric rank of the reductions is $\tau$. The slice rank formula holds also over arbitrary extension fields of the good residue fields using their action on the labels.

Here slice rank is the least number of terms each factoring off a linear form in one leg. Write $D=\sum_{i<d}|X_i|$ and $Z$ for the locus in the first $d-1$ inputs where contraction into the last dual space is zero. Geometric rank means $D-\dim Z$ over an algebraic closure, and analytic rank is $D-\log_q |Z(\mathbb F_q)|$.

For the cyclic constructions and weighted rank comparisons see [Tomar on three-tensors](https://hexagonmath.org/pdf/2612.04554v1) and [higher orders](https://hexagonmath.org/pdf/2612.04849v1). The point here is a generic statement for arbitrary invariant supports with no extra legs or vertices. It combines Galois-stable labels as in [the prime-rank comparison](PrimeGaps.md) with a dimension argument for a generic vanishing family. For the distinction between cyclic and simultaneous subgroup tests see also [joint Frobenius marks](../SolvableJointFrobeniusMarks/README.md).

## 1. The generic support bound

Work in splitting coordinates over an algebraic closure. Fix subsets $S_i\subseteq X_i$ for $i<d$. Let $N(S)$ be the vertices of $X_d$ completing an edge with the first vertices in the specified subsets. On the stratum where the first inputs have **exact** supports $S_i$, put $s=\sum_{i<d}|S_i|$.

Let $e$ be the total edge count. For fixed inputs in this stratum the contraction equations impose exactly $|N(S)|$ independent linear constraints on the $e$ tensor parameters. Each indicated last vertex has a nonzero monomial coefficient and different last vertices use disjoint parameter sets. All other equations vanish. The incidence variety of zero tuples and coefficients therefore has dimension
$$
 e+s-|N(S)|.
$$
Consequently for general parameters the zero set on this stratum has dimension at most $s-|N(S)|$, with negative bound meaning empty. Indeed a nondominant projection has generically empty fibre and otherwise the bound follows by fibre dimension. Impose these open choices for all finitely many support tuples and require nonzero coefficients on edges. Intersecting the Galois conjugates still leaves a nonempty open and we may choose the coefficients over $k$.

Since $(X_i\setminus S_i)_{i<d}$ together with $N(S)$ is a vertex cover, every stratum has dimension at most $D-\tau$. When the supports are $H$-stable the sharper bound is $D-\tau_H$.


## 2. A rational family of contraction zeros from any slice cover

Over any field $F$, a slice expression with $b_i$ terms cutting off leg $i$ gives subspaces $U_i$ of codimension at most $b_i$ on whose product $T$ vanishes. Take common kernels of the indicated linear forms. Conversely, vanishing on a product of subspaces gives a slice expression of length at most the sum of their codimensions, by expanding in adapted bases.

Take the first $d-2$ inputs to be independent generic vectors in their $U_i$, over a purely transcendental extension of $F$. The last remaining input in $U_{d-1}$ is subject to at most $b_d$ linear conditions to make the entire contraction vanish, as its image already annihilates $U_d$. Take a generic vector of that kernel using new independent parameters. This gives a tuple on $Z$ over a purely transcendental extension whose coordinates have transcendence degree at least
$$
 \sum_{i<d}\dim U_i-b_d\ \ge\ D-\sum_i b_i.
$$
Indeed the earlier coordinates recover their parameters, and the kernel coordinates recover the new parameters by linear independence over the preceding field. The same argument for $d=2$ starts directly with the kernel.

The tuple has $H$-stable supports after splitting. Adjoining independent variables does not shrink the Galois action on a finite separable splitting field, and conjugate coordinates vanish simultaneously. Passing to splitting coordinates does not change transcendence degree over the extended constant field. Hence Section 1 gives
$$
 D-\sum_i b_i\ \le\ D-\tau_H.
$$
This proves the required lower bound against **arbitrary** slice expressions. In the opposite direction an $H$-invariant cover supplies coordinate subspaces vanishing on the selected labels. They descend to $F$, and their product annihilates the tensor. This proves equality. Taking the field algebraically closed also gives $\dim Z\ge D-\tau$ by the same generic tuple, proving the geometric assertion.

## 3. Reduction and point counts

For rational data the support-stratum dimension bounds persist at every sufficiently large prime. Indeed spread the splitting basis, all coefficients and the finitely many systems of equations and inequations over a localization of the integers of $L$. Fibre dimension is constructible, so a bound holding on the generic fibre fails at most at finitely many primes. After omitting ramified primes as well, Frobenius on the labels is the action of the corresponding element of $G$. Section 2 now applies over all residue extensions, since it requires no infinitude after the tensor has been chosen.

Every rational zero over $\mathbb F_q$ has $C$-stable supports. By the dimension bounds and the elementary degree bound for the number of rational points on an affine variety, there are at most $O_{\mathcal H}(q^{D-\tau_C})$ such zeros. One may apply the bound to closures of the support strata in the original coordinates. Their degrees are bounded by Bézout, since each stratum is cut out by the contraction equations and linear coordinate equations followed by removing coordinate hyperplanes. For clarity, the bound on an irreducible component of degree $b$ and dimension $r$ is $bq^r$ even if it is defined over the algebraic closure. Cut by the $q$ levels of a nonconstant coordinate and induct on dimension, with the degree sums bounded by $b$ in each cut.

Conversely the subspaces from a $C$-invariant cover give at least $q^{D-\tau_C}$ zeros. Choose the first $d-2$ inputs arbitrarily in the subspaces and count the final kernel as in Section 2. Taking logarithms gives the uniform formula.

The coefficient argument is generic and the result gives no small-field threshold for a particular prescribed support. It imposes no requirement that the group act freely or transitively on any of the vertex classes.


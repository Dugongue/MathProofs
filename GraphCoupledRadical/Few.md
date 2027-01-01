# A path count without solving quotient isomorphism

This result uses the local affine calculation of [Certification, Section 3](Certification.md) but drops all tests on an auxiliary quotient graph. Fix positive integers $c,k$. Fix a deterministic isomorphism-invariant polynomial-time choice of a prime $p$ dividing the graph order, for example its smallest prime factor. Take a vertex-transitive source graph $X$ on $n$ vertices with nontrivial intransitive solvable radical. Write
$$
 G=\operatorname{Aut}X,\quad V=O_p(G),\quad
 \Theta=\operatorname{Orb}(V),\quad K=\ker(G\to\operatorname{Sym}\Theta),\quad Q=G/K.
$$

**Theorem.** Assume the following conditions.

* $V\ne1$, each $G_B$ induces a primitive group on $B\in\Theta$, and the common width $p^r$ satisfies $p^{r^2}\le n^c$.
* The point stabilizers of $Q$ on $\Theta$ have order at most $k$.
* There is no $Q$-invariant partition of $\Theta$ of width a positive power of $p$, counting the one-part partition as well. This holds automatically if $p\nmid|\Theta|$.

Then GI to an arbitrary target is in promise FewP with this source promise. Each negative instance has zero paths. Each positive instance has at most
$$
     k\sum_{i=1}^k i(i!)^{\lfloor\log_2(kn)\rfloor}
$$
accepting paths. For regular $Q$ there is exactly one path on each positive instance. No generators, partition, order of the quotient or bound on the automorphism group of any quotient graph are part of the input.

## Verification

Use the canonical transitive subgroup record $J\le G$ from Certification. Put $W=O_p(J)$ and $P=\operatorname{Orb}(W)$. Require a nontrivial partition, primitive $J_B^B$ for each $B\in P$, and the width bound above on the proposed width. Apply the point stabilizer and partition tests to the image of $J$ on $P$. To detect a forbidden partition, close each distinct pair of cells under the image group and equivalence and check the widths. A pair inside a forbidden part gives a nonidentity refinement whose uniform width divides that of the part by transitivity. Thus this detects every failure.

The actions $W^B$ are regular elementary abelian by the center argument in Certification. Compute **all** graph automorphisms fixing the cells individually and normalizing their local translation groups $W^B$, using the identity cell map and the rectangle calculation there. Require this group to be contained in $J$. This is the only lifting test. Finally guess a graph comparison $f$ and test that it is least in $fJ$ by successive point stabilizers, always using unique encodings.

## Why the partition and kernel are exact

Consider $D=N_V(W)$. This group preserves $P$ and is normalized by $J$, since $V$ is normal in $G$ and $W$ is normal in $J$. Its orbits on $P$ are therefore a partition invariant under the image of $J$, with uniform width a power of $p$. The partition test forces $D$ to fix each cell. It preserves the local translations, so the kernel test gives $D\le J$. But $V\cap J\le W$. If $V$ were not contained in $W$, the proper subgroup $W$ of the $p$-group $VW$ would have a larger normalizer there, producing an element of $D$ outside $W$. Thus $V\le W$.

The $V$-orbits on vertices have uniform nontrivial size. On each proposed cell its image is normal in the primitive $J_B^B$, hence transitive. As $W^B$ is regular, $V^B=W^B$. We get $P=\Theta$ and the local translations are intrinsic. All of $K$ therefore passes the affine kernel test, so $K\le J$. In particular $J$ is the **entire preimage** of a transitive subgroup $L\le Q$. The true choice $J=G$ passes all tests.

## Counting

Write $m=|\Theta|$. Each such $L$ has order at least $m$, whereas $|Q|\le km$. Hence $i=[G:J]=[Q:L]\le k$. A fixed $J$ leaves exactly $i$ choices of a least comparison on an isomorphic pair. This follows by writing the comparison set as $f_0G$ and taking one least map per set $f_0gJ$.

The group $Q$ admits a generating sequence of length at most $\lfloor\log_2|Q|\rfloor$ by successive doubling. Every index-$i$ subgroup is a point stabilizer in some homomorphism $Q\to S_i$ by the coset action. Its images on a fixed generating sequence and the point give at most $i(i!)^{\lfloor\log_2(kn)\rfloor}$ possibilities for the subgroup. Multiplying by the upper bound $k$ on comparison choices proves the estimate. No enumeration of these homomorphisms occurs in the verifier. A wrong target cannot pass the graph comparison check.

In the regular case the preimage must be $G$ itself, so the same word without the comparison recovers the full group and thereby the true radical. The generic count does not assert a certificate for nonisomorphism or for membership in the promise.

# When the point centralizers need no size bound

Let $K$ be the color-preserving automorphism group of a graph on $\Omega$, with $n=|\Omega|$. As in [Verification](Verification.md), colors can come from any fixed polynomial-time invariant refinement. Take a nontrivial nilpotent subgroup $H\le K$. For each prime $q\le n$ write $H_q$ for its Sylow $q$-subgroup, trivial if necessary, and $J=H_{q'}$ for the product of all its other Sylow subgroups.

The proof of [the extension theorem](Extension.md#2-a-section-and-its-centralizing-lifts) shows the following under the normalizer and fusion conditions there. If $H<K$, for some $q$ there is a $q$-subgroup $Q\le K$ with

$$
 H\le N_K(Q),\qquad [Q,H_q]=1,\qquad Q\not\le H,\qquad
 Q/(Q\cap H_q)\text{ elementary abelian}.
$$

Indeed the kernel of the map from that $Q$ onto $V$ is $Q\cap Z(B)=Q\cap H_q$ in the notation there. The [auxiliary action proof](Quotient.md#theorem-1) gives the same conclusion after its normalizer test, taking $Q=D$. The argument below needs only these four properties.

## Theorem 1

Suppose that inside each color, for any two distinct $H$-orbits neither size divides the other. In particular equal sizes are excluded. Then after the normalizer and fusion conditions of the extension theorem, equality $H=K$ can be tested deterministically in polynomial time without computing the point centralizers. The same assertion holds after the normalizer condition when the auxiliary action of [Quotient](Quotient.md) is available and faithful on $H$.

More generally the same conclusion holds under the polynomial exclusion test below. No upper bound on the number of $H$-orbits in a color is needed.

## The action on the set of Sylow orbits

Put $Y=\Omega/H_q$, the set of $H_q$-orbits. Each member of $Y$ carries its vertex color and its isomorphism type as a transitive $H_q$-set, with group elements held fixed. The group $J$ acts on $Y$. Its orbits are in bijection with the $H$-orbits on $\Omega$. Both $J$ and $Q$ respect these labels, by commutation with $H_q$. The induced group $R=Q^Y$ is elementary abelian or trivial, since $Q\cap H_q$ acts trivially there. It is normalized by $J$, whose order is prime to $q$.

Suppose $R\ne1$. Let $B$ be a nonsingleton $R$-orbit in $Y$, and consider all its translates under $J$. They are disjoint or equal. By [affine averaging](OnePoint.md#the-one-vertex-lemma), the setwise stabilizer $J_B$ fixes a point $b\in B$. Then $J_b=J_B$. Each translate has exactly one point of $O_0=Jb$, called its origin, and the map to these origins is $J$-equivariant. The union consists of $O_0$ and some other, distinct $J$-orbits $O_1,\ldots,O_t$ with $t\ge1$. They all have the same labels as $O_0$. There are $J$-equivariant surjections $O_i\to O_0$ and

$$
               |B|=1+\sum_{i=1}^t |O_i|/|O_0|=q^d,\qquad d\ge1.
$$

Indeed each fibre has the same size by transitivity on $O_0$. Passing back to the corresponding $H$-orbits multiplies all sizes by the same size of an $H_q$-orbit. Thus the size of the orbit corresponding to $O_0$ divides each of the others. This contradicts the hypothesis of Theorem 1.

## A more general exclusion test

For each $q$ and possible $O_0$, retain as candidates all other $J$-orbits with the same labels admitting the indicated surjection to $O_0$. This is a polynomial calculation. Choose the image of one point and propagate by generators, checking consistency. The same operation computes the $H_q$-set labels by testing equivariant bijections. Check whether some nonempty subset of the candidates has ratios summing to $q^d-1$ for some $d\ge1$ with $q^d\le n$. This can be done by keeping the reachable sums up to $n$ and, for each new ratio, taking the union with the previous sums shifted by that ratio.

If no such subset exists for any $q,O_0$, the preceding argument shows that $R=1$ for every possible witness. This check is sufficient. Finding a subset does not certify any extra automorphism.

## Completing the test

When $R=1$, each element of $Q$ acts separately on every $H_q$-orbit, and its restriction to that orbit commutes with $H_q$. For each $q$ let

$$
 T_q=\prod_{A\in Y}\operatorname{Aut}_{H_q}(A),
$$

acting independently. Compute $T_q\cap K$ and require it to be contained in $H$. These are the promised polynomial tests. Each factor has order at most $|A|$ by transitivity. List it by the single-image procedure above. On an ordered pair of orbits the induced action has order at most $n^2$. One may process the orbit pairs successively, restricting the current group to the inverse image of the stabilizer of adjacency in this small image. Enumerate the image by generators, use preimages of generators of the stabilizer together with a generating set for the kernel, and reduce the generators. The kernel generators are obtained by the ordinary Schreier procedure with one representative per image element. All operations are polynomial in the supplied degree. The result is precisely $T_q\cap K$.

If $H<K$, the actual $Q$ is contained in this intersection and violates containment in $H$. At equality every test passes. This proves Theorem 1. For a single prime the conclusion can be even simpler. In the proper-extension case of either proof $q\nmid |H|$, so $T_q=1$ and the exclusion alone gives a contradiction.

## Consequences

**Theorem 2.** Fix any of the polynomial signature rules of [Verification](Verification.md). The following language is in UP. The full automorphism group is nontrivial nilpotent, the orbit sizes in each refined color are pairwise incomparable by divisibility, and the rule sees the Frattini quotient of every Sylow factor. This includes the case of transitivity on each color for arbitrary nilpotent groups satisfying the signature condition.

Check all properties on the single guessed canonical table. Since the orbit sizes within a color are distinct, the buckets of equal point-stabilizer subspace lists are singletons. The [translation calculation](Verification.md#no-projective-enumeration-when-all-factors-are-seen) certifies the normalizer condition. The signatures supply the fusion condition, and Theorem 1 detects every remaining proper extension. At equality all checks pass. This proves the claimed language bound without a generator, projective enumeration or centralizer bucket bound.

One can instead use the more general exclusion test and the usual subspace bucket bound. One can also use a separate polynomial normalizer test such as the [moment calculation](Moments.md), in which case the fusion condition is needed only on nonabelian Sylow factors. The same logic applies to the [auxiliary action language](Quotient.md#theorem-2), with no fusion hypothesis. All these statements concern total languages. Any failed structural check rejects the proposed table.

The [bounded case](Bounded.md) treats graphs where a bounded number of orbits can participate in the nonsingleton blocks above.

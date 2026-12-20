# Independent variation of the rational closure and the first new closed point

The [linear section construction](Sections.md), the [Hilbert-property family](Hilbert.md) and the [independence theorem for elliptic orbits](Geometry.md) can be used in the same hypersurface. This gives two independent parameters. One changes the isomorphism class of the closure of the rational points. The other changes the first field over which points outside that closure appear.

**Theorem.** Fix an odd square $n\ge9$, a number field $L$ and a positive integer $b_0$. Assume the Vojta height input in the linear section theorem and weak Bombieri–Lang for surfaces of general type over number fields. Let $M/\mathbb Q$ be a fixed Galois extension of degree $e>b_0$, for example a sufficiently large cyclotomic field, and put $B=e|A_n|$.

There is one smooth hypersurface with a two-parameter system of codimension-two linear sections $H_{u,t}$ on the affine chart of a projective plane. All rational members are smooth, geometrically integral, rigid and pairwise geometrically nonisomorphic. Write $R_{u,t}$ for the reduced closure of their rational points.

1. For every rational $t$, the isomorphism relation on the $R_{u,t}$ as $u$ varies over $\mathbb Q$ is the **same universal computably enumerable equivalence relation**. At fixed $u$ all these closures are isomorphic. They have the Hilbert property over every number field. No points outside the rational closure appear over extensions of degree at most $b_0$.
2. There is a nonthin set of parameters $t$ from entire translation orbits of rank at least five as in [the elliptic orbit theorem](Geometry.md). For each such $t$ and every rational $u$, there is exactly **one closed point of degree at most $B$ outside $R_{u,t}$**. Its degree is exactly $B$. Its residue field is Galois and is the compositum of $M$ and the splitting field $K_t$ of
$$
 X^n-\frac{2n}{n-1}X^{n-1}+\frac{n}{n-2}X^{n-2}-t.
$$
3. Write $F=LM\mathbb Q^{\rm solv}$. For every $s$ distinct selected parameters $t_1,\ldots,t_s$,
$$
                  [F K_{t_1}\cdots K_{t_s}:F]=|A_n|^s.
$$
The associated elliptic fibres have rational rank at least 18 and are pairwise geometrically nonisogenous. The field formula uses no rank conjecture.

**Proof.** On the parameter plane use homogeneous coordinates $[U:T:W]$ with $u=U/W$ and $t=T/W$. Use the projective closures of the graphs of the maps to the two projective lines $[U:W]$ and $[T:W]$ on this affine chart. Over the first graph pull back the projective family of [the Hilbert-property construction](Hilbert.md) by the first map. Over the second graph pull back the normalization of the projective line in the indicated regular $A_n$ splitting field, then take its product over $\mathbb Q$ with $\operatorname{Spec} M$. Take the disjoint union of these two projective schemes over the plane.

Apply [the linear section theorem](Sections.md) to this union with bound $B$. On the affine chart the first summand of each fibre is exactly the variety $X_u$ of the Hilbert-property construction. It has dense rational points. The second has constant field containing $M$ on each component, hence no points over a field of degree less than $e$. Thus $R_{u,t}$ is the embedded $X_u$ and the small-degree assertion follows. The universal reduction in [the simply connected argument, §3](SimplyConnected.md) uses only finite rational parameters. In fact the word matrices are in the level-two subgroup of $\mathrm{PSL}_2(\mathbb Z)$, so the orbit of $1$ cannot include infinity by reducing their primitive coordinate pairs modulo two.

Now apply [the perfect-group case of the orbit theorem, §§9–10](Geometry.md) with auxiliary field $LM$, excluding the branch values and infinity. On these parameters the Galois cover has fibre $\operatorname{Spec} K_t$, where $K_t$ has group $A_n$ and is disjoint from $LM$. Tensoring with $M$ gives precisely the single field $MK_t$ of degree $B$. All points of degree at most $B$ on the section come from the prescribed union, and a closed immersion preserves the residue fields. This proves uniqueness. The simultaneous degree identity and rank assertions are exactly those supplied by the orbit theorem. $\square$

The two parameters are essential to the assertion about independent variation. There is no requirement that a computable sequence witnessing the universal equivalence relation also enumerate the nonthin set of elliptic parameters.

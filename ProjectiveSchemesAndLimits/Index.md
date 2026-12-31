# Linear spaces everywhere locally with arbitrary global index

**Theorem.** Fix any integer $M>1$ and any desired lower bound on the Fano index. There is a smooth geometrically integral Fano complete intersection of quadrics $Z/\mathbb Q$ of at least that Fano index, containing a rational projective line, such that

* every completion of $\mathbb Q$ admits a projective $3$-plane on $Z$ containing that line,
* every geometric $3$-plane on $Z$ contains the line, and there are no larger planes,
* the scheme of $3$-planes is finite étale and **every closed point has degree exactly $M$**.

In particular the index of the plane scheme, the greatest common divisor of degrees of its closed points, is precisely $M$. Every field of definition of a plane of finite degree over $\mathbb Q$ has degree divisible by $M$. This is a failure of the local-to-global principle for linear spaces on a variety with rational points. Its construction permits arbitrary scheme thickness as well.

There is a simultaneous arithmetic realization. For any prescribed $D,H$ there is a smooth rational affine cubic $C$ with $H$-connected complex points for which the scheme of planes on $Z$, after extension of scalars to $\mathbb Q_\ell$, is the **entire** scheme of invariant subspaces of one rank in the first positive cohomology of $C$ for every coefficient prime $\ell$, even on restricting the Galois action to any number field of degree at most $D$. In this example the invariant scheme has a $\mathbb Q_\ell$-point at every $\ell$. The index $M$ concerns the common rational model.

## A finite scheme

Choose a prime $p\equiv1\bmod M$ and let $K_p$ be the degree-$M$ subfield of $\mathbb Q(\zeta_p)$. Take a distinct prime $q$ splitting completely in

$$
K_p\,\mathbb Q(\zeta_M,p^{1/M}),
$$

avoiding the primes dividing $M$, by Chebotarev. Thus $q\equiv1\bmod M$, and $p$ is an $M$-th power modulo $q$. Write $K_q$ for the analogous degree-$M$ subfield. Frobenius at $p$ acts trivially on $K_q$, since the $M$-th powers in the cyclic group $(\mathbb Z/q)^\times$ are precisely the subgroup fixing this field. Likewise $q$ splits completely in $K_p$.

The compositum has Galois group

$$
G\simeq (\mathbb Z/M)^2
$$

by the coprime cyclotomic conductors. Every decomposition group is cyclic. Away from $p,q$ this follows from unramifiedness, at each of them from splitting in the other field, and at infinity from the order bound two.

Every element of $G$ lies in a free rank-one direct summand. Over each prime power dividing $M$ to its exact order, factor out a maximal power of the prime from both coordinates of a nonzero vector. One remaining coordinate is a unit, so the resulting vector extends to a basis. For the zero vector choose any basis. Combine these bases by the Chinese remainder theorem. Consequently every decomposition group is contained in one of the summands.

Take the disjoint union $X$ of spectra of the fixed fields of all these summands. Every closed point has degree $M$. At every place a decomposition group fixes a coset in the corresponding transitive set, giving a local point. By choosing primitive elements with mutually disjoint conjugate sets, $X$ embeds in the affine line. Let $P$ be the squarefree polynomial cutting it out.

## Two realizations

Apply [Theorem 1 on planes on intersections of quadrics](Planes.md) with $k=4$, both marked schemes rational points and input $X$. The marked points span the line in the statement. The incidence assertion makes containment automatic on the full plane scheme, and the index bound is arbitrary. Apply the [invariant Grassmannian theorem](Cubics.md) to the same $X$ in the projective line for the second realization.

Replacing the homogenization of $P$ by its $e$-th power for any $e\ge1$ preserves all the field-valued assertions. It gives length $e$ at every geometric point in both realizations, with local algebra $\overline{\mathbb Q}[t]/(t^e)$ on the common geometric model. If desired one can keep the ambient dimension and multidegree of $Z$ and the complex homotopy type and good point counts of $C$ fixed as $e$ varies over a prescribed finite range. For the quadrics take common padding and a common sufficiently large dimension as in the plane construction. For the cubics present the finitely many inputs at a common homogeneous degree by multiplying equations by all monomials needed to reach that degree.

Over $\mathbb R$ one can further apply the periodic mode interpretation in [Section 6 of the plane construction](Planes.md), conditional on the vacuum realization theorem cited there. This last interpretation concerns the real obstruction equations through second order. It imposes no arithmetic structure on the spacetime.

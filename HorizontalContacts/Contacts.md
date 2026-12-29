# What depth two sees at a horizontal boundary

The [counterexamples on punctured lines](../IntegralKummerImages/Counterexample.md) to [ProofAtlas 187](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) use the global path torsor of a rational point which fails integrality away from the coefficient prime. A different integral local point represents its class there, at every depth. We show exactly where this mechanism stops working. In positive genus the weight-two part already determines all individual contacts with the boundary, even if its branches collide. The input is the local comparison and the weight-two theorem of Betts and Dogra.

## 1. Statement

Let $K$ be a finite extension of $\mathbf Q_\ell$, $p\ne\ell$, and $C/K$ a smooth proper geometrically connected curve of positive genus. Take a proper flat regular model $\mathcal C$ over $\mathcal O_K$. Remove a nonempty reduced horizontal divisor $\mathcal D$, writing $\mathcal X$ for the complement and $X$ for its generic fibre. For $x\in X(K)$ write $j_n(x)$ for its local $\mathbf Q_p$-unipotent Kummer class modulo the $(n+1)$st lower central subgroup. Use a common rational or tangential base point.

For a geometric puncture $a$, let $i_a(x)$ be the contact of the sections $x$ and $a$ on the base change of $\mathcal C$ to a common field of definition. Use valuation normalized by $v_K(\pi_K)=1$ even in extensions. Give disjoint sections contact zero. In the case of common reduction one may use
$$
 i_a(x)=v_K(t(x)-t(a))
$$
in a formal disc parameter at that point. This is independent of the parameter since a change of parameter multiplies the difference by a unit.

**Theorem.** For $x,y\in X(K)$ we have
$$
 j_2(x)=j_2(y)\quad\Longrightarrow\quad i_a(x)=i_a(y)
 \quad\text{for every geometric puncture }a.
 \tag{1}
$$
In particular, for every $n\ge2$,
$$
 j_n^{-1}\big(j_n(\mathcal X(\mathcal O_K))\big)=\mathcal X(\mathcal O_K)
 \quad\text{inside }X(K).
 \tag{2}
$$
If one contact is positive, equality at depth two even gives equality of the local classes at every depth. The conclusion (1) need not hold at depth one.

## 2. The local comparison used here

Work over a finite extension giving split semistable marked reduction and splitting the punctures. Write $\Gamma$ for the stable metric graph with half-lines at the punctures, $\tau$ for retraction, and $j^{\rm gr}_{\le2}$ for the graph Kummer map through weight two. Its rational points include edge points at rational distance from an endpoint. We use
$$
 j_2(x)=j_2(y)\quad\Longrightarrow\quad
 j^{\rm gr}_{\le2}(\tau x)=j^{\rm gr}_{\le2}(\tau y).
 \tag{3}
$$
Here are details to distinguish the two filtrations. Equality of torsor classes gives a Galois-invariant path from $x$ to $y$ at depth two. Indeed take an equivariant isomorphism between the two right path torsors and compose the image of any path with its inverse. This does not depend on the chosen path. In particular the base point has disappeared. We can restrict this invariant path to any further finite extension.

Apply [Betts and Dogra, §§2–3 and Proposition 6.0.5](https://arxiv.org/pdf/1909.05734#page=55), interchanging their letters for the primes. In the completed path algebra modulo $W_{-3}$, the path gives an element of augmentation one. Indeed loops minus the identity have weight at most $-1$, so triple commutators act trivially on this quotient. Equivalently the third lower central subgroup lies in $W_{-3}$. Thus the element is well defined from a path in the depth-two quotient.

After passing to unipotent inertia it is killed by its logarithm $N$. Its image in $\operatorname{gr}^M_0$ for the monodromy filtration still has augmentation one and is killed by the induced $N$ into $\operatorname{gr}^M_{-2}$. Here the whole path algebra is in $M_0$, with the unit quotient in degree zero, as in the filtered comparison of [Theorem 3.1.6 and Remark 3.1.7](https://arxiv.org/pdf/1909.05734). That comparison transports the nonzero kernel element to the graph path algebra between the retractions. Proposition 6.0.5 with $n=2$ gives (3).

By [their Theorem 10.0.1 and Definition 9.3.1](https://arxiv.org/pdf/1909.05734#page=80), distinct points with the same graph class through weight two must lie in a common 2-connected component. Such components have cycles and contain no bridges or open half-edges. Subdivision is allowed. In particular, a point strictly inside a tree attached to the rest of the graph at a single point cannot have a second point with its class.

## 3. Reading the contacts

Pass to the completed algebraic closure for analytic geometry. A section of the proper model coming from a $K$-point reduces at a smooth point. In fact, if $\pi_K$ belonged to the square of the maximal ideal of the regular local ring at the reduction, pulling back along the section would give $\pi_K\in(\pi_K^2)$. Thus the special fibre is regular there, and the residue field is perfect. Its tube $B$ is an open unit disc by formal smoothness. A puncture lies in $B$ precisely when it meets the same special point after extension. Since the divisor is horizontal and proper with finite fibres, every point of its special fibre is the specialization of some geometric puncture. This also proves that all contacts vanish exactly for integral sections.

We recall the relevant skeleton description from Baker, Payne and Rabinoff, *On the structure of non-Archimedean analytic curves*, Contemp. Math. 605 (2013), 93–121, §§3–4, especially Theorem 4.22. The proper curve has nonempty minimal skeleton since its genus is positive. It misses $B$, since each point in the open disc has a closed disc neighborhood inside it. Consequently $B$ lies in an open disc component of the complement of this skeleton. Inside that component $B$ is a subdisc with a single attaching point $v$ at its outer end. Indeed an analytic embedding of one open disc into another takes concentric closed subdiscs to closed subdiscs, by the power series description of maps of discs. Their increasing union gives the assertion.

The marked skeleton contains the proper skeleton and adjoins the paths from it to the punctures, with their infinite ends. This follows also by taking the hull of the marked ends in each complementary disc. Its branch points give the extra vertices and the complementary pieces are discs or annuli. No new finite unmarked leaf is needed. Thus if $B$ contains any punctures, $v$ belongs to the marked skeleton and the part inside $B$ consists of the paths from $v$ to just these punctures. Every segment inside $B$ separates the graph at an interior point. In terms of the [bridge count for genus-weighted graphs in GLn](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/ProPGrothendieckConjecture/SurfaceGroupActions/NodalCurves/Graphs/BridgeCount.lean#L59-L81), vertices introduced along these trees have genus zero and no incident non-bridge edges, truncating ends temporarily. Only the elementary separation property is needed.

Suppose $i_a(x)>0$, taking $B$ to be the tube at $x$. In the rooted disc tree the two paths from $v$ to $x$ and to $a$ have a common initial segment of length $v_K(t(x)-t(a))$. This is the radius description of their last common disc, with lengths scaled to the chosen valuation. In particular $\tau x$ lies strictly inside $B$. By (3) and the bridge property, $\tau y=\tau x$. Since $v$ is on the skeleton, retraction of any point outside $B$ remains outside $B$, so $y\in B$. For each puncture in $B$ its contact with $x$ is exactly the common initial length of the paths from $v$ to $\tau x$ and to that puncture. Replacing $x$ by $y$ preserves this length. All remaining contacts vanish for both. Interchanging $x$ and $y$ covers the case when only $y$ was initially known to have positive contact.

This proves (1) and (2). Equal retractions give an invariant path at every depth by [Betts and Dogra, Theorem 1.3.1](https://arxiv.org/pdf/1909.05734#page=7). One may subdivide at the common rational retraction after extending the ground field, so the two sections specialize on the same component away from nodes and markings. Equivalently, the full graph comparison gives equality after finite extension in each depth. This descends since a unipotent torsor with a point fixed by an open normal subgroup has a fixed point for the entire group here. Its fixed locus for the open normal subgroup is a torsor under the corresponding fixed unipotent group, and a finite group acting compatibly on that torsor has a fixed point by central induction and averaging in vector groups.

For sharpness remove the origin from an elliptic curve with good reduction and with a second rational residue point. For example take $y^2=x^3-x$ over $\mathbf Q_5$ and the point $(0,0)$. The geometric abelianization is unchanged by removing one puncture. With an ordinary base point the depth-one map is the elliptic Kummer map, zero after tensoring with $\mathbf Q_p$ since the local point group has an open pro-$5$ subgroup and finite quotient. A nonzero formal group point reducing to the origin has positive contact, whereas $(0,0)$ has contact zero.

## 4. Consequence for integral Selmer conditions

For case (iii) of [the integral conjecture](https://arxiv.org/pdf/1209.0640v4#page=8), let $x\in X(\mathbf Q)$ be integral at $p$. If **its own global path torsor** at any depth $n\ge2$ satisfies the integral local conditions at all primes away from $p$, then $x\in\mathcal X(\mathbf Z)$ by (2). Local sections glue by separatedness, as the point already extends away from finitely many primes.

For comparison take case (i) with an integral base point moved to infinity, and write the finite punctures as $\alpha_i$. They are integral because the defining polynomial can be taken monic. At $\ell\ne p$, [the local ratio criterion](../MinimalCubicBoundary/Cubic.md) says that the class of a primitive $[A:B]$ lies in the integral image exactly when
$$
 v_\ell(A-B\alpha_i)\quad\text{is independent of }i.
$$
Indeed all the integral classes have zero differences, and depth one suffices at every depth. For a nonintegral point this common value must be positive, forcing $B$ to be a unit and **every** puncture to reduce to the same point. If even two geometric reductions differ, this mechanism is excluded there too.

The global qualification is essential. A Selmer class different from the rational point's own class could give the same localization at $p$. Also the local point at $p$ need not come from a rational point at all. The argument does not give eventual equality in positive genus.

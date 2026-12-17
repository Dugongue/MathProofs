# All enumerable degrees in regular covers of one hyperbolic surface

**Theorem.** Fix a closed hyperbolic surface of genus eight given by the regular side-paired polygon. There is a family of connected regular covers $X_A$ indexed by computably enumerable subsets $A$ of the positive integers. The family is effective from an enumerator, using enumerated normal subgroups as descriptions of covers. It has the following simultaneous properties.

1. No $X_A$ factors over any nontrivial connected finite cover of the base. The deck groups have only trivial finite-dimensional linear representations over every commutative ring.
2. There is a common positive lower bound on the bottom of the spectrum of $-\Delta$ on all $X_A$.
3. At every positive computable time the heat trace per fundamental domain and the heat diagonal at every lift of any computable basepoint each have precisely the Turing degree of $A$.
4. There is a marked factor map $X_A\to X_B$ over the base exactly when $A\subseteq B$. For strict inclusion the heat diagonals are strictly ordered at all points and all times.

A finite presentation of the deck group is not promised. The distinction matters for prescribing arbitrary degrees. The fixed universal-cover example in [dimension four](Spheres.md) uses a finite presentation.

## A graph group for the predicate

This step adapts the shift and retraction argument in X. Peng, [A universal Kähler group](https://hexagonmath.org/pdf/2612.02782v1), proof of Corollary 1.2. Use infinite cyclic vertex groups to enable further amalgamations. No projective realization theorem is needed here.

Take the group $R_A$ with generators $u_i$ for $i\in\mathbb Z$, imposing exactly $[u_i,u_j]=1$ for $|i-j|\in A$. Form its semidirect product $B_A$ by the shift $s u_i s^{-1}=u_{i+1}$. Writing $u=u_0$ gives a two-generator presentation with relators $[u,s^j u s^{-j}]$ for $j\in A$. Indeed rewriting with the conjugates gives all the defining commutations and the inverse maps on generators are immediate.

For $j>0$, the indicated commutator vanishes precisely when $j\in A$. Killing other vertices retracts the base group onto the induced two-vertex group, free of rank two when the edge is absent. In particular $s$ and $u$ have infinite order. Conversely the word problem in $B_A$ is decidable with an oracle for $A$. Move all shifts to the right. A word left over when the total shift vanishes involves finitely many vertices. Their induced graph is available using the oracle and the corresponding subgroup is a retract. Use the graph-product normal form on this finite graph. Equivalently, remove one vertex and write the group as an HNN extension of the smaller graph group, centralizing the link subgroup. Membership in that subgroup is tested by equality with the retraction that deletes the other letters. Britton reduction and induction on the number of vertices decide the word problem. This also proves uniformity in the graph.

## Eliminating finite quotients without changing the degree

Let $H$ be Higman's group on four cyclically indexed letters with $x_i^{-1}x_{i+1}x_i=x_{i+1}^2$. We recall the exact facts needed. They also underlie the algorithmic treatment in [The conjugacy problem for Higman's group](https://arxiv.org/abs/1902.06037).

All images of the letters in a finite group have odd order. If any survives, take the smallest prime $p$ dividing any of their orders, say that of $x_{i+1}$. Then the multiplicative order of 2 modulo $p$ is greater than one, divides $p-1$ and divides the order of $x_i$. This contradicts minimality.

For clarity, the infinite order and algorithm statements can be checked together. On three successive letters $a,b,c$ we have the amalgam

$$
D(a,b,c)=\langle a,b\mid b^a=b^2\rangle
*_{\langle b\rangle}
\langle b,c\mid c^b=c^2\rangle.
$$

Each factor is a dyadic affine group $\mathbb Z[1/2]\rtimes\mathbb Z$. In the first, represent $a$ by $x\mapsto x/2$ and $b$ by $x\mapsto x+1$. Conjugate translations by powers of $a$ to get all dyadic translations. The translations are nested cyclic groups by the defining relation, giving the inverse normal form. This decides the word problem and membership, with exponent, in either cyclic factor. Amalgam normal forms give a free subgroup on $a,c$.

Membership in this free subgroup is decidable with recovery of the word. For an element in the edge group only the identity belongs. Otherwise take its reduced syllables, absorbing edge terms at the ends. To match an alternating product of nonzero powers of $a,c$, each successive syllable, including the incoming power of $b$, must be $a^k b^l$ or $c^k b^l$ as appropriate. This condition is necessary by uniqueness of reduced forms up to transferring an edge element. In the first factor the dilation determines $k$ and the remaining translation decides and determines $l$. In the second the dilation determines $l$ and the translation determines $k$. Require integrality, $k\ne0$, and a zero final carry. These tests are sufficient by multiplication. Finally

$$
H=D(a,b,c)*_{\langle a,c\rangle} D(c,d,a).
$$

Normal form gives the word problem, a nonabelian free subgroup and cyclic membership for each letter. For example to test membership in $\langle a\rangle$ first test the common free subgroup and then its cyclic free factor. Rotate the presentation for other letters.

Now attach independent copies $H_u,H_s$ by identifying one letter in each with $u,s$ respectively,

$$
Q_A= H_u *_{\langle u\rangle} B_A *_{\langle s\rangle} H_s .
$$

The middle group embeds. In $B_A$ the exponent of a candidate power of $s$ or $u$ is forced by the map to the free abelian group on the two generators, so the oracle for the word problem suffices for both membership tests. In the first amalgam, membership in the middle group is decided by reduced form, converting an edge element back when necessary. This gives the next required cyclic test. Thus the word problem of $Q_A$ has exactly the degree of $A$. Its eight letters all belong to Higman groups, so every finite quotient is trivial.

The same conclusion holds for a representation into $\mathrm{GL}_n(R)$ over any commutative unital ring. Matrix entries of the generators and their inverses generate a finitely generated ring over $\mathbb Z$. Such rings are residually finite, including in the presence of nilpotents. Indeed localize at a maximal ideal containing the annihilator of a nonzero element. It remains nonzero and survives modulo some power of that ideal by Krull intersection. The residue field is finite by the finite-type field lemma over $\mathbb Z$, and the successive quotients are finite-dimensional over it. Reduction would detect a nonidentity entry in a finite quotient, a contradiction.

## Fixed geometry

Present the surface group by eight pairs of generators with the product of their commutators one. Send the first generator of each pair to a successive letter of the two Higman groups and the second to the identity. These epimorphisms have enumerated kernels $N_A$, uniformly by enumeration of proofs. Conversely a word in the eight letters can be lifted effectively. Membership in $N_A$ has degree exactly that of $A$. Take the cover corresponding to $N_A$.

The marked epimorphisms factor under inclusion of sets of defining edges. Noninclusion is detected by a missing commutation in the embedded middle group. The covering correspondence now gives the asserted equivalence. A proper intermediate finite cover would give a proper finite-index subgroup of $Q_A$, hence a nontrivial finite permutation image. Each $X_A$ factors through the fixed $H_s$-cover obtained by killing $H_u$ and mapping $s$ to its distinguished generator. This is a quotient because every edge relation dies. Its deck group is nonamenable by the free subgroup above. Brooks' covering theorem gives strictly positive bottom for this fixed cover. See also [Bottom of spectra and amenability of coverings](https://arxiv.org/abs/1803.07353). Passing to further covers cannot decrease the bottom. Push a compactly supported test function down by taking the square root of the sum of its squared values in each fiber. This preserves its squared norm and does not increase Dirichlet energy by Cauchy–Schwarz. Compactly supported Sobolev approximation finishes the comparison.

## The hyperbolic metric and the effective heat calculation

Here one may take a regular hyperbolic 32-gon with angles $\pi/16$ and the standard one-vertex side pairing for genus eight. The angle sum at the identified vertex is $2\pi$. Hyperbolic trigonometry gives computable polygon data. The calculations in [the heat theorem](Heat.md) require only a computable good cover, chart volume and distance bounds, a lower Ricci bound, and lower approximation for open Brownian path events.

For completeness work in the upper half-plane. The regular polygon and side pairings can be chosen algebraic in this model by the right triangle formulas, since the sines and cosines of the requisite angles are algebraic. A finite subdivision gives chart data across paired sides and at vertices. On the plane itself the diffusion with generator $y^2(\partial_x^2+\partial_y^2)$ has Itô equations

$$
dX=\sqrt2 Y\,dW_1,\qquad dY=\sqrt2 Y\,dW_2 .
$$

In particular $Y$ is positive by its exponential formula. For an open path event restrict first to paths staying strictly inside a compact coordinate box with positive lower height, and clip coefficients on a slightly larger box. On the restricted event this is exact by pathwise uniqueness up to exit. Project the path by local isometries. Chains of translates of enlarged polygon charts with specified side-pairing words are enumerable and certify this projection on successive closed time intervals. They cover every path by compactness and local finiteness. Increasing the coordinate boxes exhausts all paths on a compact time interval. Thus the lower approximation argument of Section 2 applies, and the remaining steps of the heat theorem are unchanged.

Apply that theorem to $N_A$. If $A$ increases strictly, at least one additional sheet enters the sum and none leaves. Positivity gives strict comparison everywhere. This proves all four assertions. In particular a uniform positive spectral gap and the complete list of intermediate finite covers do not suffice to compute a single diagonal value.

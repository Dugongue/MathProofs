# Comparing real line equivalence on rationally specified fibres is undecidable

**Theorem.** One smooth Fano quartic over $\mathbb Q$ admits a family of smooth projective subvarieties $B_r$ parametrized by the unit quaternions $r$. Each $B_r$ is a product of two smooth quadric threefolds. On $B_r(\mathbb R)$ let $E_r$ be connectivity by finite chains of real lines on the ambient quartic. All equivalence classes are countable and dense. For rational $r$, the following four tests are computably enumerable complete under many-one reductions.

* $E_r$ is Borel reducible to $E_1$.
* $E_1$ is Borel reducible to $E_r$.
* $E_r$ and $E_1$ are Borel isomorphic.
* The relations are carried into one another by a homeomorphism of the two marked real varieties.

In fact, on the hardness inputs, under their natural identification the relations are either identical or Borel incomparable. The theorem uses no arithmetic undecidability conjecture or Diophantine definition of the integers.

## 1. A free subgroup with few normalizing automorphisms

Write $K=\mathrm{SU}(2)$ as the unit quaternions. Put

$$
 A=(3+4i)/5,\qquad B=(3+4j)/5,\qquad P=\langle A,B\rangle.
$$

As shown in *Incomparable real line equivalences on one rational quartic*, $P$ is dense. It is also free on these generators. In the quaternion algebra modulo five take

$$
 i=\operatorname{diag}(2,-2),\qquad
 j=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$

The numerator matrices of $A,A^{-1}$ are complementary coordinate projections. Those of $B,B^{-1}$ are complementary rank-one projections with all entries nonzero. Indeed these are the reductions of $3\pm4i,3\pm4j$. A product of successive rank-one matrices is nonzero if all consecutive pair products are nonzero, by writing each as a column times a row. For these four projections the only zero pair products occur between inverse letters. Therefore a reduced word of length $n>0$ has numerator nonzero modulo five over denominator $5^n$, so cannot be the identity.

For a cyclically reduced word the trace of that product is also nonzero modulo five, since the last and first letters also give a nonzero pair product. The trace is twice the real part of the numerator quaternion. Thus the reduced denominator of the real part of every group element is exactly $5^{\ell}$, where $\ell$ is its cyclically reduced length. Conjugation in $K$ preserves this length on elements of $P$.

**Lemma.** For every finite-index subgroup $F<P$, only finitely many outer automorphisms of $F$ are induced by conjugation in $K$.

**Proof.** Fix a finite free basis $f_1,\ldots,f_d$ of $F$. In the Cayley tree of $P$ the translation length of each nonidentity element is its cyclically reduced length. A normalizing conjugation therefore preserves the translation lengths of the $f_i$ and their pairwise products. The axes of their images have bounded pairwise distances. Indeed, for disjoint axes at distance $h$, the translation length of the product equals the two translation lengths added to $2h$. To see this, use the shortest bridge as a conjugating path between the two cyclic words. No cancellation occurs at the ends of the bridge since it leaves each axis transversely.

The closed integer-radius neighbourhoods of these axes for a common sufficiently large radius meet pairwise and hence have a common vertex by the Helly property of subtrees. Some vertex in $F$ is within a uniformly bounded distance of that vertex, since $F$ has finite index in $P$. Conjugating the image tuple by an element of $F$ thus places all axes within bounded distance of the identity. The word lengths of all images are now bounded by their translation lengths plus twice this distance. Only finitely many tuples remain. This proves the lemma.

## 2. A dense subgroup encoding word equality

Use a finitely presented group $G$ with computably enumerable complete word problem, for instance the group of [Nies and Sorbi, Theorem 3.2](https://arxiv.org/pdf/1609.03371). Let its presentation have $d\ge2$ generators. Take $F$ to be a subgroup of index $d-1$ in $P$, for example the kernel of the map sending $A$ to a generator of the cyclic group of that order and $B$ to zero. By Nielsen–Schreier it is free of rank $d$ with a computable basis. Identify the free group of the presentation with $F$, and let $\pi:F\to G$ be the quotient. Write $N=\ker\pi$ and put

$$
 \Gamma=\{(a,b)\in F^2:\pi(a)=\pi(b)\},\qquad
 \Gamma_r=\langle\Gamma,(r,1)\rangle<K^2 .
$$

The diagonal generators and the relators in the first coordinate generate $\Gamma$. The finite-index subgroup $F$ is dense since $K$ is connected. The kernel $N$ is nontrivial because the word problem of $G$ is undecidable. It contains an infinite-order element and a conjugate in $F$ with a different rotation axis, by density and freeness. These two elements generate a dense subgroup of $K$ by the Lie algebra argument for $A,B$ above.

All matrices of this pair have algebraic entries, so [Bourgain and Gamburd](https://arxiv.org/abs/1108.6264) give a spectral gap for their translation action. Since $\Gamma$ contains $N\times N$, its translation action on $K^2$ also has spectral gap. Indeed apply the single-factor gap to functions of the first coordinate with the second fixed and integrate. Almost invariant functions are then close to functions of the second coordinate alone, and the second-factor gap makes those close to constants. This proves strong ergodicity for every $\Gamma_r$ and also density.

## 3. Reducibility detects subgroup equality on word inputs

By [Ioana's Theorem 4.3](https://arxiv.org/pdf/1406.6628#page=17), Borel reducibility between the two translation orbit relations for $\Gamma_r,\Gamma_s$ gives a continuous homomorphism $\phi:K^2\to K^2$ satisfying $\phi^{-1}(\Gamma_s)=\Gamma_r$. We used that $K^2$ is connected and simply connected. Its kernel is countable, hence discrete as a closed Lie subgroup. The differential is therefore invertible. The map is onto by connectedness and is a covering, hence an automorphism by simple connectivity. The automorphisms of $K^2$ are the two separate inner automorphisms and a possible interchange of factors. Indeed the differential permutes the simple ideals and all automorphisms of $K$ are inner. Conversely an automorphism carrying the subgroups onto one another gives a homeomorphism identifying the orbit relations.

Now take $r\in F$. We claim that $\Gamma_r$ is an automorphic image of $\Gamma$ only if $\pi(r)=1$. Both groups project onto $F$ on both sides, so such an automorphism $\phi$ must act on these projections by normalizing conjugations and possibly a swap. By Section 1 some positive power $\phi^j$ acts on $F^2$ by conjugation with an element of $F^2$. If $\pi(r)\ne1$ then

$$
 \Gamma\subsetneq\phi(\Gamma)=\Gamma_r\subseteq\phi^j(\Gamma),
$$

by iterating the first inclusion. The last group intersects the first coordinate subgroup in $N\times\{1\}$ since $N$ is normal in $F$. This contradicts $(r,1)\in\Gamma_r$. If $\pi(r)=1$ then $\Gamma_r=\Gamma$ directly.

The rational quaternion obtained by evaluating a word in the given generators of $F$ is computable. Thus each comparison test is hard for the computably enumerable sets. For its upper bound, for any rational parameters enumerate words witnessing that all generators map into the other subgroup and that all target generators occur in the image. For each finite list of words test existence of the two conjugating unit quaternions, with or without a swap, by real quantifier elimination. These are finite polynomial equations over rational coefficients. The search succeeds exactly for a conjugacy, which is equivalent to all four tests.

## 4. One algebraic family inside one quartic

We give the coordinates to ensure the varying parameter changes no coefficient of the ambient quartic. For $q=(q_1,q_2)\in K^2$ put

$$
 U(q)=\frac12(1,q_1)\otimes(1,q_2),\qquad
 a(r,q)=\left(\frac35 r,\frac45 U(q)\right).
$$

Here $(1,q_i)$ denotes the five real coordinates starting with one. Both $U(q)$ and $a(r,q)$ are unit vectors. For fixed $r$, these states in the affine left chart give the real points of the Segre embedding of the product of two projective quadrics $\|q_i\|^2=s_i^2$. Indeed homogenize separately in $s_1,s_2$, using $s_1s_2$ as the chart coordinate and multiplying the constant parameter block by it. All real points have $s_1s_2\ne0$. This yields the stated smooth projective family.

Use a finite generating list for $\Gamma$ and one additional generator $(r,1)$. The directed edges send $q$ to $q'=hq$, with $h$ one of these generators. As in *Incomparable real line equivalences on one rational quartic*, encode the choice by a unit coordinate selector $\chi$, satisfying $\chi_i^2=\chi_i$ and $\sum\chi_i=1$. Use the unit vectors

$$
 r,\ q_1,q_2,\ q'_1,q'_2,\ h_1,h_2,\ \chi,\ U(q),U(q').
$$

Impose their indicated relationships by affine quadrics. The two $h_i$ are picked by the selector, using a bilinear term for the choice involving $r$. Quaternion multiplication is bilinear, as are the coordinate formulas for the two tensors after adjoining constants. If there are $m$ unit blocks, scale each by $\eta=2t/(1+mt^2)$ and prepend $\kappa=(1-mt^2)/(1+mt^2)$, where $t=1/(m+1)$. This gives one unit witness vector $z$ with fixed nonzero leading coordinate. The two states are fixed rational linear images of $z$.

Apply the bilinear verification construction of Section 2 of *Incomparable real line equivalences on one rational quartic*, replacing its $\lambda$ by $b_0/\kappa$. This places all the states on one smooth quartic over $\mathbb Q$. Real line paths identify precisely the orbits of the listed moves, since the verification vertices only subdivide edges and every other incident edge ends in a leaf. The parameter is preserved by every move. The affine state identification with $K^2$ is a homeomorphism in each fibre, so Section 3 applies exactly as stated. Extra coordinates allow arbitrarily large Fano index.

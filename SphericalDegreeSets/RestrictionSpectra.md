# Restriction spectra without a divisor bound

## Classification and the price of a fixed manifold

For a compact smooth manifold $M$ and a list $A=(A_1,\ldots,A_d)$ of integral two-dimensional homology classes, write
$$
 \mathcal D_M(A)=
 \{(\langle f^*\omega,A_1\rangle,\ldots,\langle f^*\omega,A_d\rangle):
                              f:M\to S^2\},
$$
where $\omega$ is the orientation generator. A frame here means classes extending to an integral basis of the free homology under consideration.

**Theorem 1.** For $d\ge1$ and $D\subseteq\mathbb Z^d$ the following are equivalent.

1. $D$ is nonempty, computably enumerable, and closed under multiplication by every integer.
2. $D=\mathcal D_M(A)$ for some compact smooth manifold and some list of $d$ homology classes.
3. $D=\mathcal D_M(A)$ for a frame of $d$ disjoint embedded oriented two-spheres in a closed simply connected stably parallelizable smooth six-manifold with free homology and $H_3=0$.

There is no restriction on which greatest common divisors may be absent.

**Theorem 2.** For fixed $d$, a single six-manifold of the kind in (3) suffices if one additional marked sphere is allowed and its degree is required to be zero. Varying the resulting $(d+1)$-frame affinely in an integer parameter realizes exactly all the sets in (1) on that zero slice. Consecutive frames together extend to an integral basis. For a fixed map, a nonzero output satisfying the extra constraint is possible at most at one parameter.

Without this extra constraint, even a finite collection of compact manifolds cannot realize all these sets by varying the $d$ homology classes arbitrarily. This holds also for $d=1$. Thus one additional prescribed zero is optimal in this model.

The classification answers [D. Ganz, *Arithmetic and universality in six-dimensional topology*, Question 30.2](https://hexagonmath.org/pdf/2612.01531v1). Theorem 8.1 there assumes all vectors of sufficiently large content are present and obtains a single manifold in that case. We use [M. Bhargava and A. Burungale, *A Diophantine definition of $\mathbb Z$ in $\mathbb Q$*, Theorem A](https://arxiv.org/abs/2611.16130) as an external preprint result for the arithmetic step. The topological realization and the obstruction to using a fixed manifold are proved directly below. The latter obstruction holds for arbitrary sets of integer vectors.

## Two distinct scales in a homogeneous system

The following arithmetic fact is the reason no bound on content is needed.

**Lemma 3.** Every $D$ in (1) is the coordinate projection of the integral zero set of a finite system of homogeneous integral quadratics.

**Proof.** By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://doi.org/10.1070/IM1971v005n01ABEH001004), $D$ has a Diophantine definition over the integers. Signed inputs can also be represented by differences of natural numbers, with nonnegativity imposed by sums of four integer squares. Use the Bhargava–Burungale definition on the inputs and on all quantified integer variables. The resulting polynomial system over $\mathbb Q$ has projection **exactly** $D$ as a subset of $\mathbb Q^d$. In particular rational solutions have integral inputs. Its other rational variables need not be integral.

Write this system as a finite arithmetic circuit with zero tests at the end, clearing constant denominators. Introduce one integer scale $B$ for all its gate values. For example,
$$
       w=uv\quad\leadsto\quad B W=U V,\qquad
       w=u+v\quad\leadsto\quad B W=B(U+V).
$$
A constant $c$ is represented by $cB$, and a zero test uses $BW=0$. For $B\ne0$, division of every gate numerator by $B$ recovers the rational system. Conversely any rational solution has a common nonzero integral denominator for every gate, including all intermediates.

Let $N_i$ be the input numerators and let $x_i$ be the desired output coordinates. Introduce another integer scale $h$ and impose
$$
             x_i^2=h z_i,\qquad hN_i=B x_i,\qquad
             B^2=h^2+\sum_{j=1}^4 w_j^2 .
                                                        \tag{1}
$$
If $h=0$, every $x_i=0$, which is allowed. Otherwise $B\ne0$ and the rational inputs are
$$
                          N_i/B=x_i/h .
$$
Thus $x/h\in D$, so $x\in D$ by closure under integer multiplication. Conversely for $x\in D$ set $h=1$, $z_i=x_i^2$ and take $B$ to clear the denominators of one rational computation. Then $N_i=Bx_i$ and $B^2-1$ is a sum of four integer squares. This proves the lemma. $\square$

The two scales have different roles. The scale $h$ controls the visible vector and can always be chosen to be one in the completeness argument. The scale $B$ absorbs potentially unbounded rational denominators in hidden witnesses.

## A smooth realization of the quadratic projection

We give the geometric details so that no existence theorem for prescribed cup-product data is needed.

**Lemma 4.** For homogeneous integral quadratics $Q_1,\ldots,Q_m$ in $n\ge1$ variables, there is a manifold as in Theorem 1(3) and an $n$-frame $a_1,\ldots,a_n$ of embedded spheres whose simultaneous degree vectors are precisely the integral solutions. The second Betti number is $n+m$.

**Proof.** Begin with the boundary connected sum $W_0$ of $n$ copies of $S^2\times D^5$. Its boundary $V$ is the connected sum of $n$ copies of $S^2\times S^4$. Choose the usual core two-spheres in $V$. In $V$ there is a two-sided five-dimensional slice $N$ given by the boundary connected sum of $n$ copies of $S^2\times D^3$ containing the cores. Use a small three-disk in each four-sphere and join the products by thin one-handles along disjoint arcs, choosing orientations consistently. Take a bicollar of this slice, and place the marked spheres $a_i$ on its positive side.

In the middle slice construct pairwise disjoint compact four-manifolds $Z_j^\circ$ with boundary an embedded three-sphere $\Sigma_j$. Write $Q_j$ as a sum of signed monomials, with repetitions for coefficients. For a term $\pm x_i x_k$ use distinct parallel copies of the $i$-th and $k$-th cores, also when $i=k$. Make them meet in exactly one point in a four-dimensional coordinate hyperplane. Explicitly, inside a separate five-ball take two small round spheres in $\mathbb R^2\times0\times\mathbb R$ and $0\times\mathbb R^2\times\mathbb R$ touching the middle hyperplane from opposite sides at the origin. Flatten them near that point and connect each to its parallel by an embedded tube away from the point. The auxiliary spheres in the ball are nullhomotopic. General position for the joining arcs and thin tubes gives disjointness away from the designated intersections.

Each two-sphere has trivial normal three-plane bundle since the slice is spin and the tangent Euler number of a sphere is even. Frame it to agree over the intersection disk with the two directions of the other sphere and the remaining normal direction. A prescribed framing on a disk can be achieved by adjusting a global framing. Thicken in the first two normal directions, exchanging base and disk near the intersection. The plumbing is
$$
          (S^2\times D^2)\cup(D^2\times S^2)
                          \subset S^2\times S^2 ,
$$
a punctured $S^2\times S^2$ after rounding corners. Choose its orientation for the indicated sign, keeping the two oriented core classes fixed. These plumbings can be taken disjoint by shrinking their thickenings. For a given $j$ join them by boundary connected sum in the slice. The needed arcs exist outside the interiors of the plumbings. Any crossing of such a codimension-one piece can be detoured along a collar to its nonempty boundary and around its edge. The arcs can then be made disjoint by general position. For an empty sum take a four-ball.

The resulting $Z_j^\circ$ is a punctured connected sum of signed products of two-spheres, with its indicated pairs of core classes. Its boundary in $W_0\simeq\bigvee_i S^2$ represents the sum of the corresponding signed Whitehead products. Indeed a product-cell boundary gives the Whitehead product, and a boundary connected sum pinches the joining tubes to paths, adding the based classes. Here and below path choices cause no ambiguity by simple connectivity.

Attach a four-handle $D^4\times D^3$ to $W_0$ along each $\Sigma_j\times D^3$ in $V$. For the normal framing use the inward collar direction of $Z_j^\circ$, a normal to the oriented hypersurface $Z_j^\circ$ in the oriented slice, and the normal to the slice. Write $W$ for the result, $M=\partial W$. The boundary operation replaces $S^3\times D^3$ by $D^4\times S^2$. Choose the tubes thin enough to avoid the marked spheres and all the product cores. The truncated $Z_j^\circ$ ends in $S^3$ times the single inward direction of the normal sphere. Cap it by $D^4$ times that point in the new boundary. This yields a closed four-manifold $Z_j\subset M$ diffeomorphic to the corresponding connected sum of signed products, or $S^4$ for the empty sum. We use the product boundary parameterization for the puncture when attaching the handle.

The two-sphere cores in $Z_j$ represent the original classes $a_i,a_k$ in $M$. In fact each can be pushed to the positive side of the bicollar away from the removed tubes. On that side its homology class agrees with its original parallel, since the entire tube construction of the two-spheres may be translated there and all the surgery regions are below it. This use of a common side prevents an unintended meridian term. Thus if $u$ is any integral degree-two class on $M$ with evaluations $x_i$ on the marks, the hyperbolic intersection pairings on $Z_j$ give
$$
                         \langle u^2,[Z_j]\rangle=2 Q_j(x).
$$
For a spherical $u$ these values must vanish. Conversely $W$ has the homotopy type of the wedge of the original two-spheres with one four-cell per equation attached by the indicated Whitehead sums. A map on the wedge of degrees $x_i$ sends each attaching class to $2Q_j(x)$ times the Hopf generator, by bilinearity and the Whitehead square calculation from the product of two spheres. A solution therefore gives a map on $W$ and restricting to $M$ realizes the desired degrees.

We check the remaining geometric assertions. The boundary surgery preserves simple connectivity by general position in the complement of codimension-three spheres and van Kampen on the glued pieces. The only positive homology of $W$ is free of ranks $n,m$ in dimensions two and four. The pair sequence and Poincaré–Lefschetz duality give $H_3(M)=0$ and
$$
        0\longrightarrow\mathbb Z^m\longrightarrow H_2(M)
                          \longrightarrow H_2(W)\longrightarrow0.
$$
The marked classes map to a basis of $H_2(W)$ and therefore extend to a basis. Duality gives freeness in the remaining degrees.

Finally $W_0$ admits a stable framing, by its product pieces and the joining one-handles. The oriented two-plane normal bundle of each $Z_j$ in $M$ is trivial. It is framed on the punctured piece and restriction to that piece is injective in degree two, so its Euler class vanishes. Each $Z_j$ is stably parallelizable, for it bounds a boundary connected sum of $S^2\times D^3$ or a ball. Hence $TW$ restricted to $Z_j$ is stably trivial. On the punctured piece its stable framing can be chosen homotopic to the given one from $W_0$, since that piece retracts to a wedge of two-spheres and $\pi_2(SO)=0$. The old framing therefore extends stably across the cap disk. This kills exactly the obstruction to extending across the handle, since the attaching region $S^3\times D^3$ retracts onto $S^3$ times the chosen direction. All handles are disjoint. Thus $W$ and its boundary are stably parallelizable. $\square$

Lemma 3 followed by Lemma 4 proves (1) implies (3) of Theorem 1. The implication to (2) is immediate. For (2) implies (1), a compact smooth manifold has a finite triangulation. Enumerate simplicial maps from subdivisions to a fixed triangulated sphere and evaluate the prescribed cycles, using simplicial approximation. Every continuous map is represented up to homotopy. The constant map gives zero and postcomposition by sphere maps of arbitrary signed degree gives closure.


## One additional zero suffices

Enumerate the computably enumerable sets of $d$-tuples, adjoining zero and all integer multiples to each. This gives a uniformly enumerable relation $(e,v)\in\mathcal R$ for $e\ge0$ whose sections $D_e$ are exactly the sets in Theorem 1. Apply Lemma 3 to the rational circuit for $\mathcal R$, using (1) for the $d$ output variables $x_i$ and an additional coordinate $k$ for the index, so that if $h\ne0$ the rational inputs are
$$
                         (k/h,x/h)\in\mathcal R.
$$
Here only the circuit and the two-scale construction in the proof of the lemma are used. The relation $\mathcal R$ itself need not be closed under multiplication in the index. When $h=0$ the outputs and $k$ all vanish. Adjoin $d$ coordinates $z'_i$ with $(z'_i)^2=0$ and use Lemma 4 for this one fixed system.

Take as the $d+1$ marks the classes whose evaluations in the indicated coordinates are
$$
                   x_i+e z'_i\quad(1\le i\le d),\qquad k-e h .
$$
The marks for $e$ and $e+1$ together form a basis on their $2d+2$ coordinates, by the two-by-two determinants $\pm1$. Disjoint sphere representatives exist by general position in dimension six, or by joining signed parallels of the original marked cores. A zero evaluation on the last mark with nonzero output forces $h\ne0$ and $k/h=e$. Thus $x/h\in D_e$, which gives $x\in D_e$. Conversely set $h=1$, $k=e$ and clear the hidden denominators as before. For a fixed map the equation $k-e h=0$ determines at most one parameter with nonzero output.

## Why the extra test is necessary

The obstruction uses a finite sample of a possibly noncomputable set. No uniform bound on the heights in the sample is assumed.

**Lemma 5.** Let $S\subseteq\mathbb Z^b$ have Zariski closure in $\mathbb C^b$ with $R$ irreducible components. Fix $k>R$. There exists a number $B(S,k)$ such that for distinct primes $p_1,\ldots,p_k>B(S,k)$ and any integral linear functional $F$,
$$
 F(S)\subseteq \bigcup_{i=1}^k p_i\mathbb Z
   \quad\Longrightarrow\quad
 F(S)\subseteq \bigcup_{i\in J}p_i\mathbb Z
       \quad\text{for some }|J|\le R .
$$

**Proof.** Choose a finite sample $S_0\subseteq S$ determining all homogeneous polynomial identities of degree $k$ on $S$. This is possible by taking a basis of the span of the evaluation functionals on that finite-dimensional polynomial space. For $b\ge1$ at most $\binom{b+k-1}{k}$ points suffice. If the sample coordinates have absolute value at most $H\ge1$, one can take $B=b!H^b$.

Assign each sample point to a prime dividing its image, making an arbitrary choice if needed. Write $V_i$ for the complex span of the points assigned to $p_i$, allowing the zero subspace. These $k$ spaces cover $S$. Otherwise for a point outside all of them choose one linear form per space vanishing on that space but not at the point. Their product contradicts the choice of the sample. The union is closed, hence covers the Zariski closure. Each irreducible component must lie in one $V_i$, so at most $R$ of the spans suffice.

For every integral vector in $V_i$, the value of $F$ is divisible by $p_i$. Indeed choose independent sample columns spanning $V_i$ and a nonsingular square row minor. Its absolute determinant is at most $B$ by expansion, so it is invertible modulo $p_i$. Cramer's rule puts that determinant times the vector in the integral span of those columns. The zero subspace is immediate. The selected $R$ or fewer primes thus suffice. The cases of empty $S$ or $b=0$ are immediate as well. $\square$

For each of finitely many proposed compact manifolds take $S$ to be its set of spherical classes in the free quotient of $H^2$. Every degree evaluation is an integral linear functional there. Choose $k$ larger than all the component counts and take $k$ distinct primes above the finitely many sample bounds. The set
$$
              D=\left(\bigcup_{i=1}^k p_i\mathbb Z\right)
                             \times\{0\}^{d-1}
$$
is computably enumerable and closed under integer multiplication. Its first-coordinate projection requires all $k$ primes, as seen by testing $p_i$ itself. Lemma 5 excludes this spectrum on every proposed manifold, even for lists with no primitivity requirement. This finishes Theorem 2. $\square$


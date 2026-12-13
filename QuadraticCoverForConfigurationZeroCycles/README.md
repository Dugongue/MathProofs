# A single quadratic cover controls degree-zero cycles

Keep the hypotheses of *Birational involutions from separated cycles*. Assume that the positive-dimensional geometric component of moduli that is not uniruled exists. Choose $k\ge1$ separated induced cycles with a common exterior frame, and work over $\mathbb Q$. Here separated means that the cycles are vertex-disjoint and no edge joins distinct cycles. Let $V$ be a smooth projective model of the component. All quotients and covers below are statements about function fields and smooth projective models, without any regularity assumption on the birational involutions.

**Theorem.** For a stably rational field $F/\mathbb Q$ and elements $D_1,\ldots,D_k\in F^\times$ we have

$$
\mathbb Q(V)=F(\sqrt{D_1},\ldots,\sqrt{D_k}),\qquad
[\mathbb Q(V):F]=2^k .
$$

Every field obtained by adjoining only a proper subset of these displayed square roots is stably rational over $\mathbb Q$. Let $W$ be a smooth projective model of the single double cover with function field

$$
F\left(\sqrt{D_1\cdots D_k}\right).
$$

For every field extension $L/\mathbb Q$, write $A_0$ for the kernel of the degree map on the integral Chow group of zero-cycles. The rational map $V\dashrightarrow W$ gives homomorphisms on $A_0$ in both directions whose two composites are multiplication by $2^{k-1}$. In particular

$$
A_0(V_L)\otimes\mathbb Z[1/2]\ \simeq\ A_0(W_L)\otimes\mathbb Z[1/2].
$$

Each individual cycle involution acts as $-1$ on $A_0(V_L)$ integrally.

## Fields of the partial configurations

Fix the common frame. For any nonempty subset $T$ of cycles, forget the objects on the cycles in $T$. Take the exterior target with just the remaining incidences, distinctions and forbidden point–line memberships. It is nonempty. Before normalizing the frame it is rational by the construction for 2-degenerate graphs, since the graph is a proper induced subgraph of a connected cubic graph. Removing a cycle of length $2s$ deletes $2s$ vertices and $4s$ edges. These counts add for separated cycles. Thus each exterior has dimension $n$ before normalization and $n-8$ afterwards, and is stably rational after normalization.

The projection of our component to this target is generically finite onto its image. Indeed each missing cycle has a generically nonzero quadratic return equation by the one-cycle argument, depending only on immediate exterior neighbours, all retained. Thus the generic fibre has at most $2^{|T|}$ points counting the possible choices of roots. The component has dimension $n-8$ by the one-cycle projection, so the map is dominant. The independent involutions acting on the forgotten cycles give $2^{|T|}$ distinct automorphisms over the target. This proves exact degree and identifies the target field as their fixed field.

Take $F$ to be the exterior field when all cycles are forgotten. On each initial carrier choose an affine coordinate over $F$ avoiding the generic roots at infinity. Take $D_i$ to be the discriminant of its quadratic. All coefficients belong to $F$, since each cycle has its neighbours in the common exterior. Each root reconstructs its cycle by projection. The displayed field expression and degree follow. Forgetting $T$ therefore leaves the field obtained by retaining exactly those square roots with indices outside $T$, which proves stable rationality for the proper coordinate subcovers.

## Transfer on zero-cycles

We recall the correspondence argument to specify why indeterminacies cause no correction terms. If $f:U\dashrightarrow Z$ is a generically finite rational map between smooth projective varieties of the same dimension in characteristic zero, the graph closure and its transpose act on zero-cycles by the intersection product and proper pushforward. Explicitly intersect the graph class with the pullback of the input cycle under the first projection and push along the other projection, interchanging the projections for the transpose. These operations respect rational equivalence integrally. The construction may be made after any field extension. For background on the intersection operations see the [Stacks Project, Intersection Theory, §26](https://stacks.math.columbia.edu/download/intersection.pdf).

Shrink to dense opens where the graph is a finite étale map of degree $d$, with the graph closure having no additional points above the chosen target open. For a Galois function-field extension shrink further so this is a torsor under the Galois group $H$. This can be done by normalization over an open and discarding the images of the proper closed exceptional loci. Every zero-cycle class on a smooth projective variety over an infinite field can be represented in a prescribed dense open, by the moving lemma. In this degree one can also see it directly. Through a closed point outside the open take an integral curve smooth there and meeting the open. In the regular local ring at the point, choose a tangent direction avoiding the zero set of the first nonzero homogeneous term of a nonzero local function vanishing on the excluded locus. Complete coordinates so that the quotient by all but one parameter gives a regular local curve with this tangent. Its closure is the required curve. On its normalization choose a rational function of order one at the chosen point and a unit at the other finitely many points outside the open, by approximation at finitely many valuations. Its divisor moves the point into the open. The dimension-zero case is immediate.

Consequently both graph actions may be checked on cycles in the torsor opens. They preserve degree zero, the forward action preserving degree and the transpose multiplying degree by $d$. On the Chow groups we have

$$
f_* f^*=d\,\mathrm{id},\qquad f^* f_*=\sum_{h\in H}h_* .
$$

Indeed these are the usual fibre identities there, including residue field multiplicities. The same moving argument on common opens makes the actions of birational self-maps compatible with composition. It also proves birational invariance of $\mathrm{CH}_0$ for smooth projective models. Taking products with projective space preserves $\mathrm{CH}_0$ by projection and a section, since points of each projective-space fibre are rationally equivalent to their degree times the section point there. In particular every stably rational smooth projective model has $A_0=0$ over every extension. See also [O. Debarre, On rationality problems, §7.1](https://perso.imj-prg.fr/olivier-debarre/wp-content/uploads/sites/34/2023/02/On-rationality-problems-copie.pdf).

Apply the formulas first to the quotient by a single cycle involution $\tau_i$. Its target is stably rational by forgetting just this cycle. The pushforward on $A_0$ is zero, so $1+(\tau_i)_*=0$ there. The subgroup of even products of involutions therefore acts trivially on $A_0$. Its fixed field is exactly $F(\sqrt{D_1\cdots D_k})$, since it fixes the product of the roots, any individual sign change negates that product, and the subgroup has index two. Applying transfer to this subgroup gives both composites equal to multiplication by $2^{k-1}$, as claimed.

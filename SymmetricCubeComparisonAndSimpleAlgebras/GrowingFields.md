# Generic symmetric comparison over growing fields of characteristic two

**Theorem.** For $n\ge20$ and $q$ a power of two there is an invariant deterministic polynomial-time test on symmetric trilinear forms on $k^n$, $k=\mathbf F_q$. On acceptance one can compare against every three-tensor target, decide independent ordinary equivalence and recover a witness in deterministic polynomial time in $n,\log q$. For a uniformly sampled symmetric array the probability of declining is at most
$$
\min(1,\, 2/q+9\cdot 4^{120} n^2/q).
$$
The constant is deliberately loose. The estimate gives asymptotic probability one when $q/n^2$ tends to infinity. Every accepted form has scalar pair adjoints and a unique projective congruence to any equivalent symmetric form. This distribution is on symmetric arrays only.

## Repeated inputs and matrix construction

Write $C$ with lower indices. Set $D_{ij}=C(e_i,e_i,e_j)$, so
$$
C(x,x,y)=(x^{[2]})^{\mathsf T}Dy,
$$
where brackets denote entrywise powering. Require $D$ invertible. The remaining free coordinates for fixed $D$ are the unordered triples of distinct indices. Differences within this fiber are alternating trilinear forms.

For a lower three-tensor $A$ and an upper one $B$ define
$$
R(A)=(D^{-1})^{\otimes3} A^{[2]},\qquad
L(B)=(D^{\mathsf T})^{\otimes3} B^{[2]},\qquad F=L R.
$$
Here $R$ returns an upper tensor and $L$ returns a lower one. Under pullback by $g$ and multiplication by $\lambda$, $D$ becomes $\lambda(g^{[2]})^{\mathsf T}Dg$. Thus $R$ takes a covariant tensor of weight $\lambda$ to a contravariant tensor of weight $\lambda^{-1}$, and $L$ reverses this rule.

For $0\le j<120$ form
$$
A_j=F^{j+1}(C)-F^j(C),\qquad B_j=R(A_j).
$$
Take the complete bipartite graph on three left and three right vertices, deleting the edge between the first vertices. Place any $A_j$ at each left vertex and any $B_j$ at each right vertex independently. Contract a lower with an upper index on each of the eight edges. The two remaining indices, upper as output and lower as input, define an endomorphism $M$. Use every labeled choice. The list has constant size independent of $n,q$. Each matrix transforms by $M\mapsto g^{-1}Mg$ since scalar weights cancel.

Require the common matrix commutant to be scalar, a linear test. The size constants here are unsuitable for a practical implementation.

## Scalarity and comparison

Invertibility of $D$ implies conciseness. The geometric centroid is a commutative algebra by sliding two actions into distinct slots and using conciseness. By symmetry any pair adjoint $C(Px,y,z)=C(x,Qy,z)$ has $Q$ acting equally on the last two slots, hence on all three, and $P=Q$. For a centroid element $P$,
$$
C(Px,Px,y)=C(x,x,P^2y)
$$
rules out a nonzero square-zero element since $D$ is invertible. The centroid is therefore reduced. Any idempotent splits $C$ into pure blocks on its image and kernel, by moving the idempotent between slots. In adapted bases $D$ and its inverse are block diagonal. Both operations preserve this splitting, and the contraction graph is connected. Thus every matrix commutes with that idempotent. A scalar commutant excludes nontrivial idempotents, so the geometric centroid is scalar.

Between symmetric forms independent changes must now be proportional to the same map, by swapping input arguments in the comparison identity, as in *Unrestricted comparison inside symmetric cubes with scalar pair adjoints*. A nonsymmetric target $T$ can first be put in symmetric coordinates if equivalent. Solve for maps from its first argument space to its second and third by
$$
T(x,Py,z)=T(y,Px,z),\qquad T(x,y,Qz)=T(z,y,Qx).
$$
Transporting these equations to the symmetric source shows each solution space must be a line with an invertible generator. Otherwise reject. Apply the generators to the respective slots and check symmetry. On equivalent inputs these align both slots with the first up to scalar. Keep the changes for witness recovery.

For a symmetric target check the same invariants. Solve the linear intertwining equations for the two labeled lists. An invertible solution implies the solution space is a line by the commutant test. Reject unless it is a line with an invertible generator. Directly test proportional congruence using that generator. This suffices since any congruence up to scale intertwines the lists. The scalar can be absorbed in one slot for ordinary equivalence. Every step is rational and polynomial. In particular geometric ordinary equivalence to a rational target already implies rational equivalence on accepted sources.

## A full-rank specialization

Over the algebraic closure every invertible $D$ is congruent under the squared action to the identity. Indeed the orbit map $g\mapsto(g^{[2]})^{\mathsf T}Dg$ has differential $X\mapsto DX$ at identity, hence each orbit contains an open set of the irreducible invertible matrix variety. Two disjoint such orbits cannot exist. No normalization is needed by the algorithm.

It suffices to show success somewhere in the fiber $D=I$. Here $R,L$ are entrywise squaring and $F$ is fourth powering. We first describe what the graph produces if arbitrary members of the lower and upper spans can be substituted. Multilinearity makes every such output a linear combination of list matrices.

A directed matching of size $a$ on the coordinate labels with all $2a$ endpoints distinct and $10a\le n$ yields a matrix with one unit at each prescribed output-input pair. For each pair assign its two endpoints to the two external indices and give its eight internal edges eight fresh distinct labels, disjoint from all endpoints and all other internal labels. At each vertex use the alternating array supported on the unordered incident triples from these $a$ copies, with value one in all placements. Each internal edge can use only labels shared by its endpoints. Since the graph is simple and labels are fresh, the only possibilities are exactly that edge's labels. A vertex must use one copy consistently, and connectivity forces the same copy everywhere. For a selected copy every ordering is forced by the edge labels. This gives the desired matrix with no multiplicity factor.

Split the arrows $i\mapsto i+1$, $1\le i<n$, by parity of $i$ and then into batches of size at most $\lfloor n/10\rfloor$. At most twenty batches suffice for $n\ge20$ since $\lfloor n/10\rfloor\ge n/15$ in this range. Use the same assignment with the bipartition exchanged to obtain reverse arrows. Thus at most $120$ alternating arrays with zero-one entries suffice in both spans. The resulting matrix span contains the one-step nilpotent shift and its transpose. Their common commutant is scalar since a commuting matrix preserves the line killed by the transpose and is determined on the shift chain by its value there.

Let $U_1,\ldots,U_s$, $s\le120$, list those arrays. Set
$$
C=\sum_i (e_i^*)^{\otimes3}+\sum_{l=1}^s \alpha_l U_l
$$
in dual basis notation. Choose $\alpha_l$ over the closure so that $\beta_l=\alpha_l^4-\alpha_l$ are independent over $\mathbf F_4$. This is possible by surjectivity of the polynomial over the closure. The first $s$ differences $A_j$ have coefficient rows $(\beta_l^{4^j})_l$. Their matrix is invertible since a nonzero linearized polynomial of degree at most $4^{s-1}$ cannot vanish on a space of $4^s$ elements. Thus the lower span contains all $U_l$, and their zero-one entries imply the same for the upper span by squaring. This establishes the specialization.

## Uniform bound

For a uniform symmetric array the $n^2$ entries of $D$ are independent and uniform. Its singular probability is at most $2/q$ by the product formula. Conditional on any fixed invertible $D$, the free entries are uniform independent. The $A_j$ have degree at most $4^{120}$ and the $B_j$ at most twice that degree in these entries. Each contraction has degree at most $9\cdot4^{120}$. The specialization gives a nonzero minor of size $n^2-1$ of the linear commutant system in every fiber, by geometric change of coordinates. The polynomial zero bound gives the claimed probability.

On the earlier symmetric embedding of unrestricted equivalence, repeated inputs from the large summand vanish against that summand in characteristic two. Its $D$ has rank at most six, since only three auxiliary directions remain on either side. Thus that reduction is outside the invertible-$D$ hypothesis. The seven-direction construction of *Unrestricted tensor comparison inside absolutely simple commutative algebras* similarly gives rank at most fourteen.

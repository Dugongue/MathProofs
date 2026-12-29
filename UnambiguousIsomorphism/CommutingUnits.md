# Canonical cosets for two commuting unit groups and tensor comparisons

Throughout, $k=\mathbb F_q$ is fixed. Matrices and bases are explicit. Canonical selection here means a deterministic polynomial-time choice of the same member from equal cosets, in the supplied ambient coordinates. It does not imply a basis-independent canonization of tensors.

**Theorem 1.** Let $A,B$ be unital subalgebras of $\operatorname{End}_k(V)$ commuting element by element, both containing the ambient identity. Given $g\in\operatorname{GL}(V)$ we can canonically select an element of
$$
                        g A^\times B^\times
$$
in deterministic polynomial time. Neither algebra has to be commutative or semisimple. The degrees of the fields in the simple quotients can be unbounded. In particular there is no need to bound the degree of a common splitting field.

**Theorem 2.** Let $T$ be a concise trilinear form, $H$ its group of linear automorphisms with the three modes fixed, and $N_i$ the subgroup acting as the identity on mode $i$. Put $N=N_1N_2N_3$. Given a comparison $g$ from $T$ to another form, one can canonically select a member of $gN$ in deterministic polynomial time. This includes comparisons with a prescribed permutation of modes. Consequently one can test membership in $N$ and compare two such cosets without computing $H$. In particular this gives a verifier with exactly $[H:N]$ accepting words on isomorphic pairs and none on nonisomorphic pairs. It gives unambiguous comparison under the positive promise $H=N$.

The residual group $H/N$ may still be large. The result does not settle unrestricted tensor isomorphism in UP.

## 1. Starting with a larger algebra

All algebra bases, coordinate complements and lists of factors below use fixed deterministic rules on the relevant subspaces, starting with reduced echelon bases. We use [Rónyai on finite algebras](https://doi.org/10.1016/S0747-7171(08)80017-X) and [Chistov, Ivanyos and Karpinski, Proposition 11](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=15). These provide the radical, simple components and primitive idempotents in deterministic polynomial time at fixed characteristic. For a simple algebra $S$, a primitive idempotent $e$ gives its field $eSe$ and the full matrix representation by left multiplication on $Se$ over this field. The change of coordinates and its inverse use linear algebra.

Set $D=AB$, meaning the span of products. It is an algebra. Let $J_A,J_B,J$ be the radicals of $A,B,D$. Then
$$
 J=J_A B+A J_B .
$$
Indeed the right side is nilpotent by commutation and the quotient is an image of $(A/J_A)\otimes_k(B/J_B)$, semisimple by separability. Also $J\cap A=J_A$ and likewise for $B$, since the intersections are nilpotent ideals. Put bars over the algebras to denote reduction, so $\bar A,\bar B$ embed into $\bar D$ with the same unit.

First select a canonical element $g_0$ of $gD^\times$. Use the right $D$-module $M=gD$ in ambient matrix coordinates. Its generators as a cyclic module are exactly $gD^\times$, by finiteness and invertibility of $g$. For completeness, $M/MJ$ is a copy of the regular module of $\bar D$. In a matrix factor of size $s$, take an ordered basis $v_1,\ldots,v_s$ over the component field in the image of right multiplication by the first diagonal matrix unit. Then $\sum_j v_j e_{1j}$ generates this component, as multiplication by $e_{j1}$ recovers $v_j$. Add these generators across factors and lift by a fixed section. Generation modulo $MJ$ implies generation by nilpotence. This is the right-module form of the cyclic-generator argument in [Idealizer units in unambiguous tensor comparison](IdealizerOrbits.md).

Thus $u=g_0^{-1}g$ is a unit in $D$. We next normalize its reduction $\bar u$ under right multiplication by $\bar A^\times\bar B^\times$.

## 2. Normalizing the simple algebras

The subalgebra $A'=\bar u\bar A\bar u^{-1}$ in $\bar D$ and the specified isomorphism $Z(\bar A)\to Z(A')$ given by conjugation are unchanged throughout the coset. Choose a canonical algebra isomorphism $\theta_A$ from $\bar A$ onto $A'$ inducing that map on centers. Indeed the center map matches the simple factors and identifies each field. Use the preceding matrix construction on the factors on both sides, with their fields identified via their centers. The identification of $Z(S)$ with $eSe$ is $z\mapsto ze$.

There is an $a\in\bar A^\times$ with
$$
             \bar u a x a^{-1}\bar u^{-1}=\theta_A(x)
             \qquad(x\in\bar A).
$$
To see this, pull the isomorphism back by $\bar u$. The result fixes each center element. On a full matrix factor it sends standard matrix units $e_{ij}$ to matrix units $f_{ij}$. Choose a nonzero vector $v$ in the image of $f_{11}$ and use columns $f_{i1}v$ to get the conjugating matrix. These columns are independent by the matrix unit identities. Any two choices of $a$ differ by a central unit. Do the same for $\bar B$. Since the algebras commute, the corrections do not disturb one another.

The normalized $v=\bar u a b$ is now fixed up to multiplication by $Z(\bar A)^\times Z(\bar B)^\times$. Indeed any right difference in $\bar A^\times\bar B^\times$ preserving both conjugation maps must have each factor central in its own algebra. Both centers lie in $Z(\bar D)$.

## 3. Central units over different fields

The simple factors of $\bar A$ and $\bar B$ give two sides of a bipartite multigraph. The vertices carry their center fields $E_i,F_j$. A simple factor of $\bar D$ is an edge $l$ with center field $L_l$. The central idempotents from either side have values zero or one there and exactly one from each side has value one. Thus the endpoints are specified, and multiplication gives explicit field embeddings $\alpha_l:E_i\to L_l$ and $\beta_l:F_j\to L_l$. On this component choose the first nonzero matrix coordinate of $v$ in fixed coordinates over $L_l$, and call it $z_l$. All ratios to it are invariant. The only remaining task is canonical selection of the list of nonzero labels under
$$
             z_l\longmapsto z_l\,\alpha_l(x_i)/\beta_l(y_j).
$$
Using the inverse variable on the second side just parametrizes the same action.

Treat edges in a fixed order. The residual vertex scalars preserving earlier labels are the units in the algebra cut out by the earlier equalities $\alpha_l(x_i)=\beta_l(y_j)$. In each connected component of earlier edges this algebra is a field. Projection to any vertex is injective by propagation along edges, and the algebra is finite and contains the common identity. It is computed by linear equations on the sum of vertex fields, including isolated vertices. Its images at the ends of the next edge therefore give subfields of the new field $L=L_l$.

We describe explicitly how to normalize the next label $z\in L^\times$ and find a realizing change. All subfields are used in their given embeddings. Write $\mathrm N_{F/E}$ for a finite-field norm.

**Ends already connected.** The two projections from the same field have the same image $F$, and differ by a power of Frobenius over $k$. Find the power by trying the degree-many possibilities. The multiplier group is
$$
       \{t/\sigma(t) : t\in F^\times\}
       =\ker(\mathrm N_{F/E}),
       \qquad E=F^\sigma .
$$
The equality follows by containment and counting, since finite-field norms are surjective. In fixed $F$-coordinates of $L$ replace the first nonzero coordinate $c$ of $z$ by a deterministic element $c_0$ of the same norm to $E$, multiplying the whole vector by $c_0/c$. This is constant on the orbit. Solve $t=(c_0/c)\sigma(t)$ by linear algebra for a nonzero $t$.

**Ends in different components.** Their scalar choices are independent and the multiplier group is $E^\times F^\times$ for the two image fields in $L$. First pass to
$$
                    z^{|E|-1}.
$$
This map has kernel $E^\times$. The remaining multipliers are the image of $F^\times$ under $t\mapsto t^{|E|}/t$, exactly the norm-one group to $E\cap F$. Apply the previous coordinate rule to the powered label. Lift the multiplier by solving $t^{|E|}=h t$ in $F$ for the specified multiplier $h$, and multiply the original $z$ by this $t$. All remaining choices now differ by $E^\times$, removed by dividing by the first nonzero coordinate over $E$. Thus the answer depends only on the original orbit. The two component field elements giving the changes can be recovered by the injective projections, inverting on the denominator side as needed.

In either case extend the change by identity on untouched components and apply it also to subsequent labels. If two initial lists are in the same orbit, after each step the two partially normalized lists are still in the same orbit and agree on the processed labels. They are therefore related by the residual group just described. Induction proves that the final list is unique.

**Producing a prescribed norm.** For completeness, refine a finite extension into prime degree steps by factoring the extension degree by trial division and finding subfields by Frobenius equations. It suffices to lift a nonzero $c$ through one step of prime degree $r$ with base field of order $Q$.

* If $r$ does not divide $Q-1$, take the $r$th root in the base field.
* If $r$ is odd and divides $Q-1$, a base-field root again suffices when it exists. Otherwise take a root of $X^r-c$ in the extension. Indeed Frobenius acts on the roots by multiplication by a fixed nontrivial $r$th root of unity, so the roots form one orbit of length $r$. Their product is $c$.
* In degree two in odd characteristic a base-field square root works for squares. For nonsquares choose a nonsquare $w$ in the quadratic extension. Its norm is a nonsquare by the quadratic character formula, so multiply $w$ by a base-field square root of $c/\mathrm N(w)$. To find $w$ start at $-1$ in the extension and keep taking square roots as long as possible. The multiplicative order starts at two and doubles each time, so the number of steps is bounded by the bit length of $Q^2-1$.

All roots here have polynomial degree and lie in explicitly given fields of fixed characteristic. One deterministic method for finding field roots is to extract the gcd with $X^{|F|}-X$ over the field $F$ in question. Split this square-free product of linear factors by the traces to the prime field of basis multiples of $X$, computing the traces modulo the product by successive Frobenius powers. Nondegeneracy of the trace pairing separates the roots, and the prime field has bounded size. Fix the order of root choices. This supplies the norm rule in polynomial time, including when the field degrees grow.

## 4. Returning from the semisimple quotient

Lift the accumulated corrections separately to units of $A,B$ using any linear sections. After this correction the reduction of $u$ is canonical. The residual group is exactly
$$
   (A^\times B^\times)\cap(1+J)=(1+J_A)(1+J_B).
$$
Here it matters that a relation between two units in the quotient may involve both algebras. By the [Wedderburn–Malcev theorem](https://encyclopediaofmath.org/wiki/Wedderburn-Mal%27tsev_theorem) take semisimple complements $A_0,B_0$ in $A,B$. Their product span is semisimple as an image of their tensor product. Its intersection with $J$ is a nilpotent ideal and hence zero. If the reductions of two units multiply to one, their respective semisimple lifts therefore multiply to one in $D$. Each discrepancy is a radical unit, giving the equality. No computation of the complements is needed.

For clarity, let $U$ denote this residual group. Start with generators $1+x$ for prime-field bases of both radicals adapted to their power filtrations. These generate by stripping off successive powers, where multiplication adds the leading entries. At stage $i\ge1$ the current unit is fixed modulo $J^i$ and the available group is $U_i=U\cap(1+J^i)$. Modulo $J^{i+1}$ the possible changes are the additive image
$$
          h\longmapsto u(h-1)\pmod {J^{i+1}}
          \qquad (h\in U_i).
$$
Use fixed coordinates to take the least member of the resulting affine space over the prime field by successive linear constraints. Realize the choice by a word in the generators. Pass to the kernel, which is $U_{i+1}$ by invertibility of $u$. The set of possible new units is precisely the selected coset of this kernel, independent of the realizing word. Nilpotence ends the process.

Here are elementary implementation bounds for that group argument. For an additive homomorphism the kernel is normally generated inside the current group by commutators and prime-characteristic powers of its generators and by words giving a basis of linear dependencies of their images. The quotient by these words is elementary abelian with the prescribed relations, proving equality. To maintain generators use the coordinates of $h-1$ along the power filtration of $J$, refined to prime-field coordinates. On a subgroup zero in earlier coordinates the next coordinate is additive and unchanged by conjugation by $1+J$. Keep at most one normalized pivot per leading coordinate. Cancel by powers of pivots, inserting a nonzero remainder with a new leading coordinate after normalization. Normalization raises to a power prime to the characteristic and hence preserves the generated cyclic subgroup. Include powers of exponent the characteristic and commutators of pivots, and for normal closure also conjugates by the given group generators. Repeat after insertions. At termination every suffix of the pivots generates a subgroup normalized by earlier pivots, because commutators reduce using later coordinates. Each pivot has order the characteristic modulo the next suffix, by the power test and its leading coordinate. Thus successive cancellation is an exact membership test. The number of insertions is at most the number of coordinates, giving polynomial cost.

Finally multiply the normalized unit by $g_0$ on the left. This proves Theorem 1.

## 5. Removing the symmetries fixing one tensor mode

Write the form as $T(x,y,z)$ on $X,Y,Z$. Conciseness means contraction in each mode is injective. Each $N_i$ is normal in $H$, and distinct $N_i,N_j$ intersect trivially because fixing two modes forces the third by conciseness. Thus they commute pairwise, though the product need not be an internal direct product.

Consider the algebra of pairs $(a,b)$ such that
$$
                  T(ax,y,z)=T(x,by,z).
$$
Use opposite multiplication in the second coordinate. Both projections are injective by conciseness. Its image on $X$ is a unital algebra $A$ found by linear equations, and $A^\times$ is exactly the image of $N_3$ on $X$. Indeed units correspond to the automorphisms $(a,b^{-1},1)$. The same construction with the third coordinate gives an algebra $B$ from $N_2$. These algebras commute even if their units fail to span them. For $a\in A,c\in B$ move each to its partner slot in either order. The resulting contractions agree, so $ac=ca$.

Take a supplied comparison and write its map on $X$ as $g_X$, using the specified target mode order. The possible first maps in its $N$-coset are exactly $g_X A^\times B^\times$. Apply Theorem 1 and retain the canonical first map $s$. There exists a comparison with this map, and **every** comparison with this map lies in the input coset since all differences fix $X$. We may therefore choose the other two maps by any fixed deterministic simultaneous left-right equivalence procedure on the corresponding slices. Equivalently guess only $s$ and test existence of the remaining maps. For the deterministic procedure use [Brooksbank and Luks on module isomorphism](https://ix.cs.uoregon.edu/~luks/ModIso.pdf), representing slices as maps from the second space to the dual of the third. On their direct sum take both summand projections and the endomorphisms having the slice as their only nonzero block. Module isomorphism then has exactly the two required blocks.

For the verifier use fixed matrix encodings, require $s$ invertible and equal to the selection from $s A^\times B^\times$, and perform this deterministic slice test. Equal projected cosets give the same witness, and two comparisons above the same projected coset differ by $N$. This proves Theorem 2. Trivial zero spaces in a concise triple give the all-zero-dimensional case, which is immediate.

For arbitrary tensors one may first quotient each mode by its contraction kernel, using fixed bases and testing equality of corresponding original and quotient dimensions. The induced forms are concise, and comparisons lift by choosing complements and arbitrary isomorphisms on the kernels. The verifier then counts cosets on the quotients, with no extra choices of these lifts.

As an illustration take $T(x,A,z)=z(Ax)$ with $A$ ranging over the entire space of linear maps and $z$ in the output dual. All independent invertible changes of $x$ and $z$ extend, and the change on the matrix mode is forced. Each independent change fixes the other outside mode, so $H=N$ although both outside dimensions and both general linear groups can grow. The point of the criterion is that it applies to input coordinates without knowing an identification of this kind.

# Comparing two summands of a finite ring with involution

We give the algebraic step of the [transport theorem](Derived.md) in detail. The time measure allows enumeration of the elements of **each** of a list of small modules. It need not allow enumeration of their direct sum, the ring, or its unit group.

## Lemma 1

Let $A$ be a finite unital ring of additive prime-power order for an odd prime $p$, with additive anti-involution $*$. Suppose $A$ acts faithfully on a direct sum of listed finite abelian $p$-groups $M_i$, preserving each summand. Use additive generators, cyclic coordinates and action matrices for the ring and modules, with multiplication and involution given on generators. Let $e,f$ be complementary self-adjoint idempotents. One can decide and exhibit

$$
t\in fAe,\qquad t^*t=e,\qquad tt^*=f
$$

in deterministic time polynomial in the description length and $\sum_i |M_i|$.

We use the usual additive linear algebra of finite abelian groups. In cyclic coordinates a homomorphism is specified by generator images satisfying the source order relations. Kernels, preimages, sums and membership are systems of linear congruences. Integer normal form, or elimination over a common prime-power modulus by pivoting on entries of least valuation, solves these systems and gives generators. In the latter description scale each congruence to the common modulus. A pivot divides every remaining entry, so row and column operations clear its row and column using residues of bounded bit length. Diagonal equations are immediate.

## 1. The semisimple quotient without enumerating the ring

Find a composition series for each $M_i$. In the current quotient choose a nonzero vector with smallest nonzero cyclic submodule $Av$ by ranging over the elements of that quotient. This submodule is simple, since any proper nonzero submodule would contain a vector with smaller span. Continue in the quotient. The total length $l$ is at most $\sum_i\log_p |M_i|$. The zero-ring case is immediate.

The simple factors are killed by $p$, since multiplication by $p$ is central and nilpotent. Group them by isomorphism by solving for additive intertwiners over $\mathbb F_p$. Between simple modules any nonzero intertwiner is invertible. Choose one $S_j$ per type. The kernel $J$ of the action on these representatives lowers every series by one step, so $J^l=0$ by faithfulness. Every nilpotent ideal annihilates every simple module, since otherwise its action on one would be surjective and remain so under all powers. Consequently $J^*=J$.

By Schur's lemma and the finite division ring theorem, $D_j=\operatorname{End}_A(S_j)$ is a field. It is obtained from the same intertwining equations. Evaluation at a fixed nonzero vector embeds it as a set in $S_j$, so even enumerating this field is within budget. Choose a $D_j$-basis in each $S_j$ by successive spans. Then

$$
A/J \simeq \prod_j \operatorname{End}_{D_j}(S_j).
$$

For surjectivity, collect the images under one element of $A$ of all chosen basis vectors, in the direct sum of the corresponding copies of the simple modules. The possible collections form a submodule. If proper, a simple quotient of its cokernel gives a nonzero map from this direct sum to some $S_j$ vanishing on all collections. By Schur's lemma the map is a $D_j$-linear combination of the coordinates of type $j$. Evaluation at the unit contradicts independence. This also shows how to lift arbitrary elements of the product by additive equations.

## 2. Partial isometries in the quotient

The involution on the product is obtained by lifting basis elements, applying $*$ and projecting. It permutes the simple factors in singletons and pairs, seen from their central identities.

For a pair it identifies the second factor with the opposite of the first, so that $*$ interchanges the two entries. The projected idempotents have the form $(E,E)$ and $(F,F)$. A solution exists precisely when the images of $E$ and $F$ have equal dimension. Use an isomorphism and its inverse, extended by zero using the idempotents, as the two entries.

On a fixed matrix factor over $D$, the involution restricts to a field automorphism $\sigma$ of order dividing two. Write $x^\dagger=(x^\sigma)^{\mathsf T}$. The composite with $\dagger$ is a $D$-linear matrix algebra automorphism, hence inner. Indeed for images $F_{ij}$ of matrix units, the vectors $F_{i1}v$ for $0\ne v\in\operatorname{im} F_{11}$ give the conjugating basis. Thus

$$
x^*=H^{-1}x^\dagger H
$$

for an invertible $H$, recovered up to a nonzero scalar by linear equations. Squaring the involution gives $H^\dagger=cH$ with $c^\sigma c=1$. For trivial $\sigma$ the form is symmetric or alternating. Otherwise rescale to a Hermitian matrix by choosing $z/z^\sigma=c$. Such a $z$ exists by cyclicity of the finite multiplicative group and can be found by enumeration.

The self-adjoint idempotents cut out nondegenerate orthogonal summands. A solution is exactly an isometry between their images extended by zero. For alternating forms split off symplectic pairs until exhausted. For symmetric or Hermitian forms choose a vector of nonzero norm in the first space and match its norm in the second by enumeration, then continue on the perpendiculars. A nonzero nondegenerate space has such a vector by polarization, using the nonzero trace pairing in the Hermitian case. All vectors searched lie in one $S_j$.

For completeness any successful norm match is safe. With the form $B$ conjugate-linear in its first argument, let $v,w$ have the same nonzero norm, $z=v-w$ and $c=B(z,v)$. When $c\ne0$ the map

$$
x\longmapsto x-z B(z,x)/c
$$

takes $v$ to $w$ and preserves $B$ since $B(z,z)=c+c^\sigma$. When $c=0$, target $-w$ instead and follow by negation. The new denominator is twice the nonzero norm. Thus, if any isometry exists, it can be adjusted to the chosen match.

## 3. Lifting through the nilpotent ideal

Lift the solution additively and multiply on the left by $f$ and right by $e$, obtaining $a\in fAe$. In the corner with identity $e$, write $u=a^*a=e+j$ with $j\in J$. If $p^h A=0$, raising $e+x$ with $x\in J^i$ to $p^h$ gives an element in $e+J^{i+1}$ by the binomial expansion. Hence $u^P=e$ for the odd integer $P=p^{hl}$. Its bit length is polynomial. Set

$$
t=a u^{(P-1)/2}.
$$

Since $u$ is self-adjoint, $t^*t=e$. Also $tt^*$ is an idempotent in $fAf$ congruent to $f$ modulo $J$. Its complement there is nilpotent and idempotent, hence zero. This proves both equalities. Failure in any quotient factor was necessary for failure of this construction, and a solution upstairs would descend to every factor.

Only individual subquotients of the $M_i$ were enumerated. The power uses repeated squaring. All other steps have polynomially many additive or field coordinates. $\square$

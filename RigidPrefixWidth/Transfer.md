# Pinned degree bounds and transfer to prime exclusion

Use the notation and spaces of [the theorem](README.md). Fix the pins and their images induced by $t\in V_I$, where $|I|\le R/2$. Use the colored isomorphism equations of [Lemma 3](../PrimeShiftCertificates/Rigidity.md), adding the prescribed entries equal to one. We give a degree argument to specify exactly what the partial-map test can reject.

## Pinned character quotient

Over a proof field of characteristic different from $q$, adjoin a primitive $q$th root $\zeta$. As in Lemma 3 write $e_a(x)=\zeta^{a\cdot x}$ and put $D=\lfloor R/4\rfloor$. On indices of support at most $D$ impose
$$
 e_a=\zeta^{w\cdot b+u\cdot t} e_{a'}
 \quad\text{when}\quad
 a-a'=M^\top w+\iota_I u,\qquad |\operatorname{supp}w|\le R,
$$
where $\iota_I$ extends by zero. Every witness $w$ has weight at most $(2D+|I|)/3\le R/3$. Hence sums and differences of two witnesses stay within the cutoff. For two representations of one difference, the difference of their row combinations is supported on $I$. The defining equations of $V_I$ make the two phases equal. Addition of witnesses proves transitivity and consistency. The quotient has one dimension per class and $e_0$ survives.

Any vanishing linear combination on indices of weight at most $d\le D$ is a sum of the displayed relations using only those indices, by collecting within classes. Multiplication by a character of weight at most $D-d$ preserves vanishing by translating both ends.

Replace each map entry by the indicator of the prescribed displacement on its one or seven variables. This has Fourier support on those variables. Boolean and incompatible products vanish as functions. Row and column sums for variable colors are one. For an assignment color the sum is the indicator of $(Mx)_i=b_i$, which becomes one by the single-row witness and character orthogonality. Pin entries become one by the relations with $w=0$, which evaluate every function of the pinned variables at $t$. Entries conflicting with the pins also vanish. Thus every axiom vanishes in the quotient. Each variable multiplication costs at most seven additional support coordinates. A polynomial calculus proof of degree at most $\lfloor D/7\rfloor$ therefore cannot derive one.

## Positivity

Over the complex numbers define a linear functional by reading the coefficient of the class represented by $e_0$, normalized to give one on $e_0$. It commutes with complex conjugation since negating witnesses reverses phases. For indices of weight at most $D/2$, the Gram entry on $a,a'$ is the functional on $e_{a'-a}$. This is zero between different classes. Within a class choose a representative and write the phases relative to it as $z_a$. The entry is $\overline{z_a}z_{a'}$ by witness addition. Thus the matrix is positive semidefinite. On real polynomials after substitution this gives a real functional nonnegative on every square of degree at most $\lfloor D/7\rfloor$. It annihilates all axiom multiples within that degree by the preceding translation argument. Consequently there is no identity expressing $-1$ as a sum of squares plus multiples of the equations with each term within that degree.

## Actual negative shift instances

Use [the rigid negative graph and formal correspondence](../PrimeShiftCertificates/Projection.md) built from the two pairs for $q=2,3$. Compare its colorings $c$ and $c-1$ for a shift by one. Choose either $q$ and the corresponding formal slot pairing. Identity pieces use no variables. In the changing slots, every source point has an image specified by a translation on at most seven variables or its inverse. The private leaves copy the same rule. Fixed role correspondences use no variables. Each such image reveals all the displacement coordinates it uses. Over the whole source every variable occurs, since a transition from a zero graph to its partner includes every variable color. Here $b$ is the inconsistent right side of that pair.

For a partial list take the union $I$ of the variables used and a single $t\in V_I$ for all copies. All these maps are partial isomorphisms. Inside a changing slot this follows by the row equations and shared displacements. Between slots the component correspondence preserves the pattern. Incidence with markers depends only on the matched colors. The joins, bridges and leaves use fixed roles and equality of copied indices. Complementation preserves agreement. The game and distribution proofs apply verbatim by grouping vertices according to their copy and role as well as their underlying color. Each such group maps bijectively to its prescribed partner for every local lift. These are auxiliary groups for choosing bijections, with only the actual phase colors required in the graph comparison.

The same pinned degree bounds hold for the ordinary isomorphism equations comparing the two phase colorings. Indeed the entry projection in the cited construction uses only constants, entries of the small system and their transposed positions. Each newly prescribed image projects to a constant one or to a translation condition on the specified coordinates. These conditions hold in the pinned quotient. The argument applies for each chosen proof characteristic different from $q$. It does not assert that a single list survives every field characteristic simultaneously.

Follow any deterministic adaptive source order retaining all maps passing the stated tests. Stop each branch the first time $|I|\ge\lfloor R/4\rfloor$. The overshoot is at most six, so $|I|\le R/2$ for large instances. The mass proof gives $q^{\Omega(s)}$ distinct stopping nodes. Some depth contains at least this many divided by $N+1$, with $N$ the graph order. The target group is trivial. Since $s=\Theta(N^{\min(\epsilon,1/2)})$ in the construction, the resulting list size at that depth is
$$
                   \exp\big(\Omega(N^{\min(\epsilon,1/2)})\big).
$$
The game resources, tuple lengths and proof degrees here scale linearly with $s$, not necessarily with $N$. The lower bound concerns exhaustive retention under the specified tests. The graphs themselves admit efficient negative certificates by recovering the bounded local color classes as in the cited construction.

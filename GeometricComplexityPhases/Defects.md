# Residue slices and geometric directions

Fix finitely many scalar functions on integer tuples, each given by a rational polynomial on each residue class of a fixed period $m$, taking integral values. Use variables over all integers, affine integer equations and graph constraints $y=F(x_1,\ldots,x_s)$ with constants. The input is a conjunction with binary coefficients. A common period suffices. All operations below have fixed descriptions independent of the input.

**Existential classification**

| Geometry of the graphs | Complexity |
|---|---|
| Every graph globally affine | P |
| All residue pieces affine, some graph globally nonaffine | NP-complete |
| A curved piece of any graph | Computably enumerable complete |

The first two cases remain decidable under arbitrary quantification. The third realizes the entire arithmetic hierarchy for alternating blocks ending existentially, and true arithmetic with unrestricted prefixes. Here curved means that the formal Hessian is nonzero somewhere on the piece.

## The second difference that matters

Write $\Delta_v F(x)=F(x+v)-F(x)$. The first test is whether all second differences with **both steps in the period lattice** vanish identically. This is equivalent to affine pieces by polynomial uniqueness on a full lattice, or by the constant first differences on each coset. Only basis pairs need testing. The second test allows all unit steps and detects global affineness. So the diagram uses two nested geometries of allowed displacements.

If a piece has degree $d\ge2$, choose an integral direction $v$ on which its leading homogeneous form is nonzero. The polynomial $q(t)=F(r+mtv)$ has degree $d$ for a representative $r$ of that piece. Taking $d-2$ unit differences produces a quadratic $Q$. Then

$$
Q(x+y)-Q(x)-Q(y)+Q(0)=cxy
$$

for a fixed nonzero integer $c$. Every term is wired by the allowed equations. Equating to $cz$ defines multiplication. DPRM now gives enumerable completeness. For alternating blocks encode naturals by sums of four squares of unrestricted moves, a surjection, and put all evaluation and DPRM witnesses in the last existential block. The reverse translation uses ordinary arithmetic. All levels here allow unbounded block sizes.

If all pieces are affine, guess the residues of all variables. Substitution of residue plus $m$ times a new variable reduces each branch to linear Diophantine equations, decidable in polynomial time by integer linear algebra. The full quantified theory translates to Presburger arithmetic. Globally affine graphs require no guesses.

## A Boolean domain from any remaining defect

If some piece slopes differ, a step $m e_i$ in a suitable coordinate gives a nonconstant finite-valued first difference. Otherwise there is a common rational slope and subtracting its linear part after clearing denominators leaves a nonconstant finite-valued integer function. In either case its image $S$ is existentially definable by a fixed conjunction.

Let $a$ be its minimum, $g$ the smallest positive gap above $a$, and $D=\max S-a$. Require $a+g b$ and $a+D b$ both in $S$. The second test confines the integer $b$ to $0,1$, and both pass. Thus positive one-in-three satisfiability reduces by summing three bits to one, proving NP-hardness. This direct argument even works with one fixed graph and linear wiring.

For example $F(n)=n$ on even inputs and $0$ on odd inputs has unbounded ordinary additive defect (take two large odd inputs). Its period-two pieces have zero curvature. The decision problem lands in the middle row. The size of the defect alone would miss this distinction.

## A phase diagram on spaces of directions

Let $P$ be an integral polynomial on a lattice, and restrict its input to $a+Vt$ for a fixed integral full-column-rank matrix $V$. With graph and affine wiring the easy locus is exactly

$$
V^\top \operatorname{Hess}P(a+Vt)V\equiv0.
$$

This follows by the chain rule and the classification above. Equating coefficients gives explicit polynomial equations on the base and direction matrix, invariant under rational basis changes for the vanishing test. For a quadratic with rational Witt index $w$ on its nonsingular quotient and radical dimension $s$, the largest dimension of an easy flat is $s+w$, since the direction space must be totally isotropic and rational bases can be scaled to integral ones.

There is a sharper distinction when **all translates** must be easy. The direction space must then be simultaneously totally isotropic for every coefficient matrix of the polynomial Hessian, by varying the base over the full lattice. For example $P(x,y)=x^2 y$ is affine on the horizontal line $y=0$, but on every nonzero horizontal translate it implements multiplication. For quasipolynomials apply the same test separately to the induced residue pieces and then compare their affine formulas.

## Manin systems

For a fixed nonzero integral bilinear table with arbitrary affine scalar wiring, one nonzero coefficient already suffices by feeding two independent coordinate lines and selecting an output component. This is the direct arithmetic mechanism behind the contrast with [whole-vector games](Games.md), where a scalar pairing needs rank three. [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2#page=2) concerns existential Manin systems with linear combinations of pairing values. Allowing scalar wiring here changes the syntax. The contrast isolates exactly which operations the rank calculation uses.
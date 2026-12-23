# Compressing volume constraints through filtered generators

## Theorem

For an explicit three-tensor $T$ over any field $K$, restrict first to its intrinsic supports, the images of the three flattenings. Reject unequal support dimensions between the inputs and handle zero directly. Keep the original bases on full modes. Each deficient mode now needs only a GL constraint since any support isomorphism extends to determinant one by adjusting a complement.

For each full mode $i$ choose a partner $j\ne i$ on the supported tensor and form

$$
E_i=\{X\in\operatorname{End}(V_i): X_i T=Y_j T
\text{ for some }Y\in\operatorname{End}(V_j)\}.
$$

Subscripts mean action on one index. This is a unital algebra since composition reverses the order of the partners. Compute it by linear equations and projection. A transporter conjugates it to the target algebra. Use either $V=V_i,E=E_i$ or $V=V_i^*,E=E_i^T$. The dual transporter has inverse determinant, leaving the determinant-one test unchanged.

The trace kernel $J=\{x\in E : \operatorname{tr}_V(xy)=0\text{ for all }y\in E\}$ is a two-sided ideal by cyclicity. Require $J^aV=0$ for $a=\dim V$. Over finite fields one may instead use the Jacobson radical of $E$, computable as in [the slice theorem](Slices.md). Put $B=J/J^2$ and $C=V/JV$.

**For every fixed $b$, special-linear tensor isomorphism reduces by a deterministic polynomial many-one reduction to ordinary three-tensor isomorphism if each full mode admits a choice with $\dim B,\dim C\le b$.** The dimensions of the modes, filtration lengths, and individual layer widths are unrestricted. Complexity is in field operations and equality tests, with polynomial bit bounds over the rationals and explicitly presented finite fields.

This source class is recognizable. Test partners and duals in fixed order. Isomorphic inputs must agree on these intrinsic tests. Mismatches reject. One may also regard outside-class inputs as negative in the restricted language.

## 1. A determinant polynomial on a small frame space

Write $V_k=J^k V$, $W_k=V_k/V_{k+1}$ with $V_0=V$. There are natural surjections

$$
q_k:B^{\otimes k}\otimes C\to W_k,\qquad
(\bar x_1,\ldots,\bar x_k,\bar v)\mapsto
x_1\cdots x_k v\bmod V_{k+1}.
$$

A change of lift inserts an additional ideal factor. The definition of ideal powers gives surjectivity. At $k=0$ use the identity of $C$. These maps intertwine all transporters.

Fix label spaces $D_B,D_C$ of the corresponding dimensions with ordered bases. A frame variable consists of arbitrary maps $g:D_B\to B$, $h:D_C\to C$. Denote the direct sum of these Hom spaces by $L$. Choose initial isomorphisms on the source. In every layer choose an ordered list $I_k$ of label words giving a basis under those isomorphisms. Starting at $C$, prefix each retained word with each letter of $B$ and thin to an independent spanning list at the next level. This works since $B\otimes W_k\to W_{k+1}$ is onto. The full word space is never built.

Use the **same source lists on both inputs**. Reject differing layer dimensions. In each listed word substitute $g,h$ for its letters, lift by fixed linear sections into $J,V$, multiply and apply to the final vector. Put these columns in a single matrix in increasing layer order, in the ambient basis of $V$. Call its determinant $P_T(g,h)$. It is independent of sections since the matrix in a filtration-adapted basis is block triangular, and only the induced classes in each layer enter its determinant. This holds also for singular blocks. On the source it is nonzero at the initial frames.

If $u:V\to V'$ is a transporter in the chosen mode with induced maps $b_0:B\to B'$, $c_0:C\to C'$, then as formal polynomials

$$
P_{T'}(b_0g,c_0h)=\det(u)\,P_T(g,h).
$$

Indeed choose transported lifts on the target and use section independence. Consequently the pullback equality without the scalar is equivalent to determinant one. No independently selected target word basis is required. This is a reduction on pairs.

## 2. Forcing the identity by named maps

The variable count is $r=(\dim B)^2+(\dim C)^2$ and the degree is $D=\sum_k(k+1)\dim W_k\le a^2$. Form columns by polynomial matrix action and the determinant by a division-free algorithm such as the Berkowitz recurrence. Truncation above degree $D$ is valid in the graded ring. The coefficient count is polynomial for bounded $r$.

Use a finite system of named spaces with prescribed linear and bilinear maps. Isomorphisms are invertible maps on each space commuting with these data. Include the scalar space with its usual multiplication, forcing the identity there. Mark vectors by maps from this space. Tie duals by their evaluation pairings. Express the original tensor as $V_1^*\times V_2^*\to V_3$, which enforces exactly the original covariant transporter law. Include $J$ acting on $V$ by evaluation. This forces conjugation on $J$ by faithfulness. Use the quotient maps $J\to B,V\to C$. Every original transporter extends to these data by their intrinsic definitions.

Include one injection of $B$ into $L$ per column of $g$, and one of $C$ per column of $h$, with images the corresponding summands. Thus $L$ carries exactly the change $(g,h)\mapsto(b_0g,c_0h)$. Include $L^*$ and its symmetric powers up to $D$ with multiplication by degree one at each step. These products span every next space, forcing the symmetric powers of the dual action. Mark $P_T$ in degree $D$. Its transportation is the required polynomial pullback equality. Ordinary commutative monomials suffice in all characteristics. Repeat for each constrained mode. This construction works whenever $\binom{r+D}{D}$ fits a fixed polynomial budget.

**Finite-field variant.** If $q^r$ fits a fixed polynomial budget, use the algebra of all functions on $L(K)$ with pointwise multiplication, a marked unit and the inclusion of $L^*$ as linear functions. These generate by the indicators $\prod_i(1-(x_i-a_i)^{q-1})$, so the map on functions is forced. Mark the determinant function evaluated on all points within that budget. Agreement at the initial source frames suffices to force determinant one. In particular for fixed finite fields both generator dimensions can grow as $O(\sqrt{\log N})$ for input size $N$.

**Bit bounds.** Over the rationals use minor-based linear algebra. For ideal powers and their images keep independent sublists of actual products of original basis matrices and vectors. Each product has polynomial length and a common denominator for the original data raised to that length suffices. The matrix product expansion bounds numerator lengths polynomially. Sections and quotient coordinates require polynomial-size minors of these data. For fixed $r$ the determinant coefficients can alternatively be recovered by interpolation at $\{0,\ldots,D\}^r$, with polynomial bit lengths by the same product and minor bounds. Over finite fields use standard polynomial basis arithmetic.


## 3. A single ordinary tensor pair

Convert linear maps to bilinear ones using the scalar space as one argument. Retain the scalar multiplication itself. Let $D_*$ be the direct sum of one master copy of every space, two private input copies for each bilinear map, and a new line $K e$. Use three copies $X,Y,Z$ of $D_*$. Define the table $X\times Y\to Z$ by $ed=de=d$ including $ee=e$. For each operation use its private first slot in $X$ and private second slot in $Y$, with output in the corresponding master in $Z$. Other summand products vanish. Prescribe as named subspaces of each of $X,Y$ every summand and every graph identifying a private copy with its master.

For invertible maps $F_X,F_Y,F_Z$ preserving the table and subspaces, let the line maps on $X,Y$ have scalars $\alpha,\beta$. The unit products give $F_Z=\alpha F_Y=\beta F_X$ under copy identifications. The normalized map $F_Z/(\alpha\beta)$ respects all summands and identifies private maps with their masters by the graphs. Both scalars cancel on each operation, yielding exactly a system isomorphism. Conversely extend a system isomorphism with both scalars one.

Realize the table in a unital associative algebra with vertices $a,b,c$ and spaces $X:a\to b$, $Y:b\to c$, $Z:a\to c$. Multiply arrows from left to right by the table. For each prescribed $U\subseteq X$ add a private sink $s$ with spaces $K:b\to s$, $X/U:a\to s$ and product $(x,\lambda)\mapsto\lambda(x\bmod U)$. For each prescribed $U\subseteq Y$ add a private source $s$ with spaces $K:s\to b$, $Y/U:s\to c$ and product $(\lambda,y)\mapsto\lambda(y\bmod U)$. All remaining arrow products vanish. Give each vertex a distinct positive number of private loops from one through the vertex count, annihilating all arrows including loops. Include orthogonal vertex idempotents acting by endpoints with sum the unit. Triple arrow products vanish, proving associativity together with the endpoint rules.

The arrow span $R$ is the Jacobson radical because $R^3=0$ and the quotient is a product of fields. Loop counts are the dimensions of diagonal corners of $R/R^2$, forcing each vertex label in the quotient. Given an isomorphism let $f_i$ be the transported idempotents and $e_i'$ the designated target idempotents. The sum $\sum_i f_i e_i'$ is a unit congruent to one modulo the radical and intertwines the systems. After inner conjugation the idempotents match. The off-diagonal corners recover the spaces, and the auxiliary product kernels recover the prescribed subspaces. Conversely extend the table maps using induced quotient maps, identity maps on the private lines and matching loop bases.

Finally use the multiplication tensor with dual inputs and ordinary output. Ordinary tensor equivalence gives invertible linear maps with $H(xy)=F(x)G(y)$. Evaluating at one shows the relevant one-sided multiplications by $F(1),G(1)$ are bijective, so both are units in finite dimension. Hence $H(xy)=H(x)H(1)^{-1}H(y)$ and $H(1)^{-1}H$ is an algebra isomorphism. The converse is immediate. All spaces and tables have polynomial size. For preliminary rejection use a fixed negative pair. This completes the many-one reduction.

## 4. An example with exponentially growing layers

Take the multiplication tensor of a split local finite-dimensional associative unital algebra $R$ with radical $\mathfrak m$, residue field $K$ and bounded $\dim\mathfrak m/\mathfrak m^2$. Choose the duals of the two input modes and the original output mode. For the first input and output, the partner identity is $f(x)y=h(xy)$. Setting $y=1$ and then $x=1$ gives left regular multiplication by a common element. For the second input and output the same argument gives right regular multiplication. These are exactly the relevant algebras, accounting for the input transpose. The tensor is concise by the unit.

The regular trace of multiplication by $z$ is $(\dim R)\bar z$ since the radical part acts nilpotently. Thus the trace kernel is the regular image of $\mathfrak m$ when $\dim R$ is nonzero in $K$. Over finite fields the radical method works without this qualification. Each top has dimension one. For instance take the free associative algebra on two generators modulo all words of length $s\ge2$. Its layers have dimensions $2^k$ for $0\le k<s$, yet only two generator letters and one top letter are needed.

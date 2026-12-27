# Descent from a hidden cyclic group of order four

Let $k=\mathbb F_3$ and let $A$ be a commutative local algebra with residue $k$ and radical $R$ satisfying $R^3=0$. Write $V=R/R^2$, $W=R^2$ and $\beta: \operatorname{Sym}^2 V\to W$ for multiplication. Write $B_\lambda$ for the symmetric form indexed by $\lambda\in W^*$. These forms identify $W^*$ with a matrix space $S$. In split frames an isomorphism has sign $\det(g)\det(h)$ on the two layers. All shears $V\to W$ are permitted and have sign one. For other ordered frames include the two known change-of-basis signs.

Assume the group of induced pairs $(g,h)$ is cyclic of order four. This is a statement about rational points after factoring out the shears. We use no assumption about the geometric automorphism group. The problem of recovering the common sign on a nonempty isomorphism set will be called TransSign when every automorphism has positive sign.

## The canonical quadratic structure

For $V\ne0$, $(-I,I)$ is the unique involution in this cyclic group. Thus a generator $(J,K)$ has
$$
J^2=-I,\qquad K^2=I.
$$
The other generator is $(-J,K)$. The embedded quadratic field $k[J]$, the line $kJ$ and $K$ are intrinsic, though this argument does not compute them. Every isomorphism conjugates the generators up to simultaneous inversion.

Put $E=k[i]$ with $i^2=-1$ and $\dim_k V=2m$. Use $J$ for multiplication by $i$. In $E$-frames the input transporters are linear or conjugate-linear. If the matrix after separating the conjugation is $P$, the input sign in the associated ternary frames is
$$
(-1)^{m\epsilon} N_{E/k}(\det_E P),
$$
where $\epsilon$ records conjugation. This follows by restriction of scalars and the sign on the basis $1,i$. In particular $\det J=1$, so the automorphism sign is negative exactly when $\dim W_-$ is odd, with $W_\pm=\ker(K\mp I)$. Odd $\dim W$ and positive automorphism sign imply $\dim W_+$ is odd.

After extension to $E$ let $U,\bar U$ be the $i,-i$ eigenspaces of $J$. The multiplication is precisely a mixed map $U\otimes\bar U\to W_{+,E}$ and a pair of conjugate maps on $\operatorname{Sym}^2 U$ and $\operatorname{Sym}^2\bar U$ to $W_{-,E}$. Indeed multiply the two eigenvalues, then use symmetry and descent. The two input actions are linked by conjugation and the outputs have their original rational frames. There is no given unitary constraint on the first input. In fact $K=I$ is impossible under the cyclic-order-four hypothesis. Otherwise only the mixed map survives, and every $a\in E^\times$ acts by $(a,N(a)I)$, giving at least eight pairs.

## Linear recovery once the output split is known

Suppose the projection to the first operator of the simultaneous adjoint algebra
$$
\{(L,M): L^tB=BM\quad(B\in S)\}
$$
is just $kI$. Given $K$, solve the **linear** equations
$$
X^t B_\lambda=-B_{K^*\lambda}X.
$$
The solution space is exactly $kJ$. In fact $J$ satisfies them by multiplication equivariance. For any solution $X$,
$$
(XJ^{-1})^t B_\lambda=B_\lambda J^{-1}X,
$$
by the equations for $J$ and $X$. Apply the adjoint hypothesis. This requires the full adjoint projection condition. Scalar symmetric adjoints alone do not enter the proof. Conversely a proposed $J$ gives $K^*$ by the restriction of $B\mapsto J^tBJ$ to $S$, and both the square identity and preservation of $S$ can be checked directly.

If a nonsingular $B\in S_+$ and its target image $B'$ have also been matched, the input sign has a direct Pfaffian formula. For generators chosen so $gJ=\delta J'g$, $\delta=\pm1$, we have
$$
\det g=\delta^m\frac{\operatorname{Pf}(BJ)}{\operatorname{Pf}(B'J')}.
$$
Indeed $BJ$ is skew since $J$ preserves $B$, and $g^t B'J'g=\delta BJ$. This does not by itself give the output sign.

## Computing both signs without either generator

The following test uses a rational nonsingular marked scalar form, with no need to know whether the form is fixed by the generator. It can be run over polynomial lists of possible matches. It does not require cyclic automorphisms.

For such a form $B$ put $D=B^{-1}S\subseteq\operatorname{End}(V)$. Require the trace pairing $\operatorname{tr}(XY)$ on $D$ to be nonsingular. For dual bases $X_j,Y_j$ of $D$ form the operator
$$
\mathcal C(L)=\sum_j X_j L Y_j.
$$
This operation is independent of the choice of dual bases by the inverse pairing tensor. Starting with the identity, close a linear subspace of endomorphisms under multiplication and $\mathcal C$. Denote the resulting unital algebra by $H$. These are polynomial-size linear operations since each strict enlargement increases dimension. A matched transporter with $g^t B'g=B$ carries $D$ to $D'$ by conjugation, hence intertwines the entire construction.

Compute a space $M$ of possible input maps as follows. Start with the pair of identities in the direct sum of the two endomorphism algebras. Close under componentwise multiplication and $(\mathcal C,\mathcal C')$, and impose $gL=L'g$ for a basis of the resulting paired space. If a matched transporter $g_0$ exists,
$$
M=g_0\operatorname{End}_{H}(V).
$$
Indeed the paired closure is then exactly the graph of conjugation on $H$ by $g_0$. For a cyclic group of order four with a marked form fixed by $K^*$, the source commutant necessarily contains $k[J]$. If it has dimension two it **equals** that field, and $J$ is recovered up to sign by testing its nine elements for square $-I$. This step recovers the hidden output involution as well.

**Small commutant criterion.** Given one source form and a list of possible target images covering every transporter, if $\dim_k\operatorname{End}_H(V)\le c$, both signs and exact pair counts are recoverable in $3^c$ times polynomial work per list entry. For a target with singular pairing reject that match. If $\dim M>c$ reject the match by the displayed identity. Otherwise try all elements of $M$ for invertibility, form matching, and congruence of the two spaces. The latter uniquely determines the output map by surjectivity. Use distinct target forms, so each successful pair occurs once. In the promised nonempty TransSign problem one true match suffices. This is polynomial when $c$ is logarithmic and the lists have polynomial size.

One possible source of a matched form is a polynomial-size intrinsic list of actual forms whose sum is nonsingular. That sum is transported without ambiguity. A list of projective points alone does not supply a preferred choice of signs, and a bounded sum of bounded-rank forms cannot be nonsingular in growing dimension. The criterion needs an actual matching list or another way to provide the form.

## An extension beyond small commutants

Even if the commutant dimension is large, a commutant **commutative modulo its radical** gives a polynomial-time reduction to ordinary tensor isomorphism. In the following argument the base field is fixed. Given $B,B'$ use the paired closure above. Test if its two projections are isomorphisms onto their images. If either fails no matched transporter exists. In the resulting common algebra representation find a linear module isomorphism $g_0$ or reject by the deterministic [Brooksbank–Luks module isomorphism algorithm](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). Write $C=\operatorname{End}_H(V)$. Every possible $g$ is now $g_0u$, $u\in C^\times$.

An important distinction is that $u$ need not act on $S$. Work on the **full** ambient space $F=\operatorname{Sym}^2 V^*$, identify the target with the source via $g_0$, and let $u$ act on $F$ by inverse pullback. Allow $C$ itself to be noncommutative. The full tensor square of $V^*$ is a module over $C^{\mathrm{op}}\otimes C^{\mathrm{op}}$ by the two transpose actions. Its symmetric part is a module for the swap-fixed subalgebra, acting by $u^{-1}\otimes u^{-1}$ for inverse pullback.

Here are effective details. Form the two-sided ideal generated by all commutators of $C$. It must be nilpotent, which is checked by iterating ideal powers. Conversely when it is nilpotent, the quotient is commutative and its nilradical is the kernel of a sufficiently high iterated cubing. The preimage $I$ is nilpotent with quotient $C_0=C/I$ a product of finite fields, so $I$ is precisely the Jacobson radical. This proves the criterion and computes its data. Write $D_2=(C_0\otimes C_0)^{\mathrm{swap}}$. It too is finite étale since geometrically the swap permutes a product of copies of the base field. The swap-fixed subalgebra above surjects onto $D_2$ by averaging any lift with its swap. Its kernel is nilpotent because the kernel on the full tensor square is the sum of the two commuting nilpotent ideals obtained by inserting $I$ in one position.

Filter $F$ by powers of that kernel applied to $F$. The layers are modules over $D_2$, with action of inverse pullback given by $\bar u^{-1}\otimes\bar u^{-1}$, where $\bar u$ denotes reduction to $C_0$. Split the finite étale algebras by decomposing their ternary cubing-fixed spaces into multiplication eigenspaces. On each layer choose bases over its field factors, refining the filtration into individual field lines. On $V$ use the analogous filtration by powers of $I$. Thus arbitrary radical dimensions cause no extra scalar variables.

Intersect that filtration with $S$ and the pulled-back target space $S'$. Dimensions must agree at every stage. On each field line we need multiplication by a scalar $a$ to send one ternary subspace $P$ onto another $P'$. If $P=0$ there is no determinant contribution. Otherwise the linear space $L=\{a:aP\subseteq P'\}$ must contain a nonzero $a_0$, and then $L=a_0 E_0$ where $E_0=\{b:bP\subseteq P\}$ is a subfield by finiteness and injectivity of nonzero multiplications. The sign on this layer, in chosen ternary frames, is
$$
\det(a_0:P\to P')\,N_{E_0/k}(a/a_0)^{\dim_{E_0}P}.
$$
The determinant of the full restricted map is the product of these layer contributions with fixed frame corrections. The input determinant of $g_0u$ is similarly a constant times the product of field norms with multiplicities on $V$. Inverse duality preserves signs over $k$.

For completeness these norm constraints can be imposed in the same ordinary query as the original transporter. Use named spaces and maps of arity at most three. Keep $g,h$ as the maps on $V,W$ with the original multiplication data and the marked scalar forms. To force a device vertex on a field $L$ to act by multiplication by an unknown $x$, include multiplication by each member of an algebra basis as fixed endomorphisms. Commuting with these forces the map by evaluation at one. Linear arrows between such vertices representing field inclusions or projections between product algebras impose the corresponding equalities on multipliers. Bilinear multiplication arrows force products, a vector on the source and its image on the target pin constants, and Frobenius arrows give powers $x\mapsto x^3$. Thus norms are imposed by multiplying all conjugates. For $C$ use its right regular operators, so the unknown vertex map is left multiplication by $u$. The quotient arrow to $C_0$ forces the residue multiplier. Use the two inclusions of $C_0$ into its tensor square, take inverses by requiring product one, multiply, and impose equality with the inclusion of the $D_2$ multiplier. For each nonzero layer above impose $a=a_0b$ via its subfield inclusion. To tie the $C$ vertex to the input include linear arrows $x\mapsto xv$ on the source and $x\mapsto g_0(xv)$ on the target for each basis vector $v$. They force $g=g_0u$ and conversely hold for every such map.

All these arrows may be bundled in constant signature. Take a direct sum of vertices with named summand projections encoded by a single action of the coordinate space with fixed ordered basis. Bundle all linear arrows as a list of operators on that sum and all bilinear arrows as a list of products. A list of bilinear products can instead use a direct sum of output copies with projections and identity arrows to the original outputs, giving one bilinear product map. List spaces are fixed pointwise by a first vector and a shift. Thus the [Chen–Grochow–Qiao–Tang–Zhang reduction, Theorem 4.1](https://arxiv.org/pdf/2306.03135) applies with polynomial size. Keeping the original multiplication is essential because the filtration equations alone need not imply preservation of the full subspace. This proves the claimed reduction.

## Scope and remaining step

[Qiao and Zhang, Theorem 1.2](https://arxiv.org/pdf/2612.33273) gives singly exponential time for ordinary tensor isomorphism in the sum of the mode dimensions. It does not supply a polynomial transporter search. [*Average-case tensor isomorphism over finite fields under orthogonal and unitary actions*, Theorem 1](https://hexagonmath.org/pdf/2612.03146v1) concerns three independent standard actions with an invariant recognition predicate. Its probability guarantee for uniform tensors does not transfer to the linked mixed and symmetric maps of quadratic descent.

The abstract cyclic quotient supplies neither a method to locate a matched form nor control of the commutant generated above. The parity calculation for the positive eigenspace of $K$ gives no construction of a nonsingular form in that space. The missing step for this route is to produce polynomial lists of matched anchors with a controllable commutant, or to recover the sign without such anchors. No assertion about a specific family follows from its automorphism count alone.

# The congruence promise for the original bilinear problem

Let $B:U\times V\to W$ be any nonzero bilinear map of finite free abelian groups. There is one fixed list of equations

$$
 \sum_{i,j} c_{aij} B(x_i,y_j)=w_a+e\,u_a+n\,v_a
$$

with fixed integral coefficients and fixed vectors in $W$, having an integral solution exactly when $n\in W_e$. **For every pair of inputs** the system has a compatible family of solutions modulo all positive integers and a real solution. The homogeneous coefficient array remains fixed. Here $W_e$ denotes the enumerated set, unrelated to the output lattice.

Fixing a complete index therefore gives a computably enumerable complete integral solvability problem on an affine line entirely inside the real and profinitely soluble locus. This adds a simultaneous local promise to the fixed-line conclusion in [Ganz, Theorem 3.29](https://hexagonmath.org/pdf/2612.00484v2). The proof uses rings of integers only.

## Integral rigidity of the reference table

Quotient both inputs by their radicals, which are saturated because the target is torsion-free. Integral solutions lift by choosing representatives. Use bases $p_i,q_j$ of the resulting free lattices. Introduce unknown reference columns $P_i,Q_j$ and require

$$
 B(P_i,Q_j)=B(p_i,q_j).
$$

Write $A,C$ for the integral matrices sending the bases to these columns. Over the rationals both are invertible by zero radicals. In fact both are unimodular. For each $k\ge0$,

$$
 B(A^{-k}u,v)=B(u,C^k v).
$$

Consequently $A^{-k}U$ lies in the fixed lattice of rational vectors pairing integrally with $V$. That lattice contains $U$ with finite index, since the injective matrix $u\mapsto(B(u,q_j))_j$ has a rational left inverse with bounded denominator. But $[A^{-k}U:U]=|\det A|^k$. Thus $|\det A|=1$, and likewise for $C$. This works for rectangular maps with no nonsingular scalar projection.

Applying $A^{-1},C^{-1}$ to **all** columns now normalizes the reference table while preserving every output. In particular there are no unintended rational denominators in the recovered integral operators.

## Compiling the equations

Use the adjoint construction of [the integral proof](Integral.md) directly with these two lattices. For precision, an element is encoded by columns $X_i,Y_j$ with $B(X_i,Q_j)=B(P_i,Y_j)$. After normalization these give exactly the two adjoint matrices. Test equality by pairing left columns against every $Q_j$, addition by adding these outputs, and $D=AB$ by equating $B(X_i^D,Q_j)$ with $B(X_i^B,Y_j^A)$. Here the letters $A,B$ in superscripts denote ring elements. Any fixed adjoint is named by prescribing the pairings of its left columns against the right reference columns to be the known output vectors. Thus commuting with an additive basis, taking the order quotient via one primitive column, and using the scaled ring of integers require only the displayed type of equation.

Choose the first basis vector $p_1$ in a simple rational module as in that proof. Pin the image of the first input operator by requiring $B(X_1,Q_j)=eB(p_1,q_j)$ for all $j$, and similarly for $n$. These are the only varying right sides. They admit the scalar lifts $eI,nI$.

In the interpreted number ring use the guarded universal system of [the local argument](Local.md), retaining the two input equalities and multiplying all other polynomial equations by the same $R(t)$. Integral correctness follows by normalization and the absence of a root in the selected number field. For local solubility take the standard reference columns. Over each $\mathbb Z_\ell$ take the integral local root and over $\mathbb R$ take $\sqrt p$. Use the scalar input lifts and assign zero to all remaining original polynomial variables. Evaluate any introduced arithmetic gates. The additive sections of the order quotient and the finite ideal presentations lift these solutions over each base as in the local argument. In detail, tensor the split surjection $R_{\rm center}\to O$ of additive lattices with the base and lift the desired values. For ideal membership lift through the split additive surjection $O^h\to b\mathcal O_K$ sending coefficients to the combination of the chosen $h$ generators. Adjoint identities and quotient tests continue to hold by bilinearity. Taking the product over primes gives compatible solutions modulo all integers.

## Affine local sections

One can arrange a stronger uniformity. Before guarding, introduce internal copies $E',N'$ for the two inputs $E,N$. Use only the copies inside the universal system. The only guarded equations involving the external inputs are now

$$
 R(t)(E'-E)=0,\qquad R(t)(N'-N)=0.
$$

Use separate gates for the differences and for $R(t)$ before multiplying. With a fixed local root, set the copies and all the other original internal variables to zero. The differences are affine in the inputs, the two products vanish, and all other gates are constant. Use fixed additive sections throughout, taking the scalar lifts for the pinned inputs. The product tests for adjoints use the columns themselves and introduce no extra nonlinear choice of lift. Consequently **all witness columns are affine functions of the two inputs**, simultaneously over $\mathbb R$ and over $\widehat{\mathbb Z}$. More precisely the identities hold as polynomial identities in the two input indeterminates after these substitutions, since the root relation holds in each base ring. The same assertion holds for a single parameter after fixing the complete index.

Thus the real witnesses have norm at most $C(1+e+n)$, and a single compatible affine choice works modulo every integer. If any computable bound on integral witness size for the soluble inputs existed, finite search would decide the complete set. In particular there is no integral polynomial section, even though affine sections exist at all the indicated local bases.
# A defining-characteristic Sylow test through the graded stabilizer

Let $k=\mathbb F_q$ be an explicitly presented field of arbitrary characteristic $p$. Let $H$ be the stabilizer of explicit dense tensors on named spaces with homogeneous determinant-product constraints allowed. Use primal and dual slots. Write $G$ for the ambient product of general linear groups, $n$ for the total dimension, and $L$ for a positive polynomial bit bound on $|G|$.

**Theorem.** For a coded $p$-subgroup $P\le H$ and a positive integer $v$ of at most $L$ bits there is an exact signed witness sum
$$
 [P\in\operatorname{Syl}_p(H)]\,[v=|N_H(P)/P|]\,v^t,
 \qquad t=|\Pi|.
$$
Here $\Pi$ consists of the prime divisors of $|G|$ together with two, as in the [main proof](proof.md). No normalizer generators are supplied. The theorem deliberately makes no demand to return the normalizer order for a nonsylow group.

We use the one-decoration counts (2) of the [main proof](proof.md) and the [subgroup and torus codes](subgroups.md). The main issue is extending these tools to a projected group in arbitrary characteristic.

## Removing the normalizer condition

On each vertex $V$ take the intrinsic flag
$$
 F_0=0,\qquad F_{i+1}/F_i=(V/F_i)^P
$$
until the whole space is reached. Every nonzero quotient has a nonzero fixed vector by orbit counting. Compute by fixed-space equations of generators and choose echelon splittings. Let $B\le G$ preserve the flags, $U$ be the kernel of its action on successive quotients and $\pi:B\to G_{\rm gr}$ the graded projection. Then $U$ is a $p$-group, $P\le H\cap U$, and every element normalizing $P$ preserves the flags.

Test $H\cap U=P$ by the unitriangular procedure below. Failure excludes every Sylow candidate. On success,
$$
 N_H(P)=H\cap B,\qquad Q=\pi(H\cap B)\simeq N_H(P)/P.
$$
Indeed $H\cap B$ normalizes its kernel $P$. The opposite inclusion follows from the intrinsic flag. Thus lifts need satisfy **only the original tensor and determinant constraints**. The extra condition $p\nmid |Q|$ is essential. Together these tests characterize Sylow subgroups. A proper subgroup of a finite $p$-group is strictly contained in its normalizer in that group, while the quotient by a normal Sylow subgroup has order prime to $p$.

## Unitriangular fibers

Reverse the levels so $U=1+J$ for the algebra $J$ of strictly level-raising block matrices. Give duals reversed levels and tensor words additive levels. On the space of data $W=\bigoplus_i W_i$, every $u-1$ for $u\in U$ strictly raises levels. Use $\mathbb F_p$ for all additive operations.

For a table $x$ let $U_i(x)$ fix it below level $i$. The displacement
$$
 d_i^x:U_i(x)\longrightarrow W_i,\qquad u\longmapsto(ux-x)_i
$$
is additive by the raising property, with kernel $U_{i+1}(x)$. Denote the image by $D_i^x$. Refine powers of $J$ by a full prime-field vector flag. For successive terms $I>I'$ one has $JI+IJ\subseteq I'$. Ordered basis lifts $1+a$ in increasing depth therefore give unique product coordinates with exponents from zero through $p-1$. To impose one additive coordinate kernel take the last lift with nonzero coordinate, right multiply earlier lifts by powers of this lift to clear their coordinates, and delete the selected lift. If all vanish do nothing. Surviving leading positions are unchanged, so ordered products remain distinct and have precisely the kernel size. Iterate on coordinates. Generator images span the displacements and linear systems followed by binary powers lift any requested displacement.

This computes $|H\cap U|$ since determinants are trivial on $U$. Equality with $|P|$ suffices after containment. To decide membership in $Q$ pull back the target by the block diagonal lift of the graded matrix and correct determinant conditions. When levels below $i$ agree solve for a displacement giving agreement in level $i$ and apply a lift. All solutions through that level differ by the next stabilizer on the updated data. This decides existence without counting lifts.

## Graded torus sections

For a prescribed commutative reduced unital graded block algebra $A$ and $a\in G_{\rm gr}$ we need existence in $Q\cap aA^\times$ and field-monomial equations, orders and weight tests for $Q\cap A^\times$. Write $T=A^\times$. Pull back the target by the block diagonal lift of $a$ and divide every determinant target by the corresponding character of that lift. The remaining unipotent factor has determinant one. Decompose $A$ into field factors and the vertices into field copies. Then each $W_i$ decomposes into field components carrying monomials in embedded field units by trace duality on duals and splitting tensor products of slot fields over $k$. Determinants use the corresponding norms with module multiplicities.

Use the following simultaneous normalization over the prime field. Maintain tables $x,y$ changed separately by $U$ and a solution coset $C_i\subset T$ given by monomial equations. It consists of the $t$ satisfying determinant conditions and sending the current $x$ to $y$ below level $i$, and equally of those admitting such a lift $ut$. Initially impose just determinants. Stop upon emptiness.

For $t\in C_i$ we have $tD_i^x=D_i^y$ by conjugation since $tx-y$ starts in level $i$. Lifting through this level is equivalent to $y_i-tx_i\in D_i^y$. Write $C_i=t_0 S$. Average any prime-field projection onto $D_i^x$ by conjugation under $S$, obtaining $B_x$, and transport it by $t_0$ to obtain $B_y$. The average exists since $p\nmid |S|$ and remains a projection as every summand has the same image and fixes it pointwise. Thus $B_y t=t B_x$ throughout $C_i$. The identity $tD_i^x=D_i^y$ follows explicitly because $tut^{-1}$ acts on $y-tx$ by the identity in level $i$ modulo higher levels. Consequently the displacement of $tut^{-1}$ on $y$ there is $t$ times that of $u$ on $x$. The inverse inclusion follows with $t^{-1}$.

Neither $t_0$ nor a list of $S$ is needed. Split the space of **prime-field** linear maps between components $E,F$ as $F\otimes_{\mathbb F_p}E$ by trace duality and then into fields. Each conjugation weight is an output multiplier divided by an input multiplier with the indicated embeddings, including prime-field Frobenius twists. The average retains precisely components where this weight is constant on $C_i$, killing all others by character summation. For $B_y$ multiply retained components by those constants.

Change each table by its own element of $U_i$ with displacement $-B_x x_i$ or $-B_y y_i$. The new discrepancy is $(1-B_y)(y_i-tx_i)$, zero exactly when the old discrepancy lay in $D_i^y$. Thus the new equality characterizes liftability at that level. The changes fix earlier levels. Impose it componentwise by zero-pattern tests and monomial equations. Indeed if the old lift is $ut$, then after the changes $x'=u_x x$ and $y'=u_y y$ the new lift is $u_yu(tu_x^{-1}t^{-1})t$. Its first factor before the final $t$ is in $U$, and the change is reversible even on truncated levels since these maps preserve the filtration. At termination the equations describe exactly the graded solutions, each counted once.

## Uniform scalar arithmetic and the exact order test

Use the [field and scalar proof](fields.md) for monomial feasibility, solution counts and the values of constant weights. Liftability is decided by imposing new monomial conditions on the original scalar variables at each level. It introduces no field variables indexing the lifts. Thus successive steps use polynomial-size equation lists. The intermediate spaces of prime-field maps involve at most two local field components. The dense size argument of the [main proof](proof.md) applies. Use sorted, uniquely verified lists of all needed factors even when a computation answers no.

Reject $v\nmid |G|$ or $p\mid v$. For each $r\in\Pi$ we require
$$
 A_{r,j}(Q)=[j=\nu_r(|Q|)]\,|Q|/r^j .
$$
Use the single joint normalizer decoration, with all flag terms normal in the largest. The following two cases verify that the abstract matching can be used inside the projected group.

* For $r=p$ or $r\le n$ use the subgroup codes applied in the graded spaces. Check membership of their generators in $Q$ by the unitriangular lift test and check the joint normalizer by sifting. The graded sum still has dimension $n$.
* For $r>n$, $r\ne p$, use the algebra code with $K=Q\cap A^\times$ and $T$ its $r$-part. Require $A=k[T]$. The projected scalar calculation gives $|K|$ and tests the span by counting distinct characters of the $r$-part, obtained by raising to the $r$-free part of $|G|$. Character independence holds since $K$ has order prime to $p$. Thus the same closed-subgroup flags apply. For the right coset decoration use the subspace $aA$ and check $Q\cap aA^\times\ne\varnothing$ by projected lifting. An invertible reference in that subspace is obtained by taking the first nonzero component of its basis at each primitive idempotent and adding these components, with invertibility and equality of subspaces checked. For the joint normalizer decoration require the reference to normalize all flag algebras. This is independent of the reference because the first algebra's units centralize all later algebras in the chain. For the single joint normalizer decoration use the multiplicity $|K|/|T|$. Thus the same flag counts and cancellation apply to $Q$.

In each case the flags start at a subgroup of order $r^j$, with sign given by parity of the number of strict inclusions. Every auxiliary transcript must be uniquely determined by the relevant input, including when a lift or section test is negative. Use fixed orders and padding. The projected calculations do not require a signed predicate to be treated as a deterministic answer. No lift matrices are guessed as extra choices.

Finally take independent witnesses for
$$
 \prod_{r\in\Pi} r^{\nu_r(v)} A_{r,\nu_r(v)}(Q).
$$
The product vanishes unless every valuation agrees, and on agreement equals $v^t$. The initial kernel test and the restriction $p\nmid v$ supply exactly the Sylow condition. There are polynomially many factors, all explicit integer multipliers have polynomial bit length, and the verifications above have polynomial cost. No division by a witness count is involved.

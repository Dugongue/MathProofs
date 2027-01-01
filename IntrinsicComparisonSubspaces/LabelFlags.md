# Label subspaces from maximum-rank kernels

A tensor comparison acts on three spaces. To recover information about one particular factor, put that factor in the domain of two different families of linear maps. This gives two named subspaces of the same space, so their relative position is meaningful even when the matrices have no preferred basis.

We give an explicit reduction from computing these subspaces to symbolic rank of affine linear matrices. It uses ordinary commutative rank. The computation is deterministic and polynomial time without an oracle when the number of parameters or the generic rank is bounded. A four-dimensional example shows why maximum deficiency alone can miss the resulting subspaces.

## 1. An algorithm over small and large finite fields

Let $k$ be an explicitly represented finite field, $E$ its algebraic closure and

$$
 M(z)=\sum_{i=1}^s z_i M_i : D\longrightarrow W,\qquad
 r=\operatorname{rank}_{k(z)} M(z).
$$

Define the **geometric** regular kernel span

$$
 K_E(M)=\sum_{u\in E^s,\ \operatorname{rank}M(u)=r}\ker M(u)
 \ \subseteq D_E .
$$

The rank and the sum both use the algebraic closure. Over a small finite field, restricting either to rational points can change the question. The space is defined over $k$ by Frobenius invariance, for example by uniqueness of reduced row echelon form. Write $K(M)$ for its form over $k$.

**Theorem 1.** A basis of $K(M)$ is computable by a deterministic polynomial-time Turing reduction to symbolic rank of affine linear matrices over $k$ and, if needed, an explicit extension of polynomial cardinality. The algorithm also computes the intersection of all regular images by duality.

**Proof.** Write $n=\dim D$. If $n=0$ the result is zero. Choose a finite extension $F$ of $k$ with more than $n+1$ elements, taking $F=k$ when possible. If an extension is needed, the least admissible degree gives cardinality at most $(n+1)^2$. Enumerate monic polynomials of that degree until an irreducible one is found, testing divisors up to half the degree. This is polynomial in $n$ in the extension case. In either case use $n+2$ distinct elements, obtainable by coordinate enumeration.

Start with $U=0$ over $F$. Maintain $U_E\subseteq K_E(M)$. For a basis of the annihilator of $U$, test each row $\ell$ by adjoining it to $M(z)$.

* The augmented generic rank equals $r$ exactly when $\ell$ vanishes on $K_E(M)$. Indeed, when that rank equals $r$, all augmented minors of size $r+1$ vanish identically. At each regular specialization the row therefore belongs to the row space. Conversely, vanishing on every regular kernel makes all such minors zero on a nonempty Zariski open set, hence identically zero.
* If every basis row passes this equality test, then $K_E(M)\subseteq U_E$ and we are done.
* Otherwise the augmented rank is $r+1$. Specialize the variables successively, preserving this symbolic rank using the same oracle. At each step at least one nonzero minor of order $r+1$ remains. As a polynomial in the next variable over the rational function field of the others it has degree at most $r+1$. Among the $n+2$ trial values one preserves full augmented rank. The algorithm only tests ranks and need not find the minor.

At the resulting point $u$, the original matrix has rank $r$ and some vector in its kernel is not killed by $\ell$. Add the entire kernel to $U$. The dimension strictly increases, so at most $n$ augmentations suffice. The final reduced basis over $F$ has entries in $k$ by descent. Applying the construction to $M^*$ and taking the annihilator gives the common regular image. This proves the claimed bounds, including the case $r=0$. $\square$

**Unconditional cases.** For a bounded number of parameters, use the full grid of the $n+2$ values above and take the greatest attained rank. For bounded generic rank, test successively larger minors up to the first identically vanishing order or the matrix dimension. Each minor of fixed order has polynomially many coefficients and is computable by determinant expansion. The augmented rank increases by at most one. Both methods also work on the partially specialized matrices. These bounds count bit operations polynomially in the dense input and the field description, for fixed parameter or rank bound.

## 2. A flag on the label space

Let $A:V\to\operatorname{Hom}(X,Y)$ and let a comparison with $B$ satisfy

$$
 h A(v)=B(fv)g
$$

with $f,g,h$ invertible on the respective factors. Use the following two families with domain $V$.

$$
 R_A(x)v=A(v)x,\qquad S_A(\lambda)v=\lambda A(v),
 \qquad x\in X,\quad \lambda\in Y^* .
$$

The first has values in $Y$ and the second in $X^*$. For the first family one has $R_B(gx)f=hR_A(x)$. For the second, $S_B(\lambda h^{-1})f$ is $S_A(\lambda)$ followed by right multiplication by $g^{-1}$. Consequently

$$
 fK(R_A)=K(R_B),\qquad fK(S_A)=K(S_B).
$$

This conclusion holds for every transporter. In particular it is independent of the pivot choices and field extension in Theorem 1.

**Corollary 2.** Given a fixed ordered selection of these two families, there is a deterministic procedure with the rank oracle of Theorem 1 producing a partial flag preserved by all comparisons. Whenever it returns a complete flag, it solves intrinsic label-flag recovery. It runs in polynomial time without an oracle if each selected family has a bounded parameter dimension or a bounded generic rank.

**Proof.** Begin with $0\subseteq V$. In each consecutive interval $L\subsetneq U$ use, for each selected family $M$, the induced family

$$
 U/L\longrightarrow W/M(L),\qquad M(L)=\sum_i M_i(L).
$$

Take the regular kernel spans, and, if two families are selected, their intersection and sum. Use a fixed priority order, for example intersection, first span, second span, sum. Insert the inverse image of the first nonzero proper candidate, visiting intervals in increasing dimension of their lower endpoint. Stop when no insertion occurs. Comparisons transport $M(L)$ as well as $L,U$, so induction gives the asserted invariance and the same insertion decisions on equivalent inputs. Neither parameter count nor generic rank increases on restriction and quotient. There are fewer than $\dim V$ insertions for nonzero $V$. $\square$

In particular this supplies the flag hypothesis of the [prescribed-determinant comparison criterion](../DeterminantsAndTensorCancellation/OneFlag.md) on successful inputs. Its full noncommutative rank and determinant correction hypotheses remain separate. If two computations have different dimension patterns, no transporter exists. If both stall, the procedure alone need not decide comparison. The general question concerns [actions by classical groups, Question 1.9](https://arxiv.org/abs/2306.03135).

**A complete flag.** Take

$$
 A(a,b,c)=\begin{pmatrix}a&b\\c&0\end{pmatrix}.
$$

Then $R_A(s,t)$ has rows $(s,t,0),(0,0,s)$. At maximum rank $s\ne0$ the kernel lines span $c=0$. The dual evaluation gives $b=0$. Their intersection is the $a$-axis. Modulo this line the first family has row $(0,s)$ in the remaining coordinates $(b,c)$ after quotienting its output by the image of the line. Its kernel gives the plane $c=0$ on lifting. This produces a complete flag. For the full space of $2\times2$ matrices, by contrast, both initial spans are full since every matrix unit belongs to a regular evaluation kernel.

## 3. A separation from maximum deficiency

On four coordinates let $M(x,t)=\operatorname{diag}([x]_\times,t)$, where $[x]_\times y=x\times y$ on three coordinates. This family itself can be used as $R_A$ by defining $A(v)(x,t)=M(x,t)v$.

Over every field the nonzero cross-product matrices have rank two, kernel $\langle x\rangle$ and image the plane annihilated by $x^\top$. Thus the maximum rank is three. The regular kernel span is the first three-space and the common regular image is the last line. The same calculation works over the algebraic closure.

Nevertheless the largest maximizer of $\dim U-\dim M(U)$ is the whole space and its image is full. To see this, use $2\times2$ coefficient matrices $I,E_{12},E_{21},I$ for the four coordinates of the pencil. In the first three block rows a kernel vector $(u,v,w)$ must satisfy

$$
 -E_{21}v+E_{12}w=0,\quad E_{21}u-w=0,\quad -E_{12}u+v=0.
$$

Hence $(E_{12}E_{21}-E_{21}E_{12})u=0$. The coefficient is diagonal with entries $1,-1$ and is invertible even in characteristic two. The scalar block is $I$. This invertible blow-up sends $U\otimes k^2$ into $M(U)\otimes k^2$, so no deficiency is positive. The whole space attains zero.

Thus ordinary regular kernels and images can identify proper structure even when the largest maximum-deficiency subspace returns the whole space. This example gives a splitting, without selecting a complete flag inside the three-space.

## Sources and scope

The regular-image and kernel constructions come from the matrix-space theory of [Yinan Li and Youming Qiao](https://arxiv.org/abs/1702.08665). The comparison with noncommutative rank is motivated by [Ivanyos, Qiao and Subrahmanyam](https://arxiv.org/abs/1512.03531). Josh Liebow-Feeser’s [equivariance statement](https://github.com/joshlf/pnp/blob/b20e079cf7be3b2b2c3eb708b9ae621c77968c91/PNP/LQ17RankCriticalCharacterization.lean#L818-L823) and [blow-up examples](https://github.com/joshlf/pnp/blob/b20e079cf7be3b2b2c3eb708b9ae621c77968c91/PNP/DerksenMakamMatrixSemiInvariantsCore.lean#L734-L750) prompted this application. The proofs here are informal and self-contained for the subspace algorithm, flag construction and separation. No priority claim is made.

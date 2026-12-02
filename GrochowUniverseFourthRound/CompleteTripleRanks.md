# Exact ranks of the complete triple tensor

For \(n\ge3\), let \(T_n(x,y,z)=\sum_{i,j,k\text{ pairwise distinct}}x_i y_j z_k\), over an arbitrary field \(k\). Write \(n=2\) in \(k\) for the congruence on the image of these two integers in the field. Then

| Field | Slice rank, partition rank and their geometric border ranks | Geometric rank |
| --- | --- | --- |
| Characteristic different from two, \(n\ne2\) in \(k\) | \(n\) | \(n\) |
| Characteristic different from two, \(n=2\) in \(k\) | \(n-1\) | \(n-1\) |
| Characteristic two | \(3\) | \(\min(3,2\lfloor(n-1)/2\rfloor)\) |

The odd-characteristic result sharpens the lower bound \(n-3\) for prime fields in Eriksson's complete-triple example. The same calculation gives the full contraction rank distribution and an exact bias algorithm over every finite field. [Eriksson's preprint, Theorem 1](https://airr.science/papers/ARR-2026-70GZWAHVTB8FKB8C/versions/v1/)

## The contractions outside characteristic two

Write \(\mathbf1\) for the constant-one vector and \(s=\sum_i x_i\). The matrix of the bilinear form \(T_n(x,\cdot,\cdot)\) is
\[
 M_x=s\mathbf1\mathbf1^{\mathsf T}-x\mathbf1^{\mathsf T}-\mathbf1x^{\mathsf T}
     +\operatorname{diag}(2x-s\mathbf1).
\]
Indeed, the off-diagonal entry \(j,k\) is \(s-x_j-x_k\), and the diagonal is zero. Set \(w=2x-s\mathbf1\). Then
\[
 M_x=\operatorname{diag}(w)-\tfrac12(w\mathbf1^{\mathsf T}+\mathbf1w^{\mathsf T}).
\]
If \(n\ne2\) in the field, \(x\mapsto w\) is invertible since \(\sum w_i=(2-n)s\). Otherwise its kernel is the line of constants and its image is the hyperplane \(\sum w_i=0\).

Suppose the support of \(w\) has size \(j<n\). For \(v\in\ker M_x\), the equation in an outside coordinate gives \(w^{\mathsf T}v=0\). In every support coordinate it then gives \(v_i=\tfrac12\sum v_i\). If \(w=0\) the rank is zero. Otherwise these equations force rank \(j\) when \(\sum w_i=0\), and rank \(j+1\) when \(\sum w_i\ne0\). In the first case the common value on the support is arbitrary, and the outside coordinates are constrained by one sum. In the second case the common value must be zero, and the outside coordinates sum to zero.

If all coordinates of \(w\) are nonzero, write \(S=\sum w_i\) and \(R=\sum w_i^{-1}\). An element of the kernel is of the form \(v_i=a+b/w_i\), with \(a=\tfrac12\sum v_i\) and \(b=\tfrac12w^{\mathsf T}v\). Thus the kernel is isomorphic to the kernel of
\[
 \begin{pmatrix}2-n&-R\\-S&2-n\end{pmatrix}.
\]
The map from this two-dimensional system to \(v\) is injective because taking the two defining sums recovers \(a,b\). When \(n\ne2\) the full-support rank is \(n\) or \(n-1\), according as \(SR\ne(2-n)^2\) or equality holds. When \(n=2\) in the field, \(S=0\) on the image, and the rank is \(n-1\) for \(R\ne0\) and \(n-2\) for \(R=0\).

## Exact geometric, slice and border ranks

Work first over an algebraic closure. For a trilinear form with matrix slices \(M_x\), its geometric rank is the codimension of the set of pairs \((x,v)\) with \(M_xv=0\). Equivalently it is the minimum, over the nonempty exact rank strata, of \(r+\operatorname{codim}\{x \mid \operatorname{rank}M_x=r\}\). This follows by adding the dimension of the linear kernel, \(n-r\), to the dimension of the stratum. It is always at most slice rank because a slice decomposition with \(a,b,c\) terms on the three modes gives a subspace of codimension at most \(a\) in the first mode on which every matrix rank is at most \(b+c\). [Geometric rank and its relation to slice rank](https://arxiv.org/abs/2002.09404)

When the change from \(x\) to \(w\) is invertible, a support of size \(j<n\) gives a stratum of dimension at most \(j\) and rank at least \(j\). On the full-support torus, the equation \(SR=(2-n)^2\) is proper: as a Laurent polynomial, \(SR\) has coefficient one on every distinct monomial \(w_i/w_j\) for \(i\ne j\). The full-support ranks and codimensions therefore give geometric rank \(n\). The slice expansion on the first mode has length \(n\), proving equality.

When the image is the hyperplane \(S=0\), a nonempty incomplete support of size \(j\) has dimension at most \(j-1\) in \(w\). The zero support pulls back to a one-dimensional kernel. On the full-support part of the hyperplane the equation \(R=0\) is proper. In fact its cleared numerator is \(e_{n-1}(w)\), the elementary symmetric polynomial of degree \(n-1\); choose \(w_n=0\) and every other coordinate nonzero with sum zero to see that this numerator does not vanish identically on the hyperplane. Such a choice exists over the algebraic closure because the sum-zero hyperplane on those \(n-1\) coordinates is not contained in any of the finitely many coordinate hyperplanes. The full-support part of \(S=0\) itself is dense by the same reasoning. The full-support rank-\((n-2)\) stratum thus has codimension at least one inside the image. These bounds on all strata give geometric rank \(n-1\), attained at the zero-slice fiber. The first-mode factorization through the \((n-1)\)-dimensional image gives the matching slice upper bound over the ground field.

In characteristic two use the same displayed expression for \(M_x\) before dividing by two. If \(s=0\), the rank is zero when \(x\) is a scalar multiple of \(\mathbf1\), and two otherwise. If \(s\ne0\), rescale to \(s=1\). Then \(M_x=I+\mathbf1\mathbf1^{\mathsf T}+x\mathbf1^{\mathsf T}+\mathbf1x^{\mathsf T}\), and its kernel vectors satisfy \(v=(a+b)\mathbf1+a x\), where \(a=\sum v_i\) and \(b=x^{\mathsf T}v\). Substitution in the two sums gives only the condition \(n(a+b)=0\), because \(\sum x_i^2=(\sum x_i)^2=1\). Conversely every pair satisfying it gives a kernel vector with those same sums. The rank is therefore \(n-1\) at odd \(n\) and \(n-2\) at even \(n\). The rank-zero locus has dimension zero or one, according as \(n\) is odd or even, and the generic rank on \(s=0\) is two. The dimension formula gives the claimed geometric rank.

For the slice upper bound in characteristic two, the distinct-triple identity is
\[
 T_n=s(x)s(y)s(z)-s(x)\langle y,z\rangle-s(y)\langle x,z\rangle
           -s(z)\langle x,y\rangle+2\sum_i x_i y_i z_i.
\]
The final term vanishes and the first two terms share the same linear factor, giving three slices. To see that two do not suffice, use symmetry to take the first mode to contain at least one slice in any nonempty putative decomposition. If it contains \(a\in\{1,2\}\) such slices, their common kernel has dimension at least \(n-a\) and all its contractions have rank at most \(2-a\). Every nonzero contraction has rank at least two. Thus this kernel is contained in the rank-zero locus, a contradiction to its dimension. The rank-zero locus is zero at \(n=3\), and at most a line for all \(n\).

For three modes every partition product is a slice. Over the algebraic closure a slice rank bound is Zariski closed: for each possible triple of slice counts consider the incidence of a tensor vanishing on the product of three subspaces of those codimensions. The three Grassmannians are projective, and the incidence is closed. Its projected image is closed, and the union over count triples is finite. This also shows that the computed ranks are their geometric border ranks. All lower bounds extend to an arbitrary ground field by scalar extension, and the displayed upper bounds hold over the ground field.

## Analytic rank over a finite field

Over \(\mathbb F_q\), the bias is \(q^{-n}\sum_x q^{-\operatorname{rank}M_x}\), by averaging the additive character in the last two variables. Its negative base-\(q\) logarithm is the analytic rank. In characteristic two, put \(b=2\lfloor(n-1)/2\rfloor\). The nonzero-sum inputs have rank \(b\), and the zero-sum inputs have rank two except for exactly \(q^{n-b-1}\) rank-zero inputs. Substitution gives
\[
 \operatorname{bias}_{\mathbb F_q}(T_n)=q^{-3}+(1-q^{-3})q^{-b}.
\]

For odd \(q\) the full rank distribution follows from a recurrence on two field elements. Set \(C_0(0,0)=1\) and all other \(C_0(S,R)=0\). For \(j\ge0\) use
\[
 C_{j+1}(S,R)=\sum_{u\in\mathbb F_q^\times} C_j(S-u,R-u^{-1}).
\]
The number of \(w\)'s with support size \(j\), sum \(S\), and reciprocal support sum \(R\) is \(\binom nj C_j(S,R)\). Use the rank formula for that triple. In the invertible case every such \(w\) is counted once. In the hyperplane case keep only \(S=0\) and count each \(w\) with multiplicity \(q\). This computes the complete rank distribution in \(O(nq^3)\) integer additions and polynomial additional arithmetic in \(n,q\), with bit lengths polynomial in \(n\log q\). For example, it gives the exact previously computed bias \(8821/531441\) at \(q=3,n=6\).

The recurrence also gives a short fixed-field asymptotic without computing its table. Let \(A=2-1/q\) and \(B=1-1/q\). For unrestricted \(w\), the sum of weights \(q^{-\#\operatorname{supp}(w)}\) is \(A^n\); the sum with \(S=0\) is \((A^n+(q-1)B^n)/q\) by the additive-character filter. The total weight of all full-support inputs is \(B^n\). Thus for fixed odd \(q\) the exact incomplete-support rates give
\[
 \operatorname{bias}_{\mathbb F_q}(T_n)=
 \begin{cases}
   (A/q)^{n+1}+O_q((B/q)^n),& n\ne2\text{ in }\mathbb F_q,\\
   (A/q)^n+O_q((B/q)^n),& n=2\text{ in }\mathbb F_q.
 \end{cases}
\]
The full-support corrections are absorbed by the displayed errors, since their rank differs from support size by at most two. The [exact checks](check_distinctness.py) compare the odd-prime rank distributions with direct Gaussian elimination on the contraction matrices. The recentering and characteristic-two bias identities are checked in [Lean](ContractionIdentities.lean).

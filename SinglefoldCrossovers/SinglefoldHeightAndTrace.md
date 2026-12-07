# Singlefold heights and trace quotients over number fields

**Theorem.** Let $A$ be an abelian variety over a number field $L$. Any
embedding from a symmetric very ample line bundle $\mathcal L$ admits an
integer-valued singlefold height on natural point codes whose logarithm is
$[L : \mathbf Q]\widehat h_{\mathcal L}+O(1)$. Every fixed subgroup of $A(L)$
admits a canonical height-minimizing quotient with singlefold operations.
If $A$ and $\mathcal L$ are defined over $K$ and $L/K$ is finite Galois,
each trace fibre has a canonical least-height point. The graph taking
any point to that representative is singlefold. Its height, as a function
of the trace value $Q$, satisfies
$\log H_*(Q)=[L : \mathbf Q]\widehat h_{\mathcal L}(Q)/[L : K]^2+O(1)$.
The signed trace of any character valued in $\{1,-1\}$ has the same
property.

A polynomial system on natural codes is singlefold if every fixed tuple
of displayed arguments has at most one complete tuple of auxiliary natural
variables. The statements below use natural codes for points.

## An integer height on projective points

Fix a number field $L$ of degree $d$ and a projective space $\mathbf P^n_L$.
Normalize the homogeneous coordinates of a point $x$ so that the first nonzero
coordinate is $1$. Relative to a fixed rational basis of $L$, all the
coordinates are tuples of canonically coded rationals. Put
$$
 F_x(T_0,\ldots,T_n)=\det m_{\sum_i x_iT_i},
$$
where $m_u$ denotes multiplication by $u$ on $L$ as a $\mathbf Q$-vector
space. Let $D_x$ be the least positive integer clearing all the coefficients
of $F_x$ and define $H(x)=\|D_xF_x\|_{\infty,\mathrm{coeff}}$.
The coefficient of $T_j^d$ is $1$ when $x_j=1$. In particular $D_xF_x$ is
nonzero and integral, so $H(x)$ is a positive integer.

The graph of $H$ has a singlefold polynomial system. Compute the
coefficients of the determinant by a fixed rational arithmetic circuit,
using the multiplication table of the chosen basis. Use the rational
codes and operations of Cantone and Omodeo, Appendix A.1. For positive
integers $a,b$, the denominator $e$ of the reduced rational $a/b$ satisfies
$\operatorname{lcm}(a,b)=ae$. A fixed chain of these operations computes
$D_x$ from the reduced denominators. After clearing, use the canonical
positive and negative integer parts and a fixed comparison chain for the
maximum. The projective normalization is a disjoint finite family of
tests, and every inactive branch variable can be set to zero as in their
Lemma 2.1. Each circuit operation and every guard has unique witnesses.

Let $h(x)$ denote the absolute logarithmic Weil height. Then
$$
 \log H(x)=d h(x)+O_{d,n}(1).
$$
In fact over every algebraic closure of a completion of $\mathbf Q$ the
determinant factors as $\prod_\sigma (\sum_i\sigma(x_i)T_i)$, where $\sigma$
runs through the $d$ embeddings into that algebraic closure. By the
multiplicativity of the nonarchimedean coefficient Gauss norm,
$$
 \|F_x\|_p=\prod_{\sigma:L\hookrightarrow\overline{\mathbf Q}_p}
        \max_i|\sigma(x_i)|_p.
$$
The coefficient $1$ implies $\|F_x\|_p\geq1$. Each prime has exponent in
$D_x$ equal to $\log_p\|F_x\|_p$, so the product of these norms is $D_x$.
At infinity,
$$
 \|F_x\|_{\infty,\mathrm{coeff}}
 \asymp_{d,n}\prod_{\sigma:L\hookrightarrow\mathbf C}\max_i|\sigma(x_i)|.
$$
To prove the two inequalities, divide each complex linear factor by the
largest absolute value of its coefficients. The product's coefficient
supremum norm is a continuous positive function on the compact product of
$d$ copies of the coefficient unit sphere. It has positive minimum
because the polynomial ring is a domain. The local products
give $\exp(dh(x))$, proving the claim. When $n=1$, the same proof gives a
coefficient height using the primitive integer associate of the
characteristic polynomial of multiplication by the affine coordinate.

## Application to abelian varieties

Let $A/L$ be an abelian variety and choose a projective embedding over $L$
from a symmetric very ample line bundle $\mathcal L$. Canonical
projective point codes have singlefold validity by evaluating finitely many
equations for the fixed embedded variety. Addition and inversion have
singlefold systems on these codes. To see this, on each fixed input
projective chart cover the domain of the morphism by finitely many open
charts on which the target lies in a specified projective chart and its
coordinates are fixed rational expressions with defined denominators.
Such charts exist by regularity and quasi-compactness. Choose the first
applicable chart by disjoint guards and then normalize the output. All
field operations in $L$ are fixed rational coordinate operations
(inversion on nonzero elements uses Cramer's rule). The standard
Néron--Tate comparison for $\mathcal L$ gives
$$
 \log H(P)=d\widehat h_{\mathcal L}(P)+O(1).
$$
Mordell--Weil and positivity of the canonical height give exactly the
lattice and bounded-error quadratic height of Cantone and Omodeo,
Theorem 7.5. Thus any such $A/L$ of positive rank supplies a canonically
coded cyclic quotient, and their Theorem 7.3 yields a total singlefold
polynomial growth graph with logarithmic-square growth. This is a
construction over natural codes. All witness variables range over the natural numbers.

## Height quotients of any rank

More generally, let $G$ be a finitely generated abelian group with unique
natural codes and singlefold operations and height as in Theorem 7.5.
Let $q$ be its positive definite quadratic model on
$V=(G/G_{\mathrm{tors}})\otimes\mathbf R$, with height error at most $C$.
Fix any subgroup $S\leq G$, let $U$ be the real span of its image in $V$,
and choose $s_i\in S$ lifting a basis of the image lattice. Write $M$
for the positive definite Gram matrix of that basis under $q$.
Choose $R$ in each coset to minimize $(H(R), \operatorname{code}(R))$
lexicographically. This minimum exists by positive integer heights and
fixed-length codes ordered lexicographically. Distinct points have
distinct keys. If an element $g$ passes the height comparisons against
$g\pm s_i$, then its orthogonal projection onto $U$, expressed in the
basis $s_i$, has $i$th coordinate of absolute value at most
$$
 B_i=\sum_k |(M^{-1})_{ik}|\bigl(M_{kk}/2+C\bigr).
$$
Indeed expansion of $q(g\pm s_i)$ bounds
$|\langle\bar g,\bar s_i\rangle|$ by $q(\bar s_i)/2+C$, and these are
the coordinates after applying $M$. The minimizing $R$ passes these
comparisons as well. Take integer $N_i\geq\max(1,B_i)$ and let $F_l$
consist of the sums of $\sum_i a_i s_i$, with $|a_i|\leq lN_i$, and all
the torsion elements of $S$. For rank-zero $S$, simply take $F_l=S$.
The condition that the key of $g$ is least among $g+F_2$ recognizes
precisely the canonical points. For the converse, membership of
$\pm s_i$ in $F_2$ bounds the transverse coordinates of $g$. Since
$R-g\in S$ and the coordinates of its projection are the differences
of two vectors in the same box, $R-g\in F_2$.
Addition on canonical points takes the least key among $g+g'+F_3$,
because the correction has transverse coordinates given by the
difference of three vectors in the box. Inversion uses $-g+F_2$.
Each computation is a fixed list of singlefold operations. The quotient may have torsion, and the proof applies to every subgroup $S$.
The representative $R$ of a coset $[g]$ satisfies
$$
 \log H(R)=q(\operatorname{pr}_{U^\perp}\bar g)+O(1)
$$
by orthogonal decomposition and the uniform bounds on the transverse
coordinates of $R$. The bound is uniform over the cosets.

If $S=\ker\phi$ for a singlefold coded homomorphism $\phi$, the
canonical-projection graph is singlefold on **all** $g\in G$:
require that the output $R$ pass the fixed canonical tests and that
$\phi(R)=\phi(g)$. The values in this equality are uniquely determined
by the two arguments. There is exactly one $R$ because this is precisely
one coset, and every auxiliary coordinate is uniquely determined.

## Galois trace

Let $L/K$ be a finite Galois extension of number fields of degree $m$
and choose $\mathcal L$ and its embedding over $K$. The trace
$\operatorname{Tr}(P)=\sum_{\sigma\in\operatorname{Gal}(L/K)}\sigma P$
has singlefold coding by a fixed sum of fixed rational-coordinate
linear actions on the fields, followed by point operations. The group
acts isometrically for $\widehat h_{\mathcal L}$, so the operator
$\operatorname{Tr}/m$ on the real vector space is the orthogonal
projection onto the invariant subspace. The span of the image
of the integral trace kernel is the kernel of this real projection:
the image of the integral trace is finitely generated and tensoring
the exact kernel-image sequence with $\mathbf R$ is exact.
Apply the preceding quotient construction to this kernel. For every
input the full canonical-projection graph is singlefold, and the
height of the representative for trace value $Q$ satisfies
$$
 \log H_*(Q)=\frac{d}{m^2}\widehat h_{\mathcal L}(Q)+O(1).
$$
If the Galois group has a character $\chi$ valued in $\{1,-1\}$, the
same conclusions hold for the signed trace
$\operatorname{Tr}_\chi=\sum_\sigma\chi(\sigma)\sigma$. Indeed
$\operatorname{Tr}_\chi/m$ is the self-adjoint idempotent projecting
onto the $\chi$-eigenspace. For elliptic curves with the affine
$x$-coordinate height normalized by $h(x(P))=2\widehat h(P)+O(1)$,
the corresponding coefficient is $2d/m^2$.

## Sources

- Domenico Cantone and Eugenio G. Omodeo, *On the proof of the Diophantine singlefold-ness conjecture*. Lemma 2.1 supplies guarded singlefold comparisons, Appendix A.1 supplies rational arithmetic, and Theorems 7.3 and 7.5 supply the growth construction and the cyclic height quotient. [arXiv:2611.38234v1](https://arxiv.org/html/2611.38234v1)
- Joseph H. Silverman, *Canonical Heights on Abelian Varieties*. Theorem 3.20 gives finite generation and Theorems 5.2 and 5.4 give the bounded comparison with the Weil height and positivity on the real Mordell–Weil space. [2024 Arizona Winter School notes](https://swc-math.github.io/aws/2024/2024SilvermanNotes.pdf)

# Counting by cosets of a normal subgroup

We use dense trilinear forms on named spaces over $k=\mathbb F_q$ of characteristic $p$, input bit length $N$. In pencil notation a comparison is
$$
                     Y(fv)u=wX(v).
$$
The trilinear maps are $f,u,w^{-t}$. We allow any subset of their determinants to have prescribed nonzero values. Work on concise supports. At a mode with $a$ active and $s>0$ unused dimensions, the determinant on the support is free and the count multiplier is $q^{as}|\mathrm{GL}_s(k)|$, divided by $q-1$ if a determinant was specified. Compare zero tensors directly.

Use a unital matrix algebra $R$ on the first space, containing the ordinary source stabilizer projection, with an invertible reference $f_0$ such that all first maps lie in $f_0 R^\times$. For statements involving only rational groups it suffices to have these containments on rational points. For the estimates using dimension we require containment of the projection scheme. The full matrix algebra and the [two-object construction](../TensorComparisonByBlocksAndMarks/Geometry.md) are available on raw inputs. The latter omits field equations. If its preliminary test rejects we can return zero. For the two-object choice the dimension calculation uses
$$
       h=\dim R-\dim P,\qquad z\le h\le 2z
$$
where $P$ is the closed image of the reduced ordinary connected stabilizer over the algebraic closure in $R^\times$ and $z$ is the computable jet statistic of that reference.

**Theorem.** Over arbitrary explicit finite fields, the exact number of comparisons including zero takes
$$
             I^2\operatorname{poly}(N)\ \le\ q^{8h}\operatorname{poly}(N)
$$
time with complete finite-field polynomial factorizations, for the index $I$ defined below. The algorithm does not need projected stabilizer generators or its dimension. In particular a polynomial bound on $I$ gives exact counts in unambiguous polynomial time on the promised inputs, hence both decisions in $\mathsf{UP}\cap\mathsf{coUP}$. This applies if $h\log q=O(\log N)$. With polynomially bounded characteristic the polynomial-index result is deterministic polynomial time.

Here and below complete factorizations are encoded by uniquely sorted irreducible factors with multiplicities, verified by multiplication and irreducibility tests. Fix all arithmetic and basis choices. The factorization statements use the finite algebra and field routines in [projective slice comparison](../TensorComparisonBySliceRankAndSymmetry/Projective.md). See also [Rónyai on simple algebras](https://www.sciencedirect.com/science/article/pii/S074771710880017X) and [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18).

## 1. The index

Write $J=\operatorname{rad}R$, $R/J=\prod_i M_{m_i}(K_i)$ with finite extensions $K_i/k$, and $A=R^\times(k)$. Let $L$ be the first maps of the actual rational source stabilizer with the homogeneous determinant restrictions. Let
$$
    S=\{a\in A: \det_{K_i}(a_i)=1\text{ for every }i\},\qquad
    I=[S:S\cap L],
$$
where $a_i$ are the quotient matrices. Let $U_+,U_-$ be the inverse images of the upper and lower unitriangular products. In particular each includes $1+J$. The [unitriangular factorization theorem of Vavilov, Smolensky and Sury](https://arxiv.org/abs/1107.5414) gives
$$
                   S=U_+ U_- U_+ U_- .
$$
Apply their Theorem 1 over each field (stable rank one) in type $A$ and absorb the radical in the last factor. Size-one special linear groups are trivial.

For any $v\in A$ and either $U$ above,
$$
                 [U:U\cap vLv^{-1}]\le q^h .
$$
Indeed the algebraic version of $U$ is an affine space of the form one plus a nilpotent algebra. Its intersection with $vPv^{-1}$ has dimension at the identity at least $\dim U-h$. Its reduced identity component is a connected split unipotent group over $k$ with exactly $q^{\dim}$ rational points. The fixed-label kernel in the ordinary stabilizer is the unit group of the ordered pencil endomorphism algebra, smooth connected. By [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) every rational point of $P$ lifts. A lift of a unipotent first map can be raised to an exponent one modulo its order's $p$-part and zero modulo its prime-to-$p$ part. This leaves the label unchanged and kills all determinants. This is the intersection argument of [the triangular verifier](../TensorComparisonByBlocksAndMarks/Bruhat.md), with the determinant restriction included in $L$.

Now reduce a product in $S$ from right to left modulo $S\cap L$. If $v$ is the already selected suffix, take representatives for $U/(U\cap vLv^{-1})$ in the next factor. Indeed $utv=uv(v^{-1}tv)$ for $t$ in the intersection, with $v^{-1}tv\in S\cap L$ by normality of $S$. Each step costs at most $q^h$ choices. Thus $I\le q^{4h}$. No uniqueness of factorizations is needed.

## 2. Visiting the cosets exactly once

Generate $S$ by a polynomial list. Use elementary transvections with parameters in a prime-field basis of each $K_i$ and lift through the algebra quotient. For $1+J$ take one plus basis elements of the successive $J^a/J^{a+1}$ over the prime field. Generation follows by elimination and the additive maps on successive layers. No generators of entire extension-field multiplicative groups are needed.

Membership of $s\in S$ in $L$ is a prescribed-label pencil test. With the label fixed, solve ordinary ordered pencil equivalence by exchanging idempotents in the endomorphism algebra of the direct sum. The remaining determinant image comes from the fixed-label kernel. Its radical units have trivial determinants, and simple factors contribute norms of determinants raised to natural-module multiplicities, with an inverse for a dual. Test the resulting image by integer Smith operations and field powers. See [the fixed-label calculation](../TensorWitnessesAndEntropy/Bounds.md).

Starting with the identity traverse the graph of cosets $s(S\cap L)$ by left multiplication by generators. Equality is decided by the preceding membership test. Compare each new vertex to all previous ones, accounting for the square in the time bound. Stopping as soon as more than a prescribed polynomial number of cosets appear gives a total test for that index bound together with a default count on failure.

## 3. Counting all the remaining labels

In a Wedderburn–Malcev section take $T$ to be the units of the product of the diagonal algebras of the matrix factors. Then $A=TS$ and
$$
              |T\cap S|=\prod_i (|K_i|-1)^{m_i-1}.
$$
For every retained $s$ compute the number $c_s$ of actual comparisons having label in $f_0 T s$, with the original determinant conditions.

To do this apply [Theorem 3 on projective slices](../TensorComparisonBySliceRankAndSymmetry/Projective.md). Split the diagonal algebra geometrically into its primitive weight spaces. For each Frobenius orbit choose a basis of one space over its own field of definition and use the conjugate bases in the other spaces. Mark every basis line and the sum line of the first vector with each subsequent one in the same space. An invertible map preserving all marks individually acts by a scalar on each weight space. Frobenius compatibility says exactly that the resulting group is $T$. Use the preimages under $s$ as source marks and images under $f_0$ as target marks. The marks span after scalar extension, so the whole-pencil containment test in that theorem is automatic. The degrees of individual fields are polynomial. The theorem counts maps with these specified line images, even for many different field degrees.

The exact total is
$$
          \boxed{\displaystyle
           \frac{|S|}{I\,|T\cap S|}\sum_s c_s .}
$$
Indeed write $a=t s l$ with $l\in S\cap L$. Each $a\in A$ has exactly $|T\cap S|$ such decompositions since the representative for the second factor of $A=TS$ is uniquely determined after choosing the two factors. For each $l$ right multiplication by one of its homogeneous lifts bijects the fibers of actual comparisons over $f_0 t s$ and $f_0 t s l$. Thus the sum counts with the claimed correction. The order of $S$ is $q^{\dim J}\prod_i |\mathrm{SL}_{m_i}(K_i)|$.

This proof uses neither the general maximum-certificate theorem nor an extension of the basic label algorithm to arbitrary fields. By itself a quasipolynomial value of $I$ gives quasipolynomial running time. To bound the number of **polynomial-time** witnesses when the index is larger, see [the adaptive verifier](Uniform.md).

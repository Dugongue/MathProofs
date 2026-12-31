# Amplification on repetitions of just one absolute block

Write $h(Z)$ for the ordinary rational stabilizer order, $c(Z)$ for the number of Frobenius-fixed geometric components of that stabilizer, and $d(Z)$ for its geometric dimension. Let $N(Z)$ be the sum of the three dimensions. All logs in this note have base two.

## 1. Sufficient approximations

Fix an integer $B\ge1$ and rationals $0<\alpha<\epsilon<1$. Consider only inputs of the form
$$
                       Z=M^{\oplus t}, \qquad \log Q\ge N(Z)^B
$$
over fields of size $Q$, where $M$ is a single concise absolutely indecomposable three-tensor. The format, block and number of copies may vary. In fact it suffices to take **either** of two smaller families of blocks.

* Multiplication tensors of the split triangular algebras of Section 2. In particular the formats are cubes, and the Jacobson radical has cube zero.
* The ordinary encoding of [Components, Theorem 1](Components.md). All three pairwise adjoint algebras of the block are scalar, and its dimensions are consecutive with even middle dimension.

An estimate of a statistic $L$ means a polynomial-bit rational output by a polynomial-time verifier with exactly one accepting transcript on the stated inputs, satisfying
$$
       |\widehat L(Z)-L(Z)-\beta|\le N(Z)^{1-\epsilon}.
       \tag{1}
$$
Here $\beta$ can be any common offset for fixed field, dimensions of the block and number of copies. Use the same field presentation throughout a batch. There is no need to find $\beta$.

**Theorem 3.**

1. For unrestricted ordinary TI in $\mathsf{UP}\cap\mathsf{coUP}$ it suffices to have (1) on either family for $L=\log c$ alone. The same holds with $L=\log h$, or with $L=\log c+d/\lceil N^\alpha\rceil$. This assertion is independent of the full-order certificate construction.
2. Under the certificate results specified in Section 5, either $L=\log h$ or
$$
                        L=\log c+\frac{d}{\lceil N^\alpha\rceil}
                        \tag{2}
$$
suffices for total $\mathsf{FUP}$ computation of the exact comparison count with arbitrary specified determinants over **all** finite fields. This includes zero and gives both ordinary and special-linear TI in $\mathsf{UP}\cap\mathsf{coUP}$.

The sufficient approximation in (2) has no field-size weight. The proof recovers the dimension by changing the number of copies. No approximation algorithm for unrestricted inputs is asserted. Compare [Alternatives, Sections 7–8](../TensorComparisonBySliceRankAndSymmetry/Alternatives.md), where the approximation can be required on sums with two distinct block types.

## 2. A cubic format with a fixed center

Present any three-tensor as a bilinear map $T\colon U\times V\to W$ by dualizing the first two spaces. Dimensions are positive. Form the algebra
$$
 R_T=k e_1\oplus k e_2\oplus k e_3\oplus U_{12}\oplus V_{23}\oplus W_{13}.
$$
The diagonal idempotents are orthogonal, acting by row and column index. The only possible off-diagonal product is $uv=T(u,v)$. These rules are associative, since the indices match and any triple of off-diagonal elements has zero product. Let $J$ be the strictly upper part. This is the radical since $J^3=0$ and the quotient is split semisimple. Set $n=\dim J$.

Every algebra isomorphism between two such algebras respects the three labels modulo $J$. Indeed the directed support on $J/J^2$ contains the path $1\to2\to3$ with at most the shortcut $1\to3$. This determines the labels including for the zero tensor. For any resulting ordered triple of idempotents $f_i$ in the target put $a=\sum_i f_i e_i$. It is in $1+J$ and $a e_i=f_i a$. It is the unique such conjugator there since the diagonal centralizer intersects $1+J$ trivially. Fixing the three diagonal elements leaves just an isomorphism of the original bilinear maps on their three spaces.

Now take $M(T)$ to be the multiplication tensor of $R_T$. It is concise by the unit. An isotopy $C(xy)=A(x)B(y)$ has $l=A(1)$ and $r=B(1)$ units, since left multiplication by $l$ and right multiplication by $r$ are bijective. Then $x\mapsto l^{-1} C(x)r^{-1}$ is an algebra isomorphism, and conversely that isomorphism and the two units freely specify the isotopy. Thus ordinary equivalence is reflected and preserved. The centroid in bilinear notation consists of triples satisfying $D(xy)=E(x)y=xF(y)$. Substitution of the unit identifies it with the center, which is just $k$ by the diagonal idempotents and the two nonzero path spaces. This persists over the algebraic closure, proving absolute indecomposability by the projection test.

These parametrizations of geometric stabilizers are isomorphisms of reduced varieties defined over the field, by the explicit regular formulas and their inverses. The unit variety is a product of three multiplicative groups and an affine $n$-space. Consequently
$$
 h(M(T))=(Q-1)^6 Q^{3n} h(T),\quad
 c(M(T))=c(T),\quad d(M(T))=d(T)+3n+6.                \tag{3}
$$
Here and below $Q$ is the size of the current field. If using the second family, replace $M$ by the encoding in [Components](Components.md). The analogous corrections are $(Q-1)^2$, $1$ and $2$, respectively. Both encodings have format determined by input dimensions and the field alone.

## 3. Copying and calibration

For a concise tensor with scalar centroid over the algebraic closure, its $t$-fold sum has centroid precisely the diagonal product of $t$ scalars. Indeed moving an endomorphism from one slot to the other shows that its off-diagonal blocks vanish by conciseness, and gives a centroid element on each diagonal. The primitive idempotents are permuted by every comparison, so every such map is a permutation of the blocks and independent block comparisons. Each specified permutation gives a closed piece, also open since the list is finite. For $Z=M^{\oplus t}$ this proves
$$
   h(Z)=t! h(M)^t,\qquad c(Z)=t! c(M)^t,\qquad d(Z)=t d(M).
   \tag{4}
$$
Indeed all permutations are rational, and components of a product over the algebraic closure are products of components. We use this also on sums of two different absolute blocks, where only permutations matching the types are possible. If two blocks become equivalent geometrically but remain inequivalent rationally, no rational automorphism interchanges them. By Lang, every Frobenius-fixed component contains a rational automorphism, so in this case none of the extra pieces contributes to $c$.

For an arbitrary input $T$, put $m=N(M(T))$. Use the same field and the same format for the zero tensor $O$. Subtract the estimates for the $t$-fold sums of $M(T)$ and $M(O)$, then divide by $t$. This cancels the bias, all corrections in (3), and the factorial term. Add back the value for $O$ in the original format, whose group is the full ambient product, connected of dimension $a=\sum n_i^2$. The resulting approximation has error at most
$$
                      2 m^{1-\epsilon} t^{-\epsilon}
                      \tag{5}
$$
apart from any logarithmic rounding. Its target is respectively $\log h(T)$, $\log c(T)$ or
$$
                 \log c(T)+w_t d(T),\qquad
                 w_t=1/\lceil (mt)^\alpha\rceil .
$$
For (2) repeat at $Ct$ with a fixed positive integer $C$ satisfying $C^\alpha\ge4$. Then $w_{Ct}\le w_t/2$. Choose polynomial $t$ large enough that (5) at both sizes is below $w_t/128$. This is possible since $\epsilon>\alpha$ and $w_t\ge (mt)^{-\alpha}/2$. Subtract the results, divide by $w_t-w_{Ct}$ and round to the nearest integer. This recovers $d(T)$ exactly. Substitution gives $\log c(T)$ to error below $1/32$. For the single-statistic cases just choose $t$ with (5) below $1/128$. Any required logarithms of positive integers can be bounded to additional error below $1/256$ or below $w_t/256$ by comparing integer powers to powers of two with a polynomial-size denominator in the logarithmic grid. All exponents used this way can be polynomially bounded.

Choose the extension in [Theorem 1](Base.md) after fixing these sizes, large enough for **all** the calls to satisfy $\log Q\ge N(Z)^B$. Both encoding formats are polynomial. The first is field independent, and the second uses just the field-independent dimensions of Theorem 1 in Components. We can in addition require $Q\ge 256(n+1)$ for each original format. All exponents and bit lengths remain polynomial. The output transcripts can therefore be composed in fixed order with a unique accepting computation on every input.

## 4. Both answers for ordinary comparison

Take tensors $X,Y$ of matching format and form $U=M(X)$ and $V=M(Y)$ over the original field. Apply Section 3, using a **second** encoding, to the inputs
$$
                  U\oplus U,\qquad V\oplus V,\qquad U\oplus V
$$
over one common permitted extension. Choose the degree for all necessary formats including that of $X,Y$. By Theorem 1, $X,Y$ are equivalent there exactly when they are equivalent originally. For either $f=c$ or $f=h$, Section 3 gives
$$
       \frac{f(U\oplus U) f(V\oplus V)}{ f(U\oplus V)^2}
      =\begin{cases}
          1 &\text{if equivalent},\\
          4 &\text{otherwise}.
        \end{cases}
$$
In the equivalent case one can use a rational comparison to identify both copies. In the other case only blockwise automorphisms contribute. Logarithms estimated within $1/32$ distinguish the two cases by comparison with one. Even the dimension correction in (2) cancels at any single common copy number, since dimensions add for all three inputs. This proves part 1 independently of order certificates.

## 5. Exact orders and determinant conditions

For part 2 use the [full-order theorem](../TensorUniqueMaxima/FullOrder.md) with its [structural and frame dependencies](../TensorUniqueMaxima/Maximum.md), including [the structural preprint](https://hexagonmath.org/pdf/2612.11552v1), and the [successive determinant result](../DisconnectedStabilizersAndTensorComparison/counting.md). We need the following conclusions.

* Source records report divisors of the exact order. Exactly one reports the true order. At that order a positive comparison has one certificate, and no negative comparison has any. This applies also with determinant equations.
* From the exact current homogeneous order the order after imposing one more homogeneous determinant character equation has a unique polynomial-time transcript.

These are dependencies for part 2. Sections 2–4 do not establish them.

Apply Section 3 to the source alone. For (2), by [the connected order formula](Polynomial.md) with at most $n$ eigenvalue factors of modulus one,
$$
        (1-1/Q)^n
        \ \le\ \frac{h}{c Q^d}\ \le\ (1+1/Q)^n .
$$
Thus at $Q\ge256(n+1)$ the error from using $\log c + d\log Q$ for $\log h$ is less than $1/32$. Compute $d\log Q$ to additional error below $1/32$. For either statistic this gives $\log h$ within $1/8$. Require a source record with log order within $1/4$ of the estimate using log evaluation accurate within $1/32$. The full record passes and every proper divisor fails by the one-bit gap. The exact extension order so obtained descends by Theorem 1.

Obtain the ordinary comparison bit by Section 4. If negative, return zero. Otherwise apply the determinant procedure at the original field. At each step let $h_0$ be the current order and $h_1$ the new kernel order for character $\chi$. Put $s=h_0/h_1$. On the current nonempty comparison coset $\chi^s$ has one value $z$, since the homogeneous image is cyclic of order $s$. Guess $z$ and verify a comparison with the additional condition $\chi^s=z$ at order $h_0$. Its homogeneous group is unchanged, so precisely one guess and transcript work. The target $\chi=\delta$ is feasible exactly when $\delta^s=z$, by cyclicity of the field units. Return zero upon failure, or impose the target and continue with order $h_1$. The last order is the count. This proves part 2, with the same argument for any polynomial list of prescribed products of determinant powers. $\square$

## 6. Combining the two restrictions

**Corollary 4.** Instead of requiring (2) on repeated direct sums over very large fields, one can require (1) with (2) only on **individual** concise prime-field tensors with three consecutive dimensions, even middle dimension and scalar adjoints on all pairs. The bias may depend on the prime and the three dimensions. The same conclusion of Theorem 3 part 2 follows with the same dependencies.

**Proof.** For a source over $k$, choose one large extension $K$ as in Theorem 1 of Base, now requiring only $Q=|K|\ge256(n+1)$. Write $Q=p^f$. Restrict its diagram to the prime field and use [Components, Proposition 4 and Corollary 6](Components.md) for $t$ repetitions in one tensor $Z_t$. With $d$ the original dimension of the stabilizer and $c_K$ the fixed component count at $K$, one has
$$
        N(Z_t)=mt,\qquad d(Z_t)=2+tf d,\qquad c(Z_t)=c_K^t
$$
for a format-dependent polynomial $m$ independent of $t$. Restriction of scalars gives the factor $f$ on dimensions, and Frobenius cycles the conjugate factors so it introduces no such factor in the fixed component count.

Calibrate by the identical construction for the zero tensor. As in Section 3, after dividing by $t$ and adding back the known zero-tensor term one gets $\log c_K+w_t f d$ with error (5). At $t,Ct$ recover the integer $fd$ and approximate $\log c_K$. The field degree is known, so Section 5 now gives the exact ordinary order. Apply this to each of the three tensors of Section 4 to get the ordinary comparison bit from exact orders over their original field, then finish as in Section 5. This requires no large-field promise on the prime-field estimates. $\square$

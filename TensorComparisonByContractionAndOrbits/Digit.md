# One digit of a positive count

Write $k=\mathbb F_q$ and let $G$ be the product of the three GL groups or the three SL groups. For tensors of a common format put
$$
 A_G(X)=|\operatorname{Stab}_G(X)|,\qquad
 L_G(X,Y)=|\{g\in G:gX\in\{X,Y\}\}|.
$$
The braces denote a set, including when $X=Y$. Both integers are positive. For $m\ge1$ in unary define
$$
                         b_m(z)=\lfloor z/q^m\rfloor\bmod 2 .
$$
In odd characteristic this is quotient parity, which need not equal the parity of a single base-$q$ digit. In characteristic two it is an ordinary binary bit. See [Counting](Counting.md) for an exact binary path-count realization in every characteristic.

* **Family I** consists of concise tensors over prime fields with dimensions $D-1,D,D+1$ in a fixed slot order, $D$ even, and all three pairwise adjoint algebras scalar over the algebraic closure.
* **Family II** consists of concise tensors over arbitrary finite fields with all three dimensions prime to the characteristic and all three pairwise adjoint algebras scalar over the algebraic closure.

In both cases the tensors are absolutely indecomposable. A one-sided test may accept either the zero bit or the one bit, fixed throughout. It must have one accepting word for that value and none for the other on the promised domain. All tests needed below have $m$ at most the largest dimension, even when $q$ is included in binary.

## Theorem 1

1. Total $\mathsf{FUP}$ computation of ordinary stabilizer orders over arbitrary finite fields is equivalent to a one-sided test of $b_m(A_{\rm GL})$ on family I. A one-sided test of $b_m(A_{\rm SL})$ on family I also suffices. Either test gives unrestricted ordinary TI in $\mathsf{UP}\cap\mathsf{coUP}$.
2. Total $\mathsf{FUP}$ computation of **all SL comparison counts**, including zero, is equivalent to a one-sided test of $b_m(L_{\rm SL})$ on family II. This condition gives both unrestricted decisions in $\mathsf{UP}\cap\mathsf{coUP}$. The pairs needed for the sufficient direction arise from two identical-format diagrams by changing only the original bilinear map.

All the bit tests for a given answer are nonadaptive after uniquely verified field preparation. They use one common $m$ in each batch. Neither result invokes a full-order witness construction. Part 2 tests an allowed image set of size at most two. We do not infer it from a test restricted to SL stabilizers alone.

## 1. Recovering an integer without negative certificates

Suppose $1\le x<q^s$ and that queries can multiply $x$ by independently chosen factors $2$ and $q^a-1$, with polynomially many repetitions and polynomial $a$. The fixed denominator exponent can be any $m\ge2s$. Write $Q=q^m$.

**Odd characteristic.** For $j=1,\ldots,\lceil\log_2 Q\rceil$ take $z=2^j x$. Then
$$
     \left\lfloor (Q-1)z/Q\right\rfloor
           =z-1-\lfloor z/Q\rfloor .
$$
Indeed $Q\nmid z$ by coprimality and the size bound. As $z$ is even the two quotients have opposite parities. Thus one can recover $b_m(z)$ with a unique certificate by guessing which query takes the accepted value and attaching just its one-sided certificate. These bits are the initial fractional binary digits of $x/Q$. The corresponding half-open interval multiplied by $Q$ has length at most one, and determines $x$ uniquely.

**Even characteristic.** Write $q=2^e$ and put $B=es$, $R=em$. The two halves in
$$
                   y=(2^B-1)x=2^B(x-1)+(2^B-x)
$$
are bitwise complements on $B$ bits. For $0\le j<B$ query $b_m$ on $2^{R-B-j}y$ and $2^{R-j}y$. These exponents are nonnegative. Exactly one query has the accepted value and together they give bit $j$ of $x-1$. This handles all possible trailing zeroes, also when $x=1$.

The number of queries in either construction is $O(m\log q)$ and all exponents, formats and integer bit lengths used are polynomial. These are promise-preserving reductions on **all** query inputs, even on the side for which no certificate is attached.

## 2. Multiplying the count

We use the [diagram construction](../PrimeFieldsAndTensorStabilizerOrders/Components.md), specifically Theorems 1 and 2 and the restriction of scalars in Section 9. For clarity we describe the exact interfaces used here.

* A named diagram of linear and bilinear maps, with a fixed ground-field line, has an encoding in the consecutive format. Its SL comparisons are exactly diagram comparisons and its GL comparisons have two additional independent nonzero scalars. Ordinary comparison over an arbitrary finite field can first be put in a prime-field diagram by restriction of scalars and the loops for multiplication by a field generator. This preserves rational comparisons bijectively.
* For SL inputs over $k$ the second encoding gives a family II pair with exactly $(q-1)^2$ times the original rational SL comparison count. The additional diagram spaces in our applications are entered with their duals and evaluation maps. They have equal paired multiplicities and one vector parameter per member of each dual pair. Thus their determinant factors cancel in all three slots. The three imbalances of equations (5)–(8) of that construction are used only for the original spaces. The two free scalars renormalize those original maps and leave all the independent diagram factors unconstrained. For fixed format the construction uses common choices for the two inputs.

The two factors needed in Section 1 are automatic. For two use the multiplication of the split algebra $k\times k$, with automorphism group of order two, including in characteristic two. For $q^a-1$ use a space $\mathbb F_{q^a}$ with the linear loops for multiplication by its basis elements. Its automorphisms are precisely the nonzero field multipliers. Explicit extensions have a single polynomial arithmetic transcript by [the prime degree construction](../PrimeFieldsAndTensorStabilizerOrders/Base.md) and [the tower construction](../PrimeFieldsAndTensorStabilizerOrders/Polynomial.md). Disjoint named copies share only the fixed ground-field line, so their contributions multiply. Extra pinned lines with identity comparison can be added to ensure dimensions at least $m$.

In part 1 let $h$ be the original ordinary order. Apply Section 1 with $x=h$ for SL queries or $x=(p-1)^2 h$ for GL queries, where $p$ is the original characteristic and the **query field** has size $p$. The extra factors enter the prime-field diagram before its one compilation. For an original field of degree $f$ and dimensions $n_i$, $s=4+f\sum_i n_i^2$ suffices. The known factor divides out exactly.

To recover ordinary comparison from exact orders form the two ordinary prime-field encodings $U,V$ of common format. Each has scalar centroid, and
$$
           A_{\rm GL}(U\oplus V)=A_{\rm GL}(U)A_{\rm GL}(V)
                      (1+\mathbf 1_{U\simeq V}).
$$
Indeed the two centroid idempotents can be interchanged exactly on equivalence, and each permutation fiber has the same size. See [the direct sum argument](../PrimeFieldsAndTensorStabilizerOrders/Amplification.md). All three orders are instances of the order procedure. The queries for these three calls can be prepared together. The converse for ordinary orders is immediate by reading the bit of an exact answer.

In part 2 take $x=(q-1)^2 L_{\rm SL}(X,Y)$ and $s=5+\sum n_i^2$. The two-target count is the sum of the self-comparison count and, for distinct inputs, the cross-comparison count. The encoding preserves distinctness because the original bilinear map occurs in specified positions with its first argument ranging over an entire vector parameter. It therefore multiplies the two-target count by exactly the same factor as each individual count. Section 1 now gives $L_{\rm SL}(X,Y)$. With $Y=X$ it gives $A_{\rm SL}(X)$, so for distinct inputs subtraction recovers the exact comparison count. The reverse implication uses just addition. Both decision bits can be read from a total exact count. Ordinary comparison reduces to SL by the consecutive-format encoding of part 1. This proves the theorem. $\square$

**Scope.** For odd characteristic the integer digit test is a normalized threshold test. Its two complementary queries exploit that division by an odd integer has no dyadic tie at a nonzero input smaller than the denominator. For both characteristics the conclusion is a sufficient test requiring only **one side** of the indicated predicate. No polynomial-time one-sided algorithm for that predicate has been assumed in proving the reductions themselves.

## 3. No free choice of the digit

**Theorem 2.** All implications and equivalences of Theorem 1 remain valid if the only available test is for
$$
                     m=\left\lfloor D_{\max}^{1/12}\right\rfloor
$$
where $D_{\max}$ is the largest of the three tensor dimensions. Within each of the two complementary queries for a bit one may demand identical formats. In fact all digit queries for a single integer $x$ can have the same format.

**Proof.** We explain how to choose the sizes without feedback from the bit answers. Use $m$ as the construction parameter, chosen sufficiently large compared with $2s$, the original input length and, for family II, the numbers $b_i r_i,u_i$ in [the encoding, Section 7](../PrimeFieldsAndTensorStabilizerOrders/Components.md). Those numbers depend on the original field and dimensions alone. We will choose the final shape so its digit index is exactly this $m$.

The batches of Section 1 require $O(m^2)$ extra two-dimensional algebras and at most one extension space of dimension at most $m$ per diagram. The number of spaces and number of arrows, including duality data and the loops, are each $O(m^2)$, and all dimensions are $O(m)$. The number of reserved placements of vector parameters and diagram arrows in the encoding is $O(m^3)$, including possible determinant imbalances. These are deliberately loose bounds. Compute all preliminary multiplicities using the largest counts needed in the batch or size each diagram separately.

For family I use the multiplicities of Section 6 of the encoding. The paired lists can have lengths $O(m^3)$, using distinct values for the different pairs. Hence their total row dimension is $O(m^6)$. A pinned two-dimensional type of multiplicity $O(m^6)$ suffices to make the provisional difference $C$ positive while exceeding the old list lengths. The resulting $C$ is $O(m^6)$. The added $C+1$ scalar parameters require $O(m^7)$ placements only on the ground-field type. Its multiplicity is still free beyond the placement and separation bounds. Take the middle dimension $D$ to be the first even integer at least $m^{12}$, by increasing this multiplicity. Then $m^{12}\le D+1<(m+1)^{12}$ for large $m$.

For family II use Section 7 of the encoding. The old paired lengths can be $O(m^4)$, allowing separation and the imbalances, so their total contribution is $O(m^7)$. The largest dimension is $M=s' b_2 r_2$ in the notation of equation (6) there, writing $s'$ for the freely chosen scale prime to the characteristic. Take the smallest such positive scale with $M\ge m^{12}$. Then $M<m^{12}+2b_2r_2$ since at most one of two consecutive scales is divisible by the characteristic. The other dimensions are fixed by the same scale. The formulas for the pinned and ground-field multiplicities and extra columns in that proof have fixed positive margins of order $M$ beyond the required separations and capacity inequalities, apart from the $O(m^7)$ contributions just bounded. Thus all choices are valid for large $m$, and $M<(m+1)^{12}$.

In either case one can double $m$ until all explicit format inequalities hold, before requesting any bits. The bounds above ensure polynomial termination. The shape depends only on the preliminary bounds and the original format. This proves Theorem 2. $\square$

# One exact order against exponentially larger multiples

We give a one-sided criterion for extracting the full stabilizer record. It asks for just one prescribed integer per field and format. The only other promised orders exceed this integer by a factor of at least $2^{D^{1-\epsilon}}$, where $D$ is the middle dimension. The verification problem on this promise remains open.

Use dense rational three-tensors over explicitly presented finite fields. Write $W_s(p)=|\mathrm{GL}_s(p)|$ and fix $0<\epsilon<1$. Choose fixed positive integers $c,t$ sufficiently large as in Section 2. Use only prime-field tensors of dimensions $D-1,D,D+1$ in a fixed order, with
$$
              s\text{ even},\qquad D=s^{c+t},\qquad r=s^t .
$$
Require conciseness and scalar pairwise adjoint algebras even over the algebraic closure. Choose either GL or SL once for the test. Put $\kappa=(p-1)^2$ for GL and $\kappa=1$ for SL. Let $J$ be the rational stabilizer order for that choice. The test has just two promised cases,

$$
\begin{array}{ll}
 \text{accept} & J=\kappa W_s(p)^r,\\
 \text{reject} & J=\kappa W_s(p)^r b^r,\quad b\mid W_s(p),\quad b\ge2 .
\end{array}                                                     \tag{1}
$$

Neither $b$ nor $s$ is supplied. The latter is determined by the format. We may require $s$ larger than a fixed constant and $s\ge\lceil\log_2 p\rceil$.

**Theorem 1.** Assume the ordinary source-record conclusion of [Full order](../TensorUniqueMaxima/FullOrder.md). For each tensor of ordinary rational stabilizer order $h$, polynomially verified records report divisors $u\mid h$ and exactly one reports $h$. Then the following are equivalent.

1. Exact ordinary rational stabilizer orders on all finite-field three-tensors are computable in total $\mathsf{FUP}$.
2. The accepting side of (1) for GL has a promise $\mathsf{UP}$ verifier.

The corresponding SL test also suffices for 1. Only a single positive verification of (1) is needed per proposed record. In particular **a negative answer certificate to (1) is unnecessary**. With the additional comparison and determinant dependencies of Section 3, either test suffices for total $\mathsf{FUP}$ counts with simultaneous determinant specifications and hence both unrestricted decisions in $\mathsf{UP}\cap\mathsf{coUP}$.

The divisor and uniqueness properties are stronger than the definition of $M$. No step uses an oracle for testing whether a given witness is optimal.

## 1. Calibration

Use the [diagram encoding, Sections 2–6 and 9](../PrimeFieldsAndTensorStabilizerOrders/Components.md) and the [complementary factors from the proper-power construction](../PrimeFieldsAndTensorStabilizerOrders/Powers.md). Here are the ingredients and the parameter choices.

Given a tensor over $\mathbb F_{p^f}$ of dimensions $n_i$, write its bilinear presentation over the prime field and place loops for multiplication by a field generator on each of the three spaces. This enforces precisely the original linearity and leaves the ordinary rational order $h$ unchanged. Dual spaces, when needed, use evaluation pairings. Choose even $s$ greater than the input bit length and $f\sum n_i+2$, above the fixed construction cutoff. Take it linear in the sum of these bounds. Then $h\mid W_s(p)$ by faithful direct sum on the original restricted spaces, padding by the identity.

For any $u\mid W_s(p)$ adjoin independent named spaces with automorphism order $W_s(p)/u$. To see uniformity, use
$$
               W_s(p)=p^{\binom s2}\prod_{i=1}^s(p^i-1).
$$
Split the characteristic part into factors $p$. Take gcds of the remaining desired integer with consecutive factors, dividing each gcd out. This exhausts the desired integer by valuations. Realize a factor $p$ by the two-dimensional group fixing the first vector and second coordinate functional. For a divisor $v>1$ of $p^i-1$, on a copy of $\mathbb F_{p^i}$ use linear loops for all basis multiplications. The maps commuting with them are multiplications by $z\ne0$. By field multiplication arrows along a binary addition chain for $v$, force the actions on successive copies to be multiplication by the corresponding powers of $z$. Surjectivity of multiplication forces every auxiliary map uniquely. Pin one at the last copy, giving precisely $v$ choices. Omit factors one. These diagrams share only a fixed ground line. Sorted factorizations and the [prime-degree tower procedure](../PrimeFieldsAndTensorStabilizerOrders/Polynomial.md) give one arithmetic transcript for constructing the auxiliary fields. All calculations have polynomial bit cost in $s$.

The resulting diagram has order $W_s(p) h/u$. Apply the independent repetition construction of Proposition 4 of the diagram encoding. It realizes $r$ independent copies in a **single** concise scalar-adjoint tensor, giving
$$
                      J=\kappa W_s(p)^r(h/u)^r .                  \tag{2}
$$
There is no permutation factor. The common scalar and the ordered path joining the copies in that construction keep the two free scalars global and fix the copies in order.

## 2. One target, determined by dimensions

The diagram size and all its coefficient bit lengths are polynomial in $s$ uniformly in the guess $u$. In the cited encoding the preliminary middle size per copy is bounded by a fixed polynomial in those dimensions, numbers of arrows and parameters, independently of $r$. Sections 6 and 9 leave the multiplicity of the fixed ground line free above the separation and capacity bounds. Increasing that multiplicity by one increases the row dimension per copy by one and leaves the preliminary difference $C$ of that construction unchanged. Reserve two endpoints for the inter-copy path before choosing the final size. Thus we may fix an integer $c$ large enough to use **exactly** $s^c$ as the even row dimension per copy for every guess. This choice is made once from the polynomial bounds. Choose $t$ so that $t\ge(1-\epsilon)(c+t)$. Then $r\ge D^{1-\epsilon}$ and the construction remains polynomial for fixed $\epsilon$.

Guess a source record. A passing one has $u\mid h$, so (2) lies in the promise even on every incorrect passing guess. If $u<h$ its integer quotient $b=h/u$ is at least two and divides $W_s(p)$. Only the unique full record reaches the accepting side. The one positive test has precisely one witness and every arithmetic step has a unique encoding. Return $u$. This proves sufficiency. Conversely a total unambiguous ordinary order computation tests equality for GL by direct integer comparison, proving necessity for that choice.

**Variant without any maximum-record assumption.** Replace the negative promise in (1) by
$$
        J=\kappa W_s(p)^r (a/b)^r,\qquad
        a,b\mid W_s(p),\qquad a\ne b .
$$
Guess any canonically encoded divisor $u$ of $W_s(p)$ in place of a record. The same proof works with $a=h,b=u$. There is a unique correct guess. The GL equivalence now uses no record hypothesis. All unequal cases have a prime valuation differing from the designated value by at least $r$, but they need not be larger in ordinary size. This distinction is precisely where the record property helps.

## 3. What exact ordinary orders buy

For ordinary comparison use the diagram construction on the two inputs to obtain concise scalar-centroid tensors $X,Y$ preserving ordinary equivalence. By the centroid splitting argument in [Amplification, Section 4](../PrimeFieldsAndTensorStabilizerOrders/Amplification.md),
$$
 \frac{|\operatorname{Aut}(X\oplus Y)|}
      {|\operatorname{Aut}(X)|\,|\operatorname{Aut}(Y)|}
                  =1+\mathbf1_{X\simeq Y}.
$$
Indeed the centroid has two primitive idempotents. Off-block entries of a centroid map vanish by conciseness, by testing mixed slots. The block stabilizer is the direct product, and exchange is possible exactly on equivalence. Three ordinary orders suffice. This consequence of exact orders uses no comparison records.

For determinant counts we specify the extra inputs. Use [full-order comparison records](../TensorUniqueMaxima/FullOrder.md) for all intermediate determinant restrictions and [successive characters, Theorem 2](../DisconnectedStabilizersAndTensorComparison/counting.md). These use the structural and frame arguments described in [the proof map](../TensorUniqueMaxima/README.md), including the [preliminary structural manuscript](https://hexagonmath.org/2612.11552v1). The second result gives the homogeneous kernel order $h'$ of one more character $\chi$ from the current full homogeneous order $h_0$, with one transcript. We do not infer that result from $M$.

If ordinary comparison fails, output zero. Otherwise the current comparison set is a nonempty coset and the homogeneous character image has order $e=h_0/h'$. The value of $\chi^e$ is constant on this coset. Guess its value and require a comparison record at order $h_0$ with that equation. The homogeneous order stays $h_0$ because the equation is trivial on the homogeneous group. Exactly one value and record work. A target $\chi=\delta$ is attainable precisely when $\delta^e$ equals this value, by cyclicity of the field units. Return zero on failure, or impose the condition and continue with order $h'$. The last order is the exact count. Every completed computation has exactly one transcript even at a zero result.

This is an unambiguous counting implication. It gives no implementation of the size test from ordinary TI decision queries.

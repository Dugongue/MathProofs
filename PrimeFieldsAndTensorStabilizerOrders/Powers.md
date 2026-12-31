# One-sided arithmetic tests on prime-field stabilizers

Call an integer a proper power if it is $b^j$ with integers $b,j\ge2$. Consider dense prime-field tensors with the following restrictions.

* The dimensions are $D-1,D,D+1$ in a fixed order, with $D$ even.
* The tensor is concise, and its three pairwise adjoint algebras over the algebraic closure are scalar.

In particular every input is absolutely indecomposable. Choose once and for all either ordinary or special-linear **rational stabilizer order** as the tested integer. In the following theorems a promise $\mathsf{UP}$ test means a polynomial verifier with one accepting word on positive promised inputs and none on negative promised inputs. No short argument for a negative answer is assumed.

## Theorem 1. Exact orders from recognizing proper powers

The following are equivalent.

1. The exact ordinary stabilizer order for unrestricted three-tensors over finite fields is in total $\mathsf{FUP}$.
2. On the restricted inputs above, recognizing that the tested integer is a proper power is in promise $\mathsf{UP}$ **for the ordinary choice of integer**.

For the special-linear choice, condition 2 still implies condition 1. In fact the sufficient direction for either choice needs the verifier only on tensors for which the gcd of the prime exponents in the order is **one or a prime**, and the order exceeds one. For any fixed bound on the original characteristic the sufficient direction may be restricted further to outputs with constant finite special-linear stabilizers and ordinary stabilizers that are products of such groups with the scalar torus.

This theorem uses no full-order certificate theorem. The proof converts every possible claimed order into one tensor and ensures that **only** the correct claim produces a proper power. Thus uniqueness at the arithmetic test, even just on its positive side, gives uniqueness for computing an integer.

### Realizing complementary factors

We use named diagrams of linear and bilinear maps over $\mathbb F_p$, with a fixed ground-field line as in [Components, Sections 2–6](Components.md). Disjoint diagrams sharing only the fixed line have product automorphism groups. The compilation there realizes the diagram group as the special-linear stabilizer and adds precisely two free scalar factors for the ordinary stabilizer. Here are three elementary constructions of rational group orders.

1. Realize $p$ on a two-dimensional space by fixing the first basis vector and the second coordinate functional. The maps are exactly the upper unitriangular matrices.
2. For $v\mid p^i-1$ realize $v$ in size polynomial in $i,\log p$. Use $E=\mathbb F_{p^i}$ as a based prime-field vector space. Put all multiplication-by-basis-element loops on a copy $L$ of $E$. Its automorphisms are just multiplication by $z\in E^\times$. For a binary addition chain for $v$, use a separate copy for each new exponent, with bilinear arrows given by multiplication in $E$ from the two earlier copies. Surjectivity forces the new action to be multiplication by the corresponding power of $z$. At the last copy pin the vector $1$. The resulting condition is $z^v=1$, giving exactly $v$ choices. Factors one may be omitted. The field models have unique polynomial transcripts by the tower construction in [Polynomial, Section 3](Polynomial.md).
3. Realize a polynomial-size integer $s$ as a group order by taking the split coordinate algebra $\mathbb F_p^s$ with its multiplication and the linear loop cyclically shifting the coordinates. Algebra automorphisms permute the primitive idempotents. The centralizer of the shift consists of its powers. In particular this realizes two in every characteristic.

Consequently for
$$
      W=|\mathrm{GL}_m(p)|=p^{\binom m2}\prod_{i=1}^m(p^i-1)
$$
one can realize any given divisor $v$ of $W^r$ in size polynomial in $m,r,\log p$. List the displayed factors with repetitions, splitting off copies of $p$. At each take the gcd with the remaining target and divide it out. The divisor promise guarantees exhaustion, as seen one prime at a time. This requires no factorization of $W$ or $v$.

### Isolating the correct order

Over $k=\mathbb F_{p^f}$ take an arbitrary source with dimensions $n_i$. Use the prime-field diagram in [Components, Section 9](Components.md), keeping the original rational automorphisms by the loops for field multiplication. Write $h$ for their unknown order. Let $\kappa$ be $1$ for an SL test or $(p-1)^2$ for a GL test. With $m=f\sum n_i+2$ we have
$$
                               \kappa h\mid W.
$$
Indeed the group acts faithfully on the direct sum of the restricted spaces, with two extra coordinates for the possible independent scalars.

Choose primes $r>\log_2 W$ and $s\nmid W$. Both can be polynomially bounded and found by trial division of small candidates and divisibility testing against $W$. This follows from elementary prime counting since $W$ has at most $\log_2 W$ distinct prime factors. Guess one positive integer $u$ with $\kappa u\mid W$, in canonical encoding. Adjoin independent diagrams of total order
$$
                      s^r\frac{W^r}{\kappa u}
$$
using the preceding constructions. Compile the whole diagram once. The tested integer is
$$
                        J=(s W)^r\, h/u .
$$
Since $s\nmid W$, its valuation at $s$ is exactly $r$. Any proper power exponent must divide $r$, so can only be $r$. At every other prime the valuations of $h$ and $u$ differ by strictly less than $r$ in absolute value. The difference is divisible by $r$ precisely when zero. Thus $J$ is a proper power precisely when $h=u$, with the claimed promise also on **every wrong guess**. All choices up to the final test are deterministic or have a single arithmetic transcript once the guess is fixed. This gives total $\mathsf{FUP}$.

For bounded characteristic use the rationality constraints of [Components, Section 8](Components.md) on the entire prime-field diagram before compilation. This preserves its rational group and makes it constant finite over the algebraic closure. In the other direction, given condition 1, proper powers of the ordinary order can be recognized after its unique computation by testing integer roots through the bit length. This proves Theorem 1. $\square$

## Theorem 2. Squares suffice for ordinary decision

For unrestricted ordinary TI in $\mathsf{UP}\cap\mathsf{coUP}$ it suffices that **one** of the following tests be in promise $\mathsf{UP}$ on the same restricted prime-field formats.

* The tested rational order is a square.
* The number of Frobenius-fixed geometric components of the tested group is a square.

The promise for either statistic can be narrowed to **a positive square or twice a positive square**, and in either test one may reverse the accepted side. The reductions give the same square class simultaneously for the ordinary and special-linear versions of both statistics.

**Proof.** Take the input pair to concise prime-field tensors $X,Y$ with scalar centroid by [Components, Sections 6 and 9](Components.md). They are equivalent under ordinary comparison over the prime field exactly for a positive original answer. For either ordinary statistic $a$ on this intermediate pair we have
$$
      a(X\oplus Y)=(1+\delta)a(X)a(Y),
      \qquad \delta=\mathbf 1_{X\simeq Y}.
$$
As in [Amplification, Section 3](Amplification.md), every automorphism permutes the centroid idempotents, and the additional permutation contributes exactly when a rational comparison exists. A geometrically available permutation without a rational lift contributes no fixed component by Lang.

Use independent named diagrams of the three tensors $X,Y,X\oplus Y$. Add, optionally, the split two-coordinate algebra with shift above, then compile the diagram once. The additional group of order two is constant étale even in characteristic two, since the automorphism group of a split étale algebra on two coordinates is the constant permutation group. Its two primitive idempotents can only permute over a local algebra. Thus for $b=0,1$ according to the option taken, the two output statistics on the SL side are
$$
                     2^b (1+\delta)\big(a(X)a(Y)\big)^2.
$$
For GL the order acquires the square $(p-1)^2$ and the component statistic is unchanged. Hence the two choices of $b$ give opposite answers, and applying the one-sided verifier to the appropriate output verifies either answer to the original comparison. $\square$

## Consequences for determinant tests

Theorem 1 gives the ordinary comparison bit without further assumptions. Apply the resulting order computation to $X,Y,X\oplus Y$ in Theorem 2 and use the exact ratio. In particular a one-sided proper-power test supplies the hypotheses on ordinary decisions in [Transfer](Transfer.md).

With the full-order and successive determinant results specified in [Amplification, Section 5](Amplification.md), Theorem 1 gives total $\mathsf{FUP}$ counts with prescribed determinants, hence $\mathsf{TI},\mathsf{TI}_{\rm SL}\in\mathsf{UP}\cap\mathsf{coUP}$. Indeed the starting ordinary order and the ordinary comparison bit have just been obtained. The reverse implication from total exact comparison counts to the one-sided tests on rational orders follows by self-comparison. No verifier for the arithmetic predicates on all the required inputs is given here.

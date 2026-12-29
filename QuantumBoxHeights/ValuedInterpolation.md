# Interpolation of tensor spectral values over valued fields

Let $K$ be a field with a nonarchimedean absolute value, possibly trivial. Fix a finite set of $d\ge2$ legs and $r>0$. Tensors are finite dimensional. A **normalized point** here is a nonnegative function $f$ on tensors over $K$ with the following properties.

* It is additive under direct sum and multiplicative under grouped tensor product, with $f(0)=0$ and $f(1)=1$.
* On scalar tensors $f(c)=|c|^{1/r}$.
* It is monotone for local maps over the valuation ring.

For trivial absolute value these are the ordinary tensor spectral points, independent of $r$. For a product of local linear maps $M=\bigotimes_i M_i$ put $b(M)=\prod_i\|M_i\|^{1/r}$, using maximum entry norms. Then
$$
 f(MT)\le b(M) f(T).
$$
Indeed factor out a largest entry on every nonzero leg map. Also $f$ is subadditive under ordinary sums by folding direct sums using integral maps. It takes the size-$m$ shared diagonal $\Delta_m$ to $m$, and $f(T)\ge\|T\|^{1/r}$ by entry selection.

## 1. A criterion with exact values and upper bounds

Specify any family of nonzero tensors with prescribed positive values and any second family with prescribed positive upper bounds. Include all $\Delta_m$ among the exact data with value $m$. Lists may be infinite. A word is a finite grouped product of listed tensors, with the empty word equal to the unit. Write $w(A)$ for the product of the numbers attached to its letters. Call a word exact if all its letters have exact prescriptions, and allow mixed words to use both families. We retain the word when evaluating $w$, even if two distinct words represent the same tensor.

**Interpolation theorem.** A normalized point meeting all the prescriptions exists if and only if every **finite** identity of tensors over $K$ of the form
$$
 A=\sum_j M_j B_j
 \qquad(A\text{ exact},\ B_j\text{ mixed})
$$
satisfies
$$
 w(A)\le\sum_j b(M_j) w(B_j).\tag{1}
$$
The $M_j$ are arbitrary products of local maps with the indicated source and target shapes.

Moreover, under this criterion the largest possible value at any additional nonzero tensor $T$ is
$$
 \boxed{\displaystyle
 \max_f f(T)=
 \inf_{n,A,(M_j,B_j)}
 \left(\frac{\sum_j b(M_j) w(B_j)}{w(A)}\right)^{1/n}
 },\tag{2}
$$
using $n\ge1$, exact $A$, mixed $B_j$ and
$$
 T^{\boxtimes n}\boxtimes A=\sum_j M_j B_j .
$$
Here $\boxtimes$ denotes the grouped product. This is a finite-identity criterion, without an assertion of a bounded word length or a decision procedure.

Thus failure of simultaneous upper bounds on an arbitrary list admits a single strict witness (1). For prescribing a range $f(T)\le c$ on one additional tensor, the least possible cap is the threshold at which all the corresponding inequalities hold. Each one has a constant left side and a polynomial with nonnegative coefficients in $c$ on the right, because $T$ is added only to the upper-bound family.

The proof uses the idea of pinning multipliers as in the anonymous project *gln*, [logarithmic bounds](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/LogBounds.lean). Here the starting costs are finite sums of norms of maps, and the argument works directly over a field. Section 4 explains the exact relation to the source's height-restricted comparisons.

## 2. From identities to a function on all tensors

Necessity of (1) and the upper bound in (2) follow directly from the properties of a normalized point. Assume (1). Define
$$
 p(X)=\inf_{X=\sum_j M_j B_j}\sum_j b(M_j) w(B_j)
$$
over mixed words $B_j$. It is finite by entry expansion from the scalar unit. It equals $w$ on exact words and is bounded above by $w$ on mixed words. In particular $p(1)=1$. We use the following properties:
$$
 \begin{aligned}
 p(MX)&\le b(M)p(X),\\
 p(X+Y)&\le p(X)+p(Y),\\
 p(X\boxtimes Y)&\le p(X)p(Y).
 \end{aligned}\tag{3}
$$
The second concerns an ordinary sum of tensors of matching dimensions. These inequalities follow by composition, concatenation and distributive expansion respectively, using that entry norms are submultiplicative under matrix composition and multiplicative on Kronecker products. Scalar homogeneity follows using a scalar map and its inverse. We have $p(0)=0$ and $p(X)\ge\|X\|^{1/r}$ by entry selection and normalization.

Suppress $\boxtimes$ for the rest of the proof. Set
$$
 q(X)=\inf_{A\ {\rm exact}}\frac{p(XA)}{w(A)}.
$$
This function is at most $p$, equals $w$ on exact words and retains (3). For submultiplicativity take the product of two auxiliary words. For ordinary subadditivity one common auxiliary word suffices, since replacing either choice by their product can only decrease its ratio by submultiplicativity. Moreover
$$
 q(XA)=q(X)w(A)\qquad(A\text{ exact}).
$$
The upper bound is submultiplicativity, and the lower bound follows by appending $A$ to each auxiliary word in the infimum for $q(XA)$. We call this equality calibration at $A$.

## 3. Multiplicativity and attainment

For any normalized function $q$ as above satisfying (3), put
$$
 q_\infty(X)=\lim_{n\to\infty}q(X^n)^{1/n}=\inf_{n\ge1}q(X^n)^{1/n}.
$$
This exists by submultiplicativity and is at most $q$. It still satisfies (3). The only point requiring explanation is ordinary subadditivity. For $a>q_\infty(X),b>q_\infty(Y)$ we have $q(X^n)\le C a^n$ and $q(Y^n)\le C b^n$ for every $n\ge0$. Expand $(X+Y)^n$ and use (3), noting that reordering factors is an integral invertible change on each leg. This bounds its cost by $C^2(a+b)^n$. Take roots and then infima. Existing calibrations and their values persist. In particular $q_\infty(T)$ for the function in Section 2 is exactly the right side of (2). The new function has exact powers, meaning $q_\infty(X^n)=q_\infty(X)^n$.

For any function $u$ normalized at the unit, satisfying (3) and having exact powers, and any nonzero $T$, the limit
$$
 u_T(X)=\lim_{n\to\infty}u(XT^n)/u(T)^n
$$
exists by decreasing ratios. The denominator is positive by entry selection. This function is at most $u$, normalized by exact powers and still satisfies (3). For the product inequality use $u(XYT^{2n})\le u(XT^n)u(YT^n)$. It retains every existing calibration and value there, and is also calibrated at $T$ with value $u(T)$ by shifting the index by one.

Apply this step to $u=q_\infty$ from Section 2. Among nonnegative functions below $u_T$ satisfying (3) and calibrated at the specified exact values and at $T$ with value $u(T)$, choose a pointwise minimal one. This exists by Zorn's lemma since the pointwise infimum of a descending chain still satisfies (3) and the calibrations. For sums or products one can approximate both infima simultaneously along the chain. By minimality the regularization and then the pinning step at any nonzero tensor must leave the minimal function unchanged. It is therefore multiplicative.

It remains to see that this function $f$ is additive for direct sums. It takes shared diagonals to their sizes by the exact prescriptions. The ordinary sum inequality and embedding the summands by zeros give $f(X\oplus Y)\le f(X)+f(Y)$. In the $n$th power select the summands having $j$ copies of $X$. This gives $\binom nj$ copies of $X^jY^{n-j}$, their direct sum being the product with the diagonal of this size. Thus $f(X\oplus Y)^n$ dominates each term of the binomial expansion of $(f(X)+f(Y))^n$, so dominates their sum divided by $n+1$. Taking roots proves additivity and completes (1)–(2). $\square$

## 4. Weighted box spectra

We use the definitions and sparse testing lemma in [Extending weighted box functionals](ExtendingBoxFunctionals.md). They refer to the [hull comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean) and [functionals](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean) of *gln*.

Let $O$ be a subring of $K$ with fraction field $K$. Use a ring seminorm $h$ for height with $h(1)\le1$. Suppose there is a constant $C$ such that every finite subset of $K$ can be multiplied by a single nonzero scalar into elements of $O$ of height at most $C$. This holds for bounded $h$ or if some nonzero element has height less than one. It also holds for a field whose height is the maximum of one on nonzero elements and an absolute value, by scaling our finite set by the reciprocal of an element of largest absolute value.

**Correspondence.** The weighted box functionals $F$ on $O$ with $F(\Delta_2)=2^r$ are precisely the restrictions of $f^r$ for the normalized points just defined, with $f$ unique.

We recall the normalization argument of [Weighted box functionals on a sharp triangle equality, Section 2](../WeightedBoxSpectra/TriangleEquality.md#2-integral-maps-normalization-and-edge-values). It works in any arity. A weighted box functional has the scalar rule $F(c)=|c|$, so it extends uniquely by homogeneity to tensors over $K$ by clearing denominators. Every integral linear restriction between tensors over $O$ gives equal-charge comparison. This uses the expansion into polynomially many zero-one answers at powers, as in [First-order obstructions, Section 1](ResidueGap2.md#1-the-weighted-comparison), even if the matrices have entries in $K$ outside $O$. Thus the extension is monotone for integral linear maps by clearing a common denominator of the tensors. Comparing powers of diagonals to consecutive powers of two gives $F(\Delta_j)=j^r$ for $j\ge1$.

For an ordinary sum of $l$ tensors $X_i$ one has $F(\sum_i X_i)\le l^r\max_i F(X_i)$. Indeed clear a common denominator and take the competing collection of the tensors $X_i\Delta_l$ with common charge the logarithm of the right side, excluding the immediate all-zero case. At power $k$, group the terms in the expansion of the sum by counts of each letter. For each group the shared diagonal labels of size $l^k$ can index the words in that group, with unused labels suppressed. Permuting product coordinates according to the common label in every local selection gives the sum of that group's answers in a single answer from the corresponding product of competitors. The number of groups is polynomial in $k$ and the ultrametric inequality applies to every test. This proves the weak sum bound.

Taking $f=F^{1/r}$, the direct sum binomial argument of Section 3 now gives both bounds. The largest binomial term is a lower bound by selection. The upper bound is at most $n+1$ times the largest binomial term by the weak sum bound applied to the $n+1$ groups. Hence $f$ is a normalized point. This necessity did not use the additional height hypothesis.

Conversely let $f$ be a normalized point. Suppose $(T,x)$ is compared to a collection with $f(Q)^r\le e^y$ for its priced members $(Q,y)$. Use the coordinate experiment at length $n=N$, with singleton answers giving $T^n$. At tolerance $0<\epsilon<1$ there are for all large $n$ at most $e^{\epsilon n}$ competing answers $R_j$, local zero-one images of products of total charges $y_j$. Every test over $O$ of total height at most $e^n$ satisfies
$$
 |\phi T^n|\le\max_j e^{nx+\epsilon n-y_j}|\phi R_j|.
$$

A violation over $K$ could be witnessed with at most $e^{\epsilon n}+1$ nonzero coordinates by row-basis selection as in the cited sparse test argument. Scale these at once into $O$ with individual heights at most $C$. This is an allowed test for all large $n$. Thus the inequality holds over $K$. The weighted determinant argument in [Section 3 of that note](ExtendingBoxFunctionals.md#3-restriction-of-functionals) gives
$$
 T^n=\sum_j c_j R_j,\qquad |c_j|\le e^{nx+\epsilon n-y_j}.
$$
It follows that
$$
 f(T)^n\le\sum_j |c_j|^{1/r} f(R_j)
 \le e^{\epsilon n}e^{(nx+\epsilon n)/r}.
$$
Taking roots and letting $\epsilon$ decrease to zero proves the comparison. Exact box simulation gives the same conclusion at equal charges, so the functions descend to the simulation classes. This proves the correspondence.

## 5. Independence of the ambient field

For data defined over $K$, criterion (1) has the same answer over **every** isometric extension $L$. Indeed existence over $L$ implies existence over $K$ by restriction. In the opposite direction use the correspondence for the two fields with height zero, and apply the extension theorem in [Extending weighted box functionals](ExtendingBoxFunctionals.md). Hence all valued normalized points lift. In particular every finite strict inequality violating (1) over the extension implies some finite strict violation over the original field.

Here is a direct algebraic proof of the last implication. Suppose
$$
 A=\sum_{j=1}^l M_j B_j,\qquad
 w(A)>\sum_j b(M_j)w(B_j)
$$
over $L$. Expand the $n$th power into words of maps. For each word, on each leg, all entries are monomials of degree $n$ in a fixed finite set of elements of $L$. Thus by Section 1 of [Exact integral descent](IntegralDescent.md) the map on this leg is a sum of polynomially many integral maps over $K$ multiplied by scalar entries of that map over $L$. These scalar entries have absolute values bounded by the product of the original leg norms in the word.

Expand across legs and apply a single $K$-linear functional fixing one and nonincreasing on the absolute values of **all** scalar products appearing in this finite expansion. Such a functional is given by the weighted maximal-minor argument in the cited section. Since the tensors themselves are over $K$, this gives an identity over $K$ with left side $A^n$. On the right absorb each resulting scalar in one leg. The total cost of its terms is at most
$$
 P(n)\left(\sum_j b(M_j)w(B_j)\right)^n
$$
for a fixed polynomial $P$. This is strictly below $w(A)^n$ for large $n$, as desired.

For instance, take any list of tensors with entries zero and one, such as the identity wires on pairs of sites and shared diagonals on subsets. Over valued fields inducing the same **trivial** absolute value on the same prime field, their entire joint value sets are independent of the ambient valued field. They are exactly those of ordinary spectral points over that prime field. This applies also to normalized weighted box values under the stated height hypothesis. It does not assert independence across different prime fields, or for a valuation nontrivial on the prime field. These proofs are informal.

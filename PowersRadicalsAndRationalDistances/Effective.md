# Effective enumeration for equal sums with a fixed number of terms

This written proof combines the determinant argument in [Radicals](Radicals.md) with two announced inputs from [Alpöge and collaborator](https://www.math.uwaterloo.ca/~mrubinst/alpoge_41_statements/). They are EffectiveSubspace (13) and the projective special clause of BombieriLangHeights (27). The truncated Vojta inequality used for the sharper radical estimates is unnecessary here.

**Theorem.** Fix $n\ge3$, put $B_n=\max(n-2,\binom{n-2}2)$, and consider
$$
\sum_{i=1}^n\epsilon_i x_i^k=0,\qquad \epsilon_i\in\{1,-1\},\quad x_i\in\mathbb Z_{>0}.
$$
Require gcd one and no nonempty proper zero subsum. **All** such tuples of bases, signs and exponents with $k>nB_n$ can be listed by a terminating algorithm. In particular this covers all five-term equations from $k=16$ onward, and all six-term equations from $k=37$ onward. This leaves smaller exponents and the actual finite enumeration open.

The argument gives separate controls on $k$ and on the bases. A linear height estimate for unit equations already implies some effective eventual threshold and the finiteness clause of Browkin's strong conjecture. The geometric step below brings the lower endpoint of the enumeration down to $nB_n+1$.

## 1. Cutting off the exponent

Here is a self-contained rational version of the unit-equation argument. For related effective enumeration see [Alderliefste](https://hexagonmath.org/2612.00881v1). Use logarithmic projective heights, the usual absolute values with $|p|_p=p^{-1}$, and write $h(t)=h(1:t)$ for scalars.

Put $U_2=2$. For $m\ge3$ set
$$
S_m=2^{(32m)^{3(m-1)+70}\,2^{14}},\qquad
\beta_m=4^{m-1}m^2,\qquad
U_m=100m^5\beta_m S_m (1+U_{m-1})^2 .
$$
For a set of primes $S$, put $\lambda=\sum_{p\in S}\log p$. We claim that if $x_i$ are nonzero rational $S$-units and $\sum_{i=1}^m a_i x_i=0$ is nondegenerate with nonzero rational coefficients of heights at most $H$, then
$$
h(x_1:\cdots:x_m)\le U_m X,\qquad X=1+H+\lambda.
$$
At length two this follows by division. Enlarge $S$ to $S'$ by including coefficient primes. Then $\lambda'\le\lambda+2mH$ by considering numerators and denominators. Put $y_i=a_ix_i$, $z=(y_1,\ldots,y_{m-1})$, $r=m-1$. Use the $r$ coordinate forms and their sum. At each place in $S'$ and infinity omit a form of largest absolute value. The remaining forms are independent. The product over these places of all $m$ values in absolute value is one by the product formula. The product of omitted absolute values is $\exp h(y)$ and the product of the sup norms of $z$ is $\exp h(z)$. Thus the normalized frame product is
$$
\exp(-h(y)-rh(z))\le \exp(-(r+1)h(z)).
$$
The forms have height zero. Section 13 at approximation parameter zero, field degree one and $m$ forms gives either $h(z)\le S_m(1+\lambda')$ or a nonzero relation $w\cdot z=0$ with $h(w)\le\beta_m$. In the first case use $h(x)\le h(z)+\log m+mH$.

In the second case scale $w$ by a nonzero coordinate so every entry has scalar height at most $\beta_m$. Choose a minimal zero subsum on $I$ inside its support. We have $2\le |I|<m$. Induction for the $y_i$ in this relation gives
$$
h((y_i)_{i\in I})\le U_{m-1}(1+\beta_m+\lambda')=:J
\le 4m\beta_m U_{m-1}X.
$$
For $j\in I$, put $c=\sum_{i\in I}y_i/y_j$. Then $c\ne0$ by original nondegeneracy and $h(c)\le\log m+mJ$. Contract the block to $cy_j$. Every proper vanishing subsum would expand to one in the original equation, so induction bounds the height of the vector of $y_j$ and the remaining $y_i$ outside $I$ by $U_{m-1}(1+\log m+mJ+\lambda')\le 4m U_{m-1}J$. Restoring the block costs at most $J$ by the local sup norm inequality with common coordinate $y_j$. Passing back to $x$ costs at most $mH$. The displayed recursion absorbs all terms, proving the claim.

For the signed powers take $S$ to be the primes of the product of bases, coefficients the signs, and $L=\log\max_i x_i$. Primitivity gives $kL\le U_n(1+nL)$. Since $L\ge\log2$ by nondegeneracy, it suffices to check
$$
k\le(n+2)U_n .
$$
The same argument on arbitrary primitive summands gives $\log\max |a_i|\le U_n(1+\log\operatorname{rad}(\prod_i a_i))$ without any power assumption. Splitting into minimal blocks handles pairwise coprime tuples with zero subsums, as in [Radicals](Radicals.md).

## 2. Cutting off the bases

Fix $k>nB_n$. On the diagonal hypersurface in $\mathbb P^{n-1}$ remove the coordinate sections and all proper zero subsums. Every positive-dimensional geometric subvariety meeting this open is of general type.

To prove this take a smooth projective model $X$ of its closure resolving the coordinate boundary, with reduced boundary $D$ and pullback hyperplane bundle $L$. Write $t_i$ for the coordinate sections and use $s_i=\epsilon_i t_i^k$ as sections of $kL$. These have no common zeros. Their ratios generate a subfield of finite index in the function field, since the coordinate ratios are $k$th roots up to constants. Thus their logarithmic differentials still span generically by separability. This spanning property is all that Sections 2–3 of [Radicals](Radicals.md) need from field generation. Apply those sections over the algebraically closed constant field, replacing $\mathbb Q$ by that field throughout.

Except in the single-block curve case, we obtain an effective class
$$
q(K_X+D)-kL,\qquad 1\le q\le\binom{n-2}2.
$$
Indeed $q=0$ is impossible since $L$ is big and globally generated. The product of the $t_i$ gives $D\le nL$ in divisor class order. Hence $qK_X-(k-nq)L$ is effective. As $k>nq$, $K_X$ is big.

In the remaining curve case let $D_j$ count points of at least $j$ vanishing coordinates, each once. Section 4 there gives an effective class
$$
\binom{n-1}2 K_X+\sum_{j=1}^{n-2}(n-1-j)D_j-kL.
$$
Since $\sum_jD_j\le\operatorname{div}(\prod_i t_i)$, the weighted sum is at most $n(n-2)L$ in class order. Again the canonical class is big. These arguments use only determinant estimates, with no arithmetic exceptions.

Scale the point by its first coordinate. Its homogeneous equation has degree $k$ and coefficient norm $n\le2^k$. Apply statement 27 to $(1,x_2/x_1,\ldots,x_n/x_1)$ with $M=n-1$, $g=k$, field $\mathbb Q$. In its exceptional alternative the abstract coordinates satisfy the same equation and specialize to the point. Their positive-dimensional locus must meet our open. Its geometric components are conjugate, and bigness of the canonical class on a smooth projective model can be checked after extension of constants. This contradicts the required failure of general type. The valuation formulation follows because regular pluricanonical forms on the smooth model pull back at every divisorial valuation by properness, and a big canonical bundle provides a pluricanonical map with full-dimensional image.

Consequently
$$
\log\max_i x_i\le\operatorname{ack}(21,k+6).
$$
Loop through the indicated exponents and signs, then through bases up to $3^{\operatorname{ack}(21,k+6)}$, retaining precisely the primitive nondegenerate solutions. This is finite but impractical.

For the Lander–Parkin–Selfridge question with a total of at most $n$ terms, cancel common entries in any nontrivial identity and choose a minimal zero block. Divide the bases by their gcd. Its length $m$ satisfies $3\le m\le n$ and $mB_m\le nB_n$. Thus the same finite searches at all these lengths decide whether **any** such identity occurs above $nB_n$. This last decision concerns existence and does not claim to list the infinitely many rescalings of a solution.

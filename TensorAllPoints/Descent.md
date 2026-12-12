# Positive density for marked-subspace search over every fixed field

**Research draft.** Let $k=\mathbb F_q$, $q=p^e$, and fix $q$ and an integer $r\ge2$. The deterministic polynomial-space comparison algorithm of [the marked-subspace paper](Operators.md), using [the simultaneous pointed theorem](ScalarHull.md), accepts a positive fraction of uniform balanced ordinary three-tensors for all sufficiently large $n$. The acceptance guarantee holds simultaneously over all presentations. There is **no field-size condition** for the density assertion.

On acceptance it lists every transporter to every target without duplicates, with streamed output. The time including the test is
$$
            p^n\operatorname{poly}_{q,r}(n)+q^{n/r+O_{q,r}(\sqrt n)}.
$$
Taking $r=e$ for $e\ge2$ gives $q^{n/e+O_q(\sqrt n)}$. Thus the leading exponent is $n/2$ over $\mathbb F_4$ and $n/3$ over $\mathbb F_8$. Over a prime field the extraction term still costs $q^n$ times a polynomial. The density constant below can be extremely small and does not control the cost of completing declined cases.

## 1. A relative polynomial with one rational witness

Let $F$ be a polynomial on $n$ columns from a finite-dimensional $k$-space $V$ satisfying
$$
                  F(Cg)=\det(g)^d F(C)
$$
as a polynomial identity for column mixing, where $d$ is a positive integer. Assume there is a tuple of columns over $k$ with nonzero value. For independent uniform columns we claim
$$
       \Pr[F\ne0]\ \ge\ q^{-d^2}\prod_{i\ge1}(1-q^{-i}).
       \tag{1}
$$
In particular $d$ may equal or exceed $q$. Formal nonvanishing alone is insufficient in this generality.

Fix a prefix for which some rational completion works. On the remaining $s$ columns the residual polynomial $G$ has the same transformation law. Choose witnessing columns $w_1,\ldots,w_s$ over $k$. They are independent since otherwise invertible mixing could produce a zero column, contradicting homogeneity of degree $d$ in each column. This homogeneity follows by diagonal mixing. Put $W=\langle w_1,\ldots,w_s\rangle$. Call a vector bad if fixing it next leaves no rational completion.

Fix any coset $x+W$. Consider
$$
         P(t)=G(w_1+t_1 x,\ldots,w_s+t_s x).
$$
It is nonzero at zero and has **total degree** at most $d$. Indeed restrict to $t=zv$ for any nonzero row $v$ over the algebraic closure. Mixing the columns by a fixed invertible matrix carrying $v$ to the first coordinate row leaves the variable $z$ in just one column. Thus the degree in $z$ is at most $d$. Since this holds for every direction over an infinite field, all higher homogeneous parts of $P$ vanish.

If $x+\sum_i c_iw_i$ is bad with $c\ne0$, then $P$ vanishes on all rational points of $t c=1$. Otherwise the combination of the perturbed columns with coefficients $c_i$ could be made the first column by invertible mixing, contradicting badness. Pick independent coefficient columns $c^{(1)},\ldots,c^{(h)}$ among bad vectors in this coset. Restrict $t$ by a linear section of the surjection $t\mapsto (tc^{(1)},\ldots,tc^{(h)})$. The resulting polynomial has nonzero constant term and vanishes on every nonzero point of $\{0,1\}^h$. Its multilinear reduction on this cube is $P(0)\prod_i(1-z_i)$ by uniqueness of multilinear interpolation. Reduction does not increase total degree, so $h\le d$. Taking a maximal independent list, all bad coefficient columns lie in its span. At most $q^d$ members of this coset are bad.

For $s>d$ this gives conditional probability at least $1-q^{d-s}$ of retaining a rational witness after fixing the next column. When at most $d$ columns remain, the residual polynomial has total degree at most $d^2$ and is nonzero at some rational tuple. Reduce by $u^q=u$ in each scalar variable. A nonzero reduced polynomial of degree at most $D_0$ has nonzero fraction at least $q^{-D_0}$. Indeed for positive degree $j<q$ in one variable, the leading coefficient has degree at most $D_0-j$ in the other variables, and wherever it is nonzero at least one of the $q$ possible values succeeds. Induction proves the bound. Multiplication of the conditional bounds gives (1).

## 2. Descending a witness

Use the invariant $D$ and operators $N_X,H_X$ from [Intrinsic endomorphisms](../TensorIntrinsicSubspaces/Intrinsic.md), with the indicated characteristic-dependent definitions. Put
$$
 A=N_X^{\mathsf T},\qquad B=H_X^{\mathsf T},\qquad
 a=\max(4,r),\qquad l=(r-1)^2+1,\qquad w=p-1.
$$
Use the rank test of [Short subspaces, §§1–2](../TensorIntrinsicSubspaces/ShortSubspaces.md) with required rank **one**. For $r=2$ its matrix is $[A,B]$. Otherwise the test tries products of $r$ alternating evaluations separated by word factors as in equation (2) there. Each argument is selected from $B^i$ and $B^iAB^j$ with $0\le i,j<a$. Fix one trial giving a nonzero matrix generically in dimension $a$. Such a trial exists since over the function field the words span all matrices, so the matrix-unit substitution and multilinear expansion of that proof apply. For $r=2$ use the commutator calculation. We can simultaneously impose $D\ne0$ since $D$ is nonzero at the diagonal tensor.

There is a finite extension $E/k$ of degree $u$ and a tensor $T_0$ of side $a$ over $E$ at which both the fixed trial matrix and $D$ are nonzero. Indeed a nonzero entry times $D$ is a nonzero polynomial, so any extension of size greater than its total degree suffices by interpolation. The degree $u$ is independent of $n$.

Take the direct sum of $T_0$ and its $u-1$ successive $q$-power conjugates on $u$ separate blocks in each mode. This tensor has a basis over $k$. Explicitly, take the semilinear Frobenius sending each block to the next, cycling around, and raising its entries to the $q$th power. The sum is fixed. In each ambient space the vectors
$$
            (v,v^{(q)},\ldots,v^{(q^{u-1})}),\qquad v\in E^a,
$$
are fixed and contain an $E$-basis. For each coordinate separately take $v$ supported there with values running over a $k$-basis of $E$. The resulting Moore matrix is nonsingular since a nonzero linearized polynomial with exponents through $q^{u-1}$ cannot vanish on a space of size $q^u$. In the three fixed bases all tensor coefficients lie in $k$.

On a block sum the scalar invariant multiplies. The intrinsic matrices on each block are scaled by powers of the product of all other blocks' invariants, as in the cited intrinsic construction. The trial matrix retains a nonzero block because every summand in its word expansion uses the same number of occurrences of each of $A,B$. The change to fixed bases preserves nonvanishing by covariance. Pad by singleton diagonal tensors to every $n\ge au$ without changing this conclusion. Thus there is a **rational** witness for the fixed trial at every such $n$.

## 3. Applying the estimate

An entry that is nonzero at this witness is a relative polynomial under mixing the slices in mode $Y$, because conjugation in mode $X$ is then trivial. Its positive determinant weight is at most
$$
 d=\begin{cases}
  13w & r=2,\\
  wr(2l+1)(18a+4)& r\ge3 .
 \end{cases}
$$
Indeed the two operator weights are bounded by $4w$ and $9w$ and each word has weight at most $w(18a+4)$. In a nonzero alternating trial some argument must involve a generator. Use (1) with the actual weight, hence also with the displayed upper bound. The probability of passing the rank test is at least $q^{-d^2}\prod_{i\ge1}(1-q^{-i})$. The rank test is presentation invariant. The witness and the successful entry served only for counting, so no advice from the extension field is needed by the algorithm.

The simultaneous pointed recovery theorem permits a subspace of dimension one in the lower cutoff. Its failure probability is $q^{-n+O_q(\sqrt n)}$. Subtracting this from the positive constant suffices, without any independence assumption. The comparison, space and time conclusions now follow from the marked-subspace algorithm. The version using exponential space similarly retains its $q^{n/(2r)+O_{q,r}(\sqrt n)}$ search term in addition to invariant extraction. $\square$

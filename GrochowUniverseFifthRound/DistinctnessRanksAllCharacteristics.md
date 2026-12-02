# Stabilized distinctness-tensor ranks in positive characteristic

For \(n\ge d\ge2\), let \(D_{n,d}\) be the order-\(d\) distinctness tensor of side \(n\), with entry one if its indices are pairwise different and zero otherwise. Put \(m=d-1\). In characteristic \(p>0\), for sufficiently large \(n\), its geometric rank, partition rank and geometric border partition rank are exactly as follows in the first two orders above \(p\).

| Order | All three ranks | Sufficient side length |
| --- | --- | --- |
| \(d=p+1\) | \(2^p-1\) | \(n\ge 2^{p+1}-3\) |
| \(d=p+2\) | \(2^{p+1}-p-3\) | \(n\ge 2^{p+2}-p-6\) |

The partition upper bounds hold over the input field, and the geometric lower bounds and border statements hold over its algebraic closure. Over each fixed finite field of characteristic \(p\), the analytic ranks converge exponentially to the corresponding values as \(n\) grows. More generally, for every fixed \(d>p\), the geometric rank stabilizes at the codimension of an explicit variety in at most \(\sum_{j=1}^p\binom{d-1}{j}\) variables, and the limiting finite-field bias is the fraction of its rational points in that space. For \(d\le p\) the geometric and partition ranks instead grow as \(n+O_d(1)\), and over a fixed finite field the analytic rank has an explicit positive linear growth rate. The high characteristic geometric and partition bounds also hold in characteristic zero.

The earlier characteristic-two calculation gives exact ranks in every order in that characteristic via symplectic forms. Here the two first stabilized orders are exact in every positive characteristic. The combinatorial expansion below is the partition-lattice distinctness expansion. [Naslund's distinctness indicator](https://doi.org/10.1016/j.jcta.2019.105190) · [Omar, partition indicators and Möbius inversion](https://arxiv.org/abs/2208.06932) · [Earlier characteristic-two calculation](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/DistinctnessInCharacteristicTwo.md)

## The coefficient space of one contraction

For the first \(m\) argument vectors, write their \(i\)-th column as \(v_i\in k^m\). In the commutative algebra \(A=k[y_1,\ldots,y_m]/(y_1^2,\ldots,y_m^2)\), write \(y_B=\prod_{j\in B}y_j\), \(\ell_i=\sum_j (v_i)_j y_j\), and
\[
 S=\prod_{i=1}^n(1+\ell_i)=\sum_{B\subseteq[m]} S_B y_B.
\]
Thus \(S_B\) is the distinctness tensor on the argument subset \(B\), with \(S_\varnothing=1\). The coefficient of the \(i\)-th standard vector in the last argument of the contraction is the coefficient of \(y_{[m]}\) in \(S/(1+\ell_i)\). For a column variable \(v\in k^m\) define
\[
 F_S(v)=\sum_{B\subseteq[m]}(-1)^{|B|}|B|!\,S_{[m]\setminus B}\prod_{j\in B}v_j.
\tag{1}
\]
Then the contraction is zero exactly when \(F_S(v_i)=0\) for every column \(i\). Indeed, the finite geometric series gives the inverse of \(1+\ell_i\), and the coefficient of \(y_B\) in \(\ell_i^{|B|}\) is \(|B|!\prod_{j\in B}(v_i)_j\).

Assume \(m\ge p\), and set
\[
 C=\sum_{j=0}^{p-1}\binom{m}{j},\qquad L=\sum_{j=1}^{p}\binom{m}{j}.
\]
The polynomial \(F_S\) has at most \(C\) possibly nonzero coefficients. It is identically zero exactly when \(S_J=0\) for every \(|J|\ge m-p+1\). If \(F_S\ne0\), choose its coefficients up to common scalar, using a projective parameter space of dimension \(C-1\). For a fixed nonzero coefficient vector all \(n\) columns satisfying the output equations lie on the same nonzero polynomial hypersurface, of dimension at most \(m-1\) in each column. Thus the zero contractions in this case have dimension at most \(n(m-1)+C-1\). The argument counts a larger incidence without requiring the coefficient vector to equal the one computed from the columns.

## Squarefree coordinates and stabilization

Every unit of \(A\) with constant term one has unique coordinates \(c_B\) through
\[
 S=\prod_{\varnothing\ne B\subseteq[m]}(1+c_B y_B).
\tag{2}
\]
Indeed the coefficient of \(y_B\) is \(c_B\) plus a polynomial in the coordinates of proper subsets. These coordinate changes are polynomial over the integers. Multiplication of units adds their coordinates, since the factors commute and \(y_B^2=0\). For a single factor \(1+\ell_i\), the coordinate at \(B\) is \((-1)^{|B|-1}(|B|-1)!\prod_{j\in B}(v_i)_j\). This follows over the rationals by taking the finite nilpotent logarithm of (2), where the logarithm of each individual factor is \(c_B y_B\). Both sides are integral polynomials, so the identity holds in every characteristic. Consequently
\[
 c_B=(-1)^{|B|-1}(|B|-1)!\sum_i\prod_{j\in B}(v_i)_j,
\tag{3}
\]
and in characteristic \(p\) all \(c_B\) with \(|B|>p\) vanish.

Let \(Z\subseteq\mathbb A^L\) be the variety obtained by computing (2) with \(c_B=0\) for \(|B|>p\) and requiring \(S_J=0\) for \(|J|\ge m-p+1\). Let \(b=\operatorname{codim}Z\) over the algebraic closure. This is an explicit variety in coordinates indexed by subsets, independent of \(n\). Formula (3) gives a moment map \(\mu_n : \mathbb A^{mn}\to\mathbb A^L\), and \(F_S=0\) exactly on \(\mu_n^{-1}(Z)\).

The differential of \(\mu_n\) has deficient rank only if there is a nonzero projective coefficient vector \([a]\in\mathbb P^{L-1}\) for which the gradient of
\[
          g_a(v)=\sum_{1\le |B|\le p} a_B\prod_{j\in B}v_j
\]
vanishes at every \(v_i\). The invertible scalars in (3) can be absorbed into \(a\). Some partial derivative of \(g_a\) is nonzero since it is a nonconstant squarefree polynomial. Thus for fixed \([a]\) its critical locus has dimension at most \(m-1\). The incidence over \([a]\) bounds the dimension of the deficient locus by \(n(m-1)+L-1\). On the rest, the Jacobian criterion makes the moment map smooth of relative dimension \(mn-L\). A preimage there of \(Z\) has dimension at most \(mn-b\). If \(n\ge b+L-1\), the same dimension bound holds for the deficient locus.

For the matching lower bound on dimension, each irreducible component of \(Z\) contains zero. Scaling \(c_B\) by \(t^{|B|}\) for \(t\ne0\) preserves \(Z\) by homogeneity, and it preserves each component because the torus is connected. Taking \(t=0\) gives zero. Intersect the graph of \(\mu_n\) with the product of its domain and a maximal-dimensional component of \(Z\). They meet above zero, and the dimension theorem in affine space gives an intersection component of dimension at least \(mn-b\). Hence the preimage has codimension exactly \(b\) under the stated bound. Combining the two contraction cases proves
\[
             \operatorname{gr}(D_{n,d})=b\qquad
             \bigl(n\ge b+\max(C,L)-1\bigr).
\tag{4}
\]

Here geometric rank is the codimension of the zero contractions over an algebraic closure. It lower-bounds partition rank since, in a partition decomposition, one may set to zero all factors omitting the last variable, at a codimension cost of at most the number of terms. The bound also applies to geometric border partition rank. Indeed, for a fixed bound on geometric rank, projectivize the zero-contraction cones in the variables of the first \(m\) arguments and use upper semicontinuity of fiber dimension for the resulting projective family. This makes the required geometric-rank bounded locus closed. The geometric-rank citation in the preceding round's complete-triple note should point to [Kopparty, Moshkovitz and Zuiddam](https://arxiv.org/abs/2002.09472).

## Two exact partition ranks

When \(m=p\), \(Z=\{0\}\) by (2), so \(b=L=C=2^p-1\). Each of the \(C\) summands in (1), after linear combination against the last variable, is a partition product. Its first factor is \(S_{[m]\setminus B}\), and its second is \(\sum_i x_{d,i}\prod_{j\in B}(v_i)_j\) times the scalar coefficient. The first factor uses at least one original mode and the second uses the last mode. Thus the upper bound matches (4).

When \(m=p+1\), the units in \(Z\) are exactly \(1+\ell\) for linear \(\ell\). Every such unit satisfies the coordinate constraint in (2) by (3) for one column. Hence \(Z\) is isomorphic to \(\mathbb A^m\), with \(b=L-m=2^{p+1}-p-3=C-1\). To save one term in (1), use the vanishing top squarefree coordinate. Expressing the coefficient of \(y_{[m]}\) of \(\log S\) over the rationals and again reducing the integral identity gives
\[
 0=c_{[m]}=\sum_{\pi}(-1)^{|pi|-1}(|\pi|-1)!\prod_{J\in\pi}S_J,
\]
where \(\pi\) ranges over set partitions of \([m]\). The one-block term is \(S_{[m]}\). The all-singleton term has coefficient \(\pm p!=0\). Each other term has a proper block \(J\) of size at least two. Choose one such block for each term and solve the identity for \(S_{[m]}\). Its contribution to (1) after contraction against the last variable is \(S_{[m]}\sum_i x_{d,i}\). Replace this by the expansion just obtained and absorb each product into the existing cut for \(B=[m]\setminus J\). In fact \(1\le |B|\le p-1\) and the entire remaining product, including \(\sum_i x_{d,i}\), depends only on modes \(B\) and the last one, with degree one in each. Thus a partition decomposition with \(C-1\) terms works in every side dimension. The ranks in the table now follow from (4).

## Analytic rank and the high-characteristic side

For \(k=\mathbb F_q\), the bias is the probability of a zero contraction, by averaging a nontrivial additive character in the last variable. The random moment vector in (3) is a sum of independent identically distributed vectors. Its distribution converges exponentially to uniform on \(\mathbb F_q^L\): for a nontrivial Fourier character the phase is a squarefree polynomial \(g_a\) as above, using the nondegenerate additive trace pairing to write the character. Pick a variable that occurs. Averaging over it gives zero whenever its coefficient, a nonzero squarefree polynomial in the other variables, is nonzero. Any nonzero multi-affine polynomial in \(r\) variables has a nonzero-value fraction at least \((1-q^{-1})^r\), by induction on \(r\) and the fact that a nonzero affine linear polynomial has at most one root. Thus the Fourier coefficient has modulus at most \(1-(1-q^{-1})^{m-1}<1\). For the other contraction case, take a union over at most \(q^C\) nonzero possible polynomials \(F_S\). Each one vanishes on an independent column with probability at most \(1-(1-q^{-1})^m<1\). Hence its combined contribution is exponentially small, and
\[
        \operatorname{bias}(D_{n,d})\ \,\longrightarrow\ \frac{|Z(\mathbb F_q)|}{q^L}.
\]
The limit is positive because \(0\in Z\). This also proves exponential convergence of the analytic rank, which is minus the base-\(q\) logarithm of the bias. For the two tabulated orders the limiting biases are \(q^{-b}\).

If \(m<p\) or the characteristic is zero, the coefficient of \(\prod_{j=1}^m v_j\) in (1) is the nonzero constant \((-1)^m m!\). Thus the fixed-polynomial incidence bounds the zero-contraction dimension by \(n(m-1)+2^m-1\). The one-mode slice bound gives \(\operatorname{gr}\le\underline{\operatorname{pr}}\le\operatorname{pr}\le n\), giving the claimed \(n+O_d(1)\) asymptotic. For a fixed finite field in this range, let \(\rho=1-(1-q^{-1})^m\). The union argument bounds the bias above by \(q^{2^m}\rho^n\). For a lower bound, restrict each column to have at least one zero coordinate, which has probability \(\rho^n\). Under this restriction its moment indexed by all \(m\) coordinates vanishes. The other moments, indexed by proper nonempty subsets, generate their entire additive space. A character that is trivial on every column of proper support must be trivial on every proper coordinate subspace. Averaging over one active variable as above then forces every coefficient of that character to vanish. The zero vector is among the allowed columns, so every nontrivial character has modulus strictly less than one. The conditional probability that all these proper moments sum to zero therefore tends to a positive constant. On that event \(S=1\), and (1) vanishes at every sampled column. Together the two bounds give \(\operatorname{ar}(D_{n,d})=-n\log_q\rho+O_{d,q}(1)\).

The rank and limit results are written proofs. [Lean](DistinctnessStabilization.lean) checks the square-zero product, modular factorial vanishing, and dimension arithmetic. The [exact checks](check_stabilization.py) compare the moment coordinates and shortened partition formula with direct squarefree multiplication over four prime fields.

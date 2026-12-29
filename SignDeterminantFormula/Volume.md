# A subexponential formula for the maximal sign determinant

Let $D(n)$ denote the largest absolute determinant of an $n$ by $n$ sign matrix, as in [ProofAtlas 342](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) and the [survey of Browne, Egan, Hegarty and Ó Catháin](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v28i4p41). Here is a uniform exact integer formula for $D(n)$ and the number of labelled matrices attaining it. Its size is subexponential in the number $n^2$ of entries. The same bound applies to listing all optimizers. This is an enumeration result. It does not establish a pattern of extremizers, give new individual values, or decide the Hadamard conjecture.

The main ingredient is a counting bound for **varying** Gram matrices. We show that even allowing a loss of $\exp((\log n)^A)$ from the Hadamard volume, at every height up to $n$ there are only
$$
 \exp\left(O_A\left(\frac{n^2(\log\log(10n))^2}{\log(2n)}\right)\right)
 \tag{1}
$$
labelled sign arrays. The size estimate combines the terminal catalogue in [Blackthorn, Theorem 3.1, proof, Step 3](https://hexagonmath.org/pdf/2612.00850v1#page=9) with the short-interval theorem in [Kolpakov, Corollary 2](https://hexagonmath.org/pdf/2612.00445v2#page=1). Both are December 2026 preprints. The formula itself is elementary and exact independently of these bounds. All logarithms without a base are natural.

## 1. The formula

For a sequence of $t$ sign rows $B=(b_i)_{1\le i\le t}$ of length $n$ put
$$
 E(B)=\sum_{i\ne j}(b_i\cdot b_j)^2 .
$$
Let $\mathcal R_t(n,e)$ be obtained from the empty sequence by adjoining a sign row at each step only when the running sum $E$ stays at most $e$. Thus the increment is twice a sum of squares. At height $t$ this gives every array of energy at most $e$, exactly once.

Take the first integer $h$ from $n$ through $2n$ with $\mathcal R_h(h,0)$ nonempty. Such an integer exists since the doubling construction beginning at $(1)$ gives orthogonal rows at every power of two, by replacing $H$ with the block rows $(H,H)$ and $(H,-H)$. Put
$$
 b=\left\lceil\log_2\binom hn\right\rceil,\qquad
 e=8n^2 b(1+b),\qquad q=2^{n^2+1}.
$$
The ceiling here is just the least integer $b\ge0$ with $2^b\ge\binom hn$. For $B\in\mathcal R_{n-1}(n,e)$ let $B_j$ be the square array with column $j$ deleted. Define
$$
 a(B)=\sum_{j=1}^n |\det B_j|,\qquad
 r(B)=\#\{j\colon\det B_j=0\}.
$$
Use the empty determinant one for $n=1$. Form the single integer
$$
 S_n=\sum_{\substack{B\in\mathcal R_{n-1}(n,e)\\a(B)>0}}
          2^{1+r(B)} q^{a(B)} .
$$

**Theorem.** For every $n\ge1$ the desired determinant and the number $C(n)$ of labelled maximizing sign matrices are given by
$$
 \boxed{\displaystyle
 D(n)=\lfloor\log_q S_n\rfloor,\qquad
 C(n)=\left\lfloor S_n/q^{D(n)}\right\rfloor .}
 \tag{2}
$$
The logarithm floor is the position of the leading base-$q$ digit, starting at zero. All arrays used in the formula, including all prefixes and rejected one-row extensions, number at most (1) with an absolute constant. The same bound applies to the bit length of the full expression with integer arithmetic, or the cost of expanding it by elementary bit operations.

To list the extremizers take precisely the terms at the leading digit, and attach the last row whose signs agree with the signed cofactors or with their simultaneous negatives. Zero cofactors permit independent choices of sign. For $h=n$ the two height passes can be replaced by just the orthogonal-row pass, since $D(n)=n^{n/2}$ and every extremizer is then a Hadamard matrix.

## 2. Why a maximizer survives

Take the first $n$ rows $P$ of an orthogonal sign array at size $h$. By Cauchy–Binet,
$$
 h^n=\det(PP^{\mathsf T})=\sum_{|J|=n}\det(P_J)^2
 \le \binom hn D(n)^2.
$$
Here $P_J$ selects the columns in $J$. One direct derivation, as in [the GLn identity det_mul_minors](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/ArtinConjecture/AllFieldsProofs/PotentialDiagonalizability/UnbrokenEquivalence/CauchyBinet.lean), expands the columns of the product by multilinearity, discards repeated indices and collects all orderings on each subset as the second determinant.

For any full-row-rank $t$ by $n$ sign matrix $B$, let $\lambda_i$ be the eigenvalues of $BB^{\mathsf T}/n$. Since their sum is $t$ the logarithmic loss in squared volume is
$$
 w=\log\frac{n^t}{\det(BB^{\mathsf T})}
 =\sum_i (\lambda_i-1-\log\lambda_i).
$$
For $x>0$ one has
$$
 x-1-\log x\ge\frac{(x-1)^2}{2\max(1,x)}
$$
by integrating $(s-1)/s$ between one and $x$. Also $\log x\le x/2$ implies $\lambda_i\le 2(w+1)$. Consequently
$$
 E(B)=n^2\sum_i(\lambda_i-1)^2\le4n^2w(w+1).
 \tag{3}
$$
An optimizer has $w\le b\log 2$ by the minor estimate. Its first $n-1$ rows therefore survive the energy test. Conversely for every prefix $B$ the cofactor expansion gives $a(B)$ as the largest absolute volume after appending a sign row. If positive it is attained by exactly $2^{1+r(B)}$ choices as described above. The total weight in the sum of these coefficients is at most $2^{n^2}$ since a completed matrix remembers the prefix and the last row. There can be no carries in base $q$, and every optimizer occurs exactly once. This proves (2).

## 3. A counting lemma for unspecified inner products

We prove that for every fixed $a\ge0$, every $0\le t\le n$ and every $e\le n^2(\log(3n))^a$,
$$
 |\mathcal R_t(n,e)|\le
 \exp\left(O_a\left(n^2(\log\log(10n))^2/\log(2n)\right)\right).
 \tag{4}
$$
Unlike a fixed Gram problem, the inner products between previously specified rows and the remaining rows are unknown here. Recording all inner products, even just to bounded precision, could cost order $n^2$ bits. We will record precisely the products going across one selected cut of the rows.

Here is the single-scale consequence of [Blackthorn, proof of Theorem 3.1, Steps 1–3](https://hexagonmath.org/pdf/2612.00850v1#page=8) used below. For all sufficiently large $n$ in any array of $t\le n$ integer rows of Euclidean norm at most $\sqrt n$ in $\mathbf R^n$ there is a set $S$ of
$$
 O(n\log\log n/\log n)
$$
row positions with the following property. Given these positions and the rows there, each other row, once its inner products with just those rows are fixed, has a catalogue of possible values of log size at most
$$
 O\left(n^{2/5}\log^4(3n)+
          n\log\log n/(\log n)^2\right).
 \tag{5}
$$
This means that every array admits such an encoding. The catalogues cover the rows for which the anchor selection is terminal.

We spell out the deduction since applicability to a varying Gram is important. Fix $R=(\log(3n))^2$. In the common orthogonal complement $W$ of the selected rows minimize
$$
 \log\operatorname{covol}(\mathbf Z^n\cap V)-(\dim V)\log R
$$
over rational subspaces $V\subset W$, using the largest minimizing subspace $U$. By Step 1 of the cited proof the minimizers are nested as rows are added at fixed scale. The minimum lies between $-n\log R$ and zero by integrality of squared covolumes and the option $V=0$. Starting with no selected rows, add any row raising the minimum by at least $(\log n)/10$ or decreasing $\dim U$ by at least $\lfloor n^{1/10}\rfloor$. Monotonicity gives at most $10n\log R/\log n+n/\lfloor n^{1/10}\rfloor$ selections. When none remain eligible the pair is terminal in Step 3 of that proof.

In Step 3 the projection of a remaining row to $W^\perp$ is fixed by its inner products with the selected rows. Those products also fix the translate of the projected integer lattice on $W\cap U^\perp$ because any two integral solutions differ by an integer vector in $W$. The log count there is $O(n\log(3R)/R)$. The catalogue on $U$ is common to every remaining row, with log count $O(n^{2/5}\log^4(3n))$. These are exactly the two bounds on pages 10–11 of that preprint with row norm parameter one. In particular no mutual inner products of the remaining rows enter these catalogues. This proves (5). No test of a lattice minimizer is needed in the formula.

To encode any array counted in (4), record the positions $S$ and their actual signs. Write $J=\log\log(10n)$ and fix a large absolute constant $c$. The number of inner products crossing from selected to unselected rows is at most
$$
 m=\lceil cn^2 J/\log(2n)\rceil .
$$
Record these integers in position order, padding with zeros. Their sum of squares is at most $e$, hence their sum of absolute values is at most $\sqrt{me}$. By signs and stars and bars the number of possible records is at most
$$
 2^m\binom{m+\lfloor\sqrt{me}\rfloor}{m}
 \le \exp(O(m\log(2+\sqrt{e/m}))).
$$
Its logarithm is $O_a(m J)$. The selected positions and signs cost $O(n+m)$ in log size, and the remaining catalogue indices cost at most $n$ times (5), absorbed by $O(m J)$. This proves (4). By (3) it proves (1) whenever
$$
 \sqrt{\det(BB^{\mathsf T})}\ge n^{t/2}\exp(-(\log n)^A),
$$
enlarging the fixed exponent in (4) as needed.

## 4. Size of the formula

By the cited short-interval result $h-n\le\log n$ for all sufficiently large $n$, so $b=O((\log n)^2)$ by $\binom hn\le h^{h-n}$. This puts our chosen $e$ within (4) for an absolute $a$. The orthogonal-row pass is covered by the same bound with energy zero at each width through $h$. There are only $O(n^2)$ choices of width and height, and testing all extensions multiplies the count by at most $2^{2n}$. Both factors are absorbed by (1).

The individual minors can be expanded even by permutations within $\exp(O(n\log(2n)))$ bit operations. A smaller expression uses [the GLn trace recursion oneAlgNewton](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/LinearAlgebra/TraceIdentities/NewtonIdentities.lean). For $F(X)=\det(I-X B_j)=\sum c_i X^i$ take $c_0=1$ and
$$
 k c_k=-\sum_{i=1}^k c_{k-i}\operatorname{tr}(B_j^i).
$$
This follows from $F'/F=-\operatorname{tr}(B_j(I-XB_j)^{-1})$ by formal expansion. The absolute last coefficient is $|\det B_j|$.

Finally $a(B)\le n^{n/2}$ by the last-row interpretation and Hadamard's inequality. The integer in (2) has at most $(n^2+1)(1+\lceil n^{n/2}\rceil)$ bits, so even elementary base shifts and additions respect (1). To produce the list of optimizers one can extract the leading digit position first and repeat the same recurrence, emitting exactly the completions described in Section 1. The zeros in any last-row cofactor list introduce at most a further $2^n$ factor. This finishes the size estimate without a fixed-Gram oracle.

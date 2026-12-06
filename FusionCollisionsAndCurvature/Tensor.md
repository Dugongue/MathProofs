# Equal-energy fermionic fusion and finite observation

The two-site fusion map in OpenAI’s matrix multiplication manuscript can implement every endomorphism of an energy level \(g\) with control energy at most \(4g\). The published uniform bound at equal energies is \(4g+\sqrt{2g}\). The improvement is integral and applies over every field. It permits two program-dependent letter operators with a sharp distinguishing horizon.

## Integral sharpening of the fusion width lemma

In the source's exterior algebra, mode \(\psi_m\) has energy \(m+1/2\) for \(m\ge0\). Write \(\psi_A\) for a wedge in increasing order and \(V_g\) for the span of wedges of energy \(g\). At offsets 0 and 1, fixing the first input gives \(P_g(v)=\sum_h I_g(v_h,-)\) on \(V_g\). Here \(h\) bounds the energy of each homogeneous control component; the signal entering and leaving a collision has energy \(g\). Only integer \(h\) can contribute, since the fusion selection rule requires \(g-(g+h)\in\mathbb Z\). The sum may use several such energies. [OpenAI, Proposition “Fusion” and Lemma “Fusion width”](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-matrix-multiplication-exponent-is-nine-fourths-November-24-2026/build/fermions.tex)

**Theorem.** For any mode sets \(A,B\) of equal energy \(g\), the matrix unit \(E_{A,B}\) has an integral preimage under \(P_g\) supported in energies
\[
 h\le 4g-\tfrac12\bigl||A|-|B|\bigr|.
\]
Hence control energies at most \(4g\) suffice for all of \(\operatorname{End}(V_g)\).

**Proof.** Represent a first-site test \(\sum_m t_m\psi_m\) by \(f(X)=\sum_m t_m X^{-m-1}\). For output mode \(j\) its slot coefficient is \(t_j\). For second-input mode \(j\) its contraction coefficient is \([y^j]f(1+y)\). In a matrix-coefficient term each first-site test uses one distinct slot, since tests at the same site never contract. These are the rules from the source's fusion proof.

Suppose \(|A|\ge|B|\). For output target \(\ell\in A\) take \(f_\ell=X^{-\ell-1}(1-X^{-1})^\ell\). Its first output slot is \(\ell\), with coefficient one, and its first possible input slot is also \(\ell\). For input target \(b\in B\) take \(q_b=X^{-b-2}(1-X^{-1})^b\). Its first input slot is \(b\), with coefficient one, and its earliest output slot is \(b+1\).

Wedge all tests. In any coefficient from a level-\(g\) basis input to a level-\(g\) basis output, the available slots have total energy \(2g\). The prescribed slots have the same total energy. Every contributing test must therefore hit a slot of precisely its target index, and every slot must be used. Every input test stays on the input side. These tests use its entire energy \(g\), forcing every output test onto the output side. The unique surviving assignment gives the matrix coefficient from \(B\) to \(A\), with value one up to an overall sign.

The largest test energies are \(2\ell+1/2\) on the output side and \(2b+3/2\) on the input side, totaling \(4g+(|B|-|A|)/2\). When \(|A|<|B|\), take \(X^{-\ell-1}(1-X^{-1})^{\ell+1}\) for an output target and \(X^{-b-1}(1-X^{-1})^b\) for an input target. Every output test now stays on its own side and uses its entire energy, giving total cutoff \(4g+(|A|-|B|)/2\). The vacuum covers \(g=0\). All coefficients are integral and the surviving coefficient is a unit. ∎

**Sharpness.** The leading coefficient 4 is optimal for universal programmability. With \(d_g=\dim V_g\), surjectivity through \(H\) requires \(\sum_{h\le H}d_h\ge d_g^2\). The source's Lemma “Dimension of a level” gives \(\log d_g=c\sqrt g+O(\log g)\) and \(d_h\le\exp(c\sqrt h)\), so the least cutoff satisfies \(H/g\to4\). This leading constant follows already from the published argument. The new estimate improves its finite bound. For the displayed construction with \(A=B=\{0,\ldots,s-1\}\), the \(2s\)-fold wedge has minimum possible energy \(2s^2=4g\), so this construction attains its budget. Different controls can be cheaper.

For a finite example, \(V_4\) has basis \(\psi_{\{0,3\}},\psi_{\{1,2\}}\). The exact rational cutoff is 4. The vacuum and controls with mode sets \(\{0,1\},\{0,2\},\{0,3\}\) give the following row-major flattened operators, with output index first.
\[
\begin{pmatrix}1&0&0&1\\5&-15&-1&3\\11&-27&1&-1\\22&-42&0&0\end{pmatrix}.
\]
For reproduction, append the two output slots to the ordered control and second-input slots. In the skew matrix put \((-1)^b\binom{m+b}{m}\) on a control–input pair, \(\delta_{m,a}\) on a control–output pair, and \(\binom ab\) on an input–output pair. Same-kind entries vanish. For these two output slots, minus the Pfaffian gives the entry by the source's Wick and translation formulas. The displayed determinant is 336. Below energy 4 only the vacuum and the two controls of energies 2 and 3 can contribute, by the integral-energy selection rule at equal levels.

## Exact readout horizon

Let \(d=d_g>0\). A transfer series has initial vector \(v\), final functional \(\lambda\), and word values \(\lambda P_{a_k}\cdots P_{a_1}v\). Program each of two letters as a control from the theorem. Successive transfers project back to \(V_g\) at every step.

**Corollary.** Over \(\mathbb Q,\mathbb R,\mathbb C\), the smallest uniform distinguishing length for two inequivalent such series is \(2d-1\). Stationary binary processes with rational parameters attain it.

In the direct sum of two representations the reachable vectors for words of length at most \(j\) span an increasing sequence of subspaces of a \(2d\)-dimensional space. It starts with one dimension unless both starting vectors vanish. Once growth stops, both letters preserve the span. Hence agreement through \(2d-1\) implies agreement on all words.

For sharpness put \(m=2d-1\) and \(p_j=j/m\) for \(0\le j\le m\). One process draws a coin from even \(j\), the other from odd \(j\), each assigning probability \(\binom mj/2^{m-1}\) on its parity. They subsequently emit conditionally independent Bernoulli trials. Each has \(d\) hidden states and diagonal letter operators. A word with \(s\) successes in \(k\) trials has conditional probability \(p^s(1-p)^{k-s}\). The difference between the two laws is a normalized \(m\)-th finite difference. It vanishes for \(k<m\). For \(m\) consecutive successes its magnitude is \(m!/(m^m2^{m-1})>0\).

For any quantum machine whose record probabilities are traces of compositions of fixed linear maps on \(D\times D\) complex matrices, the transfer state space has dimension \(D^2\). If \(D^2\le d_g\), choose that many wedge basis vectors, embed each letter as its original block with zero on the complement, embed the starting state, and extend the trace by zero off the block. This preserves every word value and therefore any first distinguishing length in the original machine. The controls represent its maps algebraically. Complete positivity is imposed on the original machine. The rational coin examples above supply their own positivity and stationarity.

## Optimal endpoint coupling for the determinant and permanent

For the determinant or permanent row tensor \(T\) over any field, put its \(n\ge2\) rows at sorted collinear positions \(x_1\le\cdots\le x_n\). OpenAI's Euclidean price satisfies
\[
 H(T;x)\le\sum_{j=1}^{n-1}(x_{j+1}-x_j)\log_2\binom nj .
\]
The right side is the minimum possible mean endpoint price in the source's Proposition “Joint convexity of placement” when all endpoints are \(x_1,x_n\) and the marginals are prescribed by \(x\). With only two occupied sites it is the actual price. [Euclidean prices](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/intro.tex) · [Joint convexity of placement](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/build/prices.tex)

Flatten the \(j\) rows assigned to one endpoint against the rest. Group partial permutations by used column set. Each group gives a nonzero rank-one block opposite the complement: the determinant sign factors into the two internal signs and a fixed shuffle sign. The rank is \(\binom nj\), and two-site price is distance times log rank. Rescale a positive-length segment to \([0,1]\); constant placement costs zero. Sort the right-hand marginals as \(p_1\ge\cdots\ge p_n\). For \(f(j)=\log_2\binom nj\), the differences \(\delta_i=f(i)-f(i-1)\) decrease strictly. For any right-endpoint set \(S\), \(\sum_{i\in S}\delta_i\le f(|S|)\). Taking expectations gives the lower bound \(\sum_i p_i\delta_i\) on all endpoint laws. The uniform threshold \(S=\{i:p_i\ge U\}\) always gives a prefix, attaining equality. Rescale and use \(f(j)=f(n-j)\) to obtain the formula. Six equally spaced rows at unit spacing give \(\log_2(6^2\,15^2\,20)=\log_2(162000)\). Equality for general multi-site prices would require another lower bound.

These are written deductions. The finite matrix was also checked by exact integer arithmetic. No Lean replay or publication priority is claimed.
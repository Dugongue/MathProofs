# Analytic images of two sequences on separated logarithmic windows

Let $a_i=e^{-A_i}$ and $b_j=e^{-B_j}$ with positive increasing logarithms tending to infinity. Assume
$$
 \limsup_i A_{i+1}/A_i<\infty,\qquad B_{j+1}/B_j\to1.
$$
The first axis may be $e^{-2^i}$, and the second may be $e^{-j^\gamma}$ for any $\gamma>0$ or even $e^{-\exp(\sqrt j)}$.

**Theorem.** For every $\eta>0$ one closed 1-periodic set of measure greater than $1-\eta$ per period excludes every tail grid
$$
 \{F(u_i,v_j):i,j\ge n_0\}
$$
for arbitrary signed inputs with $|u_i|\asymp a_i$, $|v_j|\asymp b_j$ and any real analytic germ at zero with $F(u,0)$ nonconstant and $\partial_v F(0,0)\ne0$. Only indices inside a box of definition are used. All comparison constants and the germ may be chosen after the set.

In particular this applies to $u+v+uv$, where the term involving both coordinates precludes the disjoint-support argument in [Mixed similarity](../MixedSimilarity/README.md). It also applies to $F(u,v)=P(b+u+v)$ for every real analytic $P$ with $P'(b)\ne0$. These conclusions give nonuniversality under similarities by allowing an arbitrary nonzero affine postcomposition.

**Three-summand consequence.** Let a third sequence $w_k$ consist of distinct real numbers tending to zero. The same set excludes every tail of
$$
 P(b+u_i+v_j+w_k)
$$
for every nonconstant real analytic germ $P$ at $b$, including critical points of arbitrary finite order. Indeed choose a sufficiently late $k$ with $P'(b+w_k)\ne0$, possible by isolation of zeros of the derivative. This does not require prescribing the third sequence in advance. By taking differences from the respective limits, independent bi-Lipschitz changes of the three input sequences are allowed. See also [Burgin, Gao and Yip](https://arxiv.org/abs/2611.19824) for polynomial and analytic similarity problems.

## Proof

Only the following local estimates and continuity at the limiting axes are needed, with fixed integer $r\ge1$, $\alpha>0$ and $c\ne0$:
$$
 |F(u,0)-F(0,0)|\asymp |u|^r,\qquad
 |F(u,v)-F(u,0)-cv|\le C|v|(|u|^\alpha+|v|^\alpha).
$$
They follow for the stated germs by Taylor expansion and integration of the partial derivative, with $\alpha=1$. Work with fixed integer bounds for constants, reciprocal lower bounds and inverse box radius, a fixed positive rational lower bound for $\alpha$, and an index cutoff. Work inside the unit box. We can later intersect countably many sets with summable losses.

Use the finite periodic obstruction of [Mixed similarity](../MixedSimilarity/README.md) with one column axis, cost parameter $0<p<1/16$ and $L$ large enough for both ratios of upper to lower comparison constants. Thus the row lower scales are $U_i=c_1a_i^r$ and the column lower scales $d_j=c_2 b_j$, with $c_1,c_2>0$ chosen so the displacements $F(u_i,0)-F(0,0)$ and $cv_j$ have magnitudes between their lower scales and $L$ times those scales. In the notation of that obstruction the number of stages $D$, rows per stage $m$, columns per stage $K$, required separations and digit ranges are fixed before choosing the actual indices. We recall the margin needed below.

* The phase targets guarantee a hit within $p/4$ after adding any constant across a row.
* The digit correction on the chosen row can have error below $p/16$, by taking $C_{\rm digit}>200L/p$ and successive column ratios below $p/(200L)$. Indeed the digit step costs at most $L/C_{\rm digit}$ and subsequent corrections at most $2L\rho/(1-\rho)$ for ratio $\rho$.
* Require the sum of later frequencies times the largest column displacement of the stage to be less than $p/16$. The final deleted arc has radius $p/2$. Consequently an extra phase error below $p/16$ is harmless, provided the entries retain their row labels.

We arrange this last condition even for the **entire** corrective frequency, including all earlier stages.

For large $T$ choose $Dm$ row indices in
$$
 \delta T\le A_i\le T/(4r)
$$
with successive log differences at least a sufficiently large fixed number. Here $\delta>0$ can be taken fixed, depending on the finite design. Indeed if successive ratios are at most $Q>1$, the first crossing of $\delta T$ costs at most a factor $Q$ and each next crossing after a fixed additive gap costs at most a factor $2Q$ for large $T$. Take $\delta<(2Q)^{-Dm}/(4r)$. The $U_i$ therefore meet all mask separations after choosing the fixed gap sufficiently large. Append an extra scale equal to a sufficiently small fixed multiple of the last lower scale, hence bounded below by a fixed positive multiple of $e^{-T/4}$.

Select $DK$ column indices by taking the first $B_j\ge T$ and then successively the first beyond the preceding value plus a sufficiently large fixed gap. Since their number is fixed and $B_{j+1}/B_j\to1$, every selected value is $T+o(T)$. Assign the largest column magnitudes to the last stage, continuing backwards, in decreasing order within each stage. The required reverse bound follows by increasing the fixed gap: each individual frequency is at most $2K$ divided by the smallest scale of its stage, and there are only $D$ stages. Every total frequency is therefore bounded by
$$
 2DK/\min d_j=\exp(T+o(T)).
$$

Assume the entire tail grid lies in the proposed set. By closedness its row centers and anchor do too. All selected entries lie within $O(e^{-T})$ of their row centers, well inside the extra scale. Thus the mask labels in the finite obstruction are unchanged. The error from replacing each entry by its row center plus $cv_j$ has magnitude at most
$$
 O(\exp(-T-\alpha\min(\delta,1)T)).
$$
Multiplication by the total frequency leaves $o(1)$, uniformly under the prescribed bounds. Choose $T$ so large that this error is below $p/16$. The row selection in the obstruction uses the common earlier frequency and the actual values $cv_j$ to place the ideal phases, with an arbitrary row constant. The preceding margins give a genuine entry in the deleted arc, a contradiction. In using representatives modulo one, the endpoint strips ensure all selected entries and centers differ from the anchor by the same integer adjustment, so the only change to the ideal phases is a row constant.

This gives a closed periodic set at cost less than $6p$ for each choice of data bounds. The countable intersection completes the informal proof. It leaves unrestricted single-sequence avoidance open. $\square$

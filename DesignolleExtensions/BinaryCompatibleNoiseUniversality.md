# Universal setting-dependent robustness for binary quantum measurements

Fix $k\ge2$. A binary POVM is $P_{\epsilon|i}=(I+\epsilon A_i)/2$, $\epsilon\in\{-1,1\}$, for a Hermitian contraction $A_i$. The tuple may have arbitrary finite Hilbert-space dimension and the effects may be biased or nonprojective. For $\eta\in[0,1]^k$, say $\eta$ is universally feasible in a noise model if every such tuple has noise POVMs $N$ allowed by the model such that $\eta_iP_{\epsilon|i}+(1-\eta_i)N_{\epsilon|i}$ is a jointly measurable tuple.

**Theorem.** Let $B_2$ denote the unit Euclidean ball in $\mathbb R^k$.

- With arbitrary noise POVMs, the universal set is $\{\eta\in[0,1]^k \mid \|(2\eta-\mathbf1)_+\|_2\le1\}$, with positive part taken coordinatewise.
- With jointly measurable noise POVMs, the universal set is
  $$
  \{\eta\in[0,1]^k \mid \eta\in B_2+(1-\eta)\odot B_2\}
  =\{\eta\in[0,1]^k \mid w\cdot\eta\le\|w\|_2+\|(1-\eta)\odot w\|_2
  \text{ for all }w\in\mathbb R^k\}.
  $$
- With uniformly random unbiased noise, the universal set is $B_2\cap[0,1]^k$.

The same score body from one Clifford tuple certifies necessity for every vector in each of these three models. In particular, the worst-case uniform robustness with jointly measurable noise is exactly $2/(1+\sqrt k)$.

Bluhm and Nechita give the white-noise Euclidean ball and its Clifford extremizers. Designolle, Farkas and Kaniewski treat the jointly measurable noise model, including pairs and the three qubit MUBs. The additions here are the arbitrary and jointly measurable noise regions with independent per-setting visibilities, alongside an elementary parent valid for any binary POVMs. [Bluhm and Nechita, matrix diamond](https://arxiv.org/abs/1807.01508) · [Designolle, Farkas and Kaniewski, §III.4 and Appendix E.4](https://arxiv.org/html/1906.00448#S3.SS4)

## Sufficiency

For $x\in B_2$, put $A(x)_{\epsilon|i}=(I+\epsilon x_i A_i)/2$. Consider the operators indexed by sign strings $e\in\{\pm1\}^k$
$$
G_e=2^{-k-1}\left[\left(I+\sum_i e_i x_i A_i\right)^2
+I-\sum_i x_i^2 A_i^2\right].
$$
The square is positive, and the second term is positive since $A_i^2\preceq I$ and $\sum_i x_i^2\le1$. Summing all signs kills every term with an odd multiplicity of a sign. This makes the sum $I$. Conditioning on $e_i=\epsilon$ preserves the single linear term $2\epsilon x_iA_i$ in the square, and all terms with two different signs vanish. The marginal is $A(x)_{\epsilon|i}$. This proves the white-noise sufficiency and also allows negative $x$ through the same construction.

For compatible noise, the Minkowski membership means $\eta=x-(1-\eta)\odot y$ for some $x,y\in B_2$, since $B_2=-B_2$. The effects satisfy $A(x)_{\epsilon|i}=\eta_iP_{\epsilon|i}+(1-\eta_i)A(y)_{\epsilon|i}$. Both tuples have the parent above.

For arbitrary noise, take $x=(2\eta-\mathbf 1)_+\in B_2$. For each $\eta_i<1$, set $y_i=(x_i-\eta_i)/(1-\eta_i)\in[-1,1]$; when $\eta_i=1$, choose any $y_i\in[-1,1]$. Then $A(y)$ is a tuple of valid noise POVMs and the same effect identity as above gives the compatible tuple $A(x)$.

## Necessity and exact values

Take a family of pairwise anticommuting Hermitian unitaries $\Gamma_1,\ldots,\Gamma_k$, with $P_{\epsilon|i}=(I+\epsilon\Gamma_i)/2$. A finite-dimensional such family follows from the standard Pauli tensor construction. Explicitly on $m=\lfloor k/2\rfloor$ qubits, take $Z^{\otimes(i-1)}\otimes X\otimes I^{\otimes(m-i)}$ and $Z^{\otimes(i-1)}\otimes Y\otimes I^{\otimes(m-i)}$ for $1\le i\le m$, and $Z^{\otimes m}$ if $k=2m+1$.

For any binary POVM tuple $M$, write $M_{\epsilon|i}=(I+\epsilon B_i)/2$. Define its centered score by $q_i(M)=\operatorname{Tr}(\Gamma_iB_i)/d$, where $d$ is the dimension. Each score coordinate lies in $[-1,1]$ because $B_i$ is a contraction. If $M$ has a common parent $G_e$, then $B_i=\sum_e e_iG_e$, and for real $w$
$$
w\cdot q(M)=\frac1d\sum_e\operatorname{Tr}\left(\left(\sum_i e_iw_i\Gamma_i\right)G_e\right)
\le\|w\|_2.
$$
Indeed $(\sum_i e_iw_i\Gamma_i)^2=\|w\|_2^2I$, so the sum operator is bounded above by $\|w\|_2I$. Thus $q(M)\in B_2$, and the squared parents show every vector of $B_2$ is attained by $A(x)$ itself, since $q(A(x))=x$. The score of the input tuple is $\mathbf1$.

In the jointly measurable noise model, both the output and the noise must have centered score in $B_2$. Their score relation is $q(M)=\eta+(1-\eta)\odot q(N)$, forcing Minkowski membership. In the arbitrary noise model, $q_i(N)\ge-1$ forces $q_i(M)\ge2\eta_i-1$, so the positive part of that lower bound has Euclidean norm at most one. In the uniformly random model, $q(N)=0$, forcing $\eta\in B_2$. This single family proves necessity without assuming the optimal noise shares the spectral form of the input.

The displayed support test is the support-function description of the compact convex Minkowski sum for a fixed vector $\eta$. If $\eta_i=u$ for all $i$, that sum is $(2-u)B_2$, so the exact condition is $u\sqrt k\le2-u$. The threshold applies to all finite dimensions, with equality attained already in dimension $2^{\lfloor k/2\rfloor}$. The proof is mathematical and has no Lean formalization in this package.

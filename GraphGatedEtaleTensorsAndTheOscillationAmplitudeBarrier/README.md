# Graph-gated étale tensors and the oscillation amplitude barrier

Status: written proof, audited once; not peer-reviewed.

## Summary

Over a finite field $\mathbb{F}_q$, the analytic rank of a $3$-tensor along the extensions $\mathbb{F}_{q^m}$ oscillates around its geometric rank with an eventually periodic integer *pattern* $\delta(m)$. We introduce a family of tensors $T_G$, one for each finite set $X$ with a permutation $\varphi$ and a $\varphi$-invariant digraph $E$ on $X$. For these we compute the zero count over every $\mathbb{F}_{q^m}$ exactly. The geometric rank is $2|X|-\alpha(G)$, and the pattern is $\delta(m)=\alpha(G)-\alpha_{\varphi^m}(G)$, where $\alpha_{\varphi^m}$ is the largest independent set invariant under $\varphi^m$. We prove that $2\alpha(G)-\alpha_\psi(G)\le|X|$ for every graph and every automorphism $\psi$. It follows that for every tensor in this family the amplitude of the oscillation is at most one third of the geometric rank, and that $\limsup\mathrm{AR}/\mathrm{GR}\le4/3$. Both bounds are sharp.

## Results

| Result | Statement | Where |
|---|---|---|
| Theorem A (new) | exact count of $Z_{T_G}(\mathbb{F}_{q^m})$; $\mathrm{GR}(T_G)=2n-\alpha(G)$; $\mathrm{AR}=\mathrm{GR}+\alpha-\alpha_{\varphi^m}-\log_{q^m}\kappa_m+O(3^n q^{-m})$ | [Proof](Proof.md), §4 |
| Proposition B | complete-graph instances realise $[\text{no }d\in D\text{ divides }m]$ in format $(n+\sum d\lfloor d/2\rfloor+\sum_{d<d'}dd')\times2n\times2n$ | [Proof](Proof.md), §5 |
| Corollary C (known) | every admissible pattern is realised | [Proof](Proof.md), §5 |
| Proposition D (new) | $[p\nmid m]$ is realised with first dimension at most $2p^{3/2}+\sqrt p$ | [Proof](Proof.md), §5 |
| Theorem E (new) | $2\alpha(G)-\alpha_\psi(G)\le n$ for every graph $G$ on $n$ vertices and automorphism $\psi$ | [Proof](Proof.md), §6 |
| Corollary F (new) | for all graph-gated tensors: amplitude $\le\mathrm{GR}/3$ and $\limsup\mathrm{AR}/\mathrm{GR}\le4/3$, sharp for even directed cycles | [Proof](Proof.md), §6 |

## What is new versus known

The setting and the questions come from *Analytic rank of bilinear maps along finite-field extensions: oscillation in order three, asymptotic periodicity, and the constant $C_3$* (Hexagon 2612.04006). Its Question 17.5 asks which patterns occur, and its Question 17.4 asks whether the amplitude is always at most $\mathrm{GR}/3$. That paper treats gated chains, which correspond to directed cycles here. Question 17.5 was answered in Hexagon 2612.04554 (T. S. Tomar), whose tensors carry a gate for every ordered pair of distinct sites, in format $D^2\times2D\times2D$. According to that paper, Question 17.4 fails in general, by tensors with couplings of higher arity.

New here:
- the family $T_G$ for arbitrary invariant digraphs, with an exact zero count and a self-contained computation of AR and GR (Theorem A);
- smaller formats: $\frac{p(p+1)}2\times2p\times2p$ and first dimension $O(p^{3/2})$ for $[p\nmid m]$ (Propositions B and D);
- the graph inequality of Theorem E and the barrier of Corollary F. These show that Question 17.4 has a positive answer on the whole graph-gated class, so that any counterexample must use couplings beyond graphs.

Corollary C itself is a reproof of the known realisability theorem.

## Open questions

- What is the smallest format of a tensor realising $[p\nmid m]$?
- Is there an exact inequality at fixed $q$ (not only as $m\to\infty$) behind Corollary F?
- Which amplitudes are possible for tensors built from $3$-uniform hypergraph couplings in the same way?

## References

- S. Kopparty, G. Moshkovitz and J. Zuiddam, Geometric rank of tensors and subrank of matrix multiplication, arXiv:2002.09472.
- *Analytic rank of bilinear maps along finite-field extensions: oscillation in order three, asymptotic periodicity, and the constant $C_3$*, Hexagon 2612.04006.
- T. S. Tomar, Hexagon 2612.04554, section "Étale-Algebra Tensors and Finite-Field Oscillation Patterns".

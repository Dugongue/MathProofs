# Prime-power congruences for Lucas V sequences

**Credit.** Congruences of this form are classical: \(V_n=\alpha^n+\beta^n\) is the power-sum sequence of the roots of \(x^2-Px+Q\), and such sequences satisfy the Gauss congruences. The contribution here is the Lean proof.

Let \(V_0(P,Q)=2\), \(V_1(P,Q)=P\) and \(V_{r+2}=P V_{r+1}-Q V_r\). For every \(P,Q\in\mathbb Z\), prime \(p\) and \(k,n\geq 0\), one has
\[
V_{p^{k+1}n}(P,Q)\equiv V_{p^kn}(P,Q)\pmod {p^{k+1}}.
\]
This is the unconditional congruence of [Ross, Shen and Cai, Corollary 2.4(c)](https://arxiv.org/abs/2512.03468), with the exponent index shifted by one. The Lean conclusion includes \(n=0\), where both sides equal 2.

## Proof

In the ring adjoining a root \(a\) of \(X^2-PX+Q\), put \(b=P-a\). Then \(a+b=P\), \(ab=Q\), and the recurrence gives \(V_r(P,Q)=a^r+b^r\). Apply this identity to the roots \(a^n,b^n\) to obtain \(V_p(V_n(P,Q),Q^n)=V_{pn}(P,Q)\). The base ring injects into its monic quadratic extension, so the identity holds in the base ring itself.

In characteristic \(p\), Frobenius gives \(V_p(P,Q)=P^p\). Apply this over \(\mathbb F_p[X,Y]\) with \(P=X,Q=Y\) to see that in \(\mathbb Z[X,Y]\),
\[
V_p(X,Y)=X^p+pW_p(X,Y)
\]
for an integral polynomial \(W_p\).

For \(d\geq1\), if \(x\equiv y\pmod{p^d}\), then \(x^p\equiv y^p\pmod{p^{d+1}}\). In the geometric-sum factorization of \(y^p-x^p\), the factor \(y-x\) contributes \(p^d\). The remaining factor is congruent to \(p y^{p-1}\) modulo \(p\) because \(x\equiv y\pmod p\). Fermat's little theorem and induction then give \(Q^{p^{k+1}n}\equiv Q^{p^k n}\pmod{p^{k+1}}\).

For the base case, \(V_{pn}=V_p(V_n,Q^n)\equiv V_n^p\equiv V_n\pmod p\). For the induction step, let \(i=p^kn\) and \(j=p^{k+1}n\). The induction hypothesis gives \(V_j\equiv V_i\pmod{p^{k+1}}\). The corresponding \(Q^j\) and \(Q^i\) are also congruent modulo \(p^{k+1}\), so the two evaluations of \(pW_p\) agree modulo \(p^{k+2}\). The power terms \(V_j^p\) and \(V_i^p\) agree modulo \(p^{k+2}\) by the same lifting argument. The polynomial decomposition and index identity now give \(V_{pj}\equiv V_{pi}\pmod{p^{k+2}}\).

The Lean proof is `LucasFrobenius.lucasV_prime_power_index_congr` in [LucasPrimePowers.lean](LucasPrimePowers.lean). The separate audit prints its axiom dependencies.

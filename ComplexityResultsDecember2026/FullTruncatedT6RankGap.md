# Open exact rank of full binary truncated multiplication at length six

**Status:** Open-target ledger, not a theorem closure. The cited published bounds and the explicit 14-product certificate are verified; no exact-rank closure is claimed.

Let $\mathrm T_6$ be full multiplication of two arbitrary six-coefficient polynomials over $\mathbb F_2$, reduced modulo $x^6$:
\[
\mathrm T_6:\mathbb F_2^6\times\mathbb F_2^6\to\mathbb F_2^6,
\qquad (a,b)\mapsto (a(x)b(x)\bmod x^6).
\]
This is **different** from multiplication with a two-coefficient linear first factor, for which the exact rank is known from the separate restricted-family proof. The current published bounds are
\[
13\le \operatorname{rank}_{\mathbb F_2}(\mathrm T_6)\le14.
\]
The lower bound 13 is Theorem 2 and Table 6 of Chengu Wang, [*Automated Lower Bounds for Bilinear Complexity over Finite Fields*](https://borowiecki.dev/pdf/2603.07280#page=17), 2026. The upper bound 14 in that table is attributed to Murat Cenk and Ferruh Özbudak, [*Multiplication of polynomials modulo $x^n$*](https://doi.org/10.1016/j.tcs.2011.02.031), Theoretical Computer Science 412 (2011), 3451–3462. No claim that either 13 or 14 is the exact rank is made here.

## Independently checked 14-product upper certificate

For completeness, the following ordered triples of decimal six-bit masks $(u,v,w)$ specify fourteen products $(u\cdot a)(v\cdot b)$ and output vector $w$. Bit $0$ (the least significant bit) is the constant coefficient; bit $i$ selects coefficient $i$. All operations are in $\mathbb F_2$:
\[
\begin{array}{rrrrrrr}
(1,1,47)&(1,34,32)&(2,21,48)&(3,26,16)&(4,11,56)&(5,9,24)&(8,5,28)\\
(10,4,44)&(13,6,4)&(14,7,20)&(20,2,22)&(21,3,54)&(22,1,38)&(36,1,32).
\end{array}
\]
The certificate is checked by the $216$ coefficient identities
\[
\bigoplus_{t=1}^{14}u_{t,i}v_{t,j}w_{t,k}=\mathbf1_{i+j=k},\qquad 0\le i,j,k<6.
\]
This proves the upper bound 14 directly; it does not decide whether 13 is possible.
## Exact certificate target

Flatten along the six output coefficients. The resulting six-dimensional slice space $H\subset\operatorname{Mat}_{6\times6}(\mathbb F_2)$ has basis $H_k$, $0\le k<6$, where $(H_k)_{ij}=1$ exactly when $i+j=k$ for $0\le i,j<6$. A rank-13 upper certificate is a list of thirteen pairs of nonzero binary six-vectors $(u_t,v_t)$ such that
\[
H\subseteq\operatorname{span}\{u_tv_t^{\mathsf T}:1\le t\le13\}.
\]
The six output reconstruction vectors are then found by linear algebra. Conversely, a proof of rank at least 14 must exclude **every** such thirteen-matrix span, up to valid symmetries or a stronger invariant. Thus either a direct thirteen-pair certificate or a complete exclusion certificate settles this exact target.

## Remaining gap

The exact rank remains 13 or 14. Settling it requires a 13-product decomposition or a global exclusion certificate; the 14-product certificate above only proves the upper bound.

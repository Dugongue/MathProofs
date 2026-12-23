# Simultaneous lower bounds on the three gate counts

Consider a fixed unitary circuit of Hadamards, $T$ gates (allowing inverses) and CNOTs, with any number of zero ancillas that may be discarded at the end. Write $h,t,g$ for the respective counts. Assume unhalved diamond error $0<\varepsilon<1$ for the positive $n$-qubit Fourier transform, $n\ge4$. All logarithms below are binary. Put $p=\cos^2(\pi/8)$ and $b=1-\varepsilon/2$.

## Theorem

Simultaneously,

$$
\begin{aligned}
h&\ge n+\max\{0,(\log(1/\varepsilon)-8+4\log b)/4\},\\
t&\ge\max\{2n-2+c^{-1}\log b,\ (\log(1/\varepsilon)-4)/2\},\\
g&\ge n-1-\lfloor\log b/\log p\rfloor ,
\end{aligned}
$$

where $c$ is defined in [the adaptive bound](Magic.md). For $\varepsilon<1-\cos(\pi/8)$ one may replace the first term of the $t$ maximum by $2n-2$. In particular this regime requires at least

$$
4n-3+\max\{0,(\log(1/\varepsilon)-8+4\log b)/4\}
$$

gates. The precision charge on Hadamards adds to the $T$ and connectivity costs.

### A common arithmetic observation

Use $A=X+(\sqrt2-1)Y$, $D=4-2\sqrt2$, so $A^2=DI$. The state $(|0\rangle+e^{i\pi/8}|1\rangle)/\sqrt2$ has eigenvalue $\sqrt D$. For a nonzero vector with squared norm $P$, unnormalized expectation $u$ of $A$, and conditional failure probability $q$ on this test, $u=\sqrt D P(1-2q)$. Suppose $(\sqrt2)^kP,(\sqrt2)^ku\in\mathbb Z[\sqrt2]$ and conjugation $\sqrt2\mapsto-\sqrt2$ gives $(u')^2\le D'(P')^2$. Then

$$
q\ge q(1-q)=\frac{DP^2-u^2}{4DP^2}
\ge\frac{1}{32\cdot4^k P^2(P')^2}.
$$

Indeed $2^k(DP^2-u^2)$ has nonzero integer norm since $DD'=8$ excludes $D$ being a square in the field. Bound the conjugate factor by $2^k D'(P')^2$. This test follows [Mele, Eisert and Bittel](https://hexagonmath.org/2612.05861v2).

### Hadamards

A basis input has joint output support at most $2^h$. Its visible support must carry at least $b>1/2$ of the ideal uniform probability, hence $h\ge n$. Now use input $1$. The output bit of place value $2^{n-4}$ has the test state above in the ideal product. Condition on the remaining visible bits $y$, of which there are $M=2^{n-1}$ possible strings. Keep all garbage and multiply each resulting vector by $\sqrt M$. Write $P_y$ for its squared norm, so the uniform average of $P_y$ is one.

With $\zeta=e^{i\pi/4}$ every scaled amplitude belongs to $(\sqrt2)^{-(h-n+1)}\mathbb Z[\zeta]$ by expanding paths. Thus the test applies with $k=2(h-n+1)$. Indeed its two cleared quantities are real cyclotomic integers in $\mathbb Z[\zeta]$, whose real part subring is $\mathbb Z[\sqrt2]$ by expanding in $1,\zeta,\zeta^2,\zeta^3$. The automorphism $\zeta\mapsto\zeta^3$ commutes with complex conjugation, sends $\sqrt2$ to $-\sqrt2$, and leaves the conjugated circuit unitary. Consequently the uniform average of $P_y'$ is one. The transformed observable is Hermitian and squares to $D'I$, giving the required inequality.

The occupied fraction $\alpha$ is at least $b$ by the visible support test. On occupied strings both squared norms are positive. By convexity of $1/(uv^2)$ on the positive quadrant (its logarithm is convex), averaging first on these strings gives

$$
\varepsilon/2\ge M^{-1}\sum_{P_y>0}P_y q_y
\ge \frac{\alpha^4}{32\cdot4^{2(h-n+1)}} .
$$

Here the two conditional mean norms squared are at most $1/\alpha$. Taking logarithms gives the claim.

### Phase gates

Use the same input and test without conditioning. Propagate $A$ backwards. Clifford conjugations permute signed Paulis and each $T$ or inverse introduces at most a factor $1/\sqrt2$ in the denominator. The conjugated circuit again gives the required observable bound. Thus $P=P'=1$, $k=t$ suffice. Apply the arithmetic observation and separately [Theorem 1 on the Choi fidelity](Magic.md), where the cost is deterministic.

### CNOTs

Form the interaction graph on all wires with one edge per CNOT. In the Bell-input experiment assign each reference to the component of its input. The Choi output is a product over components. For any union of components against its complement, its fidelity is bounded by the largest squared Schmidt coefficient of the ideal Choi vector, by convex decomposition into pure products.

Use the indexing of [the cut theorem](Cuts.md). A separated diagonal pair forces fidelity at most $1/2$. Hence every pair lies in one component. If $k$ components contain inputs, label the aligned pairs by component in order of index. Consecutive unequal labels define a connected graph on those $k$ labels. Two-color a spanning tree and group components by color. At least $k-1$ transitions cross. The adjacent intervals for these transitions are disjoint within each direction. The infinity bound of the cut theorem gives $b\le p^{k-1}$. Connecting the $n$ input wires into $k$ components needs at least $n-k$ edges even with extra vertices. This proves the last inequality, independently of output wire permutations.


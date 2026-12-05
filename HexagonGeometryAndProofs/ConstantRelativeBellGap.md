# Exact Bell degree regimes at a constant relative gap

Goel's Conjecture 4.1 asks for a connected family of bipartite XOR Bell inequalities with a constant relative quantum–classical gap and an unbounded classical sum-of-squares degree inside that gap. Here is an explicit family with an exact four-regime diagram. A second construction gives linear certificate degree on a fixed positive fraction of the gap. All graphs are simple, unweighted, and connected. [Goel, §4](https://hexagonmath.org/pdf/2612.00420v1#page=10)

For a graph with Laplacian \(L\), use \(B_L=A^\top LB\) on two families of self-adjoint sign observables. The two families commute with each other. In the classical quotient all signs commute. Write \(\beta_C,\beta_Q\) for the classical and quantum optima. The degree of a certificate \(\gamma-B_L=\sum_jp_j^*p_j\) is \(2\max_j\deg p_j\).

## Laplacian Bell bounds

Put \(D(x)=x^\top Lx=4\,\mathrm{Cut}_G(x)\) for sign vectors \(x\). The decomposition
\[
\gamma-A^\top LB=\tfrac12(A-B)^\top L(A-B)
+\tfrac12(\gamma-D(A))+\tfrac12(\gamma-D(B))
\]
holds in both quotients. Its first term is a sum of squares of linear forms, and specializing \(A=B=x\) gives the reverse degree comparison. Thus \(\beta_C=4\operatorname{MaxCut}(G)\), and the minimum classical certificate degree equals that of \(\gamma-D(x)\) for a nonconstant objective.

The quantum optimum is the maximum of \(\sum_{\{u,v\}\in E}\|p_u-p_v\|^2\) over real unit vectors \(p_u\). Indeed \(A_u\psi\) and \(B_v\psi\) give real vector correlations by taking real parts of their inner products. The displayed decomposition gives the upper bound by the diagonal vector optimum. Conversely correlations \(\langle p_u,p_v\rangle\) are realized on a maximally entangled state by \(M(p_u)\) and \(M(p_v)^T\), with \(M(p)=\sum_jp_j\Gamma_j\) for anticommuting Hermitian involutions orthonormal under normalized trace. For planar vectors take the real Pauli matrices \(X,Z\).

At \(\beta_Q\), the diagonal Gram SDP has an attained dual \(\Lambda-L\succeq0\) with \(\Lambda\) diagonal and \(\operatorname{Tr}\Lambda=\beta_Q\), by strict primal feasibility. Then
\[
\beta_Q-B_L=\tfrac12(A-B)^\top L(A-B)
+\tfrac12 A^\top(\Lambda-L)A+\tfrac12 B^\top(\Lambda-L)B
\]
is a sum of squares of linear forms in both quotients. Above \(\beta_Q\) add a constant square. Below \(\beta_Q\) evaluation on an optimal state precludes every noncommutative certificate. A commutative degree-two certificate lifts to a noncommutative one, because the coefficient of each distinct same-side pair is zero in the commutative expansion, so both orderings also cancel without commuting the variables. [Goel, Lemma 2.1](https://hexagonmath.org/pdf/2612.00420v1) · [Wehner](https://arxiv.org/abs/quant-ph/0510076)

## Exact degree diagram

Fix \(s\ge2\) and attach \(T=s(s+1)\) triangles to \(K_{2s+1}\) by identifying one vertex of every triangle with the same chosen clique vertex. All other vertices are fresh. Then
\[
\beta_C=12s(s+1),\qquad \beta_*=\beta_C+1,\qquad
\beta_Q=\beta_C+1+s(s+1).
\]
In particular \((\beta_Q-\beta_C)/\beta_C\ge1/12\).

| Threshold | Classical degree | Noncommutative degree |
|---|---:|---:|
| \(\gamma<\beta_C\) | \(\infty\) | \(\infty\) |
| \(\beta_C\le\gamma<\beta_*\) | \(2s+2\) | \(\infty\) |
| \(\beta_*\le\gamma<\beta_Q\) | \(4\) | \(\infty\) |
| \(\beta_Q\le\gamma\) | \(2\) | \(2\) |

For \(K_k\), the one-family value on signs or unit vectors is \(k^2-\|\sum_i x_i\|^2\). The clique has classical value \((2s+1)^2-1\) and vector value \((2s+1)^2\), attained respectively by the most balanced sign split and a regular polygon of unit vectors. Each triangle has the corresponding values 8 and 9. The values add because an optimizing triangle cut can be flipped to match its root sign, and an optimizing planar triangle can be rotated to match the root vector. The quantum optimum is attained with one qubit per party.

The clique remainder at its classical ceiling is \((\sum_i x_i)^2-1\), which has a degree-\(2s+2\) certificate by the quadratic Boolean theorem of Fawzi–Saunderson–Parrilo. Each triangle remainder \((x+y+z)^2-1\) has the certificate \(\tfrac12((x+y)(x+z))^2\) modulo Boolean relations. At \(\beta_*\) the extra constant 1 makes the clique remainder a square of a linear form. These certificates add and transfer to the Bell form. [Fawzi–Saunderson–Parrilo](https://arxiv.org/abs/1503.01207)

Below \(\beta_*\), specialize both Bell families to the same signs and both nonroot signs of every triangle to the negation of the root. Every triangle then contributes exactly 8. The resulting clique polynomial is \((\gamma-\beta_*)+(\sum_i x_i)^2\). The degree-\(2s\) odd-knapsack pseudoexpectation gives zero to \((\sum_i x_i)^2\) and is nonnegative on squares of degree at most \(s\), so its value on the specialized remainder is negative. The specialization preserves degrees. In the degree-four regime the matching lower bound is the degree-two comparison above. Below \(\beta_C\) a true assignment refutes the bound. [Goel, proof of Theorem 1.1(b), using Grigoriev and Laurent](https://hexagonmath.org/pdf/2612.00420v1#page=7)

## Linear degree on a fixed fraction of the gap

There is also an infinite family of connected simple unweighted graphs \(G\) with
\[
(\beta_Q-\beta_C)/\beta_C\ge1/128,\qquad
d_{\mathrm{SoS}}(\gamma)=\Theta(|V(G)|)
\quad \left(\beta_C\le\gamma\le\beta_C+\frac{\beta_Q-\beta_C}{288}\right).
\]

Start with \(m=100n\) 3-XOR constraints on \(n\) Boolean variables, each using three distinct variables. Use instances for which every assignment violates at least \(m/4\) equations, while a degree-\(\Omega(n)\) Boolean pseudoexpectation assigns satisfaction probability 1 to every equation. Schoenebeck's linear-round theorem gives the pseudoexpectation with high probability on the random instances. With independent uniform right sides, the probability that an assignment violates fewer than \(m/4\) equations is at most \(\exp(-m/8)\), so the required actual soundness holds with high probability by the union bound. [Schoenebeck, Theorem 12](https://schoeneb.people.si.umich.edu/papers/LasserreNew.pdf)

Represent each equation by four ordinary 3-CNF clauses excluding its four falsifying assignments. A violating assignment falsifies exactly one of those clauses. Add a shared sign \(f\), with truth defined as having the sign opposite to \(f\). A clause \((l_1\lor l_2\lor l_3)\) says that \((l_1,l_2,l_3,f)\) is not constant. Replace it by the two three-sign nonconstancy conditions
\[
\operatorname{NAE}(l_1,l_2,y),\qquad \operatorname{NAE}(-y,l_3,f)
\]
with a fresh \(y\). If \(l_1=l_2\) the first forces \(y=-l_1\), incompatible with the second exactly when all four original signs coincide. If \(l_1\ne l_2\) the first is automatic and the second can be met. Thus exactly two conditions can be satisfied for a true clause and exactly one for a false clause.

A triangle on three signed literals scores two cut edges for every nonconstant triple and zero otherwise. To realize the triangle in an actual unsigned graph, each conceptual edge is a fresh path. Give it length three if it wants its endpoint variable signs different and length two if it wants them equal. Its best cut, for fixed endpoints, cuts its length minus one plus an additional edge if its desired relation holds. This follows by alternating along the path when that parity is possible and violating alternation at just one edge otherwise. Paths have private interiors, so the graph is simple even when endpoint pairs recur. Each clause links its occurring variables and its auxiliary \(y\) to \(f\), so omitting unused variables makes the graph connected. There are \(24m\) paths and at most \(72m\) edges, and the vertex count is \(\Theta(m)\).

Let \(M_0\) be the sum of the path lengths minus one per path, and let \(K=M_0+16m\le64m\). For any assignment of the original variables, the optimal auxiliary and path choices give exactly \(K-2u\) cut edges when \(u\) XOR equations fail. Indeed a true 3-CNF clause contributes 4 beyond the path baselines and a false one contributes 2. All auxiliary choices are independent after the original signs and \(f\) are fixed. A global sign flip lets any cut be taken with \(f=1\). Thus the actual maximum cut is at most \(K-m/2\).

For each possible assignment to the three input signs of an equation, with \(f=1\), choose an optimizing local extension. Every new vertex sign is then a Boolean function of at most three original signs, hence admits a multilinear polynomial representation of degree at most three. Substitution gives a homomorphism of the Boolean quotient algebras, with degree inflation at most three, carrying the cut to \(K-2u\). It pulls the 3-XOR pseudoexpectation back to degree \(\Omega(n)=\Omega(|V(G)|)\) on the graph signs, with expected cut \(K\). In particular its degree-two sign Gram matrix is positive semidefinite with diagonal 1, so its real unit-vector realization gives \(\beta_Q\ge4K\).

For any \(\gamma<4K\), the pulled-back pseudoexpectation gives \(\gamma-D(x)<0\) in expectation, ruling out a certificate below \(\Omega(|V(G)|)\). For \(\gamma\ge\beta_C\) the one-family polynomial is nonnegative on the Boolean cube. Representing it by squared indicators of individual assignments gives degree at most \(2|V(G)|\). The equality of minimum degrees for the one- and two-family objectives transfers both results.

We have \(\beta_C\le4K-2m\le256m\), so the relative gap is at least \(1/128\). Also \(\beta_Q\le4|E(G)|\le288m\), while \(4K-\beta_C\ge2m\). This places the stated closed interval strictly below \(4K\). The result uses the classical 3-XOR gap but the comparison to the exact quantum ceiling is guaranteed by a degree-two Gram witness for the same graph.

Lean verifies the two path optimizations, the two-triangle clause optimization, and the resulting 3-XOR clause totals. The graph and degree transfers above are written proofs.

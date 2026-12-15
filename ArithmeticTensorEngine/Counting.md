# Recovering graph colorings from one prime

*Written proofs for review. No claim of priority or formal verification.*

## 1. What the oracle is given

Use the free-corner pencil of [Ganz, Complex Tensor Border Rank Is NP-Hard, Chapters 3–5](https://hexagonmath.org/pdf/2612.02001v1). An input is a partite graph $A$ with $k\ge5$ nonempty parts and no full clique, together with degree $d=\lceil k/2\rceil+1$. The matrix $M$ has as its rows the coefficients of all two-by-two minors of the pencil multiplied by all monomials bringing them to degree $d$. Write $a,e$ for the numbers of vertices and edges, $c_s$ for the number of cliques of size $s$. There are $r=1+e+a-k+1$ variables and $D=\binom{r+d-1}{d}$ monomials. By the [integral quotient calculation](Integral.md), the rational rank of $M$ is $q=D-1-e$. At 2 define

$$
S_b=\exp(P_{2,b}(M)),\qquad
F_b=q-S_b=\sum_{s=3}^{k-1}c_s(1-2^{-b v_2(s-2)}).
$$

The matrix sites are one unit apart, $b$ is a positive integer scale, and logs are natural. The exact output requested is a rational number, either $S_b$ or $S_b/q$ with the known $q$. The latter is the exponential of the negative local loss. The formula uses the matrix rules at a finite place from [Simultaneous adelic comparison, §1](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf). Smith operations are invertible integrally, so a nonzero diagonal entry $z$ contributes $2^{-b v_2(z)}$ before taking the logarithm. The cyclic summands of order $s-2$ in the integral quotient account for all nonunits at 2. The matrix calculation is elementary and does not require the global existence theorem.

The input describes $M$ succinctly. The reduction can even output the explicitly listed pencil and the degree with the format parameters. Materializing $M$ can be exponential. The hardness statement is not about Smith reduction on an explicit matrix. Every pencil below is a negative instance at the slice-count threshold, since $1+e<r$ in the rational Hilbert test.

## 2. One exact value at one prime

**Theorem.** The number of labeled proper three-colorings of any simple graph $G$ on $m\ge1$ vertices can be computed from one exact value $S_b$ at 2 by a polynomial-time construction and polynomial-time postprocessing. The scale and degree are $O(m+1)$. No selector is needed for this observation.

Choose the least integer $h\ge1$ with $n=2^h+2\ge m$. Make $m$ parts with three colors each. Between different parts allow all pairs except equal colors on an edge of $G$. Add $n-m$ singleton parts compatible with each other and all colors. Add one last part with one isolated vertex. Now $k=n+1$ and $c_k=0$. A clique of size $n$ must avoid the isolated vertex and fill every other part. Thus $c_n$ counts exactly the desired colorings.

Put $b=a+1$ and $B=2^b$. If $n_j$ is the number of nonzero Smith entries of valuation $j$, then

$$
B^h S_b=\sum_{j=0}^h n_j B^{h-j}.
$$

Only $s=n$ has $v_2(s-2)=h$ among $3\le s\le n$. Consequently $n_h=c_n\le2^a<B$, and the least nonnegative residue modulo $B$ gives the answer. No bound on $n_0$ is needed. The variable count is quadratic, $\log D=O(m\log(m+2))$, and the denominator needs at most $bh+1$ bits. The same decoding works given a certified approximation to $S_b$ of absolute error strictly below $1/(2B^h)$ by rounding after scaling. This is a high-precision requirement.

For a triangle $n=4$, $h=1$, $a=11$, $b=12$. Its six colorings are the cliques of size four. Thus $F_b=6(1-1/4096)$. For the four-vertex complete graph, $n=4$ again and this quantity is zero.

## 3. Fix the prime and the scale

**Theorem.** Even with $b=1$ fixed, at most $m+1$ exact evaluations suffice. The queries can be issued nonadaptively. All use the same prime 2 and have $c_k=0$.

Take $n$ to be the smallest even integer at least $\max(4,m)$ and use the same singleton and isolated parts. For $t=1,\ldots,m+1$ replace each genuine color in each original part by $t$ twins with the same compatibilities. Treat twins as distinct choices inside their original part. A clique containing $j$ original parts gets $t^j$ lifts. Thus $F_1(t)$ is a polynomial in $t$ of degree at most $m$. Let $w_s=0$ for $s\le2$ and $w_s=1-2^{-v_2(s-2)}$ for $s\ge3$. Its coefficient of degree $m$ is

$$
[t^m]F_1(t)=\#\mathrm{Col}_3(G)\sum_{i=0}^{n-m}\binom{n-m}{i}w_{m+i}.
$$

Indeed a clique using all original parts determines a proper coloring and a subset of the added compatible singleton parts. The isolated vertex cannot join even one original part. The factor is positive since $n$ is even and at least four. Compute the coefficient by the $m$-th forward difference at 1 divided by $m!$ and divide by the displayed factor. The difference identity follows because one forward difference lowers degree by one and multiplies the leading coefficient by the former degree. All enlarged graphs have polynomial size and the rational arithmetic again uses polynomially many bits.

For example, for a triangle the values at $t=1,2,3,4$ are $3,24,81,192$. Their third difference is 18. Dividing by $3!$ and then by $1/2$ recovers 6.

Since proper three-colorings count homomorphisms into the loopless triangle, [Dyer and Greenhill, The complexity of counting graph homomorphisms](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf) give the counting-hardness input. Exact evaluation on this succinct family is therefore #P-hard under polynomial-time Turing reductions. We make no claim that a fixed-precision measurement has this hardness, or that computing the raw input tensor’s price encodes the answer. It is the integer relation matrix that carries the information.

## 4. Replay by a finite graph solver

For any vertex $v$, the clique polynomial satisfies $C_A(z)=C_{A-v}(z)+z C_{A[N(v)]}(z)$, with $C_\varnothing=1$. Indeed cliques containing $v$ correspond to cliques in its neighborhood after removing $v$, and all others avoid $v$. This gives an exact, potentially exponential replay of the score by recursion. A separate check counts three-colorings by eliminating graph variables while summing allowed assignments. Multiplying independent conditional counts and summing over the eliminated color counts each extension once. The two results must agree by §2.

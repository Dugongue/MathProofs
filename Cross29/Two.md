# A single two-dimensional catalyst erases arbitrary Diophantine traces

For three-tensors write $X\to_R Y$ when three linear maps over $R$ take $X$ to $Y$. Write $J_d$ for the tensor of shape $(1,d,d)$ with one slice $I_d$. In the product $\boxtimes$ each site groups its two indices. Borrowing $J_1$ does nothing.

**Theorem.** There are fixed binary tensors $U,Y$ of the same format and one zero position $a$ of $U$. Put $X_n=U+nE_a$. There are fixed totally real multiquadratic fields $B\subset L$ and a family of intermediate fields $K_A$ indexed by all $A\subseteq\mathbb N$, such that simultaneously

1. $X_n\to_{\mathcal O_{K_A}} Y$ exactly when $n\in A$.
2. For **all** $n$, even over $\mathbb Z$,
$$
 X_n\boxtimes J_2\ \longrightarrow\ Y\boxtimes J_2 .
$$
Thus every unsuccessful instance over $\mathcal O_{K_A}$ has minimum catalyst width exactly two, where width is the largest side. This holds even though the same returned tensor works at every input.
3. The triples of full integer rings for $B,K_A,L$ are locally isomorphic over the base at every rational prime. All the uncatalyzed conversions already work in every completed local valuation ring of $K_A$. The family can be chosen to preserve all nonempty meets and joins of subsets in the field lattice. Alternatively all enumerable traces can be realized uniformly with computable fields.
4. For the same fields and each fixed number field $E$ and finite set $S$ of its finite places, there is a second fixed pencil, independent of $E,S,A$, evaluated at a polynomial $m_{E,S}(n)$ computable from $E,S$. Then the bare trace is again $A$ over every $\mathcal O_{K_A}\subseteq R\subseteq\mathcal O_{E K_A,S}$ and the same $J_2$ works integrally.

In particular, over **one computable full ring of integers** the uncatalyzed problem with just the varying entry is computably enumerable complete, despite the integral two-dimensional guarantee. The noncomputable information here can be in the domain. No assertion about Hilbert's tenth problem over $\mathbb Q$ is needed.

## 1. Recovering a scalar solution over an arbitrary domain

Given a finite system of polynomial equations with integer coefficients and a single integer parameter $m$, take the marked construction of [Catalysis, §2](Catalysis.md) with the ordinary circuit slices described in [Tensor, §3](Tensor.md). We use the original circuit for the equations, not the unbounded coefficient evaluation. Let $A(m),B'$ be the resulting tensors padded to equal format. Then for every characteristic-zero domain $R$,
$$
 A(m)\to_R B'\quad\Longleftrightarrow\quad
 \text{the equations have a solution in }R .
$$
Also a solution by commuting matrices of size $d$ gives a conversion with $J_d$, by the direct block construction. Use the same order of multiplications in the circuit.

Here are details on necessity, since descent of eigenvalues alone would only test integral extensions. Remove padding by inclusion and projection. Work over the fraction field. With the one-dimensional catalyst $J_1$ the slice space has dimension one, so the first exit in the marker argument is immediate by invertibility. The singleton and pair comparisons there force the whole label transformation to be $\lambda I$ with $\lambda\ne0$. Consequently the given matrix-side maps over $R$ satisfy
$$
 P A(x)Q=\lambda B'(x)
$$
in pencil notation, using $x$ now for the slice coefficients. A singleton marker reads $\lambda$ as an element of $R$. The first-site map gives the inverse scalar on labels by independence of the slices, so $\lambda$ is a unit. Rescale one map by its inverse.

Choose the coefficients killing both bare cores with the markers invertible as in Catalysis. Over the fraction field the marker-to-marker factors are invertible, so the off-diagonal equations kill the two mixing blocks needed for core extraction. These zero identities hold over $R$. The remaining anchor equation reads $P_0 Q_0=1$ on scalars. Normalizing by these units and reading ties and arithmetic slices gives the solution in $R$. This proves the equivalence without assuming $R$ normal. The parameter occurs only once and all fixed coefficients are binary.

## 2. A common solution of width two

Use the plane quartic and selected fields of [Orders, §§1–3](Orders.md), relying there on the construction in [Zhu, Theorem 4.1](https://hexagonmath.org/pdf/2612.09373v1#page=10). For the initial entry substitute its label polynomial at input $3n$ directly into the equation before forming the circuit, using the fixed program printing all natural numbers. The resulting single parameter is $n$. The scalar equivalence gives (1).

For every input the ambient field $L$ has a displayed point from an output step. Its coordinates are
$$
 T=t_s\in\mathbb Z,\qquad Y_{\rm curve}=\sqrt{a_s}-C^2 t_s^3,\qquad a_s,C\in\mathbb Z .
$$
They lie in $\mathbb Z[\sqrt{a_s}]$. Use the regular representation on the basis $1,\sqrt{a_s}$, so the radical acts by the integer matrix
$$
 \begin{pmatrix}0&a_s\\1&0\end{pmatrix}.
$$
The commuting matrix solution gives (2). Because $L/B$ splits completely at all places, the same point supplies an integral scalar solution in each finite completion, proving (3) by Orders. Even for every integer $k\ge0$ there is an integral uncatalyzed conversion from $X_n^{\boxtimes k}\boxtimes J_2$ to $Y^{\boxtimes k}\boxtimes J_2$ by reusing the same catalyst one factor at a time.

For (4) form the circuit once with the **label itself** as the single parameter. Use the label polynomial for the entry $(E,S)$ at input $3n$ from Orders. The exclusion of all groups from omitted steps holds even after adjoining $E$ and allowing denominators in $S$. Each selected step supplies an integral scalar point in the smaller field, and every label has the same type of quadratic point in $L$. This proves both assertions. We distinguish the two pencils because composition with a high-degree input polynomial inside a circuit is different from substitution in a single tensor coefficient.

## 3. What even all integer catalytic tests miss

For the full rings in (4), the truth of **every** exact catalytic conversion with integer input tensors is independent of $A$ for fixed $E,S$. Indeed $\mathcal O_{E K_A,S}$ is integral over $\mathcal O_{E,S}$ by taking finite levels and localizing the integral closures there. The rings of algebraic numbers integral over these domains agree by transitivity. Now use [the classification theorem](Invariant.md). This includes all prescribed integer denominators by absorbing the output factor into the target.

Thus on full rings of integers even knowing all integer catalytic tests, together with all the marked local ring data of (3), does not determine the one-entry bare conversion trace. The contrast persists separately on the full rings after each of the indicated finite extensions and localizations.

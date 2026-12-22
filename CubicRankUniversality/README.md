# Smooth cubics, tensor inequalities and algebraic complexity

Twenty informal results with proofs. These arguments use the mathematical inputs below. They have not been independently verified, and no priority claim is made.

**Main result — [Theorem 20](Completion.md).** To test a class of universal asymptotic rank inequalities one can restrict the inputs to smooth rational cubics of equal dimension. Even prescribing a different projective scheme as the minimum Hessian rank locus of each input leaves the answer unchanged. The proof also gives the same test using multiplication in strong Lefschetz algebras.

The two main steps are a finite criterion for inequalities and a completion that changes a prescribed tensor by only linear ordinary rank. The prescribed piece has much larger asymptotic rank. This keeps all normalized spectral values under simultaneous control.

## Reading guide

| Proofs | Results |
| --- | --- |
| [1–4. Smooth rational cubics](Cubics.md) | Arbitrary schemes as low Hessian rank loci, finite quadratic maps and Gauss maps, one fixed cubic with undecidable integral rank fibers, and Jordan schemes without square-zero linear forms |
| [5–8. Short algebras and groups](Algebras.md) | Sharp exponents for elementary abelian group-algebra quotients and special group commutators, smoothable cover growth, and one integral sequence for every fixed field |
| [9–13. Restrictions and networks](Networks.md) | Rank-preserving restrictions resistant to all further powers, weighted slice costs, exact three-site conversions, a convex polytope order, and uniform cancellation of arbitrary catalysts |
| [14–18. Universal rank inequalities](Inequalities.md) | Finite tests, all mixed-power profiles, sharp product inference, entropy reconstruction of polynomial ranks, and balanced multiplicative comparisons |
| [19–20. Linear-rank completion](Completion.md) | Preserving the Hessian scheme and smoothness with a low-cost correction, then transferring the universal tests and profile classification |

For the main result read 1, 14, 19 and 20 in that order. The algebra version also uses 4. Theorems 5–13 can be read independently of the cubic geometry.

## Notation

A tensor has three labeled factors over a fixed field. A restriction applies linear maps to the three legs. Write $\boxtimes$ for grouped product and $\oplus$ for direct sum. Flattening ranks are called local dimensions. Concise means all three flattenings have full row rank. Binary means zero-one entries. The rank $\mathrm{rk}$ counts pure summands, and

$$
R(T)=\lim_{k\to\infty}\mathrm{rk}(T^{\boxtimes k})^{1/k}
$$

is **asymptotic rank**. Matrix ranks are ordinary ranks. A cubic is identified with its symmetric trilinear polarization in characteristic zero. Isomorphic copies of a scheme in projective space retain their scheme structure, including nilpotents.

## Inputs and the separation argument

**Rectangular rank theorem.** We use Josh Alman, Austin Conner, Mateusz Michałek and Virginia Vassilevska Williams, [*The sharp universal exponent for asymptotic tensor rank*, v1](https://hexagonmath.org/2612.05793v1). For dimensions at most $n^a,n^b,n^c$, with $a\ge b\ge c\ge0$, the sharp limiting exponent over each field is

$$
D(a,b,c)=\begin{cases}
\min(a,b+c)&a^2\ge b^2+c^2,\\
abc/(2\,\mathrm{Area}(a,b,c))&a^2<b^2+c^2 .
\end{cases}
$$

The corresponding upper bound holds at every integer base $n\ge2$. The expansion bound supplies the $b+c$ term. On triangles $D$ is the smallest enclosing diameter. In particular the cubic exponent is $2/\sqrt3$.

**Spectral formula.** In the tensor formulation of [Strassen's asymptotic spectrum theorem](https://doi.org/10.1515/crll.1988.384.102), also discussed by [Wigderson and Zuiddam](https://doi.org/10.1090/bull/1880), $R(T)=\max_F F(T)$ over normalized nonnegative spectral points. They are additive on direct sums, multiplicative on grouped products and monotone under restriction. Ordinary addition is a restriction of direct sum by folding the legs. Hence both $F$ and $R$ are subadditive on ordinary sums. Sign and nonzero scalar changes preserve their values. Each nonzero tensor restricts to a scalar unit, and $F(T)$ lies between one and ordinary rank.

**Separated-family input to Theorems 14–20.** Here is the full argument for the version used. Given a fixed finite number of samples, choose distinct scalene acute shapes $a_s$ with $D(a_s)=1$, in one strict ordering chamber, as close as desired to the normalized equilateral shape. One can use the sines of three distinct angles near $\pi/3$ summing to $\pi$. Choose $\sqrt3/2<\beta<1$ larger than all coordinates, still arbitrarily close to $\sqrt3/2$.

For distinct shapes $a,b$ in the list, even after any permutations, $D(a+b)<2$. Indeed for a side triple $v$ the squared diameter is the maximum over probability triples $p$ of $4\sum_{\rm cyc}p_jp_k v_i^2$. This is four times the weighted variance of the triangle vertices. It is bounded by four times the squared enclosing radius, with equality for weights giving the center as a barycenter of boundary contacts. In an acute triangle the maximizing weights are all positive. If the midpoint of $a,b$ had diameter one, a maximizing quadratic at the midpoint would maximize at both endpoints and vanish on their difference by the parallelogram identity. Positivity forces equality of the two triples, impossible.

To get binary blocks, fix a large base $d$ and a near-extremizer $U$ in shape $\lfloor d^{a_s}\rfloor$ coordinatewise. In its $q$th power an entry depends only on the histogram of the $q$ letter triples. The histogram method comes from [Kaski and Michałek](https://doi.org/10.4230/LIPIcs.ITCS.2025.64). There are at most $(q+1)^h$ histograms for $h$ entries in $U$. Subadditivity applied to the weighted sum of their indicator tensors gives one binary block of rank at least $R(U)^q/(q+1)^h$. Taking $q=\lfloor\log_d n\rfloor$ and letting $d$ increase sufficiently slowly gives rank $n^{1+o(1)}$ within the prescribed dimensions. This diagonal choice works for a fixed finite list.

Embed the three alphabets disjointly in $\lceil n^\beta\rceil-1$ coordinates and sum the six permutations. Adjoin one new coordinate $z$, put ones at $(z,z,z)$ and at each permutation of $(i,i,z)$ for old $i$. The result $B_s$ is symmetric binary and concise because the slice at $z$ is the identity. Its rank is $n^{1+o(1)}$ by restriction and subadditivity. For two different blocks the 36 oriented products cost at most $36n^{2-\delta}$ for some fixed $\delta>0$ by the strict diameter inequality. The padding has ordinary rank $O(n^\beta)$, so all remaining products together cost $O(n^{1+\beta}+n^{2\beta})$. Thus $R(B_s\boxtimes B_t)/(R(B_s)R(B_t))\to0$ for $s\ne t$. This proves the required separation without assuming multiplicativity of $R$.

**Other classical inputs.** The arithmetic section uses the Davis–Putnam–Robinson–Matiyasevich theorem and the four-square theorem. The geometric arguments use standard dimension, flatness, and local-ring results. The finite criteria invoke real closed field quantifier elimination and linear programming duality. No effective scale for rectangular extremizers is assumed.

# Multiple zeta values as exact coefficients

**Status.** Informal deductions from [OpenAI, Algebraic independence of odd zeta values, Theorems 1.1–1.2 and Corollary 5.2](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/paper.pdf). These use only the ordinary multiple zeta algebra. They are independent of the proposed extension to fourth roots of unity.

## What numerical injectivity gives

1. **Hoffman basis and Zagier dimension.** The numerical values indexed by words on $2,3$, including the empty word, form a basis over either the rationals or the algebraic numbers, with no cancellation between weights. The count $d_w$ in weight $w$ satisfies $d_0=1$, $d_w=0$ for negative weights and $d_w=d_{w-2}+d_{w-3}$ for $w>0$, by deleting the final letter. These are direct results in the manuscript. [Brown, Theorem 1.1](https://arxiv.org/pdf/1102.1312) supplies the motivic counterpart.
2. **Descent of the single-valued map.** In [Brown, Theorem 1.1](https://arxiv.org/pdf/1309.5309), the homomorphism taking a motivic multiple zeta value to its single-valued version induces an unambiguous homomorphism on the numerical algebra. Indeed conjugate the homomorphism by the now injective period map onto its image. This sends $\zeta(2)$ to zero and $\zeta(2n+1)$ to $2\zeta(2n+1)$ for $n\ge1$. Thus the numerical homomorphism is not injective.
3. **Structure of the image.** The numerical single-valued algebra is polynomial on the single-valued values attached to odd-weight Lyndon words in the ordered alphabet $3<2$. A Lyndon word is lexicographically smaller than every proper nonempty suffix. Use [Brown, Theorem 1.1 and §§6–7](https://arxiv.org/pdf/1309.5309). A polynomial relation among their images would lift to a relation among the motivic generators. The same holds after extension of scalars to the algebraic numbers.
4. **A separate dimension series.** If $\ell_n$ counts those Lyndon words of weight $n$ before restricting to odd weights, the Hilbert series of the numerical image is $\prod_{n\ {\rm odd}}(1-t^n)^{-\ell_n}$ by counting monomials. This transfers [Brown, Corollary 7.4](https://arxiv.org/pdf/1309.5309). It differs from the full series $(1-t^2-t^3)^{-1}$ already at weight two.

## An optimal linear encoding of bilinear systems

Fix $s\ge1$ and a weight $w$. We want one linear functional on $\mathbb Q^s$ with coefficients in the **rational span** of weight-$w$ multiple zeta values that preserves all distinctions between residual vectors. Such a functional exists exactly when $s\le d_w$. The same criterion works with both occurrences of the rationals replaced by the algebraic numbers.

**Proof.** The target space has dimension $d_w$, forcing the bound by rank. For sufficiency, enumerate the first $s$ words of weight $w$ on $2,3$ in lexicographic order. Use their numerical values as coefficients. Their linear independence gives an injection, even over the algebraic numbers. The criterion is sharp even on integral vectors with coefficients in the rational span, since a nonzero rational kernel vector can be scaled to a nonzero integral one. $\square$

For example, $d_{11}=9$ and $d_{12}=12$. At weight twelve use six twos, four threes, and the ten arrangements of three twos and two threes. Thus twelve scalar residuals of [Manin’s systems, §7](https://arxiv.org/pdf/2007.10632) can be replaced by a single real bilinear expression with constant term, without changing the integral witnesses. Thirteen arbitrary rational residuals exceed the capacity of that weight. The bound concerns linear encodings on the full residual space. It does not constrain nonlinear encodings or encodings on a smaller set.

**A fixed equation family.** Apply this to the [fixed diagonal system](Sections.md) over the integers. Choose a single weight large enough for all rows, possible since the number of words with $j$ twos and $j$ threes at weight $5j$ is $\binom{2j}j$. Multiplying the equations by different basis values and summing yields a fixed diagonal quadratic form $Q$ and constants $a,b$ all with coefficients in that same weight, such that
$$
 \{t\in\mathbb N: \exists y\in\mathbb Z^N,\ Q(y)=a+bt\}
$$
is computably enumerable complete. Inputs and coefficients use exact symbolic descriptions. Individual integer witnesses can be verified by comparing rational coordinates in the chosen basis. The two polynomial solution formulas from the diagonal system still solve this equation identically over the corresponding coefficient extensions by linearity. No embedding of real zeta values in any particular local field is assumed.

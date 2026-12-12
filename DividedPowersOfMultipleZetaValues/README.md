# The divided power algebra of multiple zeta values at two

Let $R=\mathbb Z_{(2)}$, the rationals with odd denominator. Write $L$ for the $R$-span in $\mathbb R$ of all convergent multiple zeta values, including $1$. The shuffle rule makes $L$ a ring. Put
$$
d_r=2r-2-v_2(r),\qquad y_r=2^{-d_r}\zeta(2r+1)\quad(r\ge1).
$$

**Conditional written theorem.** The graded ring $L$ is a free divided power algebra over $R$. Its generators can be taken to be $\zeta(2)$ and one element for every Lyndon word in letters of weights $3,5,7,\ldots$, ordered by weight. For a single letter of weight $2r+1$ the generator can be taken to be $y_r$. Each longer word gives a generator of weight the sum of its letters.

In particular, for any finitely supported tuple of nonnegative integers $(a,b_1,b_2,\ldots)$, the **largest** integer $h$ such that
$$
\zeta(2)^a\prod_{r\ge1}\zeta(2r+1)^{b_r}\in 2^h L
$$
is
$$
h=v_2(a!)+\sum_{r\ge1}\bigl(d_rb_r+v_2(b_r!)\bigr).
$$
Here divisibility is in the full lattice of multiple zeta values of arbitrary depth. For example $\zeta(5)/2$ and $\zeta(7)/16$ belong to $L$ and neither can be divided by two again there. The same test on a rational polynomial in these ordinary zeta values takes the minimum over distinct nonzero monomials after adding the valuations of their coefficients.

We assume the [numerical Hoffman basis theorem](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) of OpenAI's December 12 manuscript and [Hirose's confluence reduction, Theorem 4](https://arxiv.org/pdf/2610.23719#page=2). The numerical basis assertion is used across weights. This is a written deduction from the manuscripts, with no independent kernel check. The structural input is [Brown's proof of the motivic Hoffman theorem](https://arxiv.org/pdf/1102.1312), in particular the valuations in his triangular matrices.

## The lattice and its filtration

Hirose gives spanning over $R$ by Hoffman values, those with arguments only $2$ and $3$. The numerical basis theorem makes this a basis. The period map from Brown's rational motivic multiple zeta algebra is therefore an isomorphism onto $\mathbb QL$, since it sends one rational basis to the other. We can work with the motivic coaction.

Filter $\mathbb QL$ by level, the number of threes in a Hoffman word. Use the intersection filtration on $L$, so that the level-graded lattices have the evident Hoffman bases. Write $F_{-1}=0$. We recall why multiplication respects the filtration. For each $r\ge1$, compose Brown's infinitesimal coaction $D_{2r+1}$ with a rational linear functional on the left indecomposables taking the class of $\zeta(2r+1)$ to $1$. Call the resulting operator $\partial_r$. These are derivations since passing to indecomposables kills products of positive-weight terms. By [Brown, Sections 5–7](https://arxiv.org/pdf/1102.1312#page=13), they lower level by at least one and their simultaneous maps on consecutive graded pieces are injective for every positive level. On those pieces only the specified value of the functional matters. Thus $F_\ell$ is the common kernel of all strings of $\ell+1$ such operators. Indeed a nonzero higher leading component survives some such string by successive injectivity. The iterated product rule now gives $F_iF_j\subset F_{i+j}$.

The positive-weight part of $L$ is closed under the operations $x\mapsto x^m/m!$. For a single admissible iterated-integral word the symmetric group on $m$ labelled copies acts freely on its shuffles, preserving the output word. Each coefficient is divisible by $m!$, and all output words are admissible. The multinomial theorem extends this to $R$-linear combinations. For $x$ of level at most $\ell$, its divided power has level at most $m\ell$ by intersection with the rational filtration.

## Normalizing Brown's matrices

Set $E_r=2^{d_r}\partial_r$. For each weight $N$ and level $\ell\ge1$ the simultaneous map
$$
\operatorname{gr}_\ell L_N
\ \longrightarrow\
\bigoplus_{r\ge1}\operatorname{gr}_{\ell-1} L_{N-2r-1},
\qquad x\longmapsto (E_rx)_r
$$
is an isomorphism over $R$. Negative weights mean zero. This assertion concerns the graded maps only.

In Brown's matrix convention each output column has a fixed $r$. By [Corollary 6.2 and the proof of Theorem 7.3](https://arxiv.org/pdf/1102.1312#page=17), the entries below its diagonal are even integers, and the diagonal has minimum valuation in its column, given by the coefficient $c_{3\,2^{r-1}}$ up to addition of an even integer. Here the exponent in a word denotes repetition. By [the computation after Corollary 4.4](https://arxiv.org/pdf/1102.1312#page=13) that valuation is $2-2r+v_2(r)=-d_r\le0$. Scaling the column by $2^{d_r}$ therefore gives integral entries over $R$, unit diagonal and zeros below it modulo two. This proves the isomorphism, using the same scaling in all weights and levels for each given letter.

The level-zero ring is the divided power ring on $t=\zeta(2)$. In weight $2m$ its basis element $\zeta(\{2\}^m)=\pi^{2m}/(2m+1)!$ differs from $t^m/m!$ by the unit $6^m m!/(2m+1)!$, because $v_2((2m+1)!)=m+v_2(m!)$.

Iterate the simultaneous isomorphism to level zero, recording the successive letters $2r+1$ in order. This identifies the graded lattice with
$$
\operatorname{gr}_F L \simeq \Gamma_R(t)\otimes_R
  \operatorname{Sh}_R(3,5,7,\ldots),
$$
where $\Gamma$ denotes the divided power algebra and $\operatorname{Sh}$ the word module with shuffle product. It is an algebra isomorphism. Indeed on level $i+j$ the product rule applied to a string of length $i+j$ leaves precisely the choices of $i$ operators on the first factor and $j$ on the second, in their original orders. This is shuffle multiplication with the coefficients multiplied in level zero.

## Lifting the generators

For a totally ordered alphabet, the shuffle algebra over $R$ is the divided power algebra on Lyndon words. Indeed take the unique nonincreasing Lyndon factorization of each word. Shuffle its factors, dividing by the factorial of the multiplicity of each repeated factor. The result is integral by the free symmetry on labelled shuffles and has leading word the original word with coefficient one, by the [Lyndon shuffle triangularity theorem](https://reutenauer.math.uqam.ca/wp-content/uploads/2024/04/LyndonWordsFreeAlgebras-Shuffles1989.pdf#page=13). This is a triangular basis change in each weight.

Choose homogeneous lifts of these graded generators and of $t$. All their divided monomials lie in $L$ by the shuffle divisibility argument. Their leading components are precisely the graded divided monomials, as follows by computing first over $\mathbb Q$. Thus they are an $R$-basis by the finite filtration in each weight. Their multiplication is the divided power law inside $\mathbb QL$.

To obtain the claimed single-letter lifts, use [Zagier's formula as stated by Brown, Theorem 4.1](https://arxiv.org/pdf/1102.1312#page=11), with the increasing summation convention. It gives
$$
\zeta(\{2\}^{r-1},3)
=\sum_{j=1}^{r}2(-1)^j
\left(\binom{2j}{2r}-(1-2^{-2j})2j\right)
\zeta(2j+1)\zeta(\{2\}^{r-j}).
$$
The coefficient preceding each product has valuation exactly $-d_j$. Indeed the contribution from the binomial term is even and the other term has valuation $2-2j+v_2(j)\le0$. Induction on $r$ now gives $y_r\in L$ with level at most one, because the coefficient of $y_r$ in this identity is a unit. The coaction of an odd single zeta gives $E_jy_r=\delta_{jr}$, so $y_r$ lifts precisely the letter $2r+1$. The divided monomial basis immediately gives the stated optimal divisibilities.

## All powers of the positive-weight ideal

There is a further integral consequence. Write $I$ for the ideal of positive weights, let $x_i$ range over the chosen generators and put
$$
X_\alpha=\prod_i x_i^{\alpha_i}/\alpha_i!,\qquad
m=\sum_i\alpha_i,\qquad s=\sum_i s_2(\alpha_i),
$$
where $s_2$ counts binary ones. For $q\ge1$, the ideal $I^q$ is diagonal in this basis. Its coefficient ideal at $X_\alpha$ is zero for $m<q$, and otherwise is
$$
2^{\max(0,q-s)} R.
$$

Indeed a product of $q$ positive divided monomials with exponent vectors summing to $\alpha$ contributes the product of the corresponding multinomial coefficients. By the factorial valuation formula its valuation is the total binary digit count of the $q$ vectors minus $s$. This is nonnegative and at least $q-s$. For $q\le s$, partition the original binary digits into $q$ nonempty groups. This gives valuation zero. For $s<q\le m$, split a power of two in its own coordinate into two equal halves repeatedly until there are $q$ pieces. Put one piece into each vector. This attains $q-s$, proving the formula. It describes all elementary divisors of these ideal inclusions weight by weight.

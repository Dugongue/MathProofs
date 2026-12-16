# ProofAtlas 404 · Integer tilings and universal spectra

**Finding.** The necessity of (T2) for finite integer tiles was already announced in [Li, Wu, Hu, Wang, Wang and Zhu, Theorem 1.1](https://arxiv.org/abs/2609.14026v1) and [Prajapati, Theorem 1](https://arxiv.org/abs/2609.22280v1). Both submissions are dated 12 September 2026. [Kiss, Marshall, Matolcsi and Somlai, Remark 1.1](https://arxiv.org/pdf/2611.13593), records the claims and explicitly leaves correctness conditional. We reviewed the mathematical argument in *Owned digits and common complements in finite tilings* on its own merits. We found no substantive gap and no basis for priority on (T2).

## What the earlier work covers

| Step | Comparison |
| --- | --- |
| Local row or column partition | [Tao, Proposition 17](https://terrytao.wordpress.com/2011/11/19/some-notes-on-the-coven-meyerowitz-conjecture/) gives the square-free version. [Li and coauthors, Lemmas 3.1–3.2 and Theorem 3.3](https://arxiv.org/pdf/2609.14026) treat the cyclic prime-power reduction. |
| A common direction on the quotient | [Prajapati, Lemma 5](https://arxiv.org/pdf/2609.22280) already proves the convolution and Frobenius step for any finite abelian quotient of order prime to the chosen prime. Allowing such a quotient at that step is prior work. |
| Smaller tilings and prime-power levels | [Li and coauthors, Theorem 3.3 and Proposition 4.2](https://arxiv.org/pdf/2609.14026) provide cyclic two-factor descent with common complements and control of the cyclotomic data. |
| Relabeling and replacement | In the cyclic case prefix relabelings preserve divisors of differences, so [Łaba and Londner, Lemma 3.4](https://arxiv.org/pdf/2407.11374) applies. Standard complements follow from their [Proposition 3.4 on integer tilings](https://arxiv.org/pdf/2106.14042) and (T2). |
| Common spectra in cyclic groups | [Łaba, Theorem 1.5(i) and its proof](https://arxiv.org/pdf/math/0010169) builds frequencies from prime-power zeros. All complements of a fixed tile own exactly the remaining levels. With (T2) the same frequencies therefore work for all of them. |
| Adjoining coprime factors | [Zhou, Theorem 1](https://zhou.ac.cn/articles/spectra.pdf) proves that the universal spectrum property passes from $H$ to $H\times C_p$ when $p$ is prime and $p\nmid\lvert H\rvert$. Iteration gives the forward implication for a square-free factor. Repeating the same prime violates the hypothesis. |

For a single coprime cyclic factor $P$ of arbitrary order, the distinction worth recording is the role of **repeated prime powers over a noncyclic residual group**. At the level of individual tiles the result compares the spectra of all complements of one tile with the spectra of all common complements of its projected sections. We did not locate this exact equivalence in the sources above. That search cannot establish originality.

## Proof checks

Let $P$ be a product of cyclic groups of distinct prime-power orders and $H$ a finite abelian group of order coprime to $\lvert P\rvert$. An exact sum means unique representation. A factor owns $(p,k)$ when its sum at the pure character of order $p^k$ vanishes. An adaptive section fixes its owned digits, each as a function of lower digits of the same prime coordinate.

1. **No double ownership.** A tiling has a zero in at least one factor at each such character. Each distinct owned power of $p$ supplies a distinct monic cyclotomic divisor with value $p$ at one. The product of the factor cardinalities equals the group order, so there is no room for duplication.
2. **Removing the carry.** For $C_{p^a}\times K$, with $p\nmid\lvert K\rvert$, a nontrivial upper character of order $p^b$ lifts to order $p^{b+1}$. The extension has degree $p$ even after adjoining the values of a character of $K$, by the coprime cyclotomic degree formula. The first $p$ powers of the lifted root are independent. Thus a vanishing factor at the lift vanishes slice by slice upstairs. Slice convolutions are constant in the upper coordinate. When $a=1$ that coordinate is trivial. The common multiplicity $p^{a-1}$ in products of these convolutions cancels over the integers before reduction modulo $p$.
3. **Grouping many factors.** Group all summands except one nonowner. The grouped sum is still a set with unique representations, by fixing the remaining summand. It owns the first digit. The two-factor lemma determines each nonowner digit $d_i(y)$ from the same total residual coordinate $y$. When fixing owner digit $j$ and requesting upper sum $u$, the original target is $j+\sum_i d_i(y)+pu$ modulo $p^a$. Reducing the first part prematurely modulo $p$ would lose the carry. The note keeps it intact. The slice argument preserves higher levels of $p$, and exclusive ownership determines the other primes from the unchanged nonowners.
4. **Adaptive sections.** A prefix permutation preserves the first differing digit. For a putative collision, each transformed coordinate difference equals a unit multiple of its original value, with a unit chosen for that pair. Independent unit dilations preserve tiling since they preserve character zeros by cyclotomic conjugacy. Thus that collision would already violate uniqueness for a dilated tiling. The relabelings preserve the equal child counts that characterize ownership. This validates all choices of sections simultaneously.
5. **Return to the integers.** A finite tile with minimum zero and maximum $L>0$ forces both the next and previous bits of its complement from a block of length $L$. A repeated block gives two-sided periodicity. A multiple of the period larger than $L$ and divisible by every requested order gives an exact cyclic factorization without identifying tile points. Prefix character expansion then gives the mixed zero at the product order. For $L=0$ the assertion is vacuous.


## The fixed-tile test and its limits

A spectrum for a finite set is a collection of characters whose restrictions are an orthogonal basis on that set. Write $\mathrm{US}(H)$ when the complements of each tile of $H$ have a common spectrum, which can depend on the tile.

For a tile $B$ in $P\times H$ write $\mathcal C_B$ for the sets complementing **every** projected adaptive section of $B$ in $H$. Every section of every complement of $B$ projects injectively to a member of $\mathcal C_B$ by the digit bijection. Conversely let $D'_B$ have free digits precisely at the levels that $B$ does not own and zeros elsewhere. Every $C\in\mathcal C_B$ yields a complement $D'_B\times C$. Subtracting the proposed $B$ summand from the target specifies one adaptive section by its incoming borrows. This establishes both the existence and the quantifier order needed in the spectrum argument.

* Given a common spectrum for $\mathcal C_B$, take its product with the usual digit frequencies on the levels unowned by $B$. In the frequency formula of the reviewed note the summation index means all $k$ **such that** $(p,k)$ is owned by the complement. For a fixed prime, the largest differing frequency index determines the character order. If the residual frequencies agree, the mixed zero applies. If they differ, expand the prime components in relabeled digits. Each term is constant on its own adaptive sections, where the residual character sums vanish. This is valid even though different terms may use different sections.
* Conversely partition a common spectrum of the complements by its digits at levels unowned by $B$. There are at most $\lvert D'_B\rvert$ classes. A largest class contains at least $\lvert C\rvert$ characters. Its pairwise quotients on $P$ have nonzero sums over $D'_B$ since no free digit is the top differing frequency level. Orthogonality on each $D'_B\times C$ forces the residual characters to be distinct and pairwise orthogonal on every $C$. The size bound gives a common basis.

**One-way replacement.** Keeping all existing complements need not keep the family unchanged. In $C_2\times C_3$ let $A=\{(0,0),(1,1)\}$. It tiles with $\{0\}\times C_3$. One standard replacement is $C_2\times\{0\}$. The set $\{(0,0),(1,1),(0,2)\}$ complements the replacement but gives two representations of $(1,1)$ with $A$. This is consistent with the precise replacement statement.


## A comparison with the enlargement argument

The fixed-tile result gives $\mathrm{US}(P\times H)\iff\mathrm{US}(H)$ for each coprime cyclic $P$. In the forward direction use $B=P\times B_0$ for each tile $B_0$ of $H$. In the reverse direction fix one projected section of $B$ and apply $\mathrm{US}(H)$ to its complements, which include $\mathcal C_B$.

[Farkas, Matolcsi and Móra, Proposition 3](https://arxiv.org/pdf/math/0612016), compare two properties over all finite abelian groups of a given dimension. Their proof stacks complements in a suitably large coprime cyclic enlargement. The following consequence of the audit makes the distinction between existence of an enlargement and a specified order precise. It is recorded separately from the results in the reviewed text, without a claim of priority.

**Quantitative comparison.** Let $r$ be the number of nontrivial cyclic subgroups of the character group of $H$. For every positive integer $m\ge r$ coprime to $\lvert H\rvert$,

$$
\mathrm{US}(H)
\quad\Longleftrightarrow\quad
\text{every tile of }C_m\times H\text{ has a spectrum}.
$$

Indeed the forward direction follows from the group equivalence, since a tile is a complement of any of its complements. For the converse suppose a tile $B_0$ of $H$ has no universal spectrum. List its complements $C_1,\ldots,C_a$, each of size $b$. We choose $m$ layers, each a copy of one $C_j$, so that for each character $\chi$ of $H$ nonzero on at least one complement in the sense $\widehat C_j(\chi)\ne0$, the total character sum over the layers is nonzero.

For every nontrivial cyclic subgroup of the dual choose a generator $\chi$. All generators give simultaneous vanishing or nonvanishing of any integral combination of these sums by cyclotomic conjugacy. For each chosen generator with at least one nonzero sum form the linear polynomial

$$
L_\chi(k)=\sum_{j=1}^a k_j\widehat C_j(\chi).
$$

On the affine hyperplane $\sum k_j=m$ each such polynomial is nonzero at some vertex $m e_j$. Their product, with at most $r$ factors, is therefore a nonzero polynomial after eliminating the last variable. A nonzero polynomial of total degree at most $m$ cannot vanish on all nonnegative integer vectors of coordinate sum at most $m$. Expand in the basis $\prod_j\binom{k_j}{d_j}$ for $\sum d_j\le m$. Evaluation at the corresponding vectors in increasing total degree gives a triangular matrix with diagonal one. This also covers zero remaining variables. We obtain nonnegative integral counts summing to $m$ with all required sums nonzero. The trivial character needs no constraint.

Stack the chosen layers at the $m$ distinct elements of $C_m$. The resulting set tiles with $\{0\}\times B_0$. A spectrum would have $mb$ elements, so at least $b$ share a frequency on $C_m$. For every pair among those $b$, orthogonality forces the total layer sum at the quotient of their distinct residual characters to vanish. The construction forces that sum to vanish on each $C_j$ separately. The $b$ residual characters would be a common spectrum, a contradiction.

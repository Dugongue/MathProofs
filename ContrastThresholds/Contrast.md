# A counting threshold from two equal-energy preparations

A procedure can specify a direction by a **difference of averaged velocity records**. We prove a classification that depends on whether it may reverse the preparations in a pair. Every preparation has the same radial energy spectrum. The procedure has only polynomial time and fair coins. The evaluation uses the direction of a nonzero difference, allowing differences of arbitrarily small size.

## 1. One observation and four kinds of answer

Use unforced incompressible Navier–Stokes on $\mathbb R^3$ at viscosity one. The horizontal initial fields are smooth off the origin and arbitrarily small in $B^1_{2,\infty}$ on the coefficient unit sphere. Solutions are global and smooth at every positive time. Write $v_x(t)$ for the vertical velocity at the origin with initial coefficient vector $x$. Its free heat contribution is zero. The real Hilbert norm on coefficients agrees up to a fixed factor with the kinetic $L^2$ norm on initial data.

An input is a nonempty finite set $S$ of retained field names exciting $x_S=|S|^{-1/2}\mathbf1_S$. It is promised admissible, meaning $v_{x_S}(t)=O(t^{-2})$ at infinity. Write $M_S$ for the set of **all admissible real unit vectors** whose readings differ from $v_{x_S}$ by a quantity tending to zero at time zero. Write $N_S$ for the path component of $x_S$ in $M_S$ in norm topology. These fibers are compact. For either $D=M$ or $D=N$, fidelity and agreement are

$$
F(y,S)=\max_{z\in D_S}|\langle y,z\rangle|^2,
\qquad G(y,y')=|\langle y,y'\rangle|.
$$

Require fidelity at least $f$ on every input and agreement at least $g$ on every pair with $D_S=D_T$, including identical inputs. Here $f,g\in[0,1]$ are fixed rationals.

Reserve a unit reference position $e_*$ and a further always available position $e_0$ for a common answer. Both are forbidden on the admissible set by square equations. Answers may use all permitted coordinates except $e_*$. We use four models with worst-case polynomial clocks.

1. **Explicit.** Return a finite unit vector $y$. Use real algebraic entries of bounded degree with defining square-free polynomials and rational isolating intervals.
2. **Independent.** Randomly return such a vector. Impose the score bounds in expectation, with independent runs in the agreement score.
3. **Positive contrast.** In a run report one coordinate $i$ or erase. The answer direction is the normalized mean of the reported vectors $e_i$, with erasure contributing zero.
4. **Signed contrast.** Likewise, but a report may be $-e_i$.

For the two contrasts the mean must be nonzero. To allow exact equality at the unconditional boundary one may use a second reporting weight $\sqrt r$ in addition to weight one, with a single positive rational $r$ specified deterministically in polynomial time from the input before any random bits. All hard-region upper bounds use just weight one. The lower bounds include this calibration. Call the unnormalized mean $w$ and set $y=w/\|w\|$. These are scores of the direction of the mean, without an expectation outside the scores.

**Physical realization.** On report $i$ use the paired preparations $(e_*+e_i)/\sqrt2$ and $(e_*-e_i)/\sqrt2$. A negative report reverses them. On erasure use the same preparation twice. Let $R$ be the expected difference of the vertical records with the indicated reporting weights. By [Trace norm from one vertical velocity record, Theorem 1](../WeakAgreement/TraceNorm.md), the normalized dyadic averaging functional $\mathcal D$ of that theorem satisfies

$$
\mathcal D(R)=\|e_*\otimes w+w\otimes e_*\|_1=2\|w\|.
\tag{1}
$$

Indeed the operator has eigenvalues $\pm\|w\|$ on the indicated plane. The formula applies to every linear combination of such records. Ordinary polarization recovers the scores after normalization. A reference direction $z$ can itself be compared using the pair $(e_*\pm z)/\sqrt2$. All preparations have unit coefficient norm. Each reading uses the actual nonlinear solution.

## 2. Classification

**Theorem.** One fixed sequence of fields realizes both tables below. For any decision oracle $A$ retain the field with bit $A(q)$ from each marked pair with query $q$, together with all unpaired fields. Every procedure and complexity class in the tables is relative to this same $A$, omitted for readability.

All models work unconditionally when $f+g\le1$. In the remaining region $f+g>1$ the following are **necessary and sufficient** conditions.

### Whole class

| Output | Condition |
| --- | --- |
| Explicit, or independent with $g=1$ | $\mathsf P=\mathsf{NP}$ |
| Independent with $g<1$ | $\mathsf{RP}=\mathsf{NP}$ |
| Either contrast with $g<1$ | Always |
| Positive contrast with $g=1$ | $\mathsf{NP}=\mathsf{coNP}$ |
| Signed contrast with $g=1$ | $\mathsf{NP}\subseteq\mathsf C_{=}\mathsf P$ |

### Path component

| Output | $f,g<1$ | $f=1,\ g<1$ | $g=1$ |
| --- | --- | --- | --- |
| Explicit | $\mathsf P=\mathsf{PSPACE}$ | $\mathsf P=\mathsf{PSPACE}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Independent | $\mathsf{BPP}=\mathsf{PSPACE}$ | $\mathsf{ZPP}=\mathsf{PSPACE}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Positive contrast | $\mathsf{PostBPP}=\mathsf{PSPACE}$ | $\mathsf{NP}=\mathsf{PSPACE}$ | $\mathsf{NP}=\mathsf{PSPACE}$ |
| Signed contrast | $\mathsf{PP}=\mathsf{PSPACE}$ | $\mathsf C_{=}\mathsf P=\mathsf{PSPACE}$ | $\mathsf C_{=}\mathsf P=\mathsf{PSPACE}$ |

Here $\mathsf{PostBPP}$ is bounded-error polynomial time conditional on a designated event of positive probability on every input. Membership in $\mathsf C_{=}\mathsf P$ means vanishing of an integer gap, the difference of two counts of accepting polynomial-time branches. A strict positive gap gives $\mathsf{PP}$. All these classes lie in polynomial space by enumerating finite tapes. We count oracle tapes in space bounds.

For example at $f=g=3/4$, allowing the order in a pair to be reversed changes the criterion for the path problem from $\mathsf{PostBPP}=\mathsf{PSPACE}$ to $\mathsf{PP}=\mathsf{PSPACE}$. Asking instead for perfect fidelity changes the two criteria to nondeterministic and exact-counting equalities. The comparison with [averaging ordinary records](../WeakAgreement/Mixtures.md) is important. That problem uses trace distance on positive second moments. Here we take the direction of a difference of two records, with the same pure-state scores as [the original two thresholds](../ObservationFibers/Phase.md).

## 3. The blocks

Use the finite constructions of [Margin, §1](../WeakAgreement/Margin.md) with the following specifications. Partition the coordinates into finite blocks. For the initial trace use the block masses $\sum_{i\in B}x_i^2$. For late admissibility include all cross products between distinct blocks as zero tests, and the individual squares of the two reserved coordinates. The realization theorem cited in §1 works for these and the additional finite-coordinate homogeneous quadratic tests below, with the measurement identity (1) on the same sequence. Real admissible inputs use just one block, and the whole class is that block's admissible unit set.

**History blocks.** Given an input $z$ of length $n\ge1$ to universal unary-clock nondeterministic acceptance and a unary exponent $1\le a\le n$, take one unconditional long singleton and one short group per syntactically accepting history. Use the oracle convention of [Margin](../WeakAgreement/Margin.md). The history records all queries and alleged answers, and local transitions are checked with these answers. There is an unconditional field and a field per reported query. The latter is paired with a forced-zero decoy and is available exactly for the required answer. Equate coefficients within each group by squared differences. A group can be nonzero precisely for an honest history.

Make **no exclusions between groups** in this block. Its admissible unit set is the sphere in the span of the normalized surviving groups. This makes the uniform sum over honest history coordinates admissible whenever there is one. A positive finite name uses any nonempty union of such groups, possibly including the long singleton. Every admissible positive input in the block is in the same component as every other, also when there is just one such input.

Use the explicit length convention of Margin. The long label includes a unary segment of length $(n+2)^a$. All short group names have polynomial total length in $n$ with an exponent independent of $a$. Thus one may choose $a$ fixed after seeing the clock of a procedure so that no run on a short group can report a long position of the same block, eventually in $n$. The long input is still writable in polynomial time for this fixed exponent.

**Graph blocks.** For a finite bipartite graph use one coordinate per vertex and require $x_i x_j=0$ for distinct nonadjacent vertices. An admissible finite set is one vertex or an edge. The real unit set is the union of coordinate circles on the edges and signed isolated vertices. All graphs used here have no isolated retained vertex. Path components therefore correspond exactly to graph components. Distinct components have orthogonal linear spans.

Use reversible paths for a fixed polynomial-space complete decision problem on $z$, for example universal deterministic acceptance with a unary space bound and configuration clock. A clean initial state consists of its initial configuration with zero work registers. There is an extra label consisting of an arm number $j\in\{1,\dots,m\}$ and a bit $b$. Here $m\ge2$ is given in unary. Clean paths end with restored computation registers and label

$$
(j,b\oplus H(z)),
$$

where $H$ is the decision bit. To recall the construction, the base operation for the single-step update $F$ is $(U,V)\mapsto(U,V\oplus F(U))$. Recursively double the iteration count by computing the first power into a spare register, applying the same power from there into the target and undoing the fill. After a configuration clock with stationary halting configurations, copy the output bit into the label by exclusive-or and undo the computation. There are polynomially many registers. A step at a given binary position is found in polynomial time by descending the three recursive intervals. All operations are permutations even on unclean states.

Include every state at every prefix of the reversible sequence. Subdivide every step once. At oracle steps use two alternative subdivision vertices paired directly by the query, one surviving for each possible answer. Link each alternative to its source and proposed updated state. Retention gives disjoint paths, since the oracle query uses an unchanged source register. This is the path construction of [Cancellation, §3](../ObservationFibers/Cancellation.md), with a different label operation.

Now add a single hub and join it to **all terminal vertices with clean registers and bit one**. This preserves bipartiteness since all paths have the same length. All labels in this type of block have polynomial length in $n+m$. The $m$ known initial vertices with clean registers and bit zero have the following property.

* On acceptance they all belong to one path component.
* On rejection their components have mutually orthogonal spans.

All ordinary classes of this type have an easy common representative, the hub.

**Additional bit blocks.** Use disjoint copies of the reversible paths with one arm and no hub. Only initial vertices with label bit one have short names. Every other label has the long unary segment of the history blocks. For the clean final vertex with bit zero, a short vertex is present in its component exactly on acceptance. That vertex is unique when present. The whole class always contains a known short initial vertex.

All tests on names, including adjacency and group completeness, take polynomial time relative to the oracle. Test completeness by counting distinct selected fields for each named history and checking each position and answer. Graph descriptors before the unary segments are polynomial in the block parameters. Component equality is in polynomial space. Follow a vertex to its terminal state with a binary counter, identifying exactly the terminals joined to the hub. The initial vertex on a path can be found by traversal in the other direction. A polynomial-space function returns a fixed singleton per graph component. In the bit blocks choose the initial vertex, so a long answer is required only if every input to the component is long. In history blocks the shortest and then first positive name can be found in polynomial space by enumeration up to the input length. Ordinary existence of a representative of a specified length and prefix is in $\mathsf{NP}$.

## 4. Unconditional bounds and ordinary classes

If $f+g\le1$ use the vector

$$
\sqrt f\,x_S+\sqrt{1-f}\,e_0 .
$$

Its fidelity is at least $f$ and mutual agreement at least $1-f$. For a contrast with $0<f<1$, report each of the $h=|S|$ positions with the same probability and weight one, and $e_0$ with that same probability and weight $\sqrt{h(1-f)/f}$. Equal probabilities are achieved by an index in a binary range and erasing unused indices. The endpoints use only the appropriate summand.

Suppose $f+g>1$. In a positive history block compare one short group $S$ to the long singleton $T$. For sufficiently large fixed exponent the short answer has no long entry in this block. Write $V$ for the space of all genuine short coordinates of honest groups there, $U$ for the long line and $W$ for the orthogonal complement of their sum. For explicit or independent answers the argument of [Margin, §2](../WeakAgreement/Margin.md) gives

$$
g\le\Pr(Y_T\text{ has a nonzero entry in }V)+1-f .
$$

Indeed the $U$ contribution to the inner product is zero. The $V$ contribution is bounded by that event, and the expected absolute $W$ contribution is at most $1-f$ by Cauchy–Schwarz since the true class is in $U\oplus V$. Any reported history can be checked. This proves the deterministic and one-sided lower bounds. Perfect independent agreement fixes the answer up to sign on each input by taking two independent runs on the same input, so fixing the coins suffices. Conversely use shortest-name prefix search under $\mathsf P=\mathsf{NP}$, or amplified one-sided tests under $\mathsf{RP}=\mathsf{NP}$, falling back to the input on any failed deterministic check of the answer. This gives fidelity one and agreement arbitrarily close to one.

For contrasts the history block has a different solution. Use equal positive mean amplitude on **every genuine position of every honest history**, by guessing a fixed-width history code and slot number, checking honesty and erasing invalid guesses. The width is polynomial in the block identifier, independent of the input representative, with one encoding per slot. Include a long amplitude only if the input itself contains the long position. For $g<1$ give it a sufficiently small fixed positive dyadic fraction of one short amplitude. The resulting vector belongs to the block sphere after normalization. Every answer has fidelity one. Whenever both short and long input types occur, their normalized inner product is at least $1/\sqrt{1+\eta^2}$ with $\eta$ the chosen fraction. On a negative block all inputs are long and the long amplitude alone survives. Use one common random code range with a special code for the long report. No long label need be written on a short input.

For $g=1$ the long amplitude on input $T$ must vanish on acceptance, since it vanishes on a short input in the class. On rejection it must be nonzero by $f>0$. With positive reports its presence has a nondeterministic certificate. With signed reports its absence is an exact gap test by §5 below. This gives respectively $\mathsf{NP}=\mathsf{coNP}$ and $\mathsf{NP}\subseteq\mathsf C_{=}\mathsf P$. Conversely, under those hypotheses use a guessed certificate of rejection or a signed gap vanishing precisely on acceptance for the long report on inputs containing the long position. The short amplitudes remain equal on all honest groups and are the entire answer on acceptance. The answer is now a fixed line in every block and has fidelity one. On graph blocks the ordinary problem always uses the fixed known vertex. This proves the first table.

## 5. Three counting facts

These are reductions to analyze existence. The contrast procedure itself never tests the size of its mean.

**Gaps.** An integer gap is a sum of values $-1,0,1$ over strings of polynomial length, with summand evaluated in polynomial time. Gaps are closed under subtraction, summation over polynomial-length indices and polynomial products of uniformly specified gaps. Sum over all indices in the former case and concatenate guessed strings and multiply signs in the latter. Padding with forced zeros allows different lengths. Polynomial-bit integer constants are available by counting smaller binary strings. Any family of such gaps indexed by polynomial-bit labels can be emitted as proportional coordinates of a signed contrast. Guess the index and summand, reporting its sign or erasing. Invalid indices must have all summands zero. The common factor is the reciprocal of the total number of guesses. Counts with unsigned summands give positive contrasts.

Inner products of unnormalized means with unit reporting weights are gaps after clearing dyadic denominators. Guess two tapes and check that the reported positions agree, multiplying their signs. This needs no explicit list of the whole support.

With the second weight, fixed-degree rational polynomials in the inner products of two means still have exact zero tests in $\mathsf C_{=}\mathsf P$ and strict sign tests in $\mathsf{PP}$. Clearing denominators gives gap coefficients on $1,\sqrt u,\sqrt v,\sqrt{uv}$ for two positive polynomial-bit integers $u,v$. Reduce rational squares and dependent square classes by perfect-square tests on $u,v,uv$. The remaining basis is rationally independent. In the degree-four case $\sqrt v\in\mathbb Q(\sqrt u)$ would by squaring imply that $v$ or $uv$ is square. Vanishing is therefore the zero test of the sum of squares of the remaining integer coefficients. For a nonzero expression its product with the other field conjugates is a nonzero integer. All conjugates are at most $2^p$ in absolute value for a known polynomial $p$ by the tape lengths and coefficient sizes. Thus its magnitude is at least $2^{-3p}$. Replace each radical by a polynomial-bit dyadic approximation sufficiently precise using integer bisection. Roundoff is less than $2^{-3p-2}$, and the dyadic approximation vanishes at exact zero if the reduced basis is used. This gives the sign test by clearing denominators.

**Amplifying a sign.** For a nonzero integer gap $H$ with $|H|\le 2^p$ use

$$
B(H)=\prod_{j=0}^p(H+2^j)^2 .
$$

For $H>0$ one has $B(-H)\le B(H)/9$, since some power of two lies between $H/2$ and $H$ and all other factors have the same weak comparison. Reverse the roles for $H<0$. Powers give exponentially small wrong-to-right ratios with polynomially many factors. An original strict test $h>0$ is put in this form by $H=2h-1$. This is the rational approximation method of [Beigel, Reingold and Spielman](https://www.cs.yale.edu/homes/spielman/Research/PP.html). To require $k$ signs simultaneously positive put

$$
A_i=B(H_i)^l,\qquad D_i=B(H_i)^l+B(-H_i)^l.
$$

For $9^{-l}<1/(4k)$ the product of the $A_i/D_i$ is above $1/2$ if all tests pass and below it otherwise. Clear the positive denominators. This gives one strict gap test for any polynomial number of parallel tests.

**Positive outputs.** For two nonnegative weight vectors $w,w'$ there is a $\mathsf{PostBPP}$ comparison of their normalized correlation with any fixed threshold separated by a constant promise gap. Let $a,b,c$ denote $\langle w,w'\rangle,\|w\|^2,\|w'\|^2$. Equality of independent reported indices, excluding erasures, realizes each of these as an event probability for unit-weight reports. The products $a^2$ and $bc$ are obtained by independent trials. Choose one of the two events by a fair bit and condition on its occurrence. The conditional probability of the first choice is

$$
\frac{a^2}{a^2+bc}=\frac{G^2}{1+G^2}.
$$

This has constant separation whenever the two promised ranges of $G$ do. Compare several pairs by independent trials, conditioning on all flags. The conditional laws factor, so amplification and a union bound work. When a comparison lies in the gap use its sampled estimate without any correctness demand. All flags still have positive joint probability.

For calibration weights, first thin reports to probabilities proportional to their weights, to arbitrarily small fixed **relative** error. Divide both weights for each input by a common sufficiently large power of two and approximate downwards by dyadics. The rescaled weights are at least inverse exponential and bisection suffices. Every coordinate, hence every nonnegative inner product in the ratio, is preserved up to the corresponding common scales and multiplicative errors, with zeros unchanged. The tolerance can be chosen below the fixed comparison gap.

## 6. The path lower bounds

Fix $f+g>1$. Use the $m$ known clean initial names in the hub construction. On acceptance every pair has required agreement $g$. On rejection write $P_i$ for the mutually orthogonal projections onto the spans of the corresponding components. For unit answers $y_i$ write $u_i=P_i y_i$, $w_i=y_i-u_i$. Then

$$
\mathbb E\|w_i\|^2\le1-f .
$$

In the independent model take one independent draw per input. For the other models use the actual answer directions. Since $\sum_i|\langle u_i,w_j\rangle|^2\le1$ for each $j$, expansion and Cauchy–Schwarz give

$$
\frac1{m(m-1)}\sum_{i\ne j}\mathbb E|\langle y_i,y_j\rangle|
\le 1-f+\frac{2}{\sqrt{m-1}} .
\tag{2}
$$

Indeed the two mixed terms each cost at most $1/\sqrt{m-1}$ and the $w_i,w_j$ term costs at most $1-f$. The vectors $u_i,u_j$ are orthogonal for $i\ne j$.

Choose a constant $m$ making (2) strictly less than $g$. Some pair on rejection therefore has a constant deficit. Fix a rational separator in that open gap. For explicit answers evaluate absolute correlations to sufficient fixed accuracy by approximating their polynomially many entries. For independent answers estimate expectations by independent samples with total error probability below $1/3$. For positive contrasts use the conditional comparison of §5. In all cases accept if every estimate passes the separator. On rejection one bad pair suffices. For signed contrasts the test $G>\tau$ for positive rational $\tau$ is

$$
\langle w,w'\rangle^2-\tau^2\|w\|^2\|w'\|^2>0
$$

in terms of unnormalized means. Apply §5 to take the conjunction. This proves the four interior lower bounds.

**Perfect fidelity.** For independent answers on acceptance the two marked inputs in a two-arm hub block give absolute correlation at least $g/2$ with probability bounded below by a positive constant. On rejection it is identically zero since fidelity one places every answer up to sign in the correct component. Estimate with accuracy below $g/8$ and accept only above $g/4$. This is one-sided polynomial time for polynomial-space complete acceptance. Complement closure of polynomial space gives one-sided procedures for both answers. Alternating them gives zero-error expected polynomial time.

For contrasts the same correlation is nonzero precisely on acceptance. For positive reports one guesses two tapes reporting the same coordinate. For signed reports it is the nonvanishing of an inner-product gap expression. Thus the complete problem belongs respectively to $\mathsf{NP}$ or $\mathsf{coC}_{=}\mathsf P$. Closure of polynomial space under complement gives the claimed equalities.

**Perfect agreement.** Fixing independent coins gives the explicit case as in §4. For contrasts take the additional bit block and its known final clean vertex with bit zero. On acceptance the answer agrees up to sign with that on the unique short initial vertex. For sufficiently large fixed length exponent the latter cannot name any long position in this block. On rejection the component has only long positions, so $f>0$ forces nonzero mass there. Thus acceptance is exactly zero mass on the long positions of this block. Its complement has a nondeterministic certificate for positive reports. For signed reports use §5 with equality of reported indices restricted to long positions, giving an exact zero test of the projected squared norm. Polynomial-space completeness and complement closure again give the required equalities. Throughout, finitely many excluded lengths may be treated directly.

## 7. The path upper bounds

In the explicit and independent models use the polynomial-space canonical representative of §3. Read its length and bits directly under deterministic equality, or with arbitrarily small total error using amplification under bounded-error equality. Use the input on syntactic or admissibility failure. If the canonical answer is obtained with probability at least $1-\epsilon$, expected fidelity is at least $1-\epsilon$ and expected agreement at least $(1-\epsilon)^2$. Under zero-error equality run the exact bit procedures up to a polynomial multiple of the bound on total expected time. On timeout return the input. This gives perfect fidelity and agreement as close to one as desired. The reverse inclusion of zero-error expected polynomial time in polynomial space follows by truncation and counting.

For contrasts, history blocks are already handled by §4 under the respective hypotheses. In graph blocks the representative is one coordinate. Its canonical label can be padded and encoded in a polynomial number $h$ of bits, with a fixed decoding convention for each input. If a candidate label does not decode to a permitted field in the block, replace it by $e_0$. The true answer is never replaced. There is a polynomial-space predicate for each bit and a polynomial-space predicate testing whether a given candidate is the correct full label.

Suppose $\mathsf{PostBPP}=\mathsf{PSPACE}$. For each bit run a conditional decision on its value. Amplify by independent copies conditioned on all their flags, then take a majority. Run the bits independently, erasing unless **every** flag occurs. With positive probability there is a report. Given that event, the reported field is correct with probability at least $1-\epsilon$ by taking per-bit errors at most $\epsilon/h$. The normalized positive mean approaches the true coordinate uniformly as $\epsilon$ decreases. Indeed after dividing by total reporting probability the mean differs from that unit coordinate in norm by at most $2\epsilon$, and normalization increases this error to at most $4\epsilon$. This gives both interior scores.

Suppose $\mathsf{PP}=\mathsf{PSPACE}$. Represent each bit by a never-zero gap $H_i$, positive for one. Use the factors $B(H_i)^l$ and $B(-H_i)^l$ from §5 for the two possible bits. Give each full candidate word the product of the factors for its bits. These weights are gaps computable uniformly in the word. They are nonnegative as numbers, although individual summands in their representations may have either sign. The sum of all weights divided by the weight of the true word is at most

$$
(1+9^{-l})^h .
$$

This follows by multiplying the two-choice sums and using the wrong-to-right bound coordinate by coordinate. Take $l$ so this is at most $1+\epsilon$. Reporting the decoded field with the sign of an individual summand as in §5 gives a signed contrast. Its mean is proportional to the weighted sum just described. Thus its normalized direction again approaches the common true coordinate, with both scores as close to one as desired.

Finally, if $\mathsf{NP}=\mathsf{PSPACE}$, guess a word and an accepting certificate of its correctness. Erase on every failure. Only the correct field can have positive mass, and it does have positive mass. If $\mathsf C_{=}\mathsf P=\mathsf{PSPACE}$, incorrectness is a zero test. Use the square of the corresponding gap as the word weight. Again exactly the true word has nonzero weight. Both constructions have fidelity and agreement one.

This completes the classification. The conditions on output access are essential. A contrast is evaluated from the exact difference of two averages. The theorem does not give a finite-sample estimate on the number of experiments needed to resolve a small nonzero difference.

# What survives without conditioning?

Keep the original Gaussian experiment of [Calibration](Calibration.md). Put $m=\Pr(G)>0$, computable in a fixed finite jump. Choose once and for all a positive $d=2^{-k}<m$ with integer $k$. Use the original launch probabilities, assigning no output outside $G$.

**Exact local spectrum.** Every [stage](Spectrum.md) semimeasure of total mass at most $d$ occurs exactly with raw probabilities. Necessity of uniform left enumeration at the stage holds for every stage law, regardless of total mass. For scalar probabilities in $[0,d]$ the [analytic lower-cut classification](Hyperjump.md) also holds for raw events inside $G$.

Indeed divide by $m$ before the conditional construction. In the analytic case the lower cut of $p/m$ is analytic because multiplication by the positive arithmetic real $m$ can be handled by rational strict comparisons. Conversely the conditional lower cut remains analytic after multiplication by $m$. The same argument applies to arithmetic predicates in a uniquely certified real.

In particular the following effects occur without normalization.

* For each stage a whole universal machine law occurs by scaling its weights by $d$. One prefix of weight $d$ implements the scaling. This is again a universal machine. The ordinary hyperjump degree and the degree above all the computable iterations in [Hyperjump](Hyperjump.md) occur by scaling the corresponding digit series by $d$. Multiplication by this dyadic preserves the degree.
* The [unique countable level](Unique.md) description works for the scaled event, including the condition $u\in K$ on the power. The chosen complete or explosive domain is still required. In the five-body case it is automatic almost surely by [OpenAI, IV, Theorem 1.1(i)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf).
* Scaling the [random sequence](Randomness.md) by $d$ gives a point random for the product of the uniform laws on $[0,d]$, by pulling back effective open tests under the scaling map. This does not give randomness for the full unit cube in infinitely many coordinates.

## Full scalar range with one changed density

In the five-body experiment there exists a computable strictly positive smooth launch density for which the entire scalar spectrum on the unit interval occurs without conditioning. One density works for all stages.

Approximate the indicator of $G$ in Gaussian $L^1$ by a nonnegative smooth function built from finitely many rational boxes. Use inner and outer regularity to place a finite union of boxes between a compact subset and an open superset. Smooth the box indicators with rational transition widths and combine them by taking one minus the product of their complements. Add a small positive rational constant. Multiply the Gaussian density by this function and normalize. Its integral is computable by bounded-box integration and Gaussian tail bounds. For sufficiently good approximation the new mass $m_*$ of $G$ exceeds $1/2$. This is an existence argument for finite rational parameters. The new law is equivalent to the original one and the finite-jump arguments apply with its own conditional cumulative function.

For $p\le m_*$ use a conditional cut at $p/m_*$ inside $K$. For $p>m_*$ include the entire complement of $K$ and cut at $\frac{p-1+m_*}{m_*}$ on $K$. Both thresholds belong to the unit interval and are left enumerable in the required oracle in their respective cases. This is an existence statement. It does not require deciding the case from a left enumeration.

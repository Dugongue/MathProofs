# Exact square-root tensor search with polynomial quantum workspace

**Research draft.** Write $k=\mathbb F_q$ for a fixed finite field and $M=(q^n-1)/(q-1)$. Consider ordinary balanced three-tensors with distinguished modes, homogeneous cubics as formal polynomials, symmetric trilinear forms and alternating trilinear forms. Ordinary tensors allow independent basis changes. Each form problem uses a single basis change.

**Theorem.** There is a uniform zero-error quantum algorithm listing every transporter once on every input pair. It uses polynomially many qubits and classical working bits, a write-only output stream, and no advice, external table or quantum random access memory. For a uniform source $A$ its total classical bit and elementary gate cost satisfies
$$
 \mathbb E_A\max_{A'\simeq A,\ B}\mathbb E_{\rm alg} T(A',B)
       \le \sqrt M\,\operatorname{poly}_q(n).
 \tag{1}
$$
The same holds for left-right equivalence of uniform $n$-dimensional spaces of square matrices of side $n$ in arbitrary bases. Source and target can be chosen adversarially within the indicated maximum. The gate set uses Hadamards, classical reversible gates and measurements. No exact arbitrary-angle rotation is assumed.

There are two different problems in turning a collision search into an exact algorithm. If the source is rigid up to scalars, a chosen successful point has either one matching point or none. To establish rigidity one must first handle an unknown number of matches. We use group structure to replace that unknown number by a family of tests with low total cost. Then a reference circuit makes it possible to exclude any proposed count with zero error. A time limit may cause extra classical work. It can never turn lack of a discovery into a negative answer.

## 1. Excluding one proposed count

Let $f$ be a reversible Boolean predicate on $L$ positions where $L$ is a power of two, and let $m$ be its unknown number of marks. Denote the uniform state by $u$. Let $G_f$ be a phase flip at the marks followed by reflection about $u$. Both operations are exact, by computing the predicate into a clean bit and uncomputing, and by conjugating a computational-basis reflection by Hadamards. All phases, including the sign of the reflection, are fixed in the controlled circuits. Put $\theta_m=\arcsin\sqrt{m/L}$. Then
$$
                     \langle u,G_f^j u\rangle=\cos(2j\theta_m).
$$
Indeed in the ordered plane of normalized marked and unmarked sums the initial coordinates are $(\sin\theta_m,\cos\theta_m)$ and an iteration adds $2\theta_m$ to this angle. The formula holds directly at zero and full marking as well.

To exclude a proposed positive count $t\le L$, let $g_t$ mark the first $t$ positions. Use a control initially in the equal superposition and a common position register initially in $u$. In the first branch run $G_f^j$ and in the second run $G_{g_t}^j$. This requires a controlled mark test and a common, uncontrolled reflection at each iteration. Apply a Hadamard on the control and the inverse uniform preparation on the position register. The probability of observing one on the control and all zeros in the position register is
$$
                 \frac14\big(\cos(2j\theta_m)-\cos(2j\theta_t)\big)^2.
                 \tag{2}
$$
That outcome certifies $m\ne t$. It has exactly zero probability at equality, including for two quite different marked sets.

Choose $j$ as the smallest power of two at least one satisfying $j^2t\ge L/2$. Then $1/2\le j^2t/L<2$. For $m=0$, use $z\le\arcsin z\le\pi z/2$ for $0\le z\le1$. The reference angle $2j\theta_t$ lies between $\sqrt2$ and $\pi\sqrt2$, an interval on which the cosine is at most $1/2$. Hence the certificate has probability at least $1/16$. It costs $O(\sqrt{L/t})$ iterations and requires only integer arithmetic to set the schedule.

In the separate case of a known promise $m\in\{0,1\}$, one can also obtain a verified witness with constant probability when $m=1$. Pad to $L\ge16$, take the least power of two $j$ with $j^2\ge L/16$ and measure after $j$ Grover iterations. For $m=1$ the angle $(2j+1)\theta_1$ is between $1/2$ and $5\pi/8$ by the same estimates. Check the measured position. Repeat this and the exclusion test independently as needed.

## 2. Making the source group into a list

We use the polynomial-time projective point records and the deterministic streamed completion from [polynomial-space search, §§2–4](../TensorSpaceAndWidth/LowSpaceSearch.md). Here are the needed properties.

- At a projective point one can test success and compute its canonical key in polynomial time. Success and the key are preserved by transport. A match of successful points allows recovery of all maps carrying one point to the other in polynomial time. In particular a match always yields a transporter.
- Except on an invariant source event of probability $q^{-n+O_q(\log(n+1))}$, a constant fraction $\delta_q>0$ of points succeed and the source has only its ineffective scalar automorphisms. In the ordinary case the required single-pair construction is also detailed in [the empirical hull law](../ExactAverageTensorSearch/GramConsequences.md). For the form cases see [pointed form search](../FixedFormsWidthsAndMeasurements/FixedForms.md).
- On every pair the classical completion lists all maps exactly with polynomial space. The scan costs $q^{n+o(n)}$. The subsequent endomorphism step, including the event needed to reach it, has negligible unconditional mean even if completion is started on every pair. The maximum over presentations and targets is allowed in both estimates.

Choose one successful source point $x$ by trying $C_q n$ independent samples. Use uniform binary padded positions, ignoring padding. The padding increases the domain size by at most a constant. If no sample succeeds, run completion. Handle zero sources by completion as well. At a successful point compute all maps realizing the self-match there. If any is nonscalar, run completion.

Otherwise let $\Gamma$ be the source automorphism group modulo the scalar subgroup. For a nonzero ordinary tensor the subgroup consists of the scalar triples of product one. For a nonzero form it consists of the cube roots of one acting by scalar matrices. The full scalar subgroup is the intersection of the automorphism group with the kernel of passage to projective matrices, so $\Gamma$ embeds in $\mathrm{PGL}_n(q)^c$, for $c=3$ or $1$. Its stabilizer at $x$ is trivial by the self-match check.

Use the $M$ projective points as an implicit list. At $y$ with key equal to that at $x$, recover one map carrying $x$ to $y$ and take its projective class. The class is unique because two such maps differ by an automorphism fixing $x$. Each element occurs once, at its image of $x$. All remaining positions, including padding, are empty. In particular $|\Gamma|\le M$. The test is reversible with polynomial cost and workspace by storing and uncomputing a polynomial-length classical computation. The inputs have polynomial length and their bits can simply be hardwired into the controlled reversible computation by the classical controller.

## 3. Exact rigidity and comparison

Use the [prime-power counting theorem](../TensorGroupCounts/PrimeMarks.md) with its [order-list estimates](../TensorGroupCounts/OrderList.md). It enumerates tests $(P,t)$ with $\sum t^{-1/2}\le\operatorname{poly}_q(n)$. If $\Gamma$ is nontrivial, at least one predicate has precisely its proposed positive count. The predicates mark all nonidentity elements or just nonidentity elements of prime-power order for a specified prime. Their matrix tests take polynomial time. The enumeration uses polynomial workspace, deterministic setup cost $q^{n/2}\operatorname{poly}_q(n)$ and polynomial delay.

Skip $t>M$. For each remaining pair run at most $C_q n$ fresh attempts at the exclusion outcome (2). If an exclusion has not been obtained for this pair, go straight to deterministic completion on the original inputs. If every pair is excluded, $\Gamma$ is trivial. This implication holds without a probability qualification. In particular there is no need to wait indefinitely for an exclusion on a wrong guess very close to the true count.

Now compare the same source point against the target points. If any transporter exists they form a coset of the source automorphism group. Since this group consists only of scalars, there is exactly one matching target point. Use the promised zero-or-one procedure of §1, with $C_q n$ attempts at both a verified mark and exclusion of count one. On a verified match, output all compatible maps there. On a certified exclusion return the empty list. If neither happens run completion. There is no provisional output before a terminal choice. All branches are exact and finite. In particular a nontrivial source group always routes to completion before the uniqueness promise is used.

## 4. Mean time

The padded size $L$ satisfies $M\le L\le 16M$. The number of retained tests, including repetitions, is at most $\sqrt M\operatorname{poly}_q(n)$ by the weight bound. Every cost before completion fits (1) even if all retained tests are attempted. The reference comparison uses a reversible integer threshold and the same number of iterations as its companion predicate.

On the invariant good-source event, failure to find a point has probability at most $q^{-3n}$ for a sufficiently large $C_q$. Every group predicate then has count zero. A union bound over the retained tests using $(15/16)^{C_q n}$ makes any missing exclusion cost at most $q^{-3n}$ in probability. The final zero-or-one test has the same failure bound with a suitable constant. These estimates hold separately for every presentation and target. On the complement of the good-source event we charge completion with probability one. Thus the expected scan contribution is at most
$$
 q^{n+o(n)}\big(q^{-n+O_q(\log(n+1))}+3q^{-3n}\big)=q^{o(n)}.
$$
The final endomorphism contribution is already bounded without restriction to these calls. This proves (1). For matrix spaces condition on injectivity of the uniform pencil, an event of probability bounded below, and omit the uniquely determined label map. This preserves the uniform image distribution and the presentation maximum. $\square$

The algorithm uses interference to exclude counts. The corresponding uniform classical question with polynomial workspace and the same all-target guarantee remains separate.

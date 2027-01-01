# The boundary changes when one averages the readings first

An answer to an observation problem might itself be a statistical mixture of initial states. Compare the **averaged records** on two inputs. For the physical scores that give the straight line $f+g=1$ on individual states, the corresponding sharp boundary for mixtures is

$$
\boxed{\sqrt{1-f}+\sqrt{1-g^2}=1.}
\tag{1}
$$

The change occurs even for deterministic answers presented as lists of two states. For mixtures described by a sampling rule the exact complexity criteria also depend on whether either of the two scores must be perfect. We give the results for a single observation and the same family of initial fields.

## 1. Physical scores and the answer models

Use the finite blocks of [Strict improvement and average improvement](Margin.md), including the small addition in §3 below. Apply [Trace norm from one vertical velocity record, Theorem 1](TraceNorm.md) with the block masses as $I_j$ and all the admissibility equations as $P_j$. These are countably many finite-coordinate quadratics. This realizes exactly the same finite problems and real fibers as in that proof. In particular $M_S$ denotes the whole class and $N_S$ the path component of the equal-amplitude excitation $x_S$. The sequence is fixed before the oracle. All assertions relativize to every decision oracle with the same permissions as there.

For a probability mixture of permitted unit coefficient vectors $Y$, write $v_\rho$ for the expected vertical velocity record at the origin and $\rho=\mathbb E(Y\otimes Y)$ for its positive trace-one second moment. Take mixtures of the records from the individual flows, without averaging initial data before solving. Define

$$
d(\rho,\sigma)=\tfrac12\mathcal D(v_\rho-v_\sigma)
=\tfrac12\|\rho-\sigma\|_1,
\qquad [z]=z\otimes z .
$$

The middle expression uses only one scalar record per mixture. Here $\mathcal D$ is the limsup of absolute normalized logarithmic averages on dyadic time intervals tending to zero, as in (1) of the trace norm theorem. Its extra amplification can be chosen to diverge arbitrarily slowly. The last equality is precisely the signed-mixture identity in that theorem. In particular the distance is independent of the representation of the mixtures. On single states $d([x],[y])^2=1-|\langle x,y\rangle|^2$.

Fix $D=M$ or $N$. An answer $\rho_S$ need not be supported in the fiber. The requirements on every finite admissible input and every equivalent pair are

$$
\begin{aligned}
F(\rho_S,S)&=1-\min_{z\in D_S}d(\rho_S,[z])^2\ge f,\\
G(\rho_S,\rho_T)&=\sqrt{1-d(\rho_S,\rho_T)^2}\ge g
\qquad(D_S=D_T).
\end{aligned}
\tag{2}
$$

Thus the two expressions reduce exactly to the scores of [Two sharp approximation thresholds](../ObservationFibers/Phase.md) on individual answers. For mixtures, (2) evaluates the expected record itself. In particular perfect agreement asks only for identical second moments. Different samples need not be identical or even close.

Take fixed algebraic scores $0\le f,g\le1$ and set

$$
a=\sqrt{1-f},\qquad b=\sqrt{1-g^2}.
$$

Use any of these three answer models.

* **Explicit.** Deterministic polynomial time returns a finite probability list of explicitly supported unit states.
* **Sampled.** A worst-case polynomial-time randomized procedure returns such a list. Average also over its random tape, so the full mixture can have exponentially many atoms.
* **Expected time.** As in the sampled model with almost sure termination and polynomial expected time. The length of each returned list is still bounded on every terminating run by a fixed polynomial of the input length.

For definiteness take exact real algebraic entries and weights of fixed bounded degree, sufficiently large for the fixed constants. Use minimal polynomials or square-free defining polynomials with rational isolating intervals. We require valid lists on every terminating run and ignore zero weights. As in [Margin](Margin.md), a position must be named explicitly. Fair coins suffice. A sample from a returned probability list can be obtained in expected polynomial time by comparing a uniform binary fraction to cumulative weights to increasing precision. At precision $l$ approximate the cumulative probabilities within $2^{-l}$ by bisection with guard bits. A list of length $r$ leaves ambiguity on a set of probability $O(r2^{-l})$, enough for the claimed expectation. This observation also applies to sampling a coordinate with probabilities given by the squares of the entries of a sampled unit state.

## 2. Exact criteria

**Theorem.** If $a+b\ge1$ all three models always suffice. When $a+b<1$ the following are exact criteria, with all complexity classes relative to the same arbitrary decision oracle.

| Answer and requirement | $M$ | $N$ |
| --- | --- | --- |
| Explicit, any scores | $\mathsf P=\mathsf{NP}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Sampled or expected time, $f,g<1$ | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{BPP}=\mathsf{PSPACE}$ |
| Sampled, $f=1$ | $\mathsf P=\mathsf{NP}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Sampled, $g=1$ and $f<1$ | $\mathsf{ZPP}=\mathsf{NP}$ | $\mathsf{ZPP}=\mathsf{PSPACE}$ |
| Expected time, $f=1$ or $g=1$ | $\mathsf{ZPP}=\mathsf{NP}$ | $\mathsf{ZPP}=\mathsf{PSPACE}$ |

In particular a bounded-clock sampler with perfect agreement has a zero-error expected-time criterion until fidelity is also required to be perfect. The common distribution on a class is obtained by certifying a random tape simultaneously on a whole block in §6.

For example $f=g=3/4$ is attainable unconditionally with two-state mixtures since $1/2+\sqrt7/4>1$. With deterministic single-state answers both scores at $3/4$ force the respective class equalities by (1)–(2) of [Margin](Margin.md), since the surplus is positive. This compares exact criteria without assuming a separation of complexity classes.

To prove the unconditional assertion take a fixed available unit vector $e$ and put

$$
\rho_S=(1-a)[x_S]+a[e].
$$

The distance to $[x_S]$ is at most $a$, and mutual distances are at most $1-a\le b$. Both estimates follow by homogeneity from the bound one on distances of states. The same construction works for every equivalence relation on unit vectors.

## 3. Detection by a coordinate projection

In addition to the blocks of [Margin, §1](Margin.md), take one extra kind of reversible path block there. Use a transducer for the single bit of a fixed polynomial-space complete decision problem with the same clean final register convention. At the initial position give vertices with label **one** short names and vertices with label **zero** long names. All later positions still have long names. Thus for the final clean vertex labelled zero its path component contains a short name exactly on acceptance. The change affects no adjacency, polynomial-space comparison or prefix upper bound. It also preserves the ordinary polynomial-time test, since an active block is still a whole class. All three kinds of answer may use this one enlarged sequence throughout. The arguments of Margin for strict randomized gain also persist on the added blocks, since each component has at most one short name.

We use the inequality

$$
|\operatorname{tr}(P(\rho-\sigma))|\le d(\rho,\sigma)
\tag{3}
$$

for any orthogonal projection $P$. The positive and negative parts of the difference have equal trace, each half the trace norm, which proves (3).

Choose a fixed large length exponent as in [Margin, §2](Margin.md), beyond the output length bound on short inputs. In a history block use the long unconditional vertex $T$ and on acceptance any short vertex $S$. In the original reversible word blocks take $T$ at the clean final position with label zero and $S$ its short initial vertex. In the additional bit blocks use this pair on acceptance only.

Within the relevant fiber or component let $U$ be the long coordinate subspace and $V$ the short one. Every admissible representative in it belongs to $U\oplus V$. By the length bound the answer on $S$ has exactly zero mass on $U$. Applying (3) first for agreement with $S$ and then for fidelity to a minimizing state on $T$ gives

$$
\operatorname{tr}(P_U\rho_T)\le b,\qquad
\operatorname{tr}((P_U+P_V)\rho_T)\ge1-a .
$$

Consequently

$$
\operatorname{tr}(P_V\rho_T)\ge 1-a-b .
\tag{4}
$$

The bound is linear in the two trace-distance tolerances, explaining the curve (1). There is no rank dependence in this estimate.

Explicit lists therefore expose a true accepting history on every positive history input, or a list containing the initial word for every reversible word input. Use verification for histories and the deterministic list theorem of [Lists](Lists.md) for words. This proves the first row. The proof actually needs only $a+b<1$ separately on each pair with the appropriate pointwise distances, however small the positive gap.

For randomized answers, the probability that the produced list contains a nonzero position in $V$ in some positive-weight state is at least (4). Truncating an expected clock with a sufficiently large constant factor preserves a positive constant chance. Thus we have a one-sided history test and a weak polynomial-size list for the polynomial-space extension word. [Lists](Lists.md) gives the bounded-error criterion for the path case. This proves necessity in the interior.

## 4. Perfect scores

If $f=1$, compactness gives $\rho_S=[z]$ for some $z\in D_S$. Every positive-weight state in every terminating output on this input must lie on the same line. Indeed their squared projections onto its orthogonal complement have mean zero and any finite terminating tape prefix has positive probability. With a bounded clock, fixing all coins therefore gives a deterministic explicit procedure with the same scores. This proves the sampled perfect-fidelity row.

With an expected clock, perfect fidelity similarly means that the nonzero mass in (4) occurs in every output, so one run suffices to retrieve a history list or a word list. For the word blocks the path component has only **one** short position, hence the nonzero short position names the true word. For the history block inspect the short entries and check the reported history. On rejection there is no honest short history. This gives exact decisions in expected polynomial time in both cases.

If $g=1$, second moments are equal throughout each class being compared. Use the history block or the extra bit block and run on the known long vertex $T$. On acceptance the short vertex forces **zero mass on every long position in the block**. On rejection the component or class is supported entirely on long positions, so by fidelity the total mass on those positions is at least $1-a$. The resulting test for rejection by looking for any such entry in a returned list never errs on acceptance. In the other direction inspect short positions. For the history test check for an honest accepting history. For the bit test an arbitrary short entry could be outside the true component on rejection, so this alone is insufficient. Instead use a second bit block with the same machine and the final label **one**. Its component has a short vertex exactly on rejection. The long-position test there gives a one-sided certificate of acceptance. In each problem repeat the two tests with fresh coins until a decision occurs. At least one has probability at least $1-a$ per round on the appropriate instances by (3), while the opposite one has probability zero. The expected total time is polynomial. This proves necessity for both perfect-agreement assertions with sampling, since every bounded clock is also an expected clock.

## 5. Upper bounds

Under the deterministic class equalities use the shortest and then first representative, as in [Margin, §§1–4](Margin.md). Under the corresponding zero-error class equalities find that very same answer in expected polynomial time by polynomially many exact prefix tests. Its length never exceeds the input length.

In the randomized interior use amplified prefix decisions for the same canonical representative. The history-side searches for whole classes are nondeterministic polynomial-time predicates and the component predicates are polynomial-space predicates. Return the input on a syntactic or admissibility error. With error at most $\epsilon$ per completed search, the mean state has distance at most $\epsilon$ from the canonical pure state, by convexity. Two equivalent inputs have mean states within $2\epsilon$ of each other by the triangle inequality. Choose $\epsilon<\min(a,b/2)$. This proves both interior upper bounds.

## 6. Exact agreement in bounded time by certifying one tape on a whole block

Suppose $g=1$ and $0<f<1$. A separate truncation of a zero-error search on each input would give no reason for the timeout probabilities to agree within a class. We instead arrange a single success probability determined just by the public block identifier. Fix a small constant $\epsilon>0$ with $2\epsilon<a$.

For whole classes, under $\mathsf{ZPP}=\mathsf{NP}$ choose the first surviving short history by prefix tests, or establish that none exists, from the block identifier alone. On path blocks take a fixed always available short initial vertex, for example the one with clean registers and label one. Use a polynomial cutoff for the history search giving failure probability at most $\epsilon$. On success emit the indicated vertex, using the long unconditional singleton if there is no surviving history. In that case every input to the block already has a long label. On failure emit a fixed always permitted unit state independent of the input. The distribution is identical throughout the block.

For components, isolated vertices of the history blocks require no search. On a reversible block use the vertex **descriptors** before the extra unary length segments are written. Every such description has length at most $h$ polynomial in the block identifier length, uniformly even when the actual unary strings are longer. We can check descriptor validity and survival in polynomial time. Each surviving descriptor has a unique initial vertex in its path. The function returning that initial descriptor is polynomial-space by reversible traversal, with a fixed default on invalid strings. Use canonical padded encodings of length $h$, increasing $h$ to fit the output as needed.

Under $\mathsf{ZPP}=\mathsf{PSPACE}$ this function has an exact expected polynomial-time procedure by computing its bits. Truncate and repeat with independent coins until the failure probability per descriptor is at most $\epsilon 2^{-h}$. Concretely, stop each attempt at twice a polynomial expectation bound, repeat a fixed $O(h+\log(1/\epsilon))$ times and flag failure only if all attempts time out. Every reported success is correct. A fixed polynomial number of bits suffices for the resulting tape.

Draw **one** such tape. By a union bound the probability that it works on all descriptors simultaneously is at least $1-\epsilon$. Given the tape and block identifier, the assertion that some descriptor fails is in $\mathsf{NP}$ with the same oracle, by guessing the descriptor and simulating the clocked attempts. Use $\mathsf{ZPP}=\mathsf{PSPACE}$ once more to decide this assertion without error, truncating the decision with timeout probability at most $\epsilon$. Accept the tape only upon a definite answer that no descriptor fails. This test has a bounded polynomial clock and reads no information about the particular input within the block.

On an accepted tape use any active vertex of the input to recover the unique initial vertex, and return that singleton. If it requires a long label, there is no short vertex in the component and the input itself contains a long label. Thus writing the answer always fits a polynomial clock in the actual input length. On every other tape or verification timeout return the same fixed fallback state. All probabilities of acceptance are identical inside the block, and the chosen initial vertex is identical inside each path component. This gives perfect agreement of the mean records. Their distance to the intended pure state is at most $2\epsilon$ by convexity. The same estimate applies to whole classes with the preceding simpler procedure. This completes the table.

All distances used above are between averages of independent fluid records as specified in §1. The list and sampling access requirements concern the answer model, with no computational assumption about evaluation of the physical limits.

# Two sharp approximation thresholds on the same observation

Consider the small horizontal Navier–Stokes data of [Canonization and finite cancellation](Cancellation.md). On admissible inputs the vertical reading at the origin is $O(t^{-2})$ at infinity. Two admissible inputs are equivalent when their readings approach one another at time zero. For a finite excitation $S$ let $M_S$ be its entire real observation class of admissible unit vectors. Let $N_S$ be the path component of its positive unit representative in $M_S$. Both are compact and span only finitely many coordinates. The path must stay admissible and preserve the limiting comparison throughout.

For either choice $D=M$ or $D=N$ use the same two scores as in [The exact cost of approximate agreement](Approximate.md),

$$
F_D(y,S)=\max_{z\in D_S}|\langle y,z\rangle|^2,
\qquad G(y,y')=|\langle y,y'\rangle| .
$$

Here the inner products use the coefficient Hilbert space. A finite input is a nonempty set of equally excited fields, promised admissible. For every such $S$ return any explicitly supported unit vector $Y_S$ on the permitted coordinates. It need not be admissible. Require

$$
\mathbb E F_D(Y_S,S)\ge f,\qquad
\mathbb E G(Y_S,Y_T)\ge g\quad\text{if }D_S=D_T .
\tag{1}
$$

Use independent runs, including for $S=T$, and a worst-case polynomial clock. For deterministic procedures the expectations are redundant. Constants $f,g\in[0,1]$ are fixed rationals. Use exact real algebraic coefficients, for instance of degree at most 16 given by defining square-free integer polynomials and rational isolating intervals. This suffices for all upper bounds. For the lower bounds it suffices that the positions be explicit and the coefficients approximable to error $2^{-l}$ in time polynomial in the encoding length and $l$. The displayed algebraic convention has this property by bisection.

**Theorem.** One fixed sequence of fields, with the same oracle permissions in both problems, realizes the following full table. Each entry gives a necessary and sufficient condition for (1). It holds relative to **every** decision oracle, with the same oracle on all classes in the table. We omit the superscripts.

| Requirement | Whole class $M$ | Path component $N$ |
| --- | --- | --- |
| $f+g\le1$, either model | Always | Always |
| $f+g>1$, deterministic | $\mathsf P=\mathsf{NP}$ | $\mathsf P=\mathsf{PSPACE}$ |
| $f+g>1$, randomized, $f,g<1$ | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{BPP}=\mathsf{PSPACE}$ |
| $f=1$, randomized, $0<g<1$ | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{ZPP}=\mathsf{PSPACE}$ |
| $g=1$, randomized, $f>0$ | $\mathsf P=\mathsf{NP}$ | $\mathsf P=\mathsf{PSPACE}$ |

All the component-preserving cancellation laws of the linked construction hold on this same sequence. The eventual bound on relative encoding lengths there can again use any prescribed unbounded nondecreasing exponent evaluable in polynomial time on unary input.

## 1. A finite list of possible outputs

We need a fact about polynomial space. The related membership-comparability principle for decision problems is studied by [Ogihara](https://doi.org/10.1137/S0097539793258131). We prove the precise list version needed here, including relativization and randomization.

Suppose for a fixed $k$ every polynomial-space, polynomial-output function has a deterministic polynomial-time procedure returning a list of at most $k$ candidates containing its answer. Then $\mathsf{P}=\mathsf{PSPACE}$. If the procedures instead cover the answer with probability at least $2/3$, with the same fixed bound on list size, then $\mathsf{BPP}=\mathsf{PSPACE}$. Indeed, independent repetition and retention of candidates occurring on at least one third of the runs increases the list bound to at most $3k$ while making the failure probability exponentially small in the number of runs, by the binomial tail bound.

More precisely, in the randomized case assume **arbitrary confidence with unchanged list size**. A unary parameter $l$ allows failure probability at most $2^{-l}$ with polynomial cost in $l$ and the input length. This stronger hypothesis is what we prove and use in the randomized argument.

To reduce $k>1$ to $k-1$, take any such function $H$. Its deterministic polynomial-space machine has fixed-length configurations $C(t)$ on the given input, stationary after halting, with its output recorded in the configuration. A known $T=2^{p(n)}$ suffices for halting by the configuration bound. Use the list procedure both for $H$ and for the function

$$
(x,t)\longmapsto (H(x),C(t)).
$$

Start with the list of $H$ values. If there are fewer than $k$ distinct values we are done. Otherwise, at any queried time, if the list of pairs misses a current value in its first projection, intersect the lists on that projection and stop. If no value is missing, each has a **unique** configuration in this list. Delete an inconsistent value whenever detected, stopping upon the first deletion. Use the known initial configuration at zero, and at $T$ check that the configurations are halting with their indicated outputs. If still necessary, take two distinct candidate outputs. Their alleged configurations agree at zero and differ at $T$. Bisect, keeping an interval with agreement on the left and disagreement on the right. At adjacent times determinism of a single step identifies at least one false candidate. Cache previously used lists during this argument.

On correct lists the true value is never removed. The number of calls is bounded by $p(n)+O(1)$ even in the presence of errors, using defaults on malformed lists. In the arbitrary-confidence version increase the confidence parameter by the ceiling of the logarithm of this call bound plus one, and use fresh coins and a union bound. This gives the same arbitrary-confidence hypothesis with $k-1$. Induction gives a single output. Apply it to decision problems. The reverse containment of bounded-error polynomial time in polynomial space follows by counting over random tapes. The entire argument works with oracle queries counted in the configuration space.

## 2. Additional blocks in the same two tests

Use all the blocks of [Cancellation, §§1–4](Cancellation.md), and the following additional disjoint finite blocks. Keep the same short-time mass forms and long-time zero tests, with the same rules for bundles and edges. Only the graph and sizes of the additional blocks need description. The old cancellation lists continue to use only their original blocks. Equality of block masses prevents any path from using new blocks when its endpoints use only old ones.

Take a fixed universal deterministic polynomial-space transducer with a unary space and output bound and a configuration clock, outputting a binary word of known polynomial length $q$ on input $z$ of length $n$. It can use a default word on invalid inputs and pad shorter outputs injectively with a length prefix. Write $H(z)$ for its result. Every polynomial-space, polynomial-output function reduces to this one by inserting its fixed machine and a polynomial unary bound. The decoding of candidate words is deterministic polynomial time. Space includes the oracle query tape.

Use the reversible sequence in [Cancellation, §3](Cancellation.md) on all computation register strings, replacing the controlled trit permutation by exclusive-or of the output word into a separate $q$-bit label. Restore the computation registers by the inverse sequence. For each initial register string and each label use a separate path with vertices at every prefix length, named by that length and the current registers and label. Include the two endpoints. The initial register string $c_*$ is called clean when the input is loaded and all the other designated work registers are zero. Thus the endpoint with clean registers and zero label is reached from the initial vertex with clean registers and label $H(z)$.

As in the cited proof, insert a transition vertex at each step, with two alternative versions for oracle steps. Pair their distinguished coordinates so only the honest version survives. Each connects the preceding state to the indicated updated state. All genuine positions of a bundle must be equal, so the unavailable version contributes zero. At each step the surviving update is invertible on the entire state set, even for unclean registers. Consequently the surviving graph is a disjoint union of finite paths, with polynomial-time local tests and no isolated vertex. It is bipartite by position.

Choose a second parameter $a$ in unary, $1\le a\le n$, and put $D_0=(n+2)^a$. Every vertex at the initial position is a singleton. **Every other vertex** has bundle size $D_0$. If necessary impose $8a\le g_0(n)$ for the desired relative length exponent $g_0$. Adjacent sizes need not be comparable in these extra blocks, which do not enter the cancellation lists. Each field label has polynomial length in $n$ uniformly in $a$. All admissibility, mass and length arguments of [Cancellation, §§4–5](Cancellation.md) persist. Path equivalence is still in polynomial space by following the prefix backwards with a binary step counter. The number of states need never be written in unary.

## 3. From approximate answers to short lists

Assume $\Delta=f+g-1>0$. Let $S$ be the unknown initial singleton with clean registers and label $H(z)$. Let $T$ be the known full final bundle with clean registers and label zero. They are path equivalent. Denote the initial coordinate by $i$.

Let $U$ be the span of the normalized noninitial bundles in this particular component. Let $V$ be the line of coordinate $i$ and $W=(U\oplus V)^\perp$. Every vector in $N_T=N_S$ belongs to $U\oplus V$ by the graph construction. In particular

$$
\mathbb E\|P_W Y_S\|^2,\ \mathbb E\|P_W Y_T\|^2\le1-f.
$$

The number of reported positions on $S$ is at most a polynomial in $n$ independent of $a$. Choose a fixed $a$ large enough that this polynomial divided by $D_0$ tends to zero. The block is available for all sufficiently long inputs. Flatness on disjoint bundles gives $\|P_U Y_S\|=o(1)$ uniformly as in [the earlier estimate](Approximate.md). Taking the three orthogonal contributions to agreement yields

$$
g\le o(1)+\mathbb E|(Y_T)_i|+1-f .
\tag{2}
$$

Only the answer to $T$ is required to extract candidates. In deterministic time a list of constant size containing $H(z)$ follows by taking all clean initial labels with coefficient of magnitude at least $\Delta/2$, allowing a small rounding margin. More explicitly, approximate magnitudes within $\Delta/16$ and report those with approximation at least $\Delta/4$. The true label is included eventually, and each reported label has magnitude at least $3\Delta/16$. The list reduction of §1 applies.

For random answers, (2) gives $\mathbb E|(Y_T)_i|\ge3\Delta/4$ eventually. The event $|(Y_T)_i|\ge\Delta/2$ then has probability at least $\Delta/4$. Use the same rounded test. Each run lists at most $B=\lceil(16/(3\Delta))^2\rceil$ labels. Repeat independently and retain the labels appearing on at least a fraction $\Delta/8$ of runs. The list size is at most $8B/\Delta$ regardless of the confidence requested. The probability of losing the true label is at most $2^{-l}$ with $O_\Delta(l+1)$ runs by the elementary binomial tail bound. Treat finitely many short inputs by direct bounded-space simulation. This is precisely the arbitrary-confidence list hypothesis and proves the bounded-error implication.

When $f=1$, compactness and the finite random tape imply that every answer lies up to sign in the correct component. Thus every nonzero clean initial entry in the answer to $T$ has label $H(z)$. Repeat the rounded test until some label is reported. It is always correct and the expected time is polynomial by the same probability bound. This gives $\mathsf{ZPP}=\mathsf{PSPACE}$ since zero-error expected polynomial time is contained in bounded-error polynomial time by truncation. When $g=1$ all answers for each fixed input agree up to sign on every tape, so fixing the tape gives the deterministic implication.

## 4. The ordinary class in the same sequence

For $M$ use the original even-exponent accepting-history blocks of [Cancellation, §§4–5](Cancellation.md) with width two and fixed sufficiently large even exponent. On a positive instance take $S$ to be a short transcript center and $T$ a base left center. Their ordinary classes coincide. Let $U$ be the span of the normalized base bundles, $V$ the entire coordinate space of surviving transcript bundles and $W$ the orthogonal complement of their sum. Every vector in the fiber lies in $U\oplus V$, and all base bundles have size at least the chosen high power of $n+2$. Once again $\|P_U Y_S\|=o(1)$ uniformly. The same decomposition gives

$$
g\le o(1)+\Pr(\text{the reported positions on }T\text{ include a surviving transcript position})+1-f .
$$

A reported transcript can be checked including its oracle replies in polynomial time. The positive probability bound gives one-sided error, since a rejecting input cannot have any honest accepting transcript. This proves the $\mathsf{RP}$ implication, and deterministic answers give $\mathsf P=\mathsf{NP}$. The case $g=1$ again reduces to deterministic answers.

## 5. Upper bounds

For $f+g\le1$ use the normalized sum $\sqrt f\,x_S+\sqrt{1-f}\,e$ for one fixed always permitted coordinate vector $e$, as in [Approximate, §1](Approximate.md). The coordinate vector need not belong to the class. The elementary square-root expressions have bounded degree and polynomial bit length. In particular the field generated by the two unnormalized coefficients and the normalizing square root has degree at most eight.

Under either deterministic equality use an exact finite canonical form from [Cancellation, §5](Cancellation.md). For $M$ under $\mathsf{RP}=\mathsf{NP}$ use amplified prefix tests, checking the resulting finite answer for admissibility and ordinary equivalence and reverting to the input if necessary. This gives fidelity one always and agreement as close to one as desired.

For $N$ the shortest and then first path-equivalent finite answer has polynomial length. Its length and bits are polynomial-space predicates by enumeration. Under $\mathsf{BPP}=\mathsf{PSPACE}$ recover it with probability at least $1-\epsilon$ by amplified tests and a union bound over the polynomially many bits, discarding malformed, empty or forbidden lists in favor of the input before normalization. This guarantees a permitted unit answer on every run. Then expected fidelity is at least $1-\epsilon$ and expected agreement at least $(1-\epsilon)^2$. This suffices for any $f,g<1$. Under $\mathsf{ZPP}=\mathsf{PSPACE}$ instead use exact expected polynomial-time bit procedures, stopping at a fixed polynomial multiple of the total expectation bound and reverting to the input on timeout. Now fidelity is one always and agreement can again approach one. This completes the table.

In these two tests the change of complexity comes solely from asking for agreement inside the entire fiber or inside a path component. The vector format, limits, fields, oracle and scores are identical. No separation of the complexity classes is asserted.

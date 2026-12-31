# Weighted contraction from a sparse order

Mahdi Cheraghchi and Jingyi Lyu ask in [Section 11 of *Deterministic Space Simulations of Nondeterministic and Randomized Multitape Computation*](https://hexagonmath.org/2612.12960v1) which networks permit the first of their two savings. We give a sufficient class with no tape realization required. The source is preliminary. The version numbers below are theorem numbers in the [PDF served by the v1 record](https://hexagonmath.org/pdf/2612.12960v1), whose first page is marked v2. We refer to this text as CL. Our implications use its quantitative compression and contraction lemmas, **not just** the statement about simulating machines. They inherit the review status of those lemmas.

## 1. Statement

A network has integer tables on vertices, one bit string of length $w_e$ shared along each edge, and value the sum over all strings of the product of all entries. The width is $W=\sum_e w_e$. The incident width counts both ends of a loop. Zero-width edges may be deleted. Multiply isolated scalar tables separately.

Let $N\ge2$ denote the bit length of the original instance from which the network is described. Each entry is accessible in polynomial time and has polynomially many bits in $N$. Alternatively entries and the network description may each have **one** polynomially verifiable computation, including for a zero entry. All numbers of vertices, edges and widths are bounded by polynomials in $N$. Set $H\ge\max(2,W)$, polynomial in $N$, and $L=\lceil\log_2(2+H)\rceil$. An ordered network has **sparse interval quotients** with constant $C$ if every partition into $g$ consecutive intervals gives at most $Cg$ edges after contracting the intervals, dropping loops and identifying parallel edges.

**Theorem 1.** With the CL inputs just specified, the following bounds hold for exact evaluation.

| Hypotheses | Time, including access to original data |
|---|---|
| Arbitrary network, maximum incident width $O(\sqrt H)$ | $\operatorname{poly}(N)2^{O(H/\sqrt L)}$ |
| Bounded simple degree, sparse interval quotients in a supplied order, maximum incident width $O(\sqrt H)$ | $\operatorname{poly}(N)2^{O(H/L)}$ |

With the unique-verification alternative the bounds are for a computation with one accepting transcript. Thus for $H=O(\log N\sqrt{\log\log N})$ in the first case or $H=O(\log N\log\log N)$ in the second, evaluation is in $\mathsf{FP}$ or respectively total $\mathsf{FUP}$ on the specified domain. Logs at small arguments can be truncated below by one. Entries may be signed and have far more than $H$ bits. A polynomial list of networks is allowed, together with polynomial-time postprocessing of their values.

The second assertion also works when a bounded number of exceptional edge sets have **combined** width $O(H/L)$ and the hypotheses hold after their removal. Enumerate the exceptional strings first and specialize the affected entries. The same observation holds at the first line's scale.

## 2. Reducing the number of tables

First work modulo a prime with $O(L)$ bits and regard the original entries as external lookups. An isolated scalar product is supplied as one residue. Delete loops by local summation, keeping the old incident-width bound for this cost. Put $b=\lceil\sqrt H\rceil$. Group vertices greedily into consecutive runs, closing a run as soon as it reaches total incident width at least $b$. Each run has total incident width $O(b)$, and there are $O(b)$ runs. A group table can be evaluated by enumerating its internal edge values and multiplying its old tables, using $O(b+L)$ control bits in addition to the lookup. Original graph data can be rescanned. No list of all old vertices is needed in the working store.

In the arbitrary case, start again with a larger grouping threshold. Concatenating each parallel class could leave $O(H)$ different pairs. Instead group again, now at threshold $\lceil H^{3/4}\rceil$ of total original incident width, without regard to the order. This gives $O(H^{1/4})$ groups and $O(\sqrt H)$ pairs, with incident width $O(H^{3/4})\le H^{4/5}$ for large $H$. The new tables cost $2^{O(H^{3/4})}\operatorname{poly}(N)$ time to tabulate, including the internal sums. CL Proposition 55 now applies directly, with $O(H^{9/10}+W/\sqrt L)=O(H/\sqrt L)$ work bits. This case uses only the contraction in Appendix A and its inputs.

In the sparse case we want to retain the smaller groups but need bounded degree even after grouping. Let $a$ be the old simple degree bound. Starting with the runs, split the leftmost group of degree at least $2K+a$, where $K>2C$ is a fixed integer. Split off the shortest prefix meeting $K$ other groups. It meets fewer than $K+a$ since one vertex adds at most $a$ neighbors. The remaining suffix is nonempty and meets at least $K$ other groups. Both resulting groups have degree at least $K$, a lower bound preserved until split again. At the end, if there were $g$ initial and $g'$ final groups, then $K(g'-g)\le2Cg'$. Hence $g'=O(b)$. This is the splitting argument of CL Lemma 11 applied to **weights** through the initial run boundaries. After merging parallel edges we have bounded degree, incident width $O(b)$ and $O(b)$ edges. Every interval quotient still has the same sparsity bound, by composition of consecutive partitions.

## 3. Using the two savings

Tabulate every grouped entry first. This costs $\operatorname{poly}(N)2^{O(b)}$ in the sparse case, and all further accesses to these tables are read-only. In particular the length of an address is $O(b+L)$, independently of $N$.

Here are the precise substitutions into the proof of CL Proposition 7. The proposition itself is stated for a machine.

1. Begin after CL Lemma 8 with a **single network**. It has $O(b)$ vertices, bounded degree after concatenation, width $O(b)$ per wire and total width $O(H)$. Its table entries cost $O(b+L)$ bits by the preceding tabulation. Pad with isolated vertices so the starting count is at least $b$ and at least the initial number of wires. This absorbs the initial constant in the count of CL Lemma 26(i). Use the given interval bound in place of CL Lemma 10. The nested partitions of Lemma 11 then follow by its same descending grid construction. Indeed each split stage increases the number of pieces by at most a factor two if $K>4C$, so the ratios at least four in that construction suffice. Equivalently one may take the grid steps for the schedule in Definition 24 directly.
2. The inputs to the rounds are the initial incidences and these partitions. Use mass equal to bit width and initial length one for nonloop wires. All endpoint distances in the coarser simple quotients are at most one. In CL Sections 4–6 the local substitutions are identities for each fixed assignment to the old ends. In particular Lemma 14 and the exactness argument of Lemma 19 do not test the entries. The direction of a layout and the lengths to freeze are determined by the incidence, width and mass data. No consistency property of a computation table enters those choices.
3. CL Definition 24 and Lemmas 25–31 use the bounded size of the neighborhoods, initial incidence mass $O(b)$ per vertex, $O(b)$ vertices and table work as above. Thus the enumerated sum has descriptions costing $o(H/L)$ work bits, total width per summand $O(H/\sqrt L)$, $H^{1/2+o(1)}$ vertices and wires per summand, and at most $H^{4/5}$ incident width and table work for sufficiently large $H$. One original lookup at a time suffices. Constants in the initial segment count can be absorbed by increasing $H$ by a fixed factor.
4. Apply CL Proposition 55 to each summand. Its additional space is $O(H^{9/10}+(H/\sqrt L)/\sqrt L)=O(H/L)$. Accumulate the sum modulo the prime. There is no sum over guessed machine head records in this application.

For the **time** bound perform the grouped-table preprocessing separately. The remaining deterministic modular computation has read-only input of bit length at most $2^{O(\sqrt H+L)}$ in the sparse case or $2^{O(H^{3/4}+L)}$ in the arbitrary case. Including head positions respects the space bound. A halting deterministic computation cannot repeat a configuration. This gives the stated exponential time factors. Under unique verification the deterministic modular phase is unchanged. Table preparation uses a prescribed order and one uniquely verified value per call. Signed terms and alternative layouts are never nondeterministic choices.

## 4. Two levels of integer reconstruction

The modular argument alone does not license a modulus of bit length $\Theta(\log N)$ where CL uses $O(\log H)$. Here is how to allow polynomial-bit integer tables anyway.

Take $H\ge\lceil\log_2(2+N)\rceil$ by increasing it if needed, which only adds a polynomial time factor. Use polynomially many distinct **outer** primes $P$ of $O(\log N)$ bits whose product exceeds twice a bound on the absolute answer. This is possible since for $v$ nonisolated tables with entries of absolute value below $2^b$ the absolute answer is at most $2^{W+bv}$, with $v\le2W$. The bound here uses $b$ for the entry bit bound only. Isolated tables are handled separately. The elementary prime bound in CL Lemma 32 suffices.

For each $P$ replace every original entry by its least nonnegative residue modulo $P$, now interpreted as an integer. The resulting **integer** value is below $2^{O(H^2)}$ since $\log P=O(H)$. Reconstruct it from polynomially many inner primes of $O(\log H)$ bits by the proven modular algorithm. Each lookup must first reduce modulo $P$ and then reduce that representative modulo the inner prime. This is done in preprocessing, so even reading a long signed entry is harmless. Reduce the reconstructed integer modulo $P$ and finally reconstruct the signed answer across outer primes. No bound on the magnitudes of the intermediate replacement coefficients is needed. This proves Theorem 1. $\square$

## 5. A recognizable sparse-order class

Orient each edge forward in the supplied order. Suppose these arcs can be supplied in a fixed number of colors, in each of which the upper-triangular incidence matrix avoids a fixed permutation matrix as a pattern. Containment requires the indicated ones in some increasing rows and columns. It places no conditions at the other positions. All patterns and the number of colors are independent of the input.

**Corollary 2.** This condition implies sparse interval quotients. Thus bounded simple degree and the incident bound suffice for the second line of Theorem 1 on this class. For a specified order and coloring the pattern tests are deterministic polynomial time.

**Proof.** Any pattern occurring among contracted intervals lifts by taking a witness arc for each required one. The row intervals are distinct and in increasing order, and independently so are the column intervals. Thus the original incidence matrix would contain the pattern. On $g$ intervals, [Marcus and Tardos, *Excluded permutation matrices and the Stanley–Wilf conjecture*](https://doi.org/10.1016/j.jcta.2004.04.002) give $O(g)$ ones for each color. Sum over colors. The tests simply enumerate row and column subsets of the fixed pattern sizes. $\square$

This allows arbitrarily many mutually interleaving wires **in the given order**. For instance the matching from $i$ to $i+t$ for $1\le i\le t$ avoids the decreasing pattern of size two, but every two of its edges interleave. An increasing matching and a decreasing matching can also have separate colors. Thus the sufficient test is not limited to a constant number of noninterleaving pages in that order.

## 6. Searching for the hierarchy directly

There is a version which does not ask for an order, coloring or nesting certificate. Assume the bounded simple degree and incident bound of the second line of Theorem 1, and at most $c\sqrt H$ active vertices, for a fixed constant $c$. Merge parallel edges. Choose a fixed bound $\Delta$ for closed neighborhoods, large enough for the initial graph. Use the schedule of CL Definition 24 for this $\Delta$. Pad by isolated vertices as in Lemma 11, starting with at least as many vertices as wires and at least $\lceil\sqrt H\rceil$. Write $n_*$ for the padded count. Let $P_i$ be the partial products of the schedule ratios, including $P_0=1$.

Test for nested partitions, with no initial order specified, satisfying
$$
        |I|\le P_i,\qquad |\mathcal I_i|\le 4 n_*/P_i
$$
on each level, with closed neighborhoods of size at most $\Delta$ in each simple quotient. For large $H$, exhaust all labelings of the padded vertices by at most $n_*$ block numbers at each level, checking refinement and the displayed requirements. This costs
$$
         2^{O(\sqrt H\log H\,\operatorname{poly}(\log\log H))}
            =2^{o(H/\log H)}
$$
since CL uses $O((1+\log\log H)^8)$ rounds. For bounded $H$ simply contract directly. Fix the first passing hierarchy. Listing the children of each part in fixed order, recursively, makes every part an interval simultaneously.

The proof of Section 3 now starts with that hierarchy immediately after CL Lemma 11. It needs bounded neighborhoods on these levels alone. In particular sparsity of **every** interval quotient need not be tested. An alternative for larger graphs is to apply the test to any deterministic grouping into $O(\sqrt H)$ vertices of incident width $O(\sqrt H)$ and bounded simple degree. If either rule succeeds, the second time bound holds. With the polynomial cutoffs of [Counting](Counting.md) the hierarchy search itself is polynomial. This is an additional acceptance criterion for the test there, independent of whether a pattern-avoiding order was supplied.
## 7. Notation in the preliminary source

For reproducibility we spell out two readings of the PDF used here. They affect the construction behind CL Lemma 14. In [the proof of Lemma 48, printed page 47](https://hexagonmath.org/pdf/2612.12960v1#page=50) the coefficient of $b$ inside the unpadded supply formula is the number $N_{\rm st}$ of steps. Indeed the update from zero gives
$$
       r=N_{\rm st} b-\sum c+\sum a_{\rm act}+\sum a_{\rm form}.
$$
Moving the formal changes and grid terms to the other side gives the claimed identity, with the initial demand $n b=N_{\rm st}u_* b$. This specifies the printed $U$ in that line.

In [Lemma 50, printed page 49](https://hexagonmath.org/pdf/2612.12960v1#page=52), the error quantity multiplying $3m_*n$ in the rerouting bound can be taken to be $c_R$. Each of $m_*$ old errors has norm at most $nc_R$ by definition, only one copy of the common part on $J_0$ remains, and a rerouted edge traverses at most three edges. Thus
$$
     \|\widehat R\|_1\le 3\|\Lambda_{J_0}\|_1+3m_*n c_R ,
$$
which gives the recurrence (27) upon division by $m_*n$. These local readings do not constitute an independent verification of the full simulation.

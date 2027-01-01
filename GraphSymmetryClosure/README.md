# Multi-prime recovery and witness counts for graph isomorphism

These are informal proofs for review. They distinguish a counting theorem for arbitrary finite groups, a verifier correct on every graph pair, and smaller ambiguity bounds under explicit additional hypotheses. We do not establish quasipolynomial ambiguity or FewP for unrestricted graph isomorphism. No priority claim is made.

Let $G=\operatorname{Aut}(X)$, let $n$ count vertices, and let $N$ be explicit input length. A witness count is the number of accepting words of a polynomial-time verifier with fixed encodings. FewP requires a polynomial bound on every input. A quasipolynomial bound here means $2^{(\log(N+2))^{O(1)}}$. In a two-sided promise statement there are separate verifiers for the two answers and their guarantees apply on the indicated domain.

## How many groups can a verifier guess?

[Counting](Counting.md) proves that for **every** finite $G$, $B\le G$ and $m\mid [G:B]$, putting $a=[G:B]/m$ and $h=\sum_{p\mid m} v_p(a)$ gives
$$
        \sum_{\substack{B\le H\le G\\ [G:H]=m}}[N_G(H):H]
                 \le m^{C+2h}
$$
for an absolute $C$. In particular, for coprime $m,a$ there are polynomially many such subgroups in $m$, even when $B$ is large and nonnormal. For soluble $G$ in the coprime case the sum is at most $m$. In a transitive action this bounds the number of invariant partitions into $m$ parts of size $a$. The proof counts sections of extensions with prescribed restrictions. The general bound uses the classification of finite simple groups.

[Verifier, Section 4](Verifier.md) applies this to an arbitrary fixed starting group $B$ computed from the source graph. Guess a canonical table of an intermediate subgroup and check upper bounds $D$ on its true index and $k$ on the shared prime multiplicity $h$. The tests use only explicitly generated groups and verified comparisons. Guessing also an isomorphism gives at most $D^{C+2k+2}$ accepting words. The language of isomorphic pairs admitting a passing source table is in FewP when $(1+k)\log(D+1)=O(\log(N+2))$, with quasipolynomial ambiguity for a polylogarithmic bound. Completeness for GI on a family requires existence of a passing table there.

## How much of the group can be recovered?

A marker is a colored auxiliary graph constructed from the object and a proposed prime-power subgroup, compatibly with all relabelings. An available marker reaches singletons by color refinement and splitting small classes after individualizing a bounded number of extra points. The threshold $d$ is the maximum size of a class split in one step. [Primes, Section 1](Primes.md) specifies the rules, their polynomial caps and the comparison algorithms.

* [Verifier, Sections 1–3](Verifier.md) gives a deterministic enlargement to $H\le G$ and a verifier for **all of GI** with exactly $[G:H]$ words on positives and zero on negatives. It can start at the identity. A backward calculation on one point stabilizer chain bounds how many competing orbits can really merge. If every rival orbit has a successful local Sylow test at each step, the index is one. The prime may vary with the rival, and the chosen point need not pass a test. The unrestricted worst-case bound remains larger than quasipolynomial.
* [Primes](Primes.md) gives a second, forward test along a single chain. Comparisons at index $p^a$ in a proposed Sylow subgroup can also prove $[G:H]\equiv1\bmod p^{a+1}$. Congruences may be combined across primes and across steps preserving the index.
* [Lines](Lines.md) uses subgroups of order $p$ in one Sylow subgroup $S$ of $p$-rank at least two. Assume a polynomial procedure lists representatives up to conjugacy in $S$ and every represented line has an available marker. Section 6 gives such a procedure under a cap on the conjugacy class counts in explicit central quotients. For each working prime the accepted groups have index one or are strongly $p$-embedded. Classification and a bound on an alternating section yield polynomial ambiguity for $d=O(\log(N+2))$ and quasipolynomial ambiguity for polylogarithmic $d$, **without a size restriction on the prime**. A suitable second prime gives exact recovery in the cases of Section 4. The positive verifier can guess the prime, giving a total FewP language of isomorphic pairs with a working source prime at logarithmic threshold. The two-sided promise uses a common working prime.
* [Products](Products.md) gives a separate sufficient condition for promise $\mathrm{UP}\cap\mathrm{coUP}$, full stabilizers, exact counts and canonical images. A hidden partition with prescribed cell count carries independent alternating actions on subsets in several coordinates, with the width and containment hypotheses of Theorem 1. Comparisons inside the cells may be coupled by arbitrary relations.

## Dependencies and scope

The graph decision and group computations with constant refinement threshold can use [Grohe, Neuen and Wiebking](https://arxiv.org/pdf/2004.07671#page=11) and [Luks](https://doi.org/10.1016/0022-0000(82)90009-5), as detailed in Primes. The growing-threshold algorithms, canonical labeling and the sharper short-guess estimate invoke recent manuscript results, in particular [Ye, Chapters 22 and 24](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf), as external inputs. The group counting argument uses none of those algorithms. The witness counts do not rely on an assumption about unique maximum certificates. The results concern the stated verifiers and do not equate knowing one proper subgroup with knowing the full automorphism group.

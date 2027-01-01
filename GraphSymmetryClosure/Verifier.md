# Verifiers without a prescribed first Sylow subgroup

An input is a pair of explicitly represented colored graphs, with $n$ vertices on each side after elementary checks. A graph has the full color-preserving automorphism group on its vertices. The statements apply also to explicitly tabulated relations of fixed arity. Write $G=\operatorname{Aut}(X)$, use $N$ for input size and take all logarithms to base two. Fix all polynomial exponents in advance.

We give two different conclusions.

1. There is a verifier correct for **all pairs**, with exactly a residual index of accepting words on positive inputs. It can start with no group information, and it admits the same worst-case bound on guessed bits as the short pin construction. The residual index has additional deterministic upper bounds using tests at several primes and information from **below** a point stabilizer. The worst-case estimate is still larger than quasipolynomial.
2. For small index and few shared prime factors we can go further and **guess the subgroup itself**. There is a uniform FewP language of comparison with such a certificate, allowing a proper subgroup which need not be uniquely specified. There is a corresponding quasipolynomial ambiguity bound. These statements use [Counting](Counting.md). They give GI itself on the stated domains. We give no completeness assertion for that second verifier outside them.

## 1. Deterministic enlargement on every graph

Start with any subgroup $A\le G$ computed deterministically from the source. The identity always works. One useful stronger choice is the stabilizer of the list of pins from [Graph isomorphism, short guesses and ambiguity](../GraphPinsAndAmbiguity/History.md). We can combine any polynomial list of starting subgroups by taking their generated group.

Fix the marker rules, threshold and polynomial caps of [Primes](Primes.md). A marker is an auxiliary graph built equivariantly from a proposed prime-power subgroup and the pointed input. Availability has a deterministic test. For each pair of available markers of the same rule we can compute a union of polynomially many cosets of genuine comparisons on the original vertices. It contains every comparison respecting the pointing and conjugating the two proposed subgroups. The individual cosets need not be disjoint. The procedure used here is precisely Section 1 of Primes, including its dependency on the manuscript of Ye and its cited string results. The counting argument also works with any other such deterministic procedures.

Use a full chain of ordered pointwise stabilizers, with the next vertex selected deterministically from the current pointed graph and known subgroup. In addition one may use polynomially many further prefixes. At a prefix $w$ write $A_w$ for the current pointwise stabilizer and $G_w$ for the true one. Use any of the following operations, keeping the accumulated group:

* In $A_w$, take its Sylow subgroups one prime at a time by [Kantor's theorem](https://doi.org/10.1016/0022-0000(85)90052-2). Take also those at each further point stabilizer $A_{w,x}$. Include primes up to $n$, using the trivial Sylow when appropriate. For each prime include the compatible self-comparisons at $w$ and the compatible comparisons at **all ordered pairs** $(w,x),(w,y)$, always working with the original graph as both inputs and the same rule at the two ends. Here the groups used in the marker at different ends may differ. We use the same available construction, with the original maps fixing $w$.
* Also allow all pairs of subgroups at equal orders from complete depths in the clipped lists of Primes, Section 4, and, when available, all pairs of lines in [Lines](Lines.md). At two different pointings one can compare any listed subgroups of equal order, even if their depths differ.
* Include any verified automorphisms obtained by additional polynomial procedures. In particular include every actual permutation of any fixed bounded support that preserves the input.

For each nonempty coset adjoin its representative and subgroup generators. Every addition belongs to $G$. Recompute after a strict enlargement, including recomputing the prescribed chains. Generator lists can be compressed by keeping elements only on a strict increase. There are at most $\log(n!)$ strict rounds by order doubling. Use fixed choices of all internal presentations, so the result $H$ is deterministic. This is a computation on the given labeling. No invariance of the entire procedure under relabeling is needed.

The fixed point gives the following useful implication for **each** test we perform. Whenever we can transport the two marked objects, the original automorphisms so obtained already belong to $H$. In particular, a local marker on a Sylow subgroup $P$ of $H_{w,x}$ contains $N_{G_{w,x}}(P)$ in its self-match. This makes $P$ Sylow in $G_{w,x}$ by the normalizer condition in finite $p$-groups. Exactly the same holds at $w$. The argument works even if the original subgroup $A$ was very small.

## 2. An index bound from the bottom of a chain

Here the group $H$ can also be an arbitrary proposed subgroup. In that version require that every compatible comparison used in the proof belongs to $H$, verifying this on representatives and generators. For the deterministic version use a chain processed in the final round.

At prefix $w$ put
$$
                I_w=[G_w:H_w],\qquad s_x=|H_w x|.
$$
Call a competing $H_w$-orbit represented by $y$ covered at prime $p$ to depth $a\ge0$ when the chosen Sylow subgroup $T_y$ of $H_{w,y}$ and **all** its subgroups down to index $p^a$ have been listed and have available markers, with the self and cross tests above. We only use depths through $\log_p |T_y|$. At the opposite endpoint $x$ the list need only include its chosen Sylow subgroup $T_x$ for this comparison. It need not have an available marker in advance. For $a=0$ only the marker at $T_y$ is needed. Perform these tests on every point in the relevant color, so any representative of an orbit can be used.

**Lemma 1.** If $G_w x$ contains $y$ outside $H_w x$ and $y$ is covered at $p$ to depth $a$, then
$$
                v_p(I_{w,x})=v_p(s_x)-v_p(s_y)\ge a+1 .         \tag{1}
$$
In particular among the $H_w$-orbits in any one $G_w$-orbit, two different ones cannot both be covered at the same prime.

**Proof.** The local self-test makes $T_y$ Sylow in $G_{w,y}$. The two true point stabilizers are conjugate. Comparing their orders with the two proposed stabilizers gives the equality. Put $h=v_p(I_{w,x})$. If $h\le a$, adjust a map taking $x$ to $y$ by an element of the true target stabilizer to put the image of $T_x$ inside $T_y$. It now has index $p^h$ there. The corresponding subgroup on the $y$ list has an available marker. By equivariance the same rule works on $T_x$, and the adjusted map must already belong to $H_w$. This contradicts the different proposed orbits. For the last assertion apply (1) in both directions. $\square$

**Backward calculation.** Start with upper bound $U=1$ at the end of the chain. At step $w\to(w,x)$ let $U$ now bound $I_{w,x}$. Partition a known candidate class containing $G_w x$ into $H_w$-orbits, using the whole remaining domain if necessary. For each rival orbit choose a representative $y$. For every prime at which it is covered use its greatest certified depth $a_{y,p}$. Discard this orbit if (1) is numerically impossible for even one of those primes. For a covered orbit define
$$
            r_y=\prod_{p\text{ covering }y} p^{v_p(s_x)-v_p(s_y)} .
$$
Discard it also if $r_y>U$. Among the surviving covered orbits that really merge with $x$, these integers are pairwise coprime and their product divides $I_{w,x}$. Hence the number that can merge is at most the largest $j$ for which the product of the $j$ **smallest** remaining $r_y$ does not exceed $U$. One can additionally cap $j$ by the largest $j$ with the product of the first $j$ primes at most $U$, using the prime list up to $n$.

Let $V$ be the total size of the unmarked rivals and $W$ the sum of the $j$ **largest** remaining covered orbit sizes. We may replace $U$ by
$$
                    \left\lfloor U\,\frac{s_x+V+W}{s_x}\right\rfloor
                                                               \tag{2}
$$
as an upper bound for $I_w$. This follows from $I_w s_x=I_{w,x}|G_w x|$. We can at each step reduce the bound further using the congruences of Primes, Section 4, by rounding down to the last allowed residue. All arithmetic and lists have polynomial size. In particular sizes need never exceed the full permutation group order. No factoring of hidden indices occurs.

**Consequence.** To prove equality of groups, it suffices that at every step **all rival orbits** have some local depth-zero certificate. There is no condition on the chosen point's own orbit, and no valuation comparison is required in advance. Indeed $U=1$ persists backwards. We may choose the exceptional orbit as the next orbit to visit. This uses just one chain. More generally a single prime power greater than the child bound at a rival excludes it regardless of the other prime tests. A terminal group obtained deterministically has this certificate checked without any guess. With a proposed table, accepting at final bound one gives exactly the true table whenever that table passes the checks.

This backward use differs from testing all competitors before descent. Even when a proposed source point stabilizer has smaller $p$-part than every plausible true one, the bound on what remains below the point limits how many of those larger possibilities can occur together.

## 3. A verifier on all inputs

Take the deterministic terminal group $H$. Guess an isomorphism $f$ and require that it be least in $fH$ in the fixed order on images. Successive minimization by point stabilizers takes polynomial time by the [Furst–Hopcroft–Luks algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). On every positive input there is **exactly one word per coset**, hence $[G:H]$ accepting words. On every negative input there are none. The integer in (2) at the empty prefix is a computable upper bound on this ambiguity. One can use the larger of the two deterministically computed subgroup orders in the unrestricted version by reversing the inputs if needed.

For graphs and colored ordered pairs, an implementation with few guessed bits starts with $A=G_{(P)}$ from the short pin construction. Guess just the image of its ordered pin list $P$. Compute the entire extension coset deterministically as in the cited construction. If nonempty it is $uA$. Find the least map $f$ there and require it to be least in $fH$. Because $A\le H$, exactly one pin image survives per coset of $H$. This still has zero words on negatives. On $n$ vertices, for every fixed $b>0$ the number of bits guessed is
$$
                   O_b(1+n\,2^{-b\sqrt{\log(n+1)}}).
$$
Here we use the exponent-two string estimate. In addition to the source cited in the pin construction, it follows from [Ye, Chapter 22](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/blob/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper/chapters/22-degree.tex) by taking the composition degree bound to be the entire small permutation degree. The local calls on pairs of small classes are on polynomial domains in that degree. These are manuscript inputs. The composition of the enlargement and least-map tests with pinning uses no additional guessed bits. The improvement for this verifier is the count of accepting paths after enlargement. The number of possible bit strings alone still gives a superquasipolynomial worst-case estimate.

## 4. Guessing a subgroup of small index

Here is an alternative when deterministic enlargement from the starting group $A$ is insufficient. Let $A$ be **fixed before the guess**, possibly trivial. Fix positive integer $D$ and nonnegative integer $h$ as budgets computable in polynomial time with polynomially many bits. We may cap both by $n!$. Guess the canonical table of any $A\le H\le G$. For each vertex and potential image, use the least element of the corresponding prefix stabilizer realizing the image, or a distinct absence symbol. Recompute the table from its entries and compare literally. Check membership of the generators in $G$ directly and inclusion of $A$ by sifting. Never guess auxiliary Sylow or marker choices.

Require the following two certificates, using deterministic tests on the table.

* Prove $m=[G:H]\le D$, for instance by (2), the forward bound in Primes, or an explicit overgroup of $G$.
* Prove $\ell_{\pi(m)}([H:A])\le h$. This does **not** require $m$. Take the primes in $[H:A]$ and remove every one known not to divide $m$. The sum of their remaining valuations in $[H:A]$ is an upper bound. For example one can remove primes larger than the upper bound, primes absent from $[U:H]$ for a known overgroup $U\ge G$, and every prime with a successful Sylow normalizer test on $H$ at the empty prefix. A successful prime congruence at any prefix with the same index also suffices. Alternatively if an upper bound $D$ on $m$ is polynomial, try every integer from one to $D$ obeying the proved congruences and divisibility tests and take the maximum cost on those integers.

All the group orders factored by the first procedure divide $n!$, so trial division by primes up to $n$ suffices. Fix the tests, caps and choices of chains in the verifier in advance. Whenever optional tests are combined, take deterministic unions of the information proved valid, never extra branches.

**Theorem 2.** With these tests there are at most $D^{C+2h+1}$ successful tables. For comparison, use the least isomorphism in each coset $fH$ as in Section 3. On isomorphic pairs the number of successful words is exactly
$$
                     \sum_{H\ \mathrm{passing}}[G:H]\le D^{C+2h+2}.
$$
The verifier has zero words on nonisomorphic pairs. Here $C$ is the absolute constant from [Counting, Theorem 1](Counting.md).

**Proof.** Group the successful tables by their true index $m$. Since the base $A$ is fixed, the cited theorem bounds their number for each $m$ by $m^{C+2h}$. There is only one encoding per subgroup. Summing and then allowing the $m$ cosets proves the two bounds. $\square$

In particular the language of isomorphic pairs **with a passing source table** is in FewP if $(1+h)\log(D+1)=O(\log(N+2))$. It has quasipolynomial ambiguity for a polylogarithmic bound on the same expression. The certificate need only exist, and a different proper subgroup can work on different sources. To obtain GI on a promised family it suffices that one table passes for every source in it, for example the full table. This theorem does not charge independent prime-subgroup guesses and does not require any unpointed starting marker. For $D=1$ one gets unambiguous full group recovery directly. Recognizing nonisomorphism in general needs more than a small number of positive certificates.

The counting theorem can also be used without an upper-index test if the bound follows from a promise about **all** passing tables. For instance one can require that $H$ act transitively on an explicit object set of size $s$ and have a specified subgroup of a point stabilizer. If the true point stabilizer has index over that subgroup at most $D$, transitivity makes the whole index at most $D$. The distinction between an assertion about all passing tables and the mere existence of a good one matters when using such an external promise.

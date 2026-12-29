# Passing local determinant tests through perfect normal subgroups

The setting is that of *Determinants on filtered spaces with separate local anchors*. We enlarge the permitted permutation groups. The reduction itself is unchanged. In particular no generators, normal subgroups or orbits in the following argument need be supplied or constructed.

## 1. A quotient on tuple orbits

Use a fixed finite field $F=\mathbf F_q$. Ordinary comparisons have permutation labels $X$ at the source and admit ordinary pointed tests. Each tested value $D_i$ in $F^\times$ depends only on the label comparison, with
$$
 D_i(\pi g)=D_i(\pi)D_i(g)
$$
for a comparison $\pi$ and a source automorphism $g$, and $D_i$ a character on automorphisms. Arbitrary simultaneous multiplicative equations are permitted. Use the local hypotheses of the cited note on the arithmetic branching programs, separately at each prime $r\mid q-1$. In particular, for some common tuple $A$ of bounded length and individual bounded tuples $T_i$, specifying the images of $A,T_i$ makes all inputs for $D_i$ unique, and automorphisms fixing both tuples have $D_i=1$.

Let $G$ be the label permutation group of ordinary source automorphisms fixing $A$. Write $m$ for the $r$-part of $q-1$, and $e_i$ for the exponent of $D_i$ in a fixed generator reduced modulo $m$. We allow a normal subgroup
$$
 N\triangleleft G,\qquad N\subseteq\bigcap_i\ker(e_i|_G).
$$
In particular $N$ may be **any perfect normal subgroup**. It need not be a Hall subgroup and we assume no splitting of the extension.

Let $k$ be a positive constant at least the lengths of the $T_i$, and form the set
$$
 Y=\coprod_{j=0}^k N\backslash X^j .
$$
Use ordered tuples, with repetitions allowed. Normality gives a permutation group $L$ on $Y$ induced by $G$. This is an image of $G/N$, possibly a proper quotient.

**Theorem.** In place of the group and closure assumptions of the cited reduction, it suffices that $L$ satisfy the following two properties.

1. For some fixed $d$, $L$ is $d$-closed. Thus any permutation of $Y$ agreeing with some member of $L$ on each tuple of length at most $d$, possibly different members on different tuples, belongs to $L$.
2. Successively quotienting by normal Sylow $p$-subgroups of bounded nilpotence class for $p\ne r$ in a bounded number of steps leaves a group with normal Sylow $r$-subgroup of bounded nilpotence class. Trivial groups are permitted.

Different primes may have different choices. Existence of a comparison satisfying the equations then reduces deterministically in polynomial time to one ordinary explicit three-tensor comparison over $F$.

## 2. Proof

For $g\in G$ write $\bar g$ for its action on $Y$. If $\bar g[T_i]=[T_i]$, some $n\in N$ has $gT_i=nT_i$. Since $n^{-1}g$ fixes $T_i$ and belongs to $G$, both factors in $g=n(n^{-1}g)$ have $e_i=0$. Consequently $e_i|_G$ descends to a character $\bar e_i$ on $L$, read from the image of the **single** point $[T_i]$. This works also for the empty tuple.

Use exactly the common word constraints and guarded evaluations in Section 2 of *Determinants on filtered spaces with separate local anchors*, based on Section 7 of *Local words for permutation actions of bounded nilpotence class*. For the modulus take a power $M$ of $r$ divisible by $m$ and at least $(k+1)(1+|X|)^k$, choosing the smallest such. This polynomial bound covers $|Y|$ without knowing $N$.

For clarity, the common word has letters consisting of forward and inverse tables, whose full values need not describe actual comparisons. At any fixed constant width, every ordered subword count on a common list of queries, with both lengths at most the width, vanishes modulo $M$ if even one prescribed letter is impossible on those queries. This is the local condition. The total length is one modulo $M$. Partition by the images $B$ of $A$. Center each possible branch by a comparison $\pi_B$ with that image, using it to identify target and source. Impossible branches contribute zero. As in Sections 2–3 of the filtered spaces note, the resulting words $W_B$ satisfy the local condition with genuine letters in $G$, and the tested vector is
$$
 z_i=\sum_B s_B e_i(\pi_B)+\sum_B\sum_{u\in W_B}f_i(u),\qquad
 \sum_B s_B=1\pmod M .
$$
Here $s_B$ is the branch length modulo $M$, the inner sum counts positions with multiplicity, and $f_i$ reads $e_i$ from the image of $T_i$, returning zero on impossible responses.

Fix representatives of all points of $Y$. From a letter $u$ form tables on $Y$ by applying the corresponding table to each entry of a representative and taking the resulting orbit. On genuine letters this gives exactly the forward and inverse tables of $\bar g$. A prescribed list of $w$ queries uses at most $kw$ queries on the original tables. For each forbidden ordered subword in the projected tables, sum over original response patterns giving that subword. Every such pattern has a forbidden letter, proving the local condition on $Y$ with only constant loss of width.

The projected test reading $\bar e_i$ at $[T_i]$ has the same sum. Indeed the difference of the two tests is a function of a bounded number of responses and vanishes on genuine letters. Each remaining response pattern has zero count modulo $M$, hence modulo $m$. This also handles any discrepancy between $T_i$ and our representative of its orbit.

Apply the word reconstruction of Sections 3–4 of the filtered spaces note on $Y$ with characters $\bar e_i$. Its proof needs only the local condition and arbitrary mass, the Sylow and closure assumptions on $L$, and the fact that the characters are read on bounded tuples. In brief, the successive coprime projections preserve these tests because the discarded factors have order prime to $r$. At the terminal group the local product factors of degree two or greater are commutators or products of commutators, invisible to all the characters. The reconstructed permutation agrees with this group on every tuple of any required constant length, hence belongs to $L$ by closure. Its character vector gives the inner sums simultaneously. Lift that member of $L$ to $G$. This recovers a genuine automorphism contribution on each branch.

The resulting sum lies in the true comparison coset since the $s_B$ sum to one. Primary parts combine because the joint image is a coset of a finite abelian subgroup. A true comparison supplies one-letter words in the other direction. No orbit-dependent constraints have been added to the reduction. This proves the theorem.

## 3. Automatic closure on independent blocks

Here is a sufficient condition proving the closure hypothesis instead of imposing it. Suppose $G$ is $d_0$-closed on $X$, preserves a partition into blocks, and
$$
 N=\prod_C N_C
$$
acts independently, with $N_C$ supported on its block $C$. Assume each $N_C$ has a nonempty base tuple $D_C$ of length at most $b$ in $C$, meaning its pointwise stabilizer in $N_C$ is trivial. Take $k\ge b+1$.

**Lemma.** The action on $Y$ has kernel $N$ and is $(2\max(d_0,k,2)+1)$-closed.

**Proof.** Write $d=2\max(d_0,k,2)+1$. Suppose $\tau$ agrees with $L$ on every tuple of at most $d$ points of $Y$. For each $C$, fix a representative $D'_C$ of $\tau[D_C]$. Its entries lie in a block $C'$, and $D'_C$ is a base for $N_{C'}$, since an element of $G$ mapping $D_C$ to it conjugates $N_C$ to $N_{C'}$. 
Such an element exists by local agreement and adjustment by $N$. Distinct blocks have distinct image blocks by agreement on two frame orbits.

For $x\in C$, the orbit $\tau[(D_C,x)]$ contains a unique tuple $(D'_C,x')$ with the indicated initial segment. Existence follows by agreement on $[D_C]$ and $[(D_C,x)]$. Uniqueness follows from the base property, since the whole tuple lies in $C'$. Define $u(x)=x'$.

Given any $t\le\max(d_0,k,2)$ points, choose one lift in $G$ agreeing with $\tau$ on the at most $2t$ frame and extended-frame orbits involved. Correct it by $N$ to give the chosen frames on all involved blocks at once, using independence. This corrected element must agree with $u$ at all $t$ points. Thus $u$ is a permutation by injectivity on pairs and belongs to $G$ by $d_0$-closure. For any tuple of length at most $k$ include also its own orbit among the demands. The extra demand fits in $d$, and changing the lift by $N$ preserves it. This proves $\bar u=\tau$.

Finally if $g$ acts trivially on $Y$, correct it by a single member of $N$ to fix every chosen frame $D_C$ pointwise. The corrected element still fixes each $[(D_C,x)]$ and therefore fixes every $x$. This proves the kernel assertion. $\square$

For example, take a separate regular copy of a nonabelian finite simple group $S$ on each of arbitrarily many fibers. Name all right translations by their graphs within the fibers and the fiber equivalence, and pull back a bounded-arity relational structure on the fiber index set. The full group on the labels consists of independent left translations and the index automorphisms. Here $N$ is the product of the regular groups, $b=1$, and the quotient is exactly the index group. The latter can be an elementary abelian two-group, for instance independent swaps on named pairs of indices. This meets the Sylow assumptions at every prime, even when $|S|$ is divisible by two and by the characteristic. The full $G$ is closed by the relation arity. Any local tests satisfying Section 1 are admitted.

There is also a code version of this criterion. Suppose that $G$ comes from bounded-arity relations and linear codes over $F$ on tuples of bounded length, with the anchor fixed. Keep the independent blocks and bounded bases. Assume $\operatorname{char}F\nmid |N|$. In this case omit the $d_0$-closure assumption and take $d_0$ at least the relation arity and twice the largest coordinate tuple length. Although the lemma need no longer give closure for every local permutation, it gives exactly what the proof of Section 2 needs. Indeed the reconstructed permutation locally agrees with the **terminal** $r$-group $P\le L$. Perform the frame argument with lifts in its full inverse image $H\le G$, retaining membership in $H$ after all corrections. This gives a permutation $u$ agreeing locally with $H$ on $X$. The kernel assertion of the lemma never used closure, so $|H|=|N|\cdot|P|$ is prime to the characteristic. Average a linear projection onto each code over $H$. Its entries are constant on orbits of pairs of coordinate tuples, so $u$ commutes with the projection and preserves the code. It also preserves the relations and the anchor. Thus $u\in G$, and the extra orbit demand proves $\bar u=\tau$ as before.

## 4. Relation to the diameter question

Xuda Ye's manuscript *A Quasipolynomial Diameter Bound for Finite Simple Groups* (28 December 2026, Theorem 1) studies short words in genuine generators. The proof outline on iteration data and change of quotient, especially the lemma on recovery in the correct subgroup, tracks how to lift cosets in the original word metric. Our transfer uses a different resource, the number of point queries needed for a projected table answer. An orbit of a tuple of length $k$ costs at most $k$ queries regardless of the lengths of words representing its elements.

Even a polynomial diameter bound for the alternating group in degree $n$ would not by itself give a bounded base or distinguish it from the symmetric group on short tuples. On the natural action, every partial bijection on at most $n-2$ points has an even extension by changing two unused images if needed. No diameter estimate is assumed in the theorem. The local determination and quotient hypotheses remain substantive.

# Transfer from projected Sylow groups

This gives a way to apply the [one-vertex extension theorem](Extension.md) without testing conjugacy in an unknown graph group. In particular it gives a uniform recognition theorem with bounded generator numbers on colors, allowing multiple primes, nonabelian local groups and arbitrarily deep central series.

## A local replacement for the fusion condition

Let $1\ne H\le K$ be nilpotent in a finite group. Fix $p\mid |H|$ and put $P=H_p$. Consider homomorphisms $\rho_i$ from $K$ into finite groups, and let $P_i=\rho_i(P)$. Assume

$$
 \bigcap_i\ker(\rho_i|_P)\le\Phi(P),\qquad
 \text{no }P_i\text{ has a quotient isomorphic to }C_p\wr C_p.
$$

Here the wreath product is the regular one, with base $C_p^p$ and a cyclic permutation of the $p$ coordinates.

**Lemma.** If $H<M\le K$, $P$ is Sylow in $M$ and $N_M(P)=H$, then $M$ has a normal $p$-complement under these assumptions.

**Proof.** Set $M_i=\rho_i(M)$ and $H_i=\rho_i(H)$. Then $P_i$ is Sylow in $M_i$ and $N_{M_i}(P_i)=H_i$. Indeed any lift of an element of this normalizer conjugates $P$ into the preimage of $P_i$ in $M$. Inside that preimage its conjugate and $P$ are Sylow, so the lift can be adjusted to normalize $P$. The adjustment belongs to $P\ker(\rho_i|_M)$, hence projects into $P_i\le H_i$. The reverse inclusion is immediate.

By [Yoshida's transfer theorem as stated by Díaz, Glesser, Park and Stancu](https://arxiv.org/pdf/1002.4343#page=1), $H_i$ controls transfer in $M_i$. In particular, the inclusion induces an isomorphism of maximal $p$-group quotients. Here one can also use [Tate's equivalence](Fusion.md#single-prime-alternatives) to pass from elementary abelian quotients to $p$-group quotients. Since $H_i$ is nilpotent, its maximal $p$-group quotient is $P_i$, by projection. Thus there is a homomorphism $M_i\to P_i$ restricting to the identity on $P_i$.

Compose with $\rho_i$ and take the product. The image of $M$ is a $p$-group and therefore is already the image of its Sylow subgroup $P$. On $P$ the kernel lies inside $\Phi(P)$ by assumption. Consequently the product map followed by the natural quotient to $P/\Phi(P)$ extends the Frattini quotient map of $P$ to $M$. Tate's theorem gives the asserted normal complement.

In the proof of [the extension theorem, Section 1](Extension.md#1-choose-a-minimal-extension), the fusion condition is used for a prime only when the hypotheses on $M$ in this lemma hold. Thus the displayed assumptions may replace that condition separately at any prime. The image groups need not be transitive. For example, taking restrictions to all individual invariant colors makes the joint kernel trivial by faithfulness. Taking the identity action alone gives the ordinary no-wreath-quotient test on $P$ itself.

## Testing a local group

Let $S$ be any finite $p$-group. The following linear criterion is the cyclic-module argument behind [Lemma 3.1 of Díaz et al.](https://arxiv.org/pdf/1002.4343). It gives a polynomial test on supplied permutation groups of bounded generator rank.

For each maximal subgroup $T<S$, choose $g\in S\setminus T$. Write $J$ for conjugation by $g$ on $T/\Phi(T)$ and form

$$
                   N=1+J+\cdots+J^{p-1}=(J-1)^{p-1}.
$$

Here $T$ is normal of index $p$, so $J^p=1$. Then $S$ has a quotient $C_p\wr C_p$ if and only if some $N$ is nonzero.

If there is a quotient, take the preimage of the base for $T$. On its quotient module the norm of a basis vector is the nonzero all-ones vector, since any generator of the top group cycles the coordinates. Conversely, if $N\ne0$ choose a linear form $\lambda$ with $\lambda N\ne0$. The $p$ forms $\lambda J^i$ for $0\le i<p$ are linearly independent. Indeed the forms $\lambda(J-1)^i$ are independent by multiplying a putative relation by a power of $J-1$ isolating its lowest nonzero coefficient, and the two lists are related by a triangular basis change. Use these forms as the coordinates of a surjection of $T$ onto the base. Conjugation by $g$ acts on them by a cyclic shift. The image of $g^p\in T$ is constant, of value $\lambda(g^p\Phi(T))$. Send $g$ to the corresponding cyclic shift with a base vector whose coordinate sum is that value. The $p$-th power then has exactly the required constant vector. This assignment respects multiplication by the normal form $t g^j$, $0\le j<p$, and is onto.

For $r=\dim S/\Phi(S)$ the maximal subgroups are precisely the preimages of the hyperplanes in that space. They can all be tested when $p^r\le n^c$ for fixed $c$ and $p\le n$, using the [elementary section operations](../NilpotentGroupRecognition/Graded.md#2-central-layers-and-their-affine-actions). The trivial group passes directly. Other sufficient tests can avoid enumeration. For example, class less than $p$ suffices since on the wreath base a $(p-1)$-fold commutator with the shift gives the nonzero norm, so the wreath product has class at least $p$. Exponent dividing $p$ also suffices since a shift with a single basis vector has order $p^2$.

## A total language in UP

**Theorem.** Fix constants $k,d$. Use a fixed deterministic polynomial-time invariant color refinement, possibly just the original coloring. Consider graphs whose full group $H$ is nontrivial nilpotent and has the following properties.

1. In total at most $k$ of its vertex orbits belong to a same-color pair of distinct orbits with comparable sizes under divisibility, counting equal sizes as comparable.
2. On each color the image of each Sylow $p$-subgroup of $H$ can be generated by at most $d$ elements and has no quotient $C_p\wr C_p$.

This language belongs to UP. In particular on ordinary uncolored graphs it includes the case of at most $k$ vertex orbits under a nontrivial nilpotent group with at most $d$ generators per Sylow subgroup and no such Sylow quotient. With many colors there is no bound required on the global generator numbers.

**Proof.** Guess the [canonical table](Verification.md#convention-for-total-languages) and check the conditions on the proposed group. All color images are given by restricting generators. Check generator numbers using Frattini dimensions, since generation is detected modulo the intersection of the maximal subgroups. The preceding test is polynomial with $r\le d$.

The [graded comparison](../NilpotentGroupRecognition/Graded.md#1-statement) certifies the normalizer condition or rejects the table. Indeed its local Sylow groups on an orbit $O$ are images of the corresponding Sylow groups on its color, hence have generator numbers at most $d$. With the trivial flag, the projective product there is at most

$$
                  \prod_{p\mid |O|}p^{d^2}\le |O|^{d^2}.
$$

Every repeated bucket of a given color and size has at most $k$ orbits by condition 1. Thus both budgets hold with constants depending only on $k,d$. Require the computed overgroup of the normalizer inside $K$ to be contained in $H$.

The lemma supplies transfer in every minimal extension where it is needed, since each color is $K$-invariant and all colors together act faithfully. Apply the [bounded comparable orbit test](Bounded.md) at every prime $q\le n$ and require containment of every returned group in $H$. The [extension proof](Extension.md) and [Sylow orbit argument](Orbits.md) show that every proper subgroup fails. At equality all required containments hold, and there is only one canonical table. This proves the theorem.

One may instead impose the projected conditions on any fixed polynomial family of graph-defined actions satisfying the [verification conventions](Verification.md). Use the explicit kernel check, ensure a polynomial test for the local hypotheses, and separately impose a sufficient normalizer bound or the [moment test](Moments.md). Restrictions to a whole color are always legitimate. Restriction to a proposed orbit within a color would generally require a proof of its invariance under the full graph group.

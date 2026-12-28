# Isomorphism of nilpotent-by-nilpotent groups

**Theorem.** Fix a derived length bound $d$. Let $G,G'$ be finite nilpotent-by-nilpotent groups given by ordered generating lists in the unique-encoding black-box model. Take $s$ to be the maximum of two and the two injectively padded element encoding bit bounds. Suppose that for each prime $p\le s$ the Sylow $p$-subgroups on both sides have derived length at most $d$. Then abstract isomorphism belongs to promise $\mathrm{SPP}$. There is no restriction on the Sylow groups for $p>s$, on coincidences of kernel and quotient primes, or on the actions between the primary components.

One may also allow, at each small prime and on each side separately, a Sylow subgroup of class less than $p$ in place of the derived length condition. The same proof works with any common polynomially bounded cutoff at least $s$.

We assume polynomial-length encodings and efficient group operations, or work relative to those operations. All comparisons refer to the generated groups. The signed predicates below sum to the answer bit over the integers on promised inputs. We use [solvable coordinates and permutation cosets](groupy.md), [comparison cosets at small primes](solvable.md), [additive diagrams](rings.md) and the [shared-word Lazard construction](metabelian.md). A polynomial transcript using signed bits can be verified by multiplying copies of the bits or their complements. A first false answer on a truthful prefix gives zero after summation. We use a bounded number of nested applications of this rule.

## 1. Intrinsic extensions

Let $N$ be the stable term of the lower central series and put $B=G/N$. The subgroup $N$ is characteristic, $B$ is nilpotent and $N$ is contained in every normal subgroup with nilpotent quotient. Hence $N$ is nilpotent under the hypothesis. Both $G$ and $G'$ are solvable. In particular no choice of a nilpotent normal subgroup is required as input.

Compute $N$ by iterating $T\mapsto[T,G]$ from $G$. Take the generator commutators and close under ambient conjugation, retaining a generator only when membership fails in the previously generated subgroup. Killing the resulting normal closure makes the images of $T$ and $G$ commute, proving correctness. Each strict change of a subgroup order costs a factor at least two. The number of iterations, insertions and membership calls is polynomial. Use the generated-subgroup tests on the original group throughout. Compute orders by the signed coordinates and their factorizations by unique verified transcripts. Reject mismatched orders of $N,N'$ or of $B,B'$.

Write $N_p,B_p$ for the Sylow factors of the nilpotent groups. Subscripts $p'$ denote products over primes other than $p$. Projection to each factor is obtained by powering with the Chinese remainder exponents, which also gives generating lists. Put
$$
 B=Q\times C,\qquad Q=\prod_{p\le s}B_p,\qquad C=\prod_{p>s}B_p.
$$
For each $p\mid |G|$ use the notation
$$
 E_p=G/N_{p'},\quad M=N_p,\quad P=B_p,\quad D=B_{p'},\quad
 \pi:E_p\longrightarrow B,\qquad K=\pi^{-1}(P).
$$
Here $M$ is identified with its image in $E_p$. The subgroup $K$ is a normal Sylow $p$-subgroup of $E_p$. Its order is the full $p$-part of $|G|$, and any Sylow $p$-subgroup of $G$ projects isomorphically onto it. Generators of $K$ are generators of $M$ together with lifts of generators of $P$. The construction includes $M=1$ or $P=1$.

The natural map from $G$ to the fibre product of the $E_p$ over $B$ is an isomorphism. Indeed its kernel lies in every $N_{p'}$ and is trivial. The fibre product has order $|B|\prod_p |N_p|=|G|$. Thus it suffices to find comparisons $E_p\to E'_p$ over one common quotient comparison. Conversely an abstract isomorphism induces all these comparisons by characteristicity. The trivial group is handled directly.

## 2. Complements and the actions that matter

Choose a complement $L$ to $M$ in $\pi^{-1}(D)$ by Schur–Zassenhaus. Then $L\simeq D$ and
$$
                  E_p=K\rtimes L.
$$
Two such complements are conjugate by $M$. Consequently in comparing these extensions over a fixed quotient isomorphism we may require that the chosen complements correspond. The necessary adjustment by inner conjugation on the target induces the identity on $B'$.

Here are details on obtaining the complements with signed coordinates. Start with the tautological section over $D$ modulo $M$. Lift it through the successive quotients by the derived subgroups of $M$. At the step from $M^{(i)}$ to $M^{(i+1)}$, lift the current images of a short presenting list of $D$ arbitrarily. Correct on the left by variables in the abelian group $M^{(i)}/M^{(i+1)}$. Each relation value depends affinely on these variables. Multiplying words adds the first displacement to the translate of the second by the first constant word, and inversion negates and translates by the inverse. Solve the resulting additive congruences in cyclic coordinates by Smith reduction. A solution exists since the inverse image of the current section has normal Hall kernel $M^{(i)}/M^{(i+1)}$. Fix a deterministic solution. The short presentation uses the power and conjugation relations of the prime series, as in [the presentation argument](solvable.md).

All derived terms here can be obtained first by membership in generated subgroups of the original quotient $E_p$. Every successive quotient uses representatives cleared in this same group, and each correction returns an actual list of lifts for the next step. Thus the possibly growing number of abelian steps is a polynomial loop with a fixed coordinate oracle. It does not require nesting a fresh signed construction inside its predecessor.

Denote by $\theta_p:D\to\operatorname{Aut}(K)$ the resulting action. On $P=K/M$ it is trivial by the direct product structure of $B$. On
$$
                       V_p=M/\Phi(M)
$$
it is the restriction of an intrinsic $B$-action. Indeed $N$ acts trivially on this section, since the other factors commute with $M$ and $[M,M]\le\Phi(M)$. The Frattini quotient is explicit by $\Phi(M)=M^p[M,M]$, using powers of generators modulo the commutator subgroup.

**Kernel observation.** The action of $D$ on $V_p$ has the same kernel as its action on $K$.

To prove this, the kernel of the simultaneous actions on $M/\Phi(M)$ and $K/M$ inside the stabilizer of $M$ in $\operatorname{Aut}(K)$ is a $p$-group. On $K/\Phi(K)$ it fixes both the image of $M$ and the quotient by that image pointwise, since $\Phi(M)\le\Phi(K)$. The resulting group of shears is elementary abelian. The kernel of reduction on $K/\Phi(K)$ is itself a $p$-group. Indeed it acts freely on the ordered lifts of any basis of $K/\Phi(K)$, since such lifts generate $K$ by the maximal-subgroup characterization of $\Phi(K)$. Their number is a power of $p$. As $D$ has order prime to $p$, the asserted equality follows. This proof applies equally when $M=1$.

## 3. Recording the large quotient factors by characters

For each $p$ let $C^{(p)}=\prod_{\ell>s,\ \ell\ne p} B_\ell$. Its image on $V_p$ is abelian. Indeed the image of each $B_\ell$ is an $\ell$-group of matrices in characteristic different from $\ell$ and of dimension at most $s<\ell$. Every absolutely irreducible constituent has dimension one. For a direct proof, a nonlinear irreducible constituent would have nontrivial projective image. A central element of order $\ell$ in that image lifts to a nonscalar matrix with scalar $\ell$th power. Conjugation multiplies this matrix by $\ell$th roots of unity, not all trivial by Schur's lemma. Its nonzero eigenspaces would therefore occur in an orbit of length $\ell$. This contradicts the dimension bound. Complete reducibility and commutation of different Sylow factors now prove the claim.

List the distinct geometric characters of this abelian image, inflate to $C$ by the trivial action of its $p$-part, and tag each by $p$ and the degree of its value field over $\mathbb F_p$. Take the disjoint union $\Omega$. Each local list has size at most $\dim V_p$. For explicit construction split the commutative reduced algebra generated by the action matrices into finite fields and take all embeddings of each factor. Faithfulness of the algebra on $V_p$ ensures every factor occurs. The generator images generate that factor as a field, so its embeddings give distinct characters. The field operations and common models for equal degrees on the two sides are those of [the finite-field calculation](fields.md). Record character values only on generators, evaluating on other elements by their signed coordinates. No common field for unrelated degrees is needed.

An abstract isomorphism gives a pair
$$
 \alpha:Q\longrightarrow Q',\qquad \sigma: \Omega\longrightarrow\Omega'
$$
where $\alpha$ is an isomorphism and $\sigma$ a tag-preserving bijection. The latter acts by pulling back along the inverse map on $C$, since the Frattini sections are intrinsic. Fix a proposed pair for now. In the product of the tagged value groups put
$$
 j(c)=(\chi(c))_{\chi\in\Omega},\qquad
 j'(c')=((\sigma\chi)(c'))_{\chi\in\Omega}.
$$
Test equality of $j(C)$ and $j'(C')$ by mutual membership of their generator images. If they agree write $W$ for the common image. Its generators are known, so signed solvable coordinates in the larger tuple domain give cyclic coordinates and all primary projections. This uses the straight-line provenance rule for generated subgroups. In particular no generators of the entire field unit groups are required. Write $j_\ell:B_\ell\to W_\ell$ and $j'_\ell:B'_\ell\to W_\ell$ for the restricted maps at $\ell>s$. Each is onto by primary decomposition.

For each generator $b$ of a large factor $B_\ell$ choose an element $b^\dagger\in B'_\ell$ with $j'_\ell(b^\dagger)=j_\ell(b)$. Use the signed coset selector on $B'_\ell$ to make this choice. These assignments need not respect relations in $B_\ell$. Their only use is to specify **operators** on other Sylow groups. For $p\ne\ell$ any two choices differ by an element trivial on $V'_p$ by the full list of characters there. The kernel observation forces that difference to act trivially on $K'_p$, where the subscript emphasizes the prime used to form $K'$. Thus the operators agree with those induced by every eventual quotient comparison satisfying $j'a=j$. The use of a trial quotient isomorphism has been eliminated.

## 4. Independent local comparisons

At each $p$ use the direct union of the generating lists of the factors of $D$. Pair each such generator $b$ with $\alpha(b)$ on the small factors and $b^\dagger$ on the large ones. Denote the paired element by $b^*$. Seek an isomorphism $f:K\to K'$ satisfying
$$
             f\theta_p(b)=\theta'_p(b^*)f
             \quad\text{for every listed }b.                  \tag{1}
$$
Write $\eta:K\to P$ and $\eta':K'\to P'$ for the quotient maps.

**Small primes.** Impose also
$$
                        \eta'f=\alpha|_P\,\eta .              \tag{2}
$$
These conditions cut out an empty set or a comparison coset. Given one solution $f_0$, right composition by the automorphisms of $K$ commuting with the source operators and satisfying $\eta h=\eta$ gives exactly the other solutions. All equations are tested on generators. Apply the [bounded-derived-length comparison theorem](solvable.md), since $K,K'$ are isomorphic to the two Sylow groups at $p$.

For the optional alternative promise first reject unequal derived lengths. When the common length exceeds $d$, both groups at this prime have class less than $p$. Pass to their Lie rings by [the shared-word construction](metabelian.md). In the space of additive isomorphisms require bracket preservation and (1)–(2). A bracket-preserving additive isomorphism is a group isomorphism and every group isomorphism is obtained. Thus the test still defines an empty set or a coset in the additive comparison space. It is implemented by checking the bracket first and then evaluating (1)–(2) on group generators using the coordinate changes. Apply the small-characteristic abelian-layer coset procedure of [Section 2](solvable.md). This does not require that the induced quotient map be given in Lie coordinates.

**Large primes.** For $p>s$, both $K$ and $K'$ have class less than $p$ by the order bound, as do their quotients $P,P'$. Use the shared-word construction on these groups. The diagram consists of their Lie rings, the arrow $\eta$, the operators in (1), and the arrow
$$
                         P\xrightarrow{j_p} W_p
$$
with a generating list of $W_p$ marked pointwise. Use the corresponding data on the target. All arrows are additive by the correspondence, including $j_p$ since its target is abelian. Test this diagram by [finite abelian diagram comparison](rings.md). It asks exactly for $f$ satisfying (1) and an isomorphism $a_p:P\to P'$ with
$$
                       \eta'f=a_p\eta,\qquad j'_p a_p=j_p .   \tag{3}
$$
In particular this test is performed even when $p\nmid |N|$. Then $K=P$ and it tests the quotient factor itself with its character constraints. When $p\nmid |B|$ take the trivial quotient and trivial arrow. Trivial groups throughout require only their unique maps.

## 5. Assembly and the signed count

If all local tests succeed, take $a=\prod_{p>s}a_p$ from (3). Then $j'a=j$, so $\alpha\times a$ induces the proposed character matching. On each $D$ the restriction of this genuine quotient isomorphism acts on $K'$ by the operators paired in (1), by the kernel observation. Thus (1) holds for the full action of $D$, and $f$ together with this restriction extends to an isomorphism of the semidirect products over $\alpha\times a$. Use the fibre product to obtain an abstract isomorphism. This is an existence argument and does not request witnesses for the local diagram isomorphisms from their decision procedures.

Conversely any abstract isomorphism gives a common quotient comparison and the stated character matching. In each extension adjust it by conjugation by $M'$ to align complements. This preserves the quotient map and gives (1) together with (2) or (3). Thus the accepting pairs are exactly the image of the isomorphisms. This image is empty or a coset, because restriction to $Q$ and pullback by the inverse on characters respect composition.

For each fixed $\alpha$ test the permutation fibre by the signed permutation coset procedure, after identifying equal tag sets by fixed bijections within tags and rejecting unequal sizes. The resulting accepted comparisons of $Q$ again form an empty set or a coset. The small-prime factors of $Q$ are quotients of the corresponding Sylow groups, so $Q$ has derived length at most $d$ under the main hypothesis. Apply the bounded-derived-length theorem.

Under the optional promise, separate the factors of $Q$ by whether their derived length is at most $d$, first matching those lengths. The remaining factors are quotients of Sylow groups of class less than their prime. Use their Lie rings jointly, testing bracket preservation as above inside the additive comparison space of their product. All primes here are polynomially bounded. This joint test and the bounded-derived-length test on the other product suffice. Fix a comparison in one product, test the fibre in the second and then test the projection in the first. Primary decomposition makes the comparison space a direct product. This uses only two stages, regardless of the number of primes.

All primary tests have polynomial-size inputs. The lists of character values, their field coordinates and the shared-word grids are polynomial in the original encoding bounds. Local tests combine by a product of signed bits with independent witnesses, and every outer comparison uses a bounded number of stages of transcript substitution. This proves the claimed promise bound. $\square$

## 6. Allowing a nonnilpotent small quotient

**Further theorem.** Let $G,G'$ be solvable and let $N$ now denote the Fitting subgroup on each side. Assume that $B=G/N$ splits as $Q\times C$, where all primes of $Q$ are at most $s$, all primes of $C$ exceed $s$, and $C$ is nilpotent. Require fixed derived length bounds on $Q$ and on the small-prime Sylow subgroups of $N$. Then isomorphism still belongs to promise $\mathrm{SPP}$. The factor $Q$ can be nonnilpotent.

**Proof.** For each prime divisor $p$ of $|G|$, membership of $x$ in $O_p(G)$ is equivalent to the normal closure of $x$ having $p$-power order. Products of normal $p$-subgroups are normal $p$-subgroups by the product order formula, proving this characterization. Compute the closure by the same insertion routine as in Section 1 and test its order. Apply the signed subgroup selector to recover generators of $O_p(G)$. The product of these subgroups is $N$, since distinct factors commute and every normal nilpotent subgroup has characteristic Sylow subgroups normal in $G$. The quotient factors $Q,C$ are intrinsic Hall factors and their projections use coprime powering.

Use the same fibre product. For large $p$ keep $P=B_p$ and take $D=Q\times C^{(p)}$. The proofs for these primes require only that $P$ be a direct factor and that $D$ have order prime to $p$. In particular the correction equations for complements work for the nonabelian short presentation of $D$.

For small $p$ replace $P$ by $Q$, $D$ by $C$ and $K$ by $\pi^{-1}(Q)$ in $E_p$. Thus $K$ is an extension of $Q$ by $M=N_p$ and its derived length is bounded by the sum of the two fixed bounds. Again the preimage of $C$ splits over $M$. The required kernel observation remains true for this $K$. Indeed an automorphism acting trivially on $M/\Phi(M)$ and $K/M$ restricts on $M$ to an element of a $p$-group by the Frattini argument. The kernel of restriction consists of automorphisms fixing $M$ pointwise and inducing the identity on $K/M$. The tuple $(f(x)x^{-1})_{x\in K}$ embeds this kernel into a product of copies of the opposite group of $M$, because composition reverses the order of these displacements. This proves the order assertion abstractly without listing the tuple. The coprime action of $C$ on $K$ is therefore detected on $V_p$.

Now impose (1) for the generators of $C$ and (2) with the entire map $\alpha:Q\to Q'$. The bounded-derived-length theorem supplies the local comparison-coset test. Large primes still use (3). For small primes with $M=1$ this merely repeats the given comparison on $Q$. The same character matching, assembly and projection argument applies, proving the further theorem. $\square$

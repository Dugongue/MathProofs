# A local word obstruction to orientation gadgets

Let $k$ be a fixed finite field and $\ell\ne\operatorname{char} k$ a fixed prime. Consider any finite list of based spaces over $k$ and any system of tensors of order at most a fixed $a$ in the spaces and their duals. A symmetry acts on each space by a single invertible map and fixes all the tensors. Arrows, marked vectors, algebra structures and order-three tensors are allowed together. Let $M$ be the sum of dimensions. Auxiliary maps may depend on the desired symmetry in an arbitrary way and need not be unique.

**Theorem.** Suppose one designated space is the sum of $n$ equal nonzero blocks and an optional fixed summand. On it let $C_\ell^n$ act by independent copies of the same faithful $C_\ell$ action, one per block, with the alternating group $A_n$ permuting the blocks. Write $D$ for the subgroup of $C_\ell^n$ of coordinate sum zero, in additive notation. Suppose all of $D\rtimes A_n$ lifts to symmetries, acting trivially on the fixed summand. For sufficiently large $n$, if
$$
             \log M\le c_{\ell,a}\sqrt n\log n
$$
for a sufficiently small positive constant, the whole $C_\ell^n$ lifts.

Two consequences are relevant to [the question of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/html/2306.03135v2#S1.SS5).

* If $\ell\mid q-1$, take the one-dimensional character of order $\ell$. Even with diagonal actions and even permutations alone as the required symmetries, a polynomial-size gadget cannot force determinant one. In odd characteristic this applies to signs. The group required to lift need not contain any elementary transvection.
* In odd characteristic, any gadget allowing every even permutation of a specified basis also allows every odd permutation at this size. Group the coordinates into pairs with at most one fixed coordinate. Use $\ell=2$ with the swap on each pair. Permutations of pairs are even, and an even number of swaps is even. A single swap together with the alternating group generates the symmetric group. This also rules out a polynomial-size graph with a distinguished vertex set inducing exactly the alternating group there, even with arbitrary kernel. Encode the vertices by a split coordinate algebra, the distinguished set by its separate algebra with the inclusion, and the adjacency relation by a matrix. Algebra automorphisms permute the coordinate idempotents.

This concerns a gadget permitting all the named maps on one marked space. A reduction that reads the input and only has to preserve existence need not provide these lifts. In particular this is no separation of complexity classes. The [natural determinant gadget bound](../SLDeterminantObstructions/NaturalDeterminantGadgets.md) concerns different assumptions on the representation and on the input dependence.

## 1. Small alternating sections in normalizers

A section is a quotient of a subgroup. We use the following elementary bound. If a finite linear group $L$ over an algebraically closed field of characteristic different from $\ell$ contains an irreducible normal $\ell$-subgroup $R$ in dimension $b$, then
$$
 A_r\text{ a section of }L,\quad r\ge5
       \quad\Longrightarrow\quad r\le C_\ell(1+\log b).
 \tag{1}
$$
Excluding a given nonabelian simple section is preserved under subgroups, quotients, extensions and finite direct products. Indeed the part of the subgroup in a normal kernel maps trivially or onto that simple group.

For $\mathrm{GL}_e(\mathbb F_\ell)$ the bound on $r$ is $O_\ell(1+e)$. Fix any odd prime $p\ne\ell$. The $p$-valuation of the order is $\sum_{i=1}^e v_p(\ell^i-1)=O_\ell(e)$. Only multiples of the order $h$ of $\ell$ modulo $p$ contribute, with valuation $v_p(\ell^h-1)+v_p(i/h)$ by binomial expansion. Compare with $v_p(r!/2)\ge\lfloor r/p\rfloor$.

Prove (1) by induction on $b$, starting with scalars. In the imprimitive case take a direct sum decomposition permuted transitively by $L$ with the smallest possible number $u>1$ of blocks. The permutation action is primitive. The image of $R$ is transitive by irreducibility and its center has a nontrivial characteristic elementary abelian subgroup of elements killed by $\ell$. This subgroup is transitive by primitivity and regular by commutativity and faithfulness. Hence the permutation group embeds in an affine group of dimension $\log_\ell u$ by labeling the blocks with that regular group. The kernel embeds into the product of the block stabilizer actions on individual blocks. Each such action has a normal irreducible $\ell$-subgroup from the corresponding stabilizer in $R$. A proper nonzero invariant subspace would transport under $R$ to a proper invariant direct sum. Apply induction.

In the primitive case any abelian normal subgroup inside $R$ is scalar by its weight spaces. Let $Z$ be the scalars in $R$. Unless $R=Z$, choose a minimal nonzero $L$-normal subgroup $E/Z$ inside $R/Z$. It is elementary abelian by considering its center killed by $\ell$. Also $R$ acts trivially there since its fixed subspace is nonzero by orbit counting and is $L$-invariant. The center of $E$ equals $Z$ by primitivity. Thus commutation defines a nondegenerate alternating pairing of $E/Z$ into the scalar $\ell$-th roots of unity. Any member of $L$ acting trivially on $E/Z$ acts on $E$ by an inner automorphism. Indeed its scalar discrepancy is a character of $E/Z$, hence comes from commutation.

By complete reducibility and primitivity the representation of $E$ is a sum of copies of one irreducible. Write the space as $U\otimes W$ with $E$ acting on $U$ alone. Representatives of $E/Z$ are linearly independent matrices on $U$ because they have distinct characters for conjugation. Thus $\dim_{\mathbb F_\ell} E/Z\le2\log_\ell b$. The kernel of the action of $L$ on $E/Z$ is $E C_L(E)$ with centralizer acting on $W$ alone by Schur's lemma. Since $R=E C_R(E)$, the group $C_R(E)$ is irreducible on $W$. It is normal in $C_L(E)$ and $\dim W<b$ since $E$ is nonabelian. Induction on the centralizer and the preceding general linear bound on the quotient prove (1). In the omitted scalar case $b=1$.

## 2. Local lifts

Take $H$ minimal by inclusion in the preimage of $D\rtimes A_n$ surjecting onto it, with kernel $K$. For any normal subgroup $N$ of $H$ and Sylow subgroup $P_0$ of $N$ one has $H=N N_H(P_0)$ by Sylow conjugacy. Taking $N=K$, all its Sylow subgroups are normal in $H$ by minimality. Let $P$ be a Sylow $\ell$-subgroup of the preimage of $D$. It maps onto $D$ so the preimage is $KP$. Thus $H=K N_H(P)$, making $P$ normal in $H$. The other Sylow subgroups of $K$ commute with $P$ by normality and trivial intersection. Hence the action of $H$ on irreducible $P$-types factors through $A_n$.

Extend all spaces to $\bar k$ and decompose them into $P$-isotypic components. There are at most $M$ types present, a set stable under $A_n$. Take $s=\lfloor\delta\sqrt n\rfloor$ for a sufficiently small constant $\delta>0$ depending on $a$. Write $m=\max(1,a)s$. Require
$$
 M<\binom n{s+1},\qquad C_\ell(1+\log M)<\lfloor n/2\rfloor,\qquad
               5+\sum_{j=2}^m 6j < n/3.
 \tag{2}
$$
These follow by taking $\delta$ small and then $c_{\ell,a}$ sufficiently small, using $\binom n{s+1}\ge(n/(s+1))^{s+1}$.

By the small-index theorem for alternating groups [Dixon and Mortimer, Theorem 5.2A](https://doi.org/10.1007/978-1-4612-0731-3), each type has a support $S$ of size at most $s$, meaning that all even permutations off $S$ fix the type. Here the equal-halves alternative has index $\binom n{n/2}/2$ and the finite exceptions are absent for large $n$. Use its smallest such support. This is unambiguous since the alternating groups off two small supports generate the alternating group off their intersection. Indeed their domains overlap in at least two letters, and the 3-cycles using two fixed common letters generate on the union. Thus supports transport equivariantly. Duality and coefficient Frobenius do not change them.

Call a lift supported on $B$ if its permutation is supported there and on each isotypic component whose support misses $B$ it acts by a map commuting with the action of $P$. It need not be the identity on that component. Every even permutation of a set $B$ of size five has such a lift.

To prove this first take $J$ of size $\lfloor n/2\rfloor$ containing $B$. Inside the preimage of $A_J$ under $H\to A_n$ take a minimal subgroup surjecting onto $A_J$. On any type supported off $J$ its action by conjugation on the image of $P$ is trivial. Indeed, a nontrivial image of this minimal subgroup has $A_J$ as a quotient, since any proper normal subgroup has trivial projection by simplicity and minimality. But the conjugation action on the image of $P$ factors through a finite linear normalizer as in (1). Explicitly, on the isotypic component the $P$-action is copies of an irreducible image. Every conjugation is induced on one copy by an intertwiner, unique up to scalar. Choose representatives for the finitely many conjugations, all over a common finite extension of $k$. Together with that irreducible image they generate a finite group as in (1), precluding this quotient.

For each $J$ take from this minimal subgroup the preimage of $A_B$. Take the iterated commutator subgroup of the resulting list of subgroups, one for every $J$. Its image is $A_B$ by perfectness. On any type supported off $B$ all these subgroups stabilize the type and at least one centralizes the $P$-action, since some $J$ misses its support. The commutator thus centralizes the action there. This proves the assertion.

## 3. Consistent local words

Choose $p\in P$ projecting to the vector with entries $1,-1$ at positions 1 and 2 and zero elsewhere. For $h\in H$ write
$$
                 F_h(x)=h^{-1}xh \qquad(x\in P).
$$
A word here is a string of symbols $[h]$ and their inverses. It can be evaluated as a product of $F_h(p)$ and their inverses. To compare words more finely, on a set of letters $L\subseteq[n]$ identify two **symbols** when the matrix functions $x\mapsto F_h(x)$ agree on all isotypic components supported inside $L$, including duals. Compare words in the free group on these symbol classes. Equality then survives restricting $L$ or evaluating as products on the specified components.

If $g$ has permutation $\pi$, replacing each $[h]$ by $[hg]$ carries equality on $\pi L$ to equality on $L$, by conjugation by $g$. For a supported lift disjoint from $L$, this replacement does not change any symbol on $L$.

Fix nested sets $B_1,\ldots,B_m$ with $B_1$ the first five labels and $|B_j\setminus B_{j-1}|=6j$. Put $B_0=B_1$. We construct for each $U$ of size $j\le m$ a word $W_U$ satisfying the following consistency condition for every $V\subseteq U$:
$$
 W_U=W_V\quad\text{on}\quad V\cup([n]\setminus(B_j\cup U)).
 \tag{3}
$$
In particular the comparison also tests components involving other letters outside the current set of auxiliary labels. Take $W_\varnothing=[1_H]$. For each singleton $i$, choose an even permutation sending $i$ to position 1 if $i=1$, and to position 3 otherwise, supported on at most five letters of $B_1\cup\{i\}$. Use one symbol for a supported lift. This satisfies (3). Evaluated at $p$, its designated block $i$ has the desired single-coordinate action.

Fix $U$ of size $j\ge2$ and write $E=[n]\setminus(B_j\cup U)$. For each $v\in U$ choose four new letters in $B_j\setminus (B_{j-1}\cup U)$, all disjoint, and a supported lift $g_v$ on these four letters and $v$ sending $v$ to one of its four new letters. For $S\subsetneq U$ define $X_S$ by taking $W_S$ and replacing each $[h]$ by $[h g_{U\setminus S}]$, where $g_D$ denotes the product of the indicated lifts in a fixed order. The supports of these lifts are disjoint, but their actions need not commute.

On $L_i=(U\setminus\{i\})\cup E$ one has
$$
                       X_S=X_{S\setminus\{i\}} .
 \tag{4}
$$
Only $i\in S$ needs proof. The permutation of $g_{U\setminus S}$ sends $L_i$ into
$(S\setminus\{i\})\cup([n]\setminus(B_{|S|}\cup S))$ since the new letters are outside $B_{j-1}$. Thus (3) for $S$ allows $W_S$ to be replaced by $W_{S\setminus\{i\}}$ before appending that product to the symbols. Inserting $g_i$ into its prescribed place has no effect on $L_i$. The factors to its right send $L_i$ to a set still missing all five letters of its support. This proves (4).

Use formal variables $x_S$ for proper subsets and commuting idempotent substitutions $d_i x_S=x_{S\setminus\{i\}}$. Starting with the empty word $w$, for each $i\in U$ in turn replace
$$
                  w\ \longleftarrow\ w(d_i w)^{-1}x_{U\setminus\{i\}}.
$$
This sets $d_i w=x_{U\setminus\{i\}}$ and keeps every earlier equality for $d_r$, since $d_r d_i w=d_i x_{U\setminus\{r\}}$. Substitute the actual $X_S$ for the variables to obtain $W_U$. By (4), on $L_i$ this gives $X_{U\setminus\{i\}}$, equal there to $W_{U\setminus\{i\}}$ by the disjoint support rule. This proves (3) for faces, and iteration gives all subsets since $E$ stays outside every earlier auxiliary set and every subset of $U$. The word lengths need no complexity bound in this existence proof.

## 4. Assembly and scope

On each isotypic component with smallest support $S$ use the action of the element of $P$ obtained by evaluating $W_S$ at $p$. These actions descend to $k$ since Frobenius preserves supports. They are invertible, and agree with the contragredient rule on duals. Decompose each constraint tensor according to its isotypic factors. On one such piece let $U$ be the union of the supports of its factors. Since $|U|\le m$, equation (3) says that every chosen action on this piece agrees simultaneously with the evaluation of $W_U$ at $p$. That single element of $P$ fixes the piece, since it fixes the tensor and stabilizes every summand. Hence the assembled maps are a symmetry.

On the designated blocks each nontrivial character has smallest support the singleton of its block, since the coordinate characters on $D$ are distinct up to their specified nonzero powers for $n\ge3$. Trivial characters see the identity. Thus the singleton prescription gives a generator on block 1 alone. Together with $D$ this gives every coordinate vector, proving the theorem.

The distinction between local equalities and a single global witness is essential. In the language of shared indices in [Arithmetic tensor geometry, Section 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), a copy tensor $\sum_i e_i^{\otimes b}$ carries one index across all its sites. Adding any number of such tensors of bounded order, with their sites among the designated and auxiliary spaces, is already covered. The numerical wire costs in that work and [Euclidean geometry](https://github.com/openai/math/tree/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026) are invariant under invertible changes at individual sites and cannot themselves distinguish the two orientations. The proof above uses exact finite symmetries. The consistency construction is also related to local pigeonhole assignments in [Beame et al.](https://homes.cs.washington.edu/~beame/papers/hilbert.pdf). Here the cancellations take place in free groups so that noncommuting auxiliary lifts are allowed.

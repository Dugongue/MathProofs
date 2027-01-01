# Transitive normal subgroups and the large primes in a quotient

All logarithms are binary. Write $\widehat\Gamma_t$ for the finite groups all of whose composition factors, including cyclic factors, embed in $S_t$. Take $t\ge5$. We use
$$
              w(t,n)=\left\lceil\max\{5,3t\log t,2\log n\}\right\rceil
              \qquad(n\ge1).
$$
For a finite group $L$, write $|L|_{>w}$ for the product of the full prime powers in its order at primes greater than $w$.

## 1. A coprime action bound

**Theorem 1.** Let $N\le\operatorname{Sym}(\Omega)$ be transitive of degree $n$ with $N\in\widehat\Gamma_t$. If a solvable subgroup $Q$ of its permutation normalizer has all prime divisors greater than $w(t,n)$, then
$$
                                  |Q|\le n^3.
$$

For related bounds on normalizers and their composition factors see [Guralnick, Maróti and Pyber](https://www.renyi.hu/~maroti/pyber19.pdf). We give the argument needed here, including the transitive case.

**Proof.** Induct on $n$, with $n=1$ immediate. Put $A=NQ$. In particular $Q$ and $N$ have coprime orders.

First suppose $A$ is primitive. Take a minimal nontrivial normal subgroup $M$ of $A$ contained in $N$. It is transitive. If $M$ is elementary abelian of order $p^a$, it acts regularly, since a point stabilizer is the same for every point. Its centralizer in the symmetric group is just $M$ by regularity and commutativity. Thus $Q$ acts faithfully by conjugation inside $\operatorname{GL}_a(p)$. Since $p\le t$ and $Q$ is solvable of order prime to $p$, this action is completely reducible, and [Wolf's bound](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A58664580E594A2488D6F9398B3841EC/S0008414X00033149a.pdf/solvable_and_nilpotent_subgroups_of_glnq_m.pdf) gives $|Q|\le p^{3a}=n^3$.

Otherwise $M=T^a$ for a nonabelian simple group $T$ embedding in $S_t$. Each factor moves a chosen point since it is normal in the transitive group $M$ and the action is faithful. Hence $a\le\log n$ by [the point stabilizer bound](../GraphOrbitDescent/Index.md), Section 2. Equivalently each proper coordinate projection costs a factor of at least two in the index and full projections are handled by diagonal strips as there. Thus $Q$ fixes all the factors. On each, $\operatorname{Aut}(T)$ acts faithfully on at most $3t\log t$ letters by [Ye, last lemma of Chapter 2](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Consequently $Q$ centralizes $M$. The centralizer acts freely because $M$ is transitive, so its order divides $n$, whose prime divisors are at most $t$ by transitivity of $N$. Thus $Q=1$.


Now let $A$ have a nontrivial system of $m$ blocks of size $b$, with $mb=n$. The action of $N$ on the blocks is transitive. By induction $[Q:Q_0]\le m^3$, where $Q_0$ fixes each block setwise.

Fix a block $\Delta$. The restriction $Q_0\to\operatorname{Sym}(\Delta)$ is injective. Indeed if $q\in Q_0$ fixes $\Delta$ pointwise and $x\in N$, the conjugate $xqx^{-1}$ differs from $q$ by an element of $N$. As a permutation on $\Delta$ this conjugate therefore acts by an element of $N_\Delta^\Delta$. Its order is supported on primes greater than $w(t,n)$, so it is the identity there. This proves that $q$ fixes every $\Delta^x$ pointwise. These are all the blocks by transitivity.

On $\Delta$ the subgroup $N_\Delta^\Delta$ is transitive since an element of $N$ carrying one point of $\Delta$ to another preserves $\Delta$. It belongs to $\widehat\Gamma_t$ by closure under sections and is normalized by the restriction of $Q_0$. Induction gives $|Q_0|\le b^3$, completing the proof. $\square$

## 2. Recovering a small-index subgroup

**Lemma 2.** Suppose $L$ is a permutation quotient and each nonabelian composition factor embeds in $S_w$, where $w\ge5$. Then $L$ has a solvable subgroup of order $|L|_{>w}$. It also has a subgroup $L_0\in\widehat\Gamma_w$ of index exactly $|L|_{>w}$. One can find $L_0$ in deterministic polynomial time in the presentation length, and list its cosets in time polynomial also in the index.

**Proof.** A chief factor is either an elementary abelian group at a prime greater than $w$ or has all prime divisors at most $w$. To see existence of the first subgroup induct in the quotient by a minimal normal subgroup. In the preimage of the answer include a large-prime elementary abelian kernel in full. For a kernel with all primes at most $w$ take a complement by Schur–Zassenhaus. This gives the stated order and preserves solvability.

For the effective second assertion take a chief series $L=M_0>\dots>M_l=1$. Work downwards, taking a subgroup in $L/M_i$ of order equal to the part of $|L/M_i|$ supported on primes at most $w$. Start with the trivial quotient. In $L/M_{i+1}$ take its full preimage $D$. If $M_i/M_{i+1}$ has only small primes keep $D$. Otherwise remove the elementary abelian normal subgroup $E=M_i/M_{i+1}$ by taking a complement in $D$. Existence follows by coprimality. At the end the subgroup has the claimed index and lies in $\widehat\Gamma_w$ by the composition factor condition and section closure for the nonabelian factors.


Here are implementation details for this group-theoretic algorithm. Keep the original permutation cover, taking preimages of all groups throughout. Use [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for chief series and quotient operations and polynomial presentations on the permutation cover as in Ye, Chapter 2. The complement is obtained by linear equations as in [the elementary complement argument](../GraphOrbitLifting/Coprime.md). Using right conjugation on $E$, solve
$$
              f(ab)=f(a)^b+f(b),\qquad f(e)=e\quad(e\in E).
$$
Assign unknown vectors to generators of the cover of $D$ and impose zero on relators and on generators of the denominator, as well as the prescribed values on lifts of generators of $E$. Word evaluation is linear in these unknowns. A complement gives a solution by writing each element as a complement element times an element of $E$ and taking the latter coordinate. Conversely the kernel of a solution is a complement. Adjust each generator $a$ to $a(-f(a))$, interpreting the second factor inside $E$. These adjusted generators generate the kernel because they project onto $D/E$ and the projection of the kernel is injective. Include the denominator upon lifting. At each step compress generators on the original cover, and list the final cosets by traversal. $\square$

**Corollary 3.** Let $N\trianglelefteq L\le\operatorname{Sym}(n)$ with $N$ transitive in $\widehat\Gamma_t$. Suppose every nonabelian composition factor of $L/N$ embeds in $S_t$. Then
$$
                             |L|_{>w(t,n)}\le n^3,
$$
and a subgroup in $\widehat\Gamma_{w(t,n)}$ of index at most $n^3$ and its cosets can be found in polynomial time.

Indeed apply both assertions of Lemma 2 and Theorem 1 to the solvable subgroup so obtained existentially. Only the subgroup with small prime divisors has to be constructed. In particular this works if $L/N\in\mathcal C_h(t)$, using the notation of [String](../GraphOrbitDescent/String.md).

## 3. One restriction for a moving table

Use the following class of permutation quotients $U$. There is a given $K\trianglelefteq U$ with
$$
             K\in\widehat\Gamma_t,\qquad U/K\in\mathcal C_h(t).
$$
Thus the latter quotient has a normal solvable subgroup of Fitting height at most $h$ and remaining quotient in $\widehat\Gamma_t$. There is **no** restriction on the sizes of conjugation images for $K$. Fix $h$.


**Theorem 4.** Suppose $K$ fixes the row names of a table of coset records, with the two input assignments encoded by their pairwise transporters of named contents. In time
$$
                       2^{O_h(\log^2(t+2))}L^{O_h(1)}
$$
one may certify that every allowed map works, reject, or give a coset of a proper subgroup retaining every solution. Here $L$ includes the permutation cover and all explicit data. Only one such restriction is asserted in this theorem. It does not presume an arbitrary subgroup intersection procedure for $U$.

**Proof.** We invoke [Linear, Corollary 3](Linear.md) for actions on simple modules. All table, string and affine transport subroutines used in this proof are in $\mathcal C_{h+1}$ or a smaller class, by [the fixed-height results](../GraphOrbitDescent/String.md). In particular this argument does not use the extension of these subroutines to general $U$ as above.

Use the one-search argument of [Tower, Section 2](../GraphOrbitDescent/Tower.md), with $B=U$, $C=K$, current denominator $R\trianglelefteq U$ contained in $K$ and notation $G=U/R$, $H=K/R$. We specify all replacements for its chief-factor hypothesis. Each descent is on a moving table with row names fixed by $H$. If $H=1$ the comparison is available in $U/K$. A fixed input table at the root is handled by equality. We continue with the two nontrivial cases.

**Abelian step.** For a nontrivial solvable radical of $H$ take a minimal normal subgroup $E/R$ of $G$ inside it. This is elementary abelian. Perform the independent projection, common translation test, and passage if needed to a moving point on a simple linear subquotient $V$ from [Local, Sections 2–3](../GraphOrbitExtensions/Local.md). The linear representation on $V$ comes from copies of $E/R$ indexed by the current rows, then invariant subspaces and quotients. It retains the permutation source on the copies of the original cover. The affordable tests for translations use only linear kernels, normal intersections and lifts. When the affine action descends to $U/K$, apply the fixed-height affine algorithm directly.

In the remaining case consider the list of **distinct isomorphism types** of simple $K$-module factors of $E/R$, and write $W_i$ for one representative of type $i$. The list is permuted by $U$ under twisting by conjugation and fixed by $K$, by Jordan–Hölder with operators. This action is explicit. Refine to a chief series for $K$ between $R$ and $E$ and use the induced conjugation matrices. To test equivalence with a twisted factor solve the linear intertwining equations. Any nonzero intertwiner of simple modules is invertible. In particular the stabilizer $U_i$ acts on the image of $K$ on $W_i$ by automorphisms implemented by linear changes of basis. Put
$$
                       P_i=\ker(K\to\operatorname{GL}(W_i)).
$$
These are normal in $K$ and move with the names. The use of types permits repeated kernels and repeated factors.


The filtration on $E/R$ just described gives a filtration of $V$ by $K$-submodules. Take the powers over the rows and then intersect and project to form the subquotient. Each step is centralized by its corresponding $P_i$ since $K$ fixes all row names. Thus the difference space $[V,P_i]$ is proper for at least one $i$ by the first strict drop from $V$. Their intersection is $U$-invariant and hence zero. This is the separation needed in Local. Its offset proof goes through since it uses only normality of each $P_i$ in $K$ and the socle of the nontrivial linear image after removal of the translation case. In particular the local affine coordinate on $V/[V,P_i]$ is acted on through $U_i/P_i$.

Use Linear, Corollary 3 in $U_i$ with normal subgroup $K$ and simple module $W_i$. It supplies a subgroup of $U_i/P_i$ of polynomial index in $\mathcal C_{h+1}$ with parameter at most a fixed polynomial in $t+\log(2L)$. Compare projected affine coordinates in its cosets by the fixed-height algorithm, retaining the same source after restriction and passage to the local quotient. Combine all successful cosets by taking one representative, constituent stabilizers and differences of representatives. This computes every pairwise transporter needed in the new table of projected coordinates. It moves by separation and descends to $U/E$ since $E$ already acted trivially on the affine point space and fixes the names.

**Nonabelian step.** When $H$ is nontrivial with trivial solvable radical use the vertices $D$ of [the link argument](../GraphOrbitExtensions/Links.md), namely the minimal normal subgroups of $H$ maximizing $|H/C_H(D)|$. Let $D=T^a$ for a nonabelian simple $T$. There is no small bound on $a$ in terms of $t$, but $a\le\log|H|$, and $T$ embeds in $S_t$. In the group
$$
                      G_D/C_H(D)
                        \hookrightarrow U/K\times \operatorname{Aut}(D)
$$
consider the permutation image $L_D$ on the $a$ simple factors. The image $N_D$ of $H$ is transitive by minimality of $D$, is normal in $L_D$ and belongs to $\widehat\Gamma_t$. The quotient $L_D/N_D$ is a section of $U/K$. Thus Corollary 3 gives a subgroup of $L_D$ in $\widehat\Gamma_{w(t,a)}$ of index at most $a^3$. Take its preimage in the displayed group. The projection of the preimage into $\operatorname{Aut}(D)$ has kernel on the factor names contained in $\operatorname{Aut}(T)^a$, a group in $\widehat\Gamma_{w(t,a)}$ by the compact action used in Theorem 1. By extension closure and the embedding the preimage therefore belongs to $\mathcal C_h(w(t,a))$.


For both local tests of [Cells, Section 2](../GraphOrbitDescent/Cells.md) split into the cosets of this preimage. In the independent centralizer-orbit table comparison at a vertex, restrict each pairwise transporter to the subgroup by a point constraint on the explicit coset list after pulling back a target. Then use the fixed-height table algorithm. In the rooted propagation test impose equality of incoming letters through successive fixed-height string comparisons in that subgroup. The compact action on at most $3at\log t$ letters per vertex is still available by [Ye, Chapter 2](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Recombine successful cosets separately at each vertex. The inner corrections use tables in the product of the selected vertices in $\widehat\Gamma_t$ as in Cells. The maximality argument and the diagonal and propagation proofs are unchanged.

This accounts for the composition bounds throughout one search. Every projection that calls for further descent increases the denominator strictly. Every local split into cosets is handled in full before continuing and introduces no further searches. The number of descents is bounded by the logarithm of the permutation cover order. The number of row names never exceeds the maximum of the initial count and that logarithm, by the type and vertex descriptions. Compress subgroup descriptions on the original cover. Auxiliary representations and actions have size polynomial in $t+L$, and replacing $t$ by a fixed polynomial in $t+\log(2L)$ preserves the stated bound. This proves the theorem. $\square$


# Removing all transfers through trivial modules in extension isomorphism

Let $G$ be a group of order $n$ given by its multiplication table. Assume the solvable radical $V$ is abelian and the quotient $Q=G/V$ is a direct product of nonabelian finite simple groups. Each primary part $X=V_p$ is an additive $Q$-module. The **support** of a module is the set of simple quotient factors acting nontrivially on it. Call an indecomposable type active if this set is nonempty.

**Theorem 1.** Fix a bound $M$. Suppose every active indecomposable summand of every $X$ has order at most $M$ and has support of size one. Isomorphism of such groups, including witnesses and full automorphism generators, is solvable deterministically in polynomial time in $n$.

This allows unrestricted repetitions of simple factors, arbitrary multiplicities and mixtures of active indecomposables at the same factor, arbitrary trivial summands and nonsplit extensions. There is no requirement that fixed points split off in $V$. The same result holds for larger supports under a bounded incidence condition in Section 5. We also give an intrinsic sufficient condition which allows unbounded orders of the active indecomposables.

The issue is that a large extension image in one trivial module can be copied into the images for every active type with fixed vectors. The sum of their dimensions can then be quadratic in $\log n$. We remove all such contributions jointly. To do so while preserving the quotient symmetries we keep auxiliary coordinates even at factors where the actual coefficient action is nontrivial.

## 1. The effective parameter

Work at a prime $p$ of $V$. For a finite abelian $p$-group $B$ write $\ell(B)=\log_p|B|$. Let $c$ be the class in $H^2(Q,X)$ of the extension projected to $X$. For each distinct active indecomposable type $U$ of $X$ put
$$
 \begin{aligned}
 I_U&=\{g_*c:g\in\operatorname{Hom}_Q(X,U)\},\\
 L_U&=\{g_*c:g\in\operatorname{Hom}_Q(X,U^Q)\},
 \end{aligned}
$$
where in the second line we include the values into $U$ before taking the class in $H^2(Q,U)$. Thus $L_U\le I_U$, and it contains precisely the image contributions through trivial modules. Put $A_U=\operatorname{supp}(U)$ and define
$$
 D(G)=\sum_{p,U}\bigl(\ell(I_U/L_U)+|A_U|\,\ell(U^Q)\bigr),
 \qquad
 P(G)=\prod_{p,U,T}|\{x\in A_U:T_x\simeq T\}|!.
$$
Here $Q=\prod_x T_x$ and $T$ runs through their isomorphism types. Count each $U$ only once per prime.

**Theorem 2.** Full isomorphism cosets can be obtained in deterministic time
$$
 n^{O(1)}\bigl(P(G)\,2^{O(D(G))}+P(G')\,2^{O(D(G'))}\bigr).
$$
The parameters can be found in polynomial time. In particular, polynomial time suffices when $\log P+D(G)=O(\log n)$.

The proof uses the following results, with all required interfaces specified below.

- [Indecomposable images, Sections 2–6](../IndecomposableImages/README.md) classify the extension over a quotient identification by module type multiplicities and all the $I_U$, including the corresponding trivial types. Equality for all projections gives endomorphisms carrying one class to the other and back. The annihilator left ideal then permits correction to a unit in each semisimple matrix component, followed by lifting through the radical. This also supplies polynomial fixed-quotient witnesses and kernel generators.
- [Arbitrary centers, Sections 2–5](../ArbitraryCenterTables/README.md) give simultaneous torsion image chains and equivariant coordinates on their successive quotients.
- [Simultaneous additive code canonization, Theorem 3](../SimultaneousCodeTables/README.md) compares a permutable family of subgroups in based additive alphabets under one common position permutation. Its cost is single exponential in the position count, family size and total additive length, times polynomial in the written size. In fact it uses the smaller logarithmic lifetime weights. An auxiliary graph of size polynomial in $\log n$ costs only an additional polynomial in $n$ here.

All proofs are informal.

## 2. Shared quotient coordinates

Write $p^a$ for the exponent of $X$, let $R=\mathbb Z/p^a$ and use trivial coefficients in
$$
 S=H^2(Q,R),\qquad S_x=H^2(T_x,R),\qquad S=\bigoplus_x S_x .
$$
The decomposition is restriction since lifts of distinct perfect factors commute in a central extension. The natural inclusion of $\mathbb Z/p^t$ as $p^{a-t}R$ gives
$$
 H^2(Q,\mathbb Z/p^t)\simeq S[p^t],\qquad 1\le t\le a .
$$
Indeed for injectivity a correcting cochain modulo the included subgroup is a homomorphism from perfect $Q$ and is zero. For surjectivity write $p^t c'$ as the coboundary of $b$ for a representative of a class in $S[p^t]$. Modulo $p^tR$ the cochain $b$ is a homomorphism and vanishes. Write $b=p^t b'$ and subtract the coboundary of $b'$ to obtain a representative killed pointwise by $p^t$.

Let $B=\operatorname{Hom}(X/[Q,X],R)$ and put
$$
 F_t=\{\lambda_*c: \lambda\in B[p^t]\}\le S[p^t].
$$
This is the image subgroup for the trivial cyclic target of length $t$ in the indicated coordinates. We keep all $F_t$, including lengths absent as direct summands. They are intrinsic under any isomorphism and include the information needed for every trivial summand.

After marking identifications of the simple factors with fixed models, the remaining quotient permutations simply permute the corresponding cyclic coordinate blocks of $S$. Mark one of the histories of [the torsion chain construction](../ArbitraryCenterTables/README.md) for each prime. The total number of trials is polynomial in $n$, since the sum of $\ell(B)$ is at most $\log_2 |V|$, and the sum of $\ell(S)$ is at most $C_0\log_2|Q|$ by the uniform bound on simple group cohomology of [Guralnick, Kantor, Kassabov and Lubotzky](https://arxiv.org/abs/math/0602508). In particular $\ell(S_x[p^t])\le C_0 t$. Here one uses the cyclic target identification above at $t=1$ to bound the number of cyclic summands.

For each marked history we have a based quotient
$$
 q_t:S\longrightarrow S/F_t
$$
whose cyclic coordinates are labeled by the original factors and local indices, some shortened or deleted. We emphasize that these labels describe the **output** positions of the quotient formula. Individual entries of the quotient map may depend on many input positions. A permutation matching the history records transports the output positions literally and intertwines $q_t$, because each step shortens the selected cyclic coordinates and clears the other entries using the recorded rows. All primes and times are handled by the one shared graph of histories.


## 3. A pullback for each active type

Fix an active $U$, abbreviate $A=A_U$, and let $H=\prod_{x\in A}T_x$ and $K=\prod_{x\notin A}T_x$. Choose based cyclic coordinates
$$
 U^Q=\bigoplus_{\nu} \mathbb Z/p^{t_\nu}.
$$
We will use these coordinates on a common module representative in a marked comparison. Put $M=H^2(H,U)$ and
$$
 Z=\bigoplus_\nu S[p^{t_\nu}]\simeq H^2(Q,U^Q),
 \qquad F=\bigoplus_\nu F_{t_\nu}.
$$
Define a map
$$
 \Phi:M\oplus Z\longrightarrow H^2(Q,U)
$$
by inflating the first argument from $H$ and adding the class of the second after including $U^Q$ into $U$. Inflation makes sense since $K$ acts trivially.

**Lemma 3.** The map $\Phi$ is surjective. Its kernel projects isomorphically to
$$
 Z_A=\bigoplus_\nu\bigoplus_{x\in A} S_x[p^{t_\nu}]\subseteq Z .
$$
Moreover $\Phi(0\oplus F)=L_U$.

*Proof.* In an extension by $U$, let $N$ be the preimage of $H$. Conjugation on $N$ by a lift of an element of $K$ fixes $U$ and induces identity on $H$. The group of such automorphisms is abelian, since their differences from identity are crossed homomorphisms $H\to U$ under addition. Modulo conjugation by $U$, this gives a homomorphism from the perfect group $K$ to an abelian group, hence zero. Thus lifts can be chosen centralizing $N$. Those lifts over $K$ form a central extension by $U^H=U^Q$. Products of sections of $N$ over $H$ and of this central extension over $K$ give a cocycle sum of precisely the indicated form.

On restriction to a factor $T_x$ outside $A$, the map from trivial coefficients $U^Q\to U$ induces an injection on second cohomology even if the additive inclusion does not split. Both coefficient actions here are trivial. A correcting cochain in $U$ projects to a homomorphism to $U/U^Q$, necessarily zero. Therefore an element of the kernel has $Z$-coordinate supported on $A$. For each such coordinate its class is inflated from $H$ and the unique cancelling element of $M$ is its negative after restricting and including coefficients. This proves the kernel assertion. Finally the maps $X\to U^Q$ are precisely the independent choices of maps to its trivial cyclic summands, proving the last equality. $\square$

Set $J=\Phi^{-1}(I_U)$. Store the subgroup
$$
 C_U=(1_M\oplus\bigoplus_\nu q_{t_\nu})(J)
       \ \le\ M\oplus\bigoplus_\nu S/F_{t_\nu}.
$$
The maps in this formula on $Z$ are restricted to $S[p^{t_\nu}]$. Using the full based quotients avoids choosing any new cyclic coordinates on their restricted images.

**Lemma 4.** Given the shared chain and based module data, $C_U$ recovers $I_U$ and satisfies
$$
 \ell(C_U)\le\ell(I_U/L_U)+C_0 |A|\,\ell(U^Q).
$$

*Proof.* Since $0\oplus F\subseteq J$ is exactly the kernel of the quotient map on $M\oplus Z$, taking the inverse image recovers $J$. Applying $\Phi$ recovers $I_U$. The induced surjection $J/(0\oplus F)\to I_U/L_U$ has kernel the image of $\ker\Phi$ by the final assertion of Lemma 3. Its length is bounded by
$$
 \ell(Z_A)\le C_0 |A|\sum_\nu t_\nu .
$$
This proves the claim. $\square$

This step avoids charging a separate basis choice for a large copy of the common trivial data inside each active module. It does not require maps $X\to U$ to respect any chosen indecomposable decomposition.

## 4. Comparison and lifts

Find the solvable radical by testing solvability of normal closures. The quotient factors are the minimal nontrivial normal closures of individual elements. The additive, cohomology and endomorphism ring operations to compute types and images are polynomial by [the effective module argument](../IndecomposableImages/README.md). This includes finding generators for $\operatorname{Hom}_Q(X,U^Q)$, so the parameters are computable before marking. The maps and pullbacks of Section 3 are additive systems in the same coordinates.

Use the two-generation theorem for the simple factors to mark identifications with their models at total cost at most $|Q|^2$, as in [the quotient comparison](../IndecomposableImages/README.md). Order each active support by model, trying all orders inside equal models at cost $P$. In addition to the history graph record the active type vertices with multiplicities, ordered support incidences and module labels over the ordered product. Compare module labels by the fixed-group isomorphism test and use common representatives for each comparison class. On each representative choose one system of cyclic coordinates on its fixed subgroup and one on $M$.

Transport $I_U$ to the common module by **any** module identification. The entire subgroup is independent of that choice because postcomposition by a module automorphism permutes the set of coefficient maps. Only then apply the pullback and quotient formulas in the fixed representative coordinates. Thus neither a chosen splitting into indecomposables nor an orientation of the fixed subgroup is being enumerated.

There is one additive code $C_U$ per active type. Use a distinguished fixed position for $M$. Use the quotient factors as the other positions, with slots given by $\nu$ and the surviving local cyclic indices of $S/F_{t_\nu}$. The auxiliary graph contains all the module, support, factor, history and trivial multiplicity data above. Every marked isomorphism transports the codes literally by permuting type and position labels. In reverse the graph supplies the quotient identification, and the matched codes recover all $I_U$ by Lemma 4. The shared histories give the trivial image equalities. The unit correction supplies the global coefficient map. The difference of cocycles is now a coboundary, so solving for its correcting cochain gives a table isomorphism.

There are $O(\log n)$ positions and types. The total additive length of the stored codes is $O(D(G))$ by Lemma 4. The simultaneous additive theorem therefore gives the required cost for each marked comparison, including generators on the graph and code data. Lift the induced quotient generators as above, and adjoin lifts of the coefficient stabilizers and all crossed homomorphisms over the identity quotient as in [the kernel construction](../IndecomposableImages/README.md). These exhaust the marked group, since the marks are on quotient identifications, intrinsic support orders and trivial image histories. Fixing any source marks and ranging over target marks covers every unmarked isomorphism. Combine the winning cosets and use self-comparisons for the automorphism groups. Unequal intrinsic parameters permit immediate rejection of a comparison. This proves Theorem 2. $\square$


## 5. Incidence and multiplicity

For an active type $W$ of $X$ write $m_W$ for its multiplicity. Define
$$
 d(W,U)=\ell\left(
 \operatorname{Hom}_Q(W,U)/
 \operatorname{Hom}_Q(W,U^Q)\right).
$$
If the supports are disjoint, $d(W,U)=0$ because every active factor of $U$ acts trivially on the source. The same vanishing holds for trivial sources. By decomposing the source in the coefficient map and passing to the quotient of images,
$$
 \ell(I_U/L_U)\le\sum_{W\ {\rm active}}m_W d(W,U).
$$
In particular this counts the **source** multiplicity only. There is no factor of the target multiplicity.

**Corollary 5.** Fix constants $M,b$. Suppose every active indecomposable has order at most $M$ and for each prime and quotient factor there are at most $b$ distinct active indecomposable types at that prime involving that factor. Then full isomorphism cosets are obtainable in deterministic polynomial time, with unbounded multiplicities.

*Proof.* The product of the active factors on $W$ embeds into $\operatorname{Aut}(W)$, since a nontrivial normal subgroup of a product of nonabelian simple groups contains an individual factor. Thus all supports have bounded size in terms of $M$. For each $W$ at most $O_M(b)$ types $U$ have overlapping support, and each $d(W,U)$ is bounded in terms of $M$. Summing the display over all targets and primes gives $O_{M,b}(\log n)$ by the total number of summand occurrences. The fixed subgroup term of $D(G)$ and $\log P$ satisfy the same bound. Apply Theorem 2. $\square$

For Theorem 1, with support a singleton the acting simple factor has bounded order by the same embedding. There are only boundedly many module types of bounded order for that fixed factor, since both the possible additive tables and action maps range over bounded finite sets. Thus Corollary 5 applies. $\square$

## 6. A quadratic duplication removed

Here is a family where passing to the quotient of images changes the length estimate by an unbounded factor. Use $T=\operatorname{PSL}_2(5)$ and the binary indecomposable $U$ with one-dimensional fixed space and zero coinvariants from [the simultaneous code realization](../LocalExtensionImages/README.md). Recall that one takes the summand containing the constant line in the augmentation module on six projective points. The double cover gives a nonzero class $z\in H^2(T,\mathbb F_2)$.

For $r\ge1$ take $Q=T^{2r}$, one copy $U_i$ at each of the first $r$ factors, and a trivial module $\mathbb F_2^r$ in addition. Use extension class zero on the $U_i$ and the separate inflations of $z$ from the last $r$ factors on the respective trivial coordinates. The resulting radical is exactly this abelian kernel. We have $\log n=\Theta(r)$.

For every $U_i$, maps from the trivial summand to its fixed line give $r$ independent classes, by their individual restrictions to the last $r$ factors. These exhaust $I_{U_i}$ because the class vanishes on all active summands. Thus the total raw image length is $r^2$, whereas every $I_{U_i}/L_{U_i}$ is zero. We obtain $D(G)=r$ and $P=1$. Theorem 1 also permits arbitrary additional extension classes on the active summands, with the same polynomial conclusion.

# Detecting a missing subgroup from short tuples

Let $K$ be the color-preserving automorphism group of a graph on $\Omega$, $|\Omega|=n$. Given a proposed $H\le K$, we want to force equality. We construct a polynomial list of subgroups of a **single** Sylow subgroup of $H$. The normalizers of the listed subgroups in $K$ suffice to detect a missing part of $K$ under the composition factor hypothesis below. There is no connectivity assumption on the graph of Sylow intersections.

## Statement

Fix a prime $p$ and an integer $a\ge0$. Suppose that each nonabelian simple composition factor $S$ of $K$ satisfies
$$
p\nmid |S|\quad\text{or}\quad |\operatorname{Aut}(S)|_p\le p^a ,
$$
where the subscript denotes the largest power of $p$ dividing the order. There is no bound on the order of a factor prime to $p$, the number of factors, or the size or rank of the Sylow subgroup. With $a=0$ the hypothesis is $p$-solvability.

For a permutation group $H$ let $H^{(k)}$ be the group preserving every $H$-orbit on ordered $k$-tuples separately, allowing repeated points. Use $k=4$. For solvable $K$ one can instead take $k=3$ and $a=0$, and allow a varying prime $p\le n$.

**Theorem.** Take $H\le K$ with $H^{(k)}=H$, and a Sylow $p$-subgroup $P$ of $H$. Construct the list $\mathcal D$ below from $P$ alone. Then
$$
H=K\quad\Longleftrightarrow\quad N_K(D)\le H\ \text{ for all }D\in\mathcal D .
$$
Every listed $D$ has index at most $n^{2k\max(1,a)}$ in $P$. The list is computable in deterministic polynomial time for fixed parameters. This does not assert polynomial time for arbitrary normalizer containment tests in the unknown graph group.

The [certificate application](Application.md) gives explicit tests using trees, including how to certify the closure condition, and a family on which bounded-index Sylow connectivity fails. The proof below is group theoretic. It works for any finite permutation group $K$ satisfying the factor condition.

## The list

Include $P$. For every prime $q\le n$ other than $p$, form
$$
W_q=\mathbb F_q[\Omega^{2k}]
$$
with the permutation action of $P$. Decompose it into its isotypic components, meaning the sums of all copies of each simple module type. For each corresponding canonical projection $e$ and each tuple $z$ with $e\delta_z\ne0$, put
$$
D(e,z)=\operatorname{Stab}_P(e\delta_z).
$$
For each type it suffices to include **one** such subgroup of one's choice for this prime. In particular one may try all $z$ and take one passing a normalizer test.

If $a>0$ do a separate construction over a prime field $\mathbb F_\ell$ with $\ell>\max(n,p)$, choosing $\ell$ at most twice that maximum by Bertrand's postulate. In this field include **all** $D(e,z)$ and all intersections of at most $a$ of them. For trivial input sizes take direct decisions.

Here are the cost and representation details. Maschke's theorem applies as the field characteristic differs from $p$. For either field $\mathbb F_s$, generate the matrix algebra $A$ spanned by the action of $P$ by starting with the identity and closing the linear span under multiplication by generators. This algebra is a quotient of the semisimple group algebra. Its center $Z$ is found by commutation equations. By semisimple algebra structure and the finite division ring theorem, $Z$ is a product of finite extension fields, one per represented simple type. Its subspace
$$
B=\{b\in Z:b^s=b\}
$$
is a product of copies of $\mathbb F_s$. Frobenius is linear here. Start with the identity idempotent and for each basis element $b$ of $B$ split each current idempotent $e$ into the nonzero products
$$
e\big(1-(b-\lambda 1)^{s-1}\big),\qquad \lambda\in\mathbb F_s .
$$
These retain respectively the coordinates on which $b$ has value $\lambda$. The basis distinguishes all coordinates, so the final idempotents are precisely the isotypic projections.

The orbit of $e\delta_z$ has size at most $n^{2k}$ since $e$ commutes with $P$. Traverse this orbit with generator labels and use Schreier generators for the stabilizer. For an intersection use the tuple of the indicated vectors, whose orbit size is at most the product of the individual bounds. This proves the cost claim, including when the group itself has superpolynomial order.

We will use two facts repeatedly.

* $D(e,z)$ contains the kernel of the simple type and fixes a nonzero vector in any copy of that type. Indeed some coordinate of $e\delta_z$ in a decomposition into simple summands is nonzero.
* If $M$ is a quotient of $W_s$ and a normal subgroup of $P$ acts trivially on $M$, it acts trivially on every whole isotypic component of $W_s$ whose type occurs in $M$. This follows since isomorphic simple modules have the same kernel.

## Passing to a missing normal factor

Assume the normalizer containments. First $P$ is Sylow in $K$. Otherwise a larger $p$-group containing it has a strictly larger normalizer of $P$ by the normalizer property of finite $p$-groups. That normalizer would be in $H$, contradicting the choice of $P$.

Suppose $H<K$. Let $N=\operatorname{core}_K(H)$ and let $V=R/N$ be a minimal nontrivial normal subgroup of $K/N$. Then $R$ is not contained in $H$. Put $J=(H\cap R)/N<V$. The action of $V$ on
$$
Y=N\backslash\Omega^k
$$
is faithful. Its kernel is normal in $K/N$, and if $R$ fixed all $N$-orbits on tuples then $R\le N^{(k)}\le H^{(k)}=H$, impossible. The $P$-action on $Y$ is compatible with its conjugation action on $V$. Denote $P\cap N$ by $P_0$.

**Lifting observation.** If a listed $D$ contains $P_0$, then $C_V(D)\le J$. Indeed, for $gN\in C_V(D)$ we have $gDg^{-1}\le ND$. Since $P_0$ is Sylow in $N$, $D$ is Sylow in $ND$. Conjugating within $ND$ puts $gDg^{-1}$ back on $D$. The correcting element lies in $H$, and $N_K(D)\le H$, so $g\in H$.

A minimal normal subgroup of a finite group is a direct product of isomorphic simple groups. If $V$ is a $p$-group it lies in $PN/N\le H/N$ by normality, impossible. The remaining two cases require different arguments.

## Factors of order prime to the chosen prime

Suppose $p\nmid |V|$. Choose $q$ with $|J|_q<|V|_q$. The number of Sylow $q$-subgroups of $V$ divides $|V|$, so the action of $P$ on them has a fixed point. Choose such a subgroup $Q$. It cannot lie in $J$. Write $\Phi(Q)=Q^q[Q,Q]$ for its Frattini subgroup. The image of $Q\cap J$ in $Q/\Phi(Q)$ is a proper $P$-submodule, since a subgroup surjecting onto this quotient generates $Q$. Choose a simple summand $U$ disjoint from that image by semisimplicity.

We claim that $U$ occurs in $W_q$. This step allows $V$ to be nonabelian. Let $L=\mathbb F_q[Y]$ and write $\rho$ for the faithful permutation representation of $Q$ there. In its matrix algebra let $I$ be the span of $\rho(u)-1$ for $u\in Q$. It is the image of the augmentation ideal, is stable under $P$, and is nilpotent. For the last assertion, a nontrivial finite $q$-group acting in characteristic $q$ has a fixed vector on every nonzero module. Take the nonzero kernel of $z-1$ for a central element $z$ of order $q$, then use induction on the quotient by $\langle z\rangle$. Successive quotients give a basis with upper unitriangular action, proving nilpotence.

Filter $Q$ by $Q_i=\{u\in Q\mid \rho(u)-1\in I^i\}$ for $i\ge1$. These are $P$-invariant normal subgroups descending from $Q$ to the identity by faithfulness. The rule
$$
u\longmapsto \rho(u)-1\bmod I^{i+1}
$$
embeds $Q_i/Q_{i+1}$ equivariantly in $I^i/I^{i+1}$ as an additive group, since the cross product lies in $I^{2i}$. Thus these factors are elementary abelian and the maps are linear over the prime field. The induced filtration of $Q/\Phi(Q)$ has factors which are quotients of these factors. Consequently $U$ occurs in $\operatorname{End}(L)$ under conjugation by $P$. This last module is the permutation module on $Y^2$, a quotient of $W_q$ by sending each basis tuple to its pair of $N$-orbit labels. This proves the claim.

The listed subgroup for $U$ contains $P_0$ and fixes a nonzero vector in $U$. Its preimage coset in $Q$ has size $|\Phi(Q)|$ prime to $p$, so the $p$-group $D$ fixes a lift in that coset. This element belongs to $C_V(D)$ and lies outside $J$ by the choice of $U$, contradicting the lifting observation.

## Nonabelian factors of order divisible by the chosen prime

Write $V=S_1\times\cdots\times S_m$, with each $S_i$ nonabelian simple and $p\mid |S_i|$. The subgroup $J$ contains a Sylow $p$-subgroup of $V$ because $P$ is Sylow in $K$ and $R$ is normal. Hence each $J\cap S_i$ contains a nontrivial Sylow subgroup of $S_i$. There is some $i$ for which $\operatorname{pr}_i J<S_i$. Otherwise each $J\cap S_i$ would be normal in the full $S_i$ and hence equal to it.

Fix such an $i$. The action of $P$ permutes the simple factors. We show that some listed $D\ge P_0$ has the property that its setwise stabilizer $D_i$ of $S_i$ acts trivially on $S_i$.

Take $L=\mathbb F_\ell[Y]$ and the faithful action $\rho$ of $V$ on it. In $\operatorname{End}(L)$ use the spaces
$$
B_j=\operatorname{span}\{\rho(s):s\in S_j\},\qquad
M_j=\operatorname{span}\{\rho(tst^{-1})-\rho(s):s,t\in S_j\}.
$$
Conjugation averaging over $S_j$ on $B_j$ has kernel $M_j$ and image the invariants, since $\ell$ does not divide $|K|$. The noncommutative group $S_j$ acts faithfully on $M_j$ by conjugation. Indeed $M_j$ is nonzero by faithfulness of $\rho$, has zero invariant subspace, and the kernel of its action is normal in the simple group. Every other factor centralizes $M_j$. The sum of the $M_j$ is direct, since identity minus conjugation averaging for $S_j$ extracts precisely that summand.

Thus $M=\bigoplus_j M_j$ is a $P$-module with the summands permuted by $P$. It is a quotient of $W_\ell$ by the map to matrices on $Y$ followed by a $P$-equivariant projection onto $M$, available abstractly by Maschke. Call this map $\pi$. No knowledge of $N$, $V$ or $\pi$ enters the list construction.

The projections onto $M_i$ of the vectors $\pi(e\delta_z)$ span $M_i$. For every nonzero such projection, $P_0$ acts trivially on the corresponding simple type, so $P_0\le D(e,z)$. Start with $D=P$. As long as $D_i$ acts nontrivially on $S_i$, some member acts nontrivially on $M_i$. Indeed an element acting trivially on $M_i$ intertwines the faithful $S_i$-action there with its conjugate by the identity map, hence centralizes $S_i$. Choose a projected spanning vector moved by this member and intersect $D$ with its associated $D(e,z)$. The new $D_i$ fixes the projected vector because it preserves the summand $M_i$. This strictly reduces the image of $D_i$ on $S_i$, since this image determines its action on $M_i$.

The initial image is a $p$-subgroup of $\operatorname{Aut}(S_i)$, of order at most $p^a$. Thus at most $a$ intersections suffice. The resulting $D$ occurs on the list, still contains $P_0$, and $D_i$ centralizes $S_i$. Pick $s\in S_i\setminus\operatorname{pr}_i J$. Transport $s$ by $D$ to every factor in its orbit and take identity on the others. The transported element is well defined because the stabilizer centralizes $S_i$. It gives a member of $C_V(D)$ outside $J$, again contradicting the lifting observation. This finishes the proof.

## A refinement of the group theorem

The last case only uses a bound on the number of strict drops of the image of the factor stabilizer. In particular it suffices to bound the order of the image of $P_i$ on the chosen factor by $p^a$. Another sufficient version replaces this bound by a base condition. If at most $a$ of the displayed projected spanning vectors together have pointwise stabilizer in $P_i$ centralizing $S_i$, intersect their listed stabilizers directly. The factor order hypothesis in the main theorem avoids having to choose or certify such vectors.

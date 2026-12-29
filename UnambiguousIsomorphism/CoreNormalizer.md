# Short chains in the defining-characteristic core

Let $k=\mathbb F_q$ be fixed of characteristic $p$. Use the comparison model of [GrowingCore](GrowingCore.md), with bounded tensor arity, named spaces of total dimension encoded in unary, and optional simultaneous determinant conditions. The total input length is $n$. For the source homogeneous group $H$ on the sum $V$ of the named spaces let $Q=O_p(H)$, the largest normal $p$-subgroup. Put
$$
J_P=\operatorname{span}_k\{x-I:x\in P\},\qquad
D_P=J_P/J_P^2,\qquad E_P=V/J_PV
$$
for a $p$-subgroup $P$ of $H$.

**Theorem.** There is a constant $A$ depending only on $q$ with the following property. Fix $B\ge1$ and a positive integer bound $m$ depending on the input length and computable in polynomial time. Assume on isomorphic inputs that
$$
\dim D_Q+\dim E_Q\le m
$$
and that every strict subgroup chain $Q=P_0>P_1>\cdots>P_s$ with $[Q:P_s]\le p^{Am}$ satisfies
$$
\sum_{j=0}^s\dim D_{P_j}\le Bm^2.
$$
There is an unambiguous verifier of cost $q^{O(m^2)}n^{O(1)}$. In particular $m=O(\sqrt{\log n})$ gives PromiseUP. The guarantee is exactly one accepting word on promised isomorphic pairs and no accepting words on any nonisomorphic pair. With the bounds for both homogeneous groups even on negatives the exact number of comparisons has one verified transcript. No assumptions are placed on false candidate subgroups.

A uniform $O(m)$ bound on the generator number of all subgroups in this index range suffices for the chain hypothesis, since there are at most $Am+1$ terms and group generators span the represented augmentation ideal modulo its square by their differences from the identity. The chain hypothesis itself allows individual terms of order $m^2$. Section 3 gives a family with quadratic $p$-valuation of $[H:Q]$.

The previous simultaneous cuts argument has an additional cost term proportional in the exponent to $\dim D_Q$ times the $p$-valuation of $[H:Q]$. Here we avoid descending all the way to $Q$. We find a subgroup at small index whose normalizer detects a mistaken candidate. The finite group argument uses the classification of finite simple groups. It concerns a faithful action of $H/Q$ of dimension at most $m$. This action is available in the proof even when it is unknown to the verifier.

## 1. A small conjugacy orbit and a rank bound

**Lemma.** Let $G\le\mathrm{GL}_m(k)$ with $O_p(G)=1$ and let $1\ne S\le G$ be a $p$-group. One of the following holds, with constants depending only on $q$.

* $\log_p|S|=O(m)$.
* There is an element $g$ of order prime to $p$ outside $N_G(S)$ such that
$$
\log_p[S:C_S(g)]=O(m),\qquad
\operatorname{rank}(g-I)\log_p|S|=O(m^2).
$$

The rank is measured in the given representation, which need not be irreducible.

### Nilpotent subgroups of order prime to the characteristic

Such a subgroup $B$ has order at most $q^m2^m$. Over an algebraic closure it can be put in monomial form. To see this decompose completely and consider an irreducible summand, passing to the faithful image. A nonabelian nilpotent image has a noncentral normal abelian subgroup by lifting a nonidentity central element modulo the center and adjoining the center. Its distinct weight spaces are permuted transitively, with more than one space by faithfulness. Induct on the group order in a weight stabilizer and transport the bases. Abelian images are immediate.

The diagonal kernel generates a commutative semisimple algebra over $k$ of dimension at most $m$, as seen after extending scalars in the original representation. Its order is therefore at most $q^m$. A nilpotent permutation group of degree $m$ has order at most $2^{m-1}$ for $m\ge1$. In the intransitive case use induction on the orbits. In the nontrivial transitive case a central element of prime order $\ell$ acts freely, and the kernel on its cycles embeds in a product of $m/\ell$ cyclic groups of order $\ell$. Use induction on the cycles and $\ell\le 2^{\ell-1}$.

Also $\nu_p(|\operatorname{Aut}(B)|)=O(m)$. On a Sylow $\ell$-factor the action on its Frattini quotient has $\ell$-group kernel by the Burnside basis theorem. Indeed ordered lifts of a fixed generating basis all generate and the kernel acts freely on this set of $\ell$-power size. If the quotient has dimension $a$ over $\mathbb F_\ell$, then
$$
\nu_p(|\mathrm{GL}_a(\ell)|)=O(a\log_p\ell).
$$
For odd $p$ use $e=\operatorname{ord}_p(\ell)$ and sum $\nu_p(\ell^e-1)+\nu_p(j)$ over $j\le a/e$. For $p=2$ separate odd indices, with valuation $\nu_2(\ell-1)$, and indices $2j$, with valuation $\nu_2(\ell^2-1)+\nu_2(j)$. These identities follow by binomial expansion. Sum over the Sylow factors.

### Accounting for the simple factors

Write $F$ for the Fitting subgroup of $G$, $C=C_G(F)$ and $Z=Z(F)$. Since $O_p(G)=1$, $F$ is nilpotent of order prime to $p$. The group $C/Z$ has trivial Fitting subgroup. In fact the preimage of its Fitting subgroup is normal in $G$ and nilpotent as a central extension, so is in $C\cap F=Z$. The socle of $C/Z$ is consequently a direct product of nonabelian simple groups $L_i$, using the elementary structure of minimal normal subgroups. Its centralizer in $C/Z$ is trivial, as otherwise it contains a minimal normal subgroup there. The actions of $G$ on $F$ and on this socle have joint kernel contained in $Z$, hence are jointly faithful on $S$.

Call a factor active when $S$ moves it or acts nontrivially on it. There are $O(m)$ factors in all. Indeed pick in each a nontrivial cyclic subgroup of order prime to $p$. The preimage of their product in $C$ is a nilpotent group of order prime to $p$, so the preceding bound applies. More generally the same argument gives a total logarithmic size $O(m)$ for **any** choice of one nilpotent subgroup of order prime to $p$ in each factor. Accounting for the action on $F$ and the permutation of factors, using $\nu_p(h!)=O(h)$, we obtain
$$
\log_p|S|\le O(m)+
\sum_{i\ \mathrm{active}}\nu_p(|\operatorname{Aut}(L_i)|).
$$
Indeed after fixing the factors the action is by separate automorphisms, trivial on every inactive factor.

We use the classification and the usual orders of simple groups and their outer automorphism groups. See [Byott, Tables 1–4](https://nyjm.albany.edu/j/2015/21-40v.pdf#page=10) for the Lie types and [Vasil'ev and Vdovin, Lemmas 1.2–1.3](https://arxiv.org/pdf/math/0506294#page=3) for tori. The following estimates spell out the use of these inputs.

* The sporadic groups and bounded exceptional cases cost $O(m)$ altogether. For an alternating group of degree $a$ the valuation is $O(a)$ and disjoint cycles of length three, or five if $p=3$, give a subgroup of order prime to $p$ with logarithmic size $\Omega(a)$.
* For Lie type in characteristic $\ell\ne p$, the logarithm of the automorphism group order is bounded by a constant times the logarithm of a Sylow $\ell$-subgroup order. Indeed over a field of size $R$ and Lie rank $b$ the order formulas give $O(b^2\log R)$ for the former and $\Omega(b^2\log R)$ for the latter. Use these Sylow subgroups. Lie types of bounded rank in characteristic $p$ likewise cost $O(m)$ altogether, using tori of logarithmic size $\Omega(\log R)$ over the parameter field of size $R$. This includes the Suzuki and Ree families.
* The remaining factors are classical of sufficiently large rank $b_i$ over the parameter field of size $R_i=p^{f_i}$, in characteristic $p$. Their contributions are $O(f_i b_i^2)$. Each contains a copy of $\mathrm{SL}_{3t_i}(R_i)$ with $t_i$ comparable to $b_i$. Take $t_i=\lfloor b_i/12\rfloor$ for $b_i\ge36$. For the linear groups extend the matrices by the identity. For the form groups act on paired totally isotropic spaces by the natural and inverse-transpose actions, leaving a nonzero complement. For the unitary groups use entries in the parameter field. These actions preserve the forms, lie in the derived group by perfectness, and have no projective kernel because of the complement. In each of the $t_i$ triples one may take the norm-one torus of $\mathbb F_{R_i^3}$ over $\mathbb F_{R_i}$, of order $R_i^2+R_i+1$. Their products and the nilpotent bound give
$$
\sum_i f_i t_i=O(m).
$$

It remains to control the extra factor $t_i$ in the valuation.

### Characters of commuting tori

For each remaining active factor choose a prime $\ell_i$ with $\operatorname{ord}_{\ell_i}(p)=3f_i$ by the [Bang–Zsigmondy theorem](https://arxiv.org/pdf/1504.02598#page=2). In the exceptional case $p=2,f_i=2$ take $\ell_i=7$. In all cases $R_i$ has order three modulo $\ell_i$ and $p$ has order at least $f_i$ there. In each triple take the same element $a$ of order $\ell_i$ in the norm-one torus. The field map $z\mapsto z^{R_i}$ is a determinant-one transformation $h$ of the triple by the normal basis theorem. It conjugates $a$ to $a^{R_i}$.

Here the representation belongs to $G$, while these triples lie in a quotient. To get the required elements of $C$, take any lifts $\tilde a,\tilde h$ and use
$$
v=\tilde h\tilde a\tilde h^{-1}\tilde a^{-1}.
$$
It is independent of both lifts since $Z$ is central in $C$. It projects to $a^{R_i-1}$, has order $\ell_i$, and conjugation by $\tilde h$ takes it to $v^{R_i}$. Indeed $\tilde h\tilde a\tilde h^{-1}$ differs from $\tilde a^{R_i}$ by a central element, and $\tilde a^{\ell_i}$ is central. Lifts of transformations on other triples fix $v$ because they preserve the projected pair $(a,h)$. Thus the $v$ from all triples commute and generate a direct product of cyclic groups, as their projections already do. Permutations of the triples within one factor act by the corresponding permutations of these generators. Correct a block permutation determinant if necessary by a scalar $-I$ on one triple, which commutes with both $a,h$.

Over an algebraic closure, take the multiset of characters of this abelian group on $k^m$. It is invariant under the independent order-three rotations of the nonzero exponents, the indicated permutations, and the $q$-power Frobenius. For a character $\chi$, let $s_i(\chi)$ be its support size on the $t_i$ triples of factor $i$, and let $a(\chi)$ be the number of factors where its support is nonempty. Give each such factor weight $1/a(\chi)$ for this character, counting multiplicities. The resulting total weights $w_i$ sum to at most $m$.

If some character has $s_i=s_i(\chi)\ge2$, then
$$
w_i\ \ge\
\binom{t_i}{s_i}\,
\frac{3^{s_i+a(\chi)-2}}{a(\chi)}
\,\frac{f_i}{[k: \mathbb F_p]}
\ \gg_q\ f_i t_i^2 .
$$
Indeed place the support in this factor arbitrarily. Vary one nonzero exponent there by Frobenius, giving at least $f_i/[k: \mathbb F_p]$ values. Holding that exponent fixed, rotate the other occupied triples independently, including at least one per other occupied factor. All these characters have the same number of occupied factors. The last inequality uses $3^{a-1}\ge a$ and $\binom ts 3^{s-1}\gg t^2$ for $2\le s\le t$, the latter following from the ratio of successive terms or the two endpoints.

These factors therefore contribute only $O(m)$ to the valuation. If there are no remaining active factors the first alternative of the lemma holds. Otherwise let $t$ be the largest $t_i$ among the active factors left, in which every character meets at most one triple per factor. We have
$$
\log_p |S|=O(mt)
$$
by the bound on $\sum_i f_i t_i$. In the selected factor, symmetry among the $t$ triples gives $\operatorname{rank}(v-I)\le m/t$ for one, hence for every, triple. Indeed these ranks count disjoint character occurrences.

### Leaving the normalizer

Some conjugate $g$ of this $v$ under the preimage in $C$ of $L_i$ lies outside $N_G(S)$. Otherwise the subgroup generated by these conjugates normalizes $S$ and projects onto $L_i$ by simplicity. Let $B$ be the preimage of the socle of $C/Z$ in $C$, normal in $G$. If an element of $S$ moves $L_i$, its commutators with this subgroup belong to $S\cap B$ and project onto the entire $i$th factor, impossible for a $p$-group. If $S$ preserves $L_i$, the projection of $S\cap B$ to the $i$th factor is normalized by $L_i$, hence trivial. The same commutators now show that $S$ acts trivially on $L_i$, contrary to activity.

The full $G$-class of $g$ has size $q^{O(m)}$. Its image modulo $Z$ has at most $O(m)$ choices of factor, and in that factor at most an automorphism orbit. In the defining classical group the element before projectivization differs from the identity by rank at most six on the natural module, of dimension $O(t)$ over a field of size at most $R_i^2$. Matrices of rank at most six have a factorization through six columns, so inner conjugacy gives at most $R_i^{O(t)}$ choices. The outer automorphism order is also $R_i^{O(t)}$ by the tables cited above. Use $f_i t=O(m)$ and $|Z|\le q^{O(m)}$. This bounds the $S$-class as required, and the rank product bound follows from $\log_p|S|=O(mt)$. The lemma is proved.

## 2. Applying the lemma without access to the quotient

We recall the operations from [GrowingCore](GrowingCore.md). For a $p$-subgroup $P$ of $H$ let $F_P$ consist of the flags $J_P^jV_a$ in the named spaces, with $U(F_P)$ the strict kernel acting identically on all grades. We have
$$
Q=H\cap U(F_Q),\qquad
G=H/Q\hookrightarrow\mathrm{GL}(D_Q)\times\mathrm{GL}(E_Q).
$$
Indeed the action on $D_P$ and $E_P$ of any normalizer element determines its graded maps by the surjections
$$
D_P\otimes (J_P^j V/J_P^{j+1} V)\longrightarrow J_P^{j+1} V/J_P^{j+2} V.
$$
The intrinsic flags of $Q$ are $H$-invariant and their strict kernel in $H$ is a normal $p$-subgroup containing $Q$. These facts also give a second faithful representation of $G$, on $\operatorname{gr}_{Q}V$. Importantly, passing from elements of $H$ to these last matrices is **linear in the original matrix entries**, since it is just restriction and passage to quotients in fixed flags.

Guess the unique echelon encoding of candidate flags $F$, compute $K=H\cap U(F)$ and require $F=F_K$ and $\dim D_K+\dim E_K\le m$. Obtain the quotient table of
$$
L=N_H(K)=H\cap\operatorname{Stab}(F_K)
$$
modulo $K$ by propagation of all possible grade parameters on $D_K,E_K$ and deterministic tests for lifts with fixed grades. Require $O_p(L/K)=1$ by checking the normal closure of each nonidentity table entry. Hence $O_p(L)=K$. As in the previous criterion, $Q\le K$, since otherwise $QK$ is a $p$-group with
$$
K<N_{QK}(K)=(Q\cap L)K=K.
$$

We will reject any such candidate $K>Q$ on promised positives. Put $S=K/Q\le G$. Then $O_p(G)=1$ and the lemma applies to its faithful representation on $D_Q\oplus E_Q$. In the first alternative take $T=Q$. In the second choose $g$ as in the lemma and take
$$
T=\{x\in K:xQ\in C_S(g)\}.
$$
Both choices give $\log_p[K:T]=O(m)$.

### Finding the relevant subgroup

Choose the integer constant $A$ large enough that $\log_p[K:T]\le Am$ in both alternatives. This choice uses only the finite group lemma. Start a tree at $K$. At a node $P$ reject the candidate flag if the sum of the dimensions $\dim D_{P'}$ along the current path, including $P$, exceeds $Bm^2$. At every node perform the normalizer test below. If $[K:P]=p^{Am}$ do not descend further.

Otherwise for each $k$-hyperplane $R$ in $D_P$ take the kernel of the homomorphism
$$
P\longrightarrow D_P/R,\qquad x\longmapsto (x-I)\bmod J_P^2\ \bmod R .
$$
It is additive because the product term lies in $J_P^2$. Its image spans $D_P/R$ over $k$, so each kernel is proper. Keep it as a child only when its index in $K$ is at most $p^{Am}$. Use the triangular group operations of [GrowingCore](GrowingCore.md) for orders and kernels. All nodes are subgroups of the initial triangular group $K$.

At each node prior to rejection the branching is at most $q^{\dim D_P}$. Along any path the product of these branching bounds, counting only expanded nodes, is at most $q^{Bm^2}$. Thus the number of nodes at any fixed depth is at most this last bound. For example give each child the parent's weight divided by its branching bound, starting at weight one. Each node has weight at least $q^{-Bm^2}$ and the total weight cannot increase. Depth is at most $Am$, giving the claimed cost apart from the normalizer tests.

The tree contains $T$ unless the candidate was already rejected. To see this, take any node $P$ strictly containing $T$. In the first alternative the image of $J_T$ on $\operatorname{gr}_{Q}V$ vanishes and that of $J_P$ does not. In the second, every matrix in the image of $J_T$ commutes with the action of $g$ there, whereas some matrix from $J_P$ does not. This uses faithfulness on the graded space and only linearity in the original matrix entries. Consequently $J_T\ne J_P$ in both cases. The image of $J_T$ in $D_P$ must be proper. Otherwise $J_P=J_T+J_P^2$ and hence $J_P^j\subseteq J_T+J_P^{j+1}$ for every $j\ge1$, since $J_T$ is an algebra. Nilpotence gives the impossible equality. Some hyperplane therefore traps the image of $J_T$. Its child contains $T$ and respects the budget, proving the claim by descent.

### Detecting a larger normalizer action

At each node $P$ with $\dim E_P\le m$, try all pairs of invertible matrices $\alpha,\beta$ on $D_P,E_P$ respectively with
$$
\operatorname{rank}(\alpha-I)\dim D_P\le A' m^2,
$$
where $A'$ is a sufficiently large constant depending only on $q$. Enumerate the differences $\alpha-I$ by products of rectangular matrices through the allowed rank, keeping only invertible $\alpha$. This has cost $q^{O(m^2)}n^{O(1)}$ even when $\dim D_P$ is much larger than $m$. Include the unique map on a zero space. Propagate to the grades of $F_P$, discarding ill-defined or noninvertible maps and those violating the named spaces. For each resulting tuple test whether **every** lift in $H$ belongs to $L$. The fixed-grade comparison procedure gives either no lift, or one representative and generators of the homogeneous strict kernel. Check the representative and each generator for preservation of $F_K$. Reject the candidate if any check fails. We do not require $P$ itself to be saturated in its strict kernel.

For the true flag $K=Q$, the assumed chain bound prevents premature rejection, and all lifts necessarily lie in $L=H$. For a false candidate the test at $T$ rejects, as follows.

* If $T=Q$, all pairs of grade parameters are tried there for $A'\ge1$. Since $S$ is nontrivial and $O_p(G)=1$, it is not normal in $G$, and some element of $H$ lies outside $L$.
* Otherwise lift $g$ to $h\in H$ of order prime to $p$. One may take a power of any lift with exponent one modulo the order of $g$ and zero modulo the $p$-part of the lift order. Then $h$ normalizes $T$ and lies outside $L$. Also $\dim E_T\le\dim E_Q\le m$ since $Q\le T$. The image of $J_Q$ in $D_T$ is an $h$-stable quotient of $D_Q$. The action of $h$ on the remaining quotient of $D_T$ is trivial, since $g$ centralizes $T/Q$ and differences of group elements from the identity map additively to $D_T$. This remaining quotient has dimension at most $\log_p|S|$, as generators of $T/Q$ span it by their differences. Thus
$$
\dim D_T\le m+\log_p|S|.
$$
By averaging over the cyclic group of $h$, the action on $D_T$ splits over the indicated subspace. Its displacement rank is at most that on $D_Q$, hence at most $\operatorname{rank}(g-I)$ in the representation of the lemma. The rank product bound proves the required inequality for a fixed $A'$. The propagated maps therefore include those of $h$, forcing rejection.

Only the intrinsic flag passes on promised positives. Apply the same test to the target. Its homogeneous group is conjugate on positives. As in [GrowingCore](GrowingCore.md), test all induced graded tuples between the two flags, deduplicating them and requiring an actual comparison. Each successful tuple contributes $|Q|$ comparisons. Only the flags are guessed and their encodings are forced. On negatives any claimed success would be a genuine comparison, so none passes. Under the two-sided bounds both flags are forced also on negatives, yielding a unique transcript for the count. This proves the theorem.

## 3. Upper unitriangular cores with a large quotient

Let $U_l$ be the full group of upper unitriangular $l$ by $l$ matrices over $k$. For each constant $a$ every subgroup $P\le U_l$ of index at most $q^{al}$ has $O_{q,a}(l)$ abstract generators. Here is a proof that also covers subgroups that are not algebra groups.

Take a uniform strictly upper triangular matrix $X$ and write $c(X)$ for its centralizer dimension in all matrices. We claim
$$
\mathbb E\, q^{c(X)/4}\ \le\
\left(\frac{q^{1/4}}{1-q^{-1/2}}\right)^l.
$$
Expose the columns successively. With current nilpotent Jordan block lengths $b_1,\ldots,b_j$, the new column is uniform on the previous space. Modulo the current image it has one independent uniform head coordinate per block, where a head is a cyclic generator of that block. Let $s$ be the largest block length with a nonzero such coordinate, or zero if none. The Jordan diagram extends a block of length $s$ by one box, taking a new block for $s=0$. Indeed change the new basis vector to remove the image part of its column, and replace a head of length $s$ with nonzero coefficient by this head combination. The replacement and its iterates still give a basis together with the other blocks, by projection onto the replaced block.

Put $u=\#\{j': b_{j'}>s\}$. This outcome has probability at most $q^{-u}$, and distinct possible $s$ give distinct $u$. For a nilpotent matrix the centralizer dimension equals the sum of squares of column lengths of the diagram. Indeed a homomorphism between two blocks has dimension the smaller block length, and summing over ordered pairs gives that formula. Thus the increase is $2u+1$. The conditional moment multiplier is at most $\sum_{u\ge0}q^{-u}q^{(2u+1)/4}$, proving the claim.

Since $P$ has density at least $q^{-al}$, it contains some $I+X$ with $c(X)=O_{q,a}(l)$. The derived subgroup of $P$ contains at least $[P:C_P(I+X)]$ distinct commutators obtained by fixing $I+X$. Therefore
$$
|P/[P,P]|\le |C_P(I+X)|\le q^{c(X)}.
$$
The generator bound follows by the Burnside basis theorem. This establishes the chain estimate in every representation of this abstract group, for index budgets with logarithm $O(l)$.

For example over $\mathbb F_2$ take one named space with basis indexed by $U_l$, with coordinatewise multiplication and the right translations by a generating list as named maps. Take another named space of dimension $l$ with no constraints on its invertible map. The first space has precisely the left regular group as automorphisms, since algebra automorphisms permute the coordinate idempotents. Thus $H=U_l\times \mathrm{GL}_l(2)$ and $Q=U_l$. The second factor has trivial $2$-core, since the fixed vectors of a normal $2$-subgroup form a nonzero invariant subspace of the natural module. The regular summand has one-dimensional coinvariants and $U_l$ is generated by $l-1$ adjacent transvections. Hence $m=2l$ suffices, the chain estimate holds for a fixed $B$, and $\log n$ has order $l^2$. Yet $\nu_2([H:Q])=\binom l2$. This illustrates the difference in parameters. The argument does not bound the short-chain sums or the two initial dimensions on general tensors.

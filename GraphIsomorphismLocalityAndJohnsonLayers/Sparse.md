# Sparse words under products of semiregular groups

An edge between two subset vertices can be recorded by its two sets of letters, one coordinate for each type of component. This note gives the canonical image and the full stabilizer of a sparse family of such records. The [application to Johnson cells](Johnson.md) uses the estimate even when the component groups have unbounded order.

## The action and the bound

Fix $b\ge 1$. There is an ordered list of types $i$. For each type let $D_i$ be a nonempty numbered set and let $P_i\le\operatorname{Sym}(D_i)$ be semiregular, meaning that each point stabilizer is trivial. The domain of type $i$ is $X_i=[a_i]\times D_i$, where $1\le a_i\le b$. Let

$$
 X=\bigsqcup_i X_i,\qquad
 H\le\prod_i\bigl(P_i^{a_i}\rtimes S_{a_i}\bigr).
$$

The group on each type permutes the copies and uses an element of $P_i$ within each copy. The subgroup $H$ is given by permutation generators on $X$. In particular its actions on different copies and different types may be correlated.

At coordinate $i$ a symbol is an ordered pair $y=(A,B)$ of subsets of $X_i$, with weight $w(y)=|A|+|B|$. Membership in both sets counts twice. A word has one symbol per type. Its weight is the sum of its symbol weights. Words are supplied explicitly, with omitted coordinates interpreted as $(\varnothing,\varnothing)$.

**Theorem.** Let $F$ be a set of $M$ words, each of weight at most $W$. A deterministic algorithm computes a canonical image $T\in HF$, one $g\in H$ with $gF=T$, and generators for the full stabilizer $H_T$. Its time for input length $N$ is

$$
 (M+1)^{O_b(1)}\,2^{O_b(W)}N^{O_b(1)}.
$$

The same bound applies to multisets with $M$ distinct words and binary multiplicities. An ordered list of families can be processed successively with the sum of their costs up to polynomial overhead.

Canonical here means that the output family depends only on its orbit for the fixed group on the numbered domain. With a previous canonical labeling step, all maps to the numbered coordinates must be retained. When their ambiguity is $H$, any one such map may be used to start the algorithm. All choices give the same orbit. For a related product action with explicitly listed local groups see [Arvind and Rattan, §5](https://arxiv.org/pdf/1408.3510#page=8).

## An orbit estimate

Let $J\le H$ be any subgroup. Suppose $O$ is an orbit of $J$ on the symbols at a single type, $s=|O|$ and $w$ is their common weight. For $w>0$ the induced permutation group satisfies

$$
 |J^O|\le b!(sw)^b. \tag{1}
$$

Indeed, let $J_0$ be the kernel of the permutation of the copies of this type. Its index is at most $b!$. A copy is touched if one of its points occurs in either set of a symbol of $O$. Choose one such point in each touched copy. Its orbit under $J_0$ stays in the union of all the sets in $O$, which has size at most $sw$. The projection of $J_0$ to that copy is semiregular, so its order equals the size of this point orbit. An element of $J_0$ trivial on all the touched copies fixes $O$ pointwise. Multiplying the bounds on at most $b$ projections proves (1). For $w=0$ there is one symbol and the action is trivial.

There is also a uniform bound on the cost of handling an orbit **before** its occupied part is known. Semiregularity gives $|P_i|\le |D_i|$ by following any one point. Thus every projection of $J$ to the entire type has order at most $b!|D_i|^b$. This bounds the size of every symbol orbit and the order of the group acting on it, even when most of the orbit is absent from the data. We will use this coarser bound for local preprocessing and (1) to bound the number of recursive branches.

## Group operations and choices

Use left actions. At every call the current group is a subgroup $J$ on the original point domain. Order symbols by their two incidence strings in the fixed coordinate order, words lexicographically, and families by their sorted lists with lengths. Empty symbols have fixed positions in these orders. An orbit is ordered by its least symbol.

Only the orbits of symbols present in the current family need to be found. Traverse each by the current generators and their inverses. On any such orbit, enumerate the induced permutations by generator traversal, storing a lift in $J$ of each permutation. For an image homomorphism $\pi$, let $t_p$ lift $p$ with $t_1=1$. A generating set of the kernel is given by

$$
 t_{\pi(h)p}^{-1}h t_p
$$

for every image element $p$ and generator or inverse $h$. This follows by successively cancelling the lifts along a word in the kernel. To take the full inverse image of an enumerated subgroup, adjoin lifts of its generators. These operations apply equally to an invariant subset of a symbol orbit. Compress the generators on $X$ after group changes using ordinary [permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

For fixed $b$ these computations are polynomial in $N$ for every subgroup reached, including after other coordinates have been processed. They may be repeated from the new generators. No table indexed by the whole alphabet is needed. In particular there is no need to enumerate a simultaneous image on several types.

Whenever a stage fixes an output, apply the chosen map to the entire current data and retain the full output stabilizer in the current group. This convention makes all remaining choices a single orbit. The orbit lists, histogram minima and sorted families used below depend on the numbered domains and the groups themselves. The particular generators, traversal order and stored lifts never resolve a tie between different candidate outputs.

## Recursion

The empty family is already fixed by the whole group. For a nonempty family scan the remaining coordinates in order until the first varying one. A constant nonempty coordinate is first moved to the least symbol of its current orbit. Restrict the group to the stabilizer of this chosen symbol and carry the move through all other coordinates. A constant empty coordinate may be removed immediately. Set aside these now fixed coordinates for reinsertion at return. This step also handles a family with one word or with no varying coordinates. Constant coordinates after the first varying coordinate are handled when reached in a later call.

We use the following rule for splitting into invariant pieces. Suppose a family is partitioned by an ordered list of $J$-invariant regions of the word space. Canonize each occupied piece in order, carrying the move to all other pieces and passing to the full stabilizer of each successive output. A group element preserving the final family preserves each piece, and the choices after fixing a prefix of pieces differ exactly by the current group. These two facts give the full output stabilizer and canonicity by induction.

Let $i$ be the first varying coordinate. If its occupied symbols meet several orbits of $J$, split by these orbits using the rule. This includes the case in which the empty symbol occurs together with a nonempty one.

Otherwise let $O$ be the single occupied orbit, including any of its unused symbols. Form the histogram of the number of words at each symbol of $O$, zero counts included. Enumerate $J^O$, take the least histogram in symbol order, move the family accordingly and restrict to the full preimage $J_1$ of the histogram stabilizer. Write $F_1$ for the moved family and $Y$ for the support of the chosen histogram. Every stabilizer of a family with this histogram in $J$ lies in $J_1$. All maps attaining the histogram give a single $J_1$-orbit of families.

If $J_1$ has several orbits on $Y$, split by them. Otherwise $s=|Y|\ge 2$ symbols occur equally often and have common weight $w\ge 1$. Put $K=\ker(J_1\to\operatorname{Sym}(Y))$. Enumerate the cosets $Kq$ of $J_1$ by lifting its image on $Y$. In the branch for $q$, canonize $qF_1$ under $K$ by splitting into the individual symbols of $Y$ in order. Inside each piece the coordinate $i$ is fixed, so remove it for that recursive call and reinsert it when returning. There are $s$ pieces of equal size, and deleting the coordinate is injective on each piece.

Select the least sorted family among the branch outputs. Changing the initial member of the $J_1$-orbit permutes the $K$-orbits examined, and changing a lift preserves the corresponding $K$-orbit. The minimum is therefore canonical. Let $T$ be the selected family, $u_*$ one winning map from $F_1$ and $u_q$ one map from each winning branch, including its initial $q$. Together with the stabilizer $K_T$ from the winning call, take the elements

$$
 u_q u_*^{-1}.
$$

They generate $(J_1)_T$. For if $v$ stabilizes $T$ in $J_1$, then $v u_*$ lies in one of the branch cosets. That branch has $T$ in its $K$-orbit, hence returns $T$ by canonicity under $K$. The maps $v u_*$ and $u_q$ differ on the left by an element of $K_T$. This proves the assertion. Compose the winning map with the earlier histogram and constant-coordinate moves to obtain a map for the original call.

## Running time

At a recursive call on $m\ge 1$ words of remaining weight at most $u$ per word, assign the potential

$$
 \Phi(m,u)=m^{b+2}2^{\lambda u},
 \qquad \lambda=b+\lceil\log_2(b!)\rceil.
$$

Processing a run of constant coordinates is local work and never increases the weight bound. A split into two or more nonempty invariant pieces without branching strictly decreases the sum of integral potentials, since the child sizes sum to $m$.

In the branching case, apply (1) to $J_1$ and its orbit $Y$. Each of at most $b!(sw)^b$ branches gives $s$ calls of size $m/s$, and deleting the fixed coordinate reduces the remaining weight bound by $w$ in every call. The ratio of the sum of their potentials to the parent potential is at most

$$
 b!(sw)^b s\,s^{-(b+2)}2^{-\lambda w}
 =\frac{b!w^b}{s\,2^{\lambda w}}\le\frac1s.
$$

Here $w\le 2^w$ and $w\ge 1$. The number of calls is consequently bounded by the initial potential, since each internal node consumes at least one unit and every leaf has potential at least one. All work at a node, including constructing the first histogram, examining all branches before their recursive calls and combining ties, is polynomial in $N$ for fixed $b$ by the uniform projection bound. This gives the stated time.

For a multiset, process the sets of words of each positive multiplicity in increasing order of that multiplicity, with all earlier outputs fixed. There are at most $M$ such sets. The same argument processes ordered families and yields the full simultaneous stabilizer. $\square$

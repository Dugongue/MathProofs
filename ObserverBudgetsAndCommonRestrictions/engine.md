# Simultaneous factor profiles in finite products

Yuya Uezato asks whether the factors of a word represent every observation profile at the word's own length, or at every length [1, §2.2]. Here we prescribe a terminal product. Several experiments may have to share one instruction sequence. For each requested profile a single interval must give all of its readings simultaneously.

## 1. A fixed terminal product

Let $A$ be a finite nonempty alphabet and $\mu:A^*\to M$ a surjective monoid homomorphism onto a finite monoid. Put $S=\mu(A^+)$ and fix any map $p:S\to P$. A profile is $p(\mu(x))$ for a nonempty word $x$. For multiple modes take the image of the common alphabet's words in the product of the mode monoids and use the tuple of readings. This retains exactly the tuples that one word can produce.

For a terminal value $m\in M$, length $n\ge1$ is admissible if $m\in S_n=\mu(A^n)$. A word of length $n$ with product $m$ covers $B\subseteq p(S)$ if its nonempty contiguous factors realize every member of $B$. Our two targets are $B=p(S_n)$ and $B=p(S)$. The sequence $S_n$ is ultimately periodic since $S_{n+1}=S_n S_1$ on a finite power set.

Define
$$
D(m)=\{p(a):a\in S,\ m\in MaM\}.
$$
Every factor profile belongs to $D(m)$ by splitting the word at the factor. Call $m$ regular if $mtm=m$ for some $t\in M$.

**Theorem 1.** If $m$ is regular, at every sufficiently large admissible length a single word of product $m$ realizes linearly many copies of each profile in $D(m)$ on mutually disjoint factors. Thus $B\subseteq D(m)$ is necessary and sufficient for coverage at these lengths, even when $B$ varies with $n$.

**Proof.** The empty target is immediate. For each $b\in D(m)$ choose $a_b$ of profile $b$ and write $m=x_ba_by_b$. Taking representatives with the middle one nonempty gives a word $u_b$ of product $m$ containing the desired interval. Let $v$ represent $t$. In any order concatenate the blocks $vu_b$ into a nonempty word $z$. Each block preserves the product when appended to a word of product $m$. In each attainable residue modulo $|z|$ choose a shortest word of product $m$. Extend it to length $n$ by copies of $z$. There are finitely many initial words, so the number of copies is $n/|z|+O(1)$. $\square$

For example, take all endomorphisms of a $d$-dimensional space over a finite field as letters and read their rank. A map $m$ of rank $r$ has an inner inverse by choosing a complement to its kernel and extending the inverse on its image. Also $m=xay$ holds for some $x,y$ exactly when $\operatorname{rank}a\ge r$, by factoring through an $r$-dimensional subspace of the image of $a$. The best common disjoint multiplicity for ranks $r,\ldots,d$ is exactly
$$
\left\lfloor\frac{n}{d-r+1}\right\rfloor .
$$
Form a block ending in $m$ with one projection of each higher rank on its left, each fixing $\operatorname{im}m$ pointwise. Use projections fixing the same image for every rank in all earlier blocks, and pad on the left with identities. For lengths below one block the bound is zero. The reverse inequality counts letters. The full target of all ranks requires terminal value zero.

Regularity matters. Consider the monoid of factors, including the empty word, of the two words $ab,cd$, with the two full words identified as $m$, and a zero for all other words. This quotient respects concatenation because any nonempty extension of either full word is zero. Allow an extra letter representing the identity. Both $a$ and $c$ divide $m$, yet no word of product $m$ contains factors with both products. This persists at arbitrarily large lengths.

## 2. A sharp threshold for many witnesses

Paths may repeat vertices and edges unless called simple. Let $B$ be nonempty. Write $K(n,m,B)$ for the greatest $k$ such that some word of length $n$ and product $m$ has $k$ marked factors of each color $b\in B$, all marked intervals mutually disjoint. Use the directed graph on $M$ with edges $s\to s\mu(a)$ for letters $a$. Every walk from $1$ to $m$ visits a chain $C$ of strongly connected components, each once in the list of components. Let $h(m)$ be the largest number of changes of component on such a walk.

A component supports $b$ if some nonempty path wholly in it has label word of profile $b$. The profile is read on the word starting afresh, independently of the vertex at which the path begins. Write $\mathcal C_n$ for the chains of walks from $1$ to $m$ of length $n$.

**Theorem 2.** Uniformly for large admissible $n$, for any nonempty $B\subseteq p(S)$, the following are equivalent.

1. $K(n,m,B)>h(m)$.
2. Some $C\in\mathcal C_n$ collectively supports every $b\in B$.
3. $K(n,m,B)\ge c n$ for a constant $c>0$ depending only on the fixed system.

The finite test in item 2 depends ultimately only on the residue of $n$ for either target in §1. The threshold $h(m)$ cannot be decreased in general.

**Proof.** At most $h(m)$ disjoint intervals contain a change of component. Thus item 1 forces an internal interval of each color on the same chain. For the converse, a walk traversing a supporting chain can make closed detours within the components it visits. Each detour can pass through a chosen witnessing path and return, by strong connectivity. The total added length $L>0$ for one set of detours can be fixed for a given chain and target by using fixed bases.

Take a shortest walk on the chain in each attainable residue modulo $L$. At a visited vertex in the component of each detour, insert a closed walk to its fixed base and back, repeated $L$ times so the residue remains unchanged. The resulting fixed walks visit the required bases. Insert as many full sets of detours as needed at these visits. This gives $n/L+O(1)$ copies. Finiteness of chains, residues and targets gives uniformity. Item 3 implies item 1 for large $n$. For any fixed chain, attainable lengths are ultimately periodic by tracking the reachable vertex set while permitting only the prescribed successive components.

For sharpness, take letters $a,e$ and count occurrences of $a$ with addition truncated at $h+1$, with $e$ contributing zero. Prescribe product $h\ge1$ and read whether the count is positive. There are $h$ changes of component. At all lengths $n\ge2h$ the word $a^he^{n-h}$ gives $h$ disjoint copies of each color, and every positive interval uses one of the $h$ letters $a$. $\square$

## 3. The exact asymptotic law

For each component add to its internal letter edges a marked edge $s\to t$ of color $b\in B$ if a path from $s$ to $t$ inside the component has that profile. Give it cost equal to the shortest positive length of such a path. Original edges have unit cost and no color. For a chain $C$ use the disjoint union of these enlarged component graphs. Put
$$
\rho(C,B)=\max_f\ \min_{b\in B}\ \sum_{e\text{ of color } b}f_e,
$$
where $f$ ranges over nonnegative circulations with $\sum_e \operatorname{cost}(e)f_e\le1$. Flow conservation holds separately at each vertex. The maximum is rational by linear programming, introducing a variable bounded above by every color total.

**Theorem 3.** At large admissible lengths,
$$
K(n,m,B)=n\max_{C\in\mathcal C_n}\rho(C,B)+O(1).
$$
For fixed $B$ or either target in §1, the bounded error is ultimately periodic. On each eventual admissible residue class for a suitable modulus the optimum agrees exactly with a rational affine function.

**Proof of the slope.** Unmark the intervals crossing components, losing at most $h(m)$ marks. Compress each remaining marked interval to its shortest edge. In each component remove directed cycles until a simple path remains. The residual paths have at most $|M|$ edges altogether. The cycles, divided by $n$, give a feasible circulation. This bounds $K$ above by the claimed main term plus $h(m)+|M|$.

If the maximum for a chain is positive, clear denominators in an optimal rational circulation. The cost constraint is tight by scaling. The resulting integral circulation decomposes into cycles of total cost $L$ with at least $L\rho(C,B)$ marks of each color. Expand the marked edges by their witnessing words. These cycles are closed detours, and the residue construction of Theorem 2 inserts $n/L+O(1)$ sets of them at every sufficiently large attainable length on that chain. The zero case needs only the upper bound.

**Proof of exact periodic error.** For fixed $B$, all attainable tuples of length and disjoint mark counts form a finite union of linear sets, where a linear set consists of a base vector plus all nonnegative integer combinations of finitely many period vectors. A finite automaton can track the total product and, while inside a marked interval, separately accumulate its product starting from $1$. It can end the interval after any positive number of letters, emitting one mark of the resulting color if allowed. Accept only outside intervals at terminal $m$. The vector sums of accepting paths have the stated form by the regular expression description of finite paths. Union and addition preserve the form. For iteration of a union of linear sets, choose which summands occur at least once. Include one copy of their bases, then allow their bases and all their period vectors as periods.

The pairs $(n,k)$ with at least $k$ of every color also have this form. In each linear set impose equations that each count equals $k$ plus a separate nonnegative slack. Nonnegative integer solutions of the resulting linear equations are generated by finitely many minimal solutions plus the monoid of homogeneous solutions. Each solution dominates a minimal one and the difference is homogeneous. The homogeneous monoid is generated by its minimal nonzero elements by subtraction. Both finiteness assertions follow from Dickson's lemma. Projection gives the claimed description of pairs.

Discard zero periods. Every remaining period $(u,v)$ has $u>0$ since $k\le n$. Within each infinite linear set choose a period maximizing $v/u$. On a reachable residue modulo $u$, the maximal $k$ at length $n$ increases by at least $v$ on stepping to $n+u$, and is bounded above by $(v/u)n$ plus a constant from the base. Its difference from $(v/u)n$ is nondecreasing and bounded in a discrete lattice, hence eventually constant. Taking the maximum over finitely many sets on common residue classes preserves eventual affinity. The targets and available chains are ultimately periodic, so the slope estimate identifies the affine slopes and proves the error assertion. $\square$

## 4. Every downward-closed observation family

Fix a finite set $J$ of optional coordinate readings. Deleting readings preserves coverage, since equality of larger tuples implies equality of smaller ones. This is the only restriction on the resulting family even with commuting idempotents.

**Theorem 4.** For each nonempty downward-closed family $\mathcal F\subseteq 2^J$ there are fixed diagonal projections on $|J|+1$ coordinates over any field, a fixed terminal projection and a single word of that product which covers every length simultaneously for all inventories $T\in\mathcal F$. For $T\notin\mathcal F$, no word of that product even covers its own length. At every sufficiently large length a common successful word exists for all $T\in\mathcal F$.

**Proof.** Put $P_U=\operatorname{diag}(1,\mathbf1_U)$ for $U\subseteq J$. Use letters $P_U$ for all maximal $U\in\mathcal F$, the terminal letter $P_\varnothing$, and $Q=\operatorname{diag}(0,\mathbf1_J)$. The observers in $T$ read the diagonal entries indexed by $T$, ignoring the first coordinate. A word of terminal product $P_\varnothing$ cannot contain $Q$. Every nonempty factor therefore has support in $\mathcal F$ on the optional coordinates, by intersection. To match the all-ones tuple of $Q^n$ on $T$ requires $T\in\mathcal F$.

Conversely, a word with at least one non-$Q$ letter gives the same optional entries as the product of those letters alone. List one nonempty representative of each such product using only the $P$ letters, concatenate the list and append $P_\varnothing$. This word realizes every such product and has the required terminal value. A pure $Q$ word is matched on $T\in\mathcal F$ by a listed maximal projection containing $T$. Appending terminal letters preserves all witnesses. $\square$

The empty inventory always succeeds if a nonempty terminal word exists, explaining the nonemptiness assumption.

## Scope and source

These results require the profiles and terminal condition to factor through one finite monoid. For example, finitely many ordinary deterministic one-way single-head automata admit the joint transition monoid. Merely having finitely many profiles does not imply this hypothesis. The disjoint multiplicity problem is an added requirement and does not measure the longest run of a shortest word. No statement about intermediate degrees or decision complexity of isomorphism follows from these finite theorems.

[1] Yuya Uezato, [*An Undecidable Automata Problem Easier than the Halting Problem*](https://hexagonmath.org/2612.07767v1), version 1, §§2.2, 4.1 and 6.

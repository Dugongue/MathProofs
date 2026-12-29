# Degrees of the word and domino problems when every nonempty shift of finite type has a periodic point

## 1. The two existence questions

In the discussion of Table 5.1 in [Nicolás Bitar's thesis](https://nbitarv.github.io/webpage/tesis.pdf#page=159), the final two cases ask whether groups with undecidable domino problem can have no weakly aperiodic shift of finite type, separately with decidable and undecidable word problem. A weakly aperiodic SFT is nonempty and has no finite orbit. The construction below gives affirmative answers to both questions, with control of the Turing degrees.

**Theorem.** Let $A\subseteq\mathbb N$ and let $B\subseteq\mathbb N$ be computably enumerable relative to $A$. There is a two-generator, one-ended, amenable, residually finite group $G$ such that
$$
 \mathrm{WP}(G)\equiv_T A,\qquad \mathrm{DP}(G)\equiv_T A\oplus B.
$$
Every nonempty SFT on $G$ has a periodic configuration. All its invariant marginal sets are rational polytopes with periodic vertex witnesses, and all its ergodically feasible finite rational linear tests admit single-orbit witnesses as in [Tilings](Tilings.md). These descriptions and tests are effective relative to $A\oplus B$.

These pairs exhaust the possibilities even for general finitely generated groups. Indeed the word problem reduces to the domino problem by asking for a three-coloring requiring different colors at $g$ and $gw$ for every $g$. This is impossible for $w=1$ and possible otherwise by coloring the cycles or double rays of right multiplication by $w$. Conversely emptiness is c.e. relative to the word problem, by checking growing finite collections of translated forbidden patterns and using compactness. Thus the word degree is at most the domino degree and the latter is c.e. relative to the former. Conversely any such pair has the form in the theorem.

Take $A$ computable and $B$ c.e. noncomputable for the first case of the question. Take $A$ noncomputable and $B$ empty for the second. The existence of non-virtually-free groups with decidable domino problem and periodic witnesses is already in [Li, Theorem 1](https://hexagonmath.org/pdf/2612.07733v1). The additional task here is to cancel selected finite quotients without disturbing the embedded finite subgroups. We use a permutation group lemma.

## 2. A large alternating image of a finite amalgam

**Lemma.** Let $K_1,K_2$ have the same finite order $k$ and contain identified copies of a group $E$ of order $c$. Assume $E$ has trivial core in each factor, meaning the intersection of its conjugates in that factor is trivial. Suppose $r=k/c\ge3$. For all sufficiently large even $m$ there is a homomorphism
$$
 K_1 *_E K_2\twoheadrightarrow\mathrm{Alt}(n),\qquad n=km,
$$
such that each factor acts by $m$ copies of its regular action.

**Proof.** Identify two sets of $n$ points, one with each regular-copy action, by a uniformly chosen $E$-equivariant bijection. There are $N=rm=n/c$ free $E$-orbits on each side and $c^N N!$ possible identifications. We use counting in this finite uniform distribution. The implied constants may depend on the fixed groups.

### Transitivity

Intransitivity gives a nonempty invariant subset of size at most $n/2$ consisting of $s$ regular copies on each side. Its probability is bounded by
$$
 \sum_{1\le s\le m/2}\binom ms^2\binom{rm}{rs}^{-1}
 \le \sum_{1\le s\le m/2}\binom ms^{2-r}=o(1).
$$
Choose $s$ objects in each of $r$ equal parts for the inequality. For the limit, isolate $s=1$ and bound every other binomial coefficient below by $\binom m2$.

### Excluding block systems

A nontrivial invariant partition in a transitive glued action gives a transitive amalgam action on a set $Y$ of $h$ blocks of size $d=n/h$ with both $d,h\ge2$. For each fixed $Y$ up to isomorphism there are at most $h^{2m}$ choices of the two factor-equivariant maps from the regular copies to $Y$, since one image per copy determines the map. We need only maps with every fiber of size $d$.

For fixed maps the gluing must intertwine them. An $E$-orbit in $Y$ of size $s$ has $a_s=ds/c$ free $E$-orbits above it on each side. It permits $a_s!(c/s)^{a_s}$ matchings, since each paired free orbit has $c/s$ compatible equivariant bijections. A nonintegral required count makes the case impossible. Multiplying once per orbit $O$ of size $s=|O|$ and dividing by the total gives
$$
 \frac{\prod_O a_{|O|}!(c/|O|)^{a_{|O|}}}{c^N N!}
 \le h^{-N}\exp(O(h\log n)).
 \tag{1}
$$
Indeed $\sum_O a_{|O|}=N$ and $a_s/s=d/c=N/h$, so Stirling's formula with logarithmic remainder gives this exponent uniformly.

When $d$ exceeds a sufficiently large constant we can use the crude count $(h!)^{2k}$ of labeled pairs of actions. The log of our union bound at that $h$ is at most
$$
 -(r-2)m\log h+2kh\log h+O(h\log n).
$$
For $h\le\sqrt n$ this is negative by a fixed multiple of $n$ for large $n$. For $h>\sqrt n$ use $\log n<2\log h$ and $h=km/d$ to make both positive terms together at most half the absolute value of the negative term by the choice of the constant. Even summing over $n$ choices gives $o(1)$.

Now take bounded $d$. Write $x,y,z$ for the numbers of orbits on $Y$ of $K_1,K_2,E$ respectively. We claim the following upper bound on the number of isomorphism types of transitive actions with these counts.
$$
 \exp(O(h))h^{z-x-y}.
 \tag{2}
$$
There are only finitely many transitive action types for each fixed finite factor, hence polynomially many choices of multiplicities. For each pair of factor actions there are at most $z!c^z$ identifications of their restrictions to $E$, by pairing orbits and choosing the image of one point per orbit. The factor automorphism groups have orders at least $h^x\exp(-O(h))$ and $h^y\exp(-O(h))$. Indeed permutations of repeated isomorphic orbits give the products of factorials of their multiplicities. Apply Stirling and the bounded number of types, using $x,y\ge h/k$. The product of the two automorphism groups acts on the identifications by changes of coordinates on either side. For transitive gluings its stabilizer is isomorphic to the automorphism group of the resulting transitive action and has order at most $h$, since the image of one point determines an automorphism. Orbits under changes of coordinates give the required isomorphism classes. This proves (2).

For a $K_1$-orbit of $Y$ with point stabilizer $U$, the number of regular copies mapping to it is $b=d/|U|$, a positive integer. The number $z'$ of $E$-orbits within it is $|E\backslash K_1/U|\le r$. If $U$ is nontrivial then $z'\le r-1$, since equality would mean that $U$ fixes every right coset $Ew$ under right multiplication, contradicting the core assumption. Thus
$$
 \frac{r-2}{2} b-\left(\frac{z'}{2}-1\right)\ge b/4.
$$
For $b=1$ use $|U|=d\ge2$. For $b\ge2$ the left side is at least $(r-2)(b-1)/2$. Sum over the first factor's orbits, then use the same argument on the other factor and add. The result is
$$
 z-x-y\le(r-2)m-m/2 .
$$
For bounded $d$ the probability estimate (1) improves to $h^{-N}\exp(O(n))$, since every $a_s\le d$ is bounded and the total logarithmic factorial error for the numerator is $O(n)$. Multiplying by (2) and the map count $h^{2m}$ gives at most $\exp(O(n))h^{-m/2}$. This tends to zero even after summing over the polynomially many choices of counts since $h$ is proportional to $n$.

### Primitive actions

The number of conjugacy classes of primitive groups of degree $n$ is at most $n^{O(\log n)}$ by [Pyber and Shalev](https://doi.org/10.1006/jabr.1996.6818). A primitive subgroup not containing $\mathrm{Alt}(n)$ has order at most $4^n$ by [Praeger and Saxl](https://doi.org/10.1112/blms/12.4.303).

For each representative of such a conjugacy class the number of pairs of homomorphisms of the two factors into it is at most $4^{2kn}$. For each pair the number of conjugations putting the first action into our fixed form is at most $k^m m!$, the centralizer order of the first regular-copy action. With the second action now specified, at most $k^m m!$ identifications give that second action by the same centralizer argument. Thus the number of bad primitive identifications is at most
$$
 n^{O(\log n)}4^{2kn}(k^m m!)^2=o(c^N N!).
$$
The leading terms of the logarithms are $2m\log m$ on the left and $rm\log m$ on the right, with $r\ge3$. The successful action contains the alternating group. The factors act by even permutations since $m$ is even, proving the lemma. To find such a representation above any prescribed degree, search successive finite degrees and test generation. No effective asymptotic threshold is needed.

## 3. Installing and canceling a finite quotient

Use the stages of [Tilings, Sections 1–4](Tilings.md), beginning with $K=\langle a\rangle$ of order three and $C=D=1$. Maintain the stronger condition that $C,D$ are core-free in $K$ with index at least three. As there, write
$$
 H=\langle K,t\mid tct^{-1}=\theta(c),\ c\in C\rangle,\quad
 \theta:C\xrightarrow{\sim} D,\qquad J=\langle K,tKt^{-1}\rangle .
$$

The lemma gives embeddings $i_1,i_2$ of $K$ by regular copies on the same set of size $n$, identifying $i_1(\theta(c))=i_2(c)$, and generating $\mathrm{Alt}(n)$. Since the two actions of $K$ are isomorphic there is a permutation $u$ satisfying $u i_1(k)u^{-1}=i_2(k)$ for all $k$. Send $K$ by $i_1$ and $t$ to $u$. Write $\lambda:H\to P$ for the map onto its image. Then
$$
 \lambda(J)=\mathrm{Alt}(n),\qquad
 \mathrm{Alt}(n)\le P\le\mathrm{Sym}(n).
$$
We always take $n\ge5$ large enough that $|\mathrm{Alt}(n)|>3|K|$.

Given any finite list of finite marked quotients to be retained, take the diagonal image of those maps together with $\lambda$ and form the successor as in Tilings, Section 3. In particular the new base $K'$ is the diagonal image of $J$, and the two distinguished subgroups $C',D'$ of $K'$ are the images of $K,tKt^{-1}$. Projection maps $K'$ onto $\mathrm{Alt}(n)$ and is injective on each of $C',D'$. Any normal subgroup of $K'$ contained in either maps to a proper normal subgroup of $\mathrm{Alt}(n)$, hence is trivial. This verifies the strengthened condition at every stage.

### A cancellation rule

At certain steps we record the quotient $\lambda:H\to P$ just used, including the images of the two marks, as a **marker**. Retaining a marker means including its map in the list at each subsequent step. The marked map then exists on the successive stages, and on the limit if never dropped. Once installed, the next base maps onto $\mathrm{Alt}(n)$ under this marker. All later bases before cancellation still map onto that group. They contain this embedded base and are generated by conjugates of $a$, whose images are even.

Suppose a marker of degree $n$ has been retained up to the present stage. To cancel it, drop it and keep only a list of older quotients whose product of orders is strictly less than $|\mathrm{Alt}(n)|$. Use a new alternating image of degree $n'>n$. In the resulting successor the projection
$$
 K'\to\mathrm{Alt}(n')
$$
has kernel of order at most the product of those retained orders. If a map to $P$ with the old marked values existed on the successor, its restriction to $K'$ would still surject onto $\mathrm{Alt}(n)$. Indeed the embedded previous base already has that image on the prescribed words, and $K'$ is generated by conjugates of $a$. The small projection kernel has normal image in $\mathrm{Alt}(n)$ and cannot surject, hence has trivial image. This would give a surjection $\mathrm{Alt}(n')\to\mathrm{Alt}(n)$, impossible by simplicity and size. The marked map cannot reappear under any further quotient.

In these steps one retains the **individual** specified maps only. The entire diagonal quotient from one step need not survive. Embedding of the finite bases follows from injectivity of each successor on its old base, independently of which maps are later retained.

## 4. Building the group

Fix an enumeration of $B$ relative to $A$, delayed so that at step $s$ at most one new integer enters, and whether it enters and which one it is depend only on $A(0),\ldots,A(s-1)$. For instance simulate $s$ steps from the beginning, stopping before an unavailable query, and report the first output not previously reported. Every actual output eventually appears. Use fixed effective orders in all finite searches.

Use the following list of tasks from highest to lowest priority:
$$
 T_0,M_0,T_1,M_1,\ldots .
$$
The $T_i$ run through all SFT, window and rational linear tests of Tilings, with an effective test index for any input. For a scheduled $T_i$ take its finite list of witness quotients from Sections 1 and 2 there. This list consists of vertex witnesses of the unconstrained polytope and one additional witness if the connected constrained test succeeds. A scheduled $M_i$ installs a marker as in Section 3. Each active task keeps its own finite list of maps. The active tasks form an initial segment if we count a marker for an integer already reported as permanently skipped.

At each step take exactly one successor, according to these rules.

* If $e$ enters $B$ with $M_e$ active, cancel that marker. Discard the commitments of every lower-priority task, marking those tasks for rescheduling. Keep all commitments of higher-priority tasks. Make the cancellation step of Section 3, taking the fresh degree larger than the canceled degree. No other task is newly activated at this step.
* Otherwise schedule the first inactive, unskipped task. If it is a test, use its witness list together with the already kept maps in the successor. If it is a marker, use the fresh alternating image itself as this marker and choose the alternating order greater than the product of all currently committed orders. In either case retain the commitments as described. Any integer already reported before its marker is scheduled has its marker skipped forever.

The size condition at cancellation always holds. All the older tasks had exactly their current lists when this marker was installed. A change of an older list would have discarded the marker at the same time. Compositions with later quotient maps preserve the orders of the committed finite groups.

There is an extra choice at every step, including pure cancellation steps. Prepare two candidates for the fresh alternating degree meeting all requirements. With the list of other retained quotients fixed, choose the second so large that its alternating order exceeds the full order of the first candidate's successor base. Both candidates can be found by the lemma. Choose the first for $A(s)=0$ and the second for $A(s)=1$. All data determining the two candidates, including the choice of which task is being acted upon, use only earlier bits.

Each fixed priority is affected by only finitely many higher cancellations since each integer enters at most once. Its task eventually becomes permanent or is permanently skipped. Indeed after higher cancellations end, each remaining predecessor is scheduled in finite time, as a lower marker cannot be active with a missing predecessor. In particular each $T_i$ ultimately has a permanent list, even if the list is empty.

Form the limit quotient by the increasing union of stage relators, more precisely the union of the kernels on the two-generator free group. As in Tilings, the nested finite bases have unbounded orders and the group is locally finite by infinite cyclic, amenable and one-ended. For residual finiteness we need a separate point since temporary diagonal images may be lost. Infinitely many markers are permanent if the complement of $B$ is infinite, but the construction also works for cofinite $B$. In every case the permanent tests include the following. For each nonidentity word $w$ in the limit group use the SFT requiring distinct colors at $g,gw$ with three colors. This SFT is nonempty, hence has an invariant probability by amenability. Its permanent stage test therefore has a nonempty polytope by pullback, and a retained legal finite quotient by its vertex construction. The quotient is a quotient of the limit and detects $w$. This proves residual finiteness without assuming that any marker is permanent.

The same pullback and retention argument proves the full finite-marginal and single-orbit statements. Only the permanent instance of each test is needed. Existence of a permanent stage alone suffices for these mathematical conclusions.

## 5. Reading the two degrees

The oracle $A$ alone constructs every finite initial segment. To decide the word problem use the exponent sum and the finite base spanning the index interval of the conjugates of $a$, as in Tilings. No final stabilization time is needed. Conversely from the word problem read the bits of $A$ in sequence. Given the earlier bits the two candidate base orders at step $s$ are known. The actual base $K_{s+1}$ is the subgroup generated by
$$
 a,tat^{-1},\ldots,t^{s+1}at^{-(s+1)}
$$
in the limit. Its order is found using the word oracle by closing the known generators under multiplication until there is no new element. This halts since the subgroup is finite. The distinct orders determine the bit. Hence $\mathrm{WP}(G)\equiv_T A$.

With $A\oplus B$ one can identify permanent instances of any test. For $T_i$ wait for the entries of all members of $B$ with index less than $i$, known from the oracle, then simulate until $T_i$ is active. No higher marker can cause another injury. This gives the announced effective marginal descriptions and in particular decides the domino problem.

Conversely the domino oracle supplies the word oracle and hence $A$. It can also check any proposed finite quotient with **specified** generating images $p_a,p_t$ in a finite group $P$ generated by these images. Require a coloring by $P$ satisfying
$$
 x(gs)=x(g)p_s,\qquad s=a,t.
$$
Following a word and using cancellation in $P$ shows that every relation must hold on the given images. Conversely a marked homomorphism supplies the coloring. This is the finite-quotient test used by Li in Corollary 6.

Recover $B$ in increasing order. To test $e$, simulate until all earlier entries known from the preceding answers have appeared. If $e$ has already appeared, the answer is positive. Otherwise continue until it appears or $M_e$ is active. In the latter case no higher-priority task will ever discard this marker. Its marked map survives to the limit exactly when $e$ never enters, by Section 3. The domino oracle tests that map, which gives the required answer. This proves the reverse degree bound.

The undecidable examples still have a periodic configuration in every nonempty SFT. The obstacle to ordinary decision is distinguishing which candidate quotient maps persist. These groups are infinitely presented. Indeed a finite presentation of the limit would make the increasing sequence of kernels stabilize, whereas each stage is virtually free by [Li, Lemma 4](https://hexagonmath.org/pdf/2612.07733v1#page=5) and the limit has unbounded finite subgroups. The argument concerns unseeded domino problems.

## 6. Subgroup separability and translated satisfiability

Write $\mathrm{FQ}$ for the problem of deciding if a specified assignment of the generators to a generating tuple of a finite group defines a quotient, as in [Rauzy](https://arxiv.org/abs/2002.02541). Write $\mathrm{SM}$ for uniform membership in finitely generated subgroups, with both the subgroup generators and the target word supplied as input.

**Corollary.** Every group constructed above is subgroup separable. For any such group and any fixed $k\ge2$,
$$
 \mathrm{SM}\equiv_T k\text{-}\mathrm{SAT}
 \equiv_T\mathrm{WP}\oplus\mathrm{FQ}
 \equiv_T\mathrm{DP}\equiv_T A\oplus B .
$$
The choices of alternating degrees can further ensure $\mathrm{FQ}\equiv_T A\oplus B$ on its own. Here satisfiability means [Bitar's Definition 23](https://arxiv.org/pdf/2312.08911#page=12). The input gives generators of a subgroup $U$ and a finite conjunction of clauses with $k$ literals per clause, indexed by group words. One assignment on $G$ must satisfy every left translate by every $u\in U$ simultaneously.

**Proof.** For subgroup separability, let $w\notin U$. Impose the binary SFT rules $x(gs)=x(g)$ for generators $s$ of $U$. Place independent uniform bits on the left cosets $gU$ and copy the bit to all positions in the coset. This law is invariant under left shifts. The probability of $x(1)\ne x(w)$ is $1/2$. By the marginal theorem at least one periodic configuration has this disagreement, after a shift if necessary. It factors through a finite quotient in which the image of $w$ lies outside the image of $U$, since every legal coloring is constant along the right multiplications by $U$. This is subgroup separability.

The following reductions work for any finitely generated subgroup separable group in which every nonempty SFT has a periodic point.

* By Section 5, $\mathrm{WP}\oplus\mathrm{FQ}\le_T\mathrm{DP}$. Conversely, run the finite obstruction search with the word oracle in parallel with a search for a legal coloring of a marked finite quotient using the quotient oracle. One search succeeds.
* The word problem is membership in the trivial subgroup. Also $\mathrm{FQ}\le_T\mathrm{SM}$. Write $G=F/R$ with $F$ free on the marks, and write the proposed finite quotient as $F/L$. Find generators for $L$ using a word $t_p$ for each element $p$ of the finite group, with $t_1=1$. Take all $t_p s t_{p\bar s}^{-1}$ for signed generators $s$ of image $\bar s$. These generate by telescoping along words. The marked map descends exactly if $R\subseteq L$, or equivalently if no $t_p$ with $p\ne1$ belongs to $LR$. Test this by membership in the image of $L$ in $G$.
* In the opposite direction membership in $U$ can be recognized by searching for an expression in its generators and checking with $\mathrm{WP}$. Nonmembership can be recognized by searching with $\mathrm{FQ}$ for a separating finite quotient. Hence $\mathrm{SM}\le_T\mathrm{WP}\oplus\mathrm{FQ}$.

For the last equivalence use the following versions of [Bitar's Lemmas 24 and 25](https://arxiv.org/pdf/2312.08911#page=13). Demand a false bit at $1$ and a true bit at $w$, under all translates by $U$. The two sets of variables $U$ and $Uw$ are disjoint precisely when $w\notin U$. To express a literal $\ell$ at width two use $(\ell\vee z)\wedge(\ell\vee\neg z)$. Repeating the replacement on each clause with both signs of another variable gives any fixed width. These equivalences are propositional identities even when variables coincide. This proves $\mathrm{SM}\le_T k\text{-}\mathrm{SAT}$.

For the upper bound give each $g\in G$ a vector of bits, one per literal occurrence, storing unsigned values that satisfy the finite template when the indicated signs are applied. For offsets $v,w$ of two occurrences, ask $\mathrm{SM}$ whether $vw^{-1}\in U$. Only for affirmative answers require the $v$ entry at $g$ to agree with the $w$ entry at $gvw^{-1}$. This is an SFT. Restricting to $g\in U$ gives a consistent assignment on all translated variables, because $gv=g'w$ with $g,g'\in U$ forces $g'=gvw^{-1}$. Extend arbitrarily to unused variables. Conversely a satisfying assignment gives vectors on $U$, and the vectors extend to $G$ by copying the vector at $u$ to $ru$ for each fixed left coset representative $r$. Right multiplication by $vw^{-1}\in U$ stays in that left coset. Thus $k\text{-}\mathrm{SAT}\le_T\mathrm{SM}\oplus\mathrm{DP}$ as needed.

Finally at each step choose **both** candidate alternating orders larger than the product of all the other retained orders for that step, in addition to the requirements of Section 4. The two candidate bases surject onto their respective distinct nonabelian simple alternating groups with kernels of order at most that product. Neither base can surject onto the other candidate's simple group, by the small-kernel argument of Section 3. Given the preceding bits of $A$, search with $\mathrm{FQ}$ through the marked finite quotients until the subgroup generated by the images of $a_0,\ldots,a_{s+1}$ has one of the two candidate base tables up to isomorphism. Residual finiteness gives a finite quotient injective on the entire actual finite base by taking a diagonal image separating all distinct pairs. The other table cannot occur since this would give a surjection of the actual base onto the other simple group. This recovers $A(s)$ from $\mathrm{FQ}$ alone. The degree identity follows from $\mathrm{WP}\equiv_T A$ and the preceding reductions.

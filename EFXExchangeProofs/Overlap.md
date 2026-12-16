# Arbitrarily overlapping exceptional goods

The [exchange lemma](Triples.md) gives a population bound even when any number of agents mark the same good. The proof counts how much extra weight appears when a departing singleton was marked by several people who survive. The only tight case involves a single shared mark.

**Theorem.** Let $k\ge5$ and $r\ge2$ be integers. There are $n$ agents with nonnegative additive valuations and $n+k$ indivisible goods. In each row $i$, mark the $r_i\le r$ most valuable goods, breaking ties arbitrarily. Suppose any two distinct unmarked goods in that row are together worth at least any one unmarked good. No restriction is imposed on the overlap of marked sets. If
$$
 2^r\sum_i 2^{-r_i}\ \ge\ (2^r-1)(k-2)+1,
$$
there is a complete EFX allocation with bundles of size at most three. Every one-good deletion counts, even at zero value.

For two unrestricted top values per agent this gives $n\ge3k-5$. For example, ten agents suffice for five extra goods. The remaining values in each row may lie anywhere within a factor of two of one another, or more generally may satisfy the pair test directly.

## Accounting for shared marks

Put $D=2^r$ and $W=\sum_i 2^{-r_i}$. Begin with the collision procedure of [Corollary 3](Triples.md). A person with $s$ marked goods still present has weight $2^{-s}$. Each person with a remaining mark claims her favorite remaining marked good. When two claims coincide, send away a lighter of those two agents with the good as a singleton. The other claimant's weight doubles and pays for the loss. Any additional increase is a surplus. Stop when the claims are distinct.

Let $q$ agents survive and let $z$ of them have no claim. Denote their group of $z$ agents by $Z$. Each mark of an agent in $Z$ lies on a departed good. For each departed good $a$ let $c_a$ count the agents in $Z$ who marked it. Define
$$
 E=\sum_a\max(0,c_a-1).
$$
When $a$ left, at most one of these $c_a$ people was the claimant whose weight increase paid for the departure. Each other such person gained at least $1/D$. Even a person who claimed a different good gained this amount if she marked $a$. Summing, and bounding the final weight of every surviving claimant by one half, gives
$$
 W+E/D\ \le\ (q+z)/2.
$$

If $q\ge k$, reduce to $k$ survivors by sending claimants away with their distinct claims first, then choosing favorite singletons if needed. Apply Lemma 2 of the linked note with the survivors as $V$ and $U$ empty. All departing agents covered every good left when they departed. From now on suppose $q<k$ and put $t=k-q$. We need $t$ triple recipients.

We can retain at least $z-E$ people in $Z$ with pairwise disjoint marked sets. For each good with positive $c_a$, discard all but one of its markers in $Z$ and take the union of the discarded sets. At most $E$ people are discarded. Whenever $z-E\ge t$, Lemma 2 applies using any $t$ retained agents as $U$.

## When the count suffices

If $q=k-1$ then $t=1$ and it suffices that $z>0$. Indeed,
$$
 z\ge 2W-q\ge(k-3)(1-2/D)>0.
$$

If $q\le k-3$, the weight inequality gives
$$
 z-E-t\ \ge\ DW-k-(D-2)q+(D/2-1)(q-z)
 \ \ge\ (D-2)(k-2-q)-1\ \ge\ 0.
$$

For $q=k-2$ we have $t=2$ and
$$
 E\le q-1-(D/2)(q-z).
$$
If $z<q$ this is at most $z-2$ because $D\ge4$. If $z=q$ and some two survivors have disjoint marked sets, take them. This leaves only $z=q=k-2\ge3$ with every two survivors sharing a mark and $E\le q-1$.

## The tight case

Make a bipartite graph on the $q$ survivors and the departed goods marked by at least two of them, with edges for marks. Let $b$ be the number of good vertices. The graph is connected since every pair of survivors shares a good. It has $q+b$ vertices and $E+b\le q+b-1$ edges, hence is a tree. Any two survivors have distance two. Fix two of them and their common good $a$. Every other survivor must also be adjacent to $a$, by uniqueness of paths in the tree. No other good can be shared. Thus all marks except $a$ are private among the survivors.

Start the exchange procedure of Lemma 2 with the departed agents as $S$. Keep all $q$ survivors available for two future triples. None needs a reservation. As long as an operation leaves the exposed set unchanged, all these survivors remain available. If no pair is wanted, choose any two as triple recipients and complete the draft in that proof. Disjointness of marks is used only in handling a newly exposed good.

Consider the first operation leaving a singleton good $h$ separate after all exchanges among the assigned agents. The number of assigned pairs has just risen to one.

* If $h\ne a$, at most one survivor marks it. Expose it, reserving it for that survivor if present. We now need just one triple recipient, and may choose any survivor without a reservation. This gives all the invariants of Lemma 2, including disjointness for a one-person $U$.
* If $h=a$, keep $a$ aside, unassigned. Every agent in $S$ covers it individually. All other exposed goods are ordinary to every survivor. Continue letting $S$ agents take strictly preferred free pairs **excluding** $a$, with the same singleton exchanges. As before the process is finite. Stop at the next increase in the number of assigned pairs or when no such pair is wanted.

If another increase occurs, the newly released good $b$ differs from $a$ and is marked by at most one survivor. Give $a$ as a singleton to a survivor who does not mark $b$ and move her to $S$. She covers every exposed good, including $b$. If someone marks $b$, reserve it for her. We now have $q-1$ survivors, two assigned pairs and a need for $k-(q-1)-2=1$ triple. At least one remaining survivor has no reservation. All the invariants of Lemma 2 hold, so its proof finishes the allocation even if $a$ is released again.

## Finishing when the shared good stays aside

The remaining case has one assigned pair and $q$ survivors. There are $2q$ free ordinary goods and $a$. Each agent in $S$ covers $a$, every ordinary singleton and every free ordinary pair. Every survivor ranks $a$ weakly above all exposed ordinary goods, including the goods in the assigned pair. We need an allocation for the survivors in which no triple contains $a$.

Offer $q-3$ survivors in succession their favorite available ordinary pair, provided they value it at least as highly as $a$. At the first refusal, give that agent $a$ alone. Complete a total of $q-3$ ordinary pairs by sequential favorite choices without a threshold. Two agents remain for six goods. Have each take one favorite in turn, then give each two more goods arbitrarily. Each covers any two goods of the other triple by her first pick and the pair test. The singleton recipient covers every triple remainder because all those goods were available at her refusal.

If nobody refuses, there are three agents and six ordinary goods left along with $a$. For each remaining agent write $w_1\ge\cdots\ge w_6$ for her ordered ordinary values.

* If some agent values $a$ at least at $w_1+w_3$, give her $a$ alone. Give each of the others one of her top two goods, letting the first recipient choose between them. Let the second recipient pick a favorite of the remaining four, and the first recipient pick next. Give each one of the last two goods. Each covers every two goods of the other triple. The first recipient covers the other's top-class pick with her own, and can cover either later pick with her two other goods. For a comparison with two later picks, her second pick might have come after one of them, but came before the last pick. The second recipient's pick from the four covers either later pick of the first recipient. In each comparison the unused two goods cover the other retained good by the pair test. No triple contains both of the singleton owner's top two goods.
* Otherwise choose one agent to receive $a$. A second agent takes her best two ordinary goods. The third takes one favorite, then the owner of $a$ takes one favorite, then the third receives the last two goods. The second agent covers $a$ by her first two picks. The third covers it because her first pick is worth at least $w_3$ and her final pair covers $w_1$ in her own row. The owner of $a$ covers any two goods of the triple because her ordinary choice preceded its last two goods and $a$ covers any single good. The ordinary pair was chosen before the triple.

In all cases, previously chosen ordinary pairs cover any two goods in a later triple. If $a$ is paired, each earlier pair was accepted under the threshold. Every survivor covers every ordinary singleton by the pair test or by holding $a$. The agents in $S$ meet all comparisons because any triple remainder is an ordinary pair from the free goods. This completes the proof.

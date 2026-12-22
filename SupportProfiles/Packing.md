# When do two packing laws agree on every sufficiently stocked inventory?

Equality of capacities in the interior can conceal an arbitrary monotone Boolean function on the faces. We prove this with consumable recipes of sizes two through four. We also give an exact finite threshold test and determine the worst possible uniform threshold in the construction.

Take a finite set of $d$ types. An inventory is $x\in\mathbb N^d$, with zero allowed. Every double $2e_i$ is a recipe. Additional recipes are indicators of subsets of size at least two, called mixed recipes. Each use consumes its recipe and produces one unit. Write $C_F(x)$ for the maximum number of uses in family $F$, with unused stock allowed. For a set $S$ of types, say $F$ dominates $G$ along $S$ if for some integer $b\ge0$,

$$
C_F(x)\ge C_G(x)\qquad\text{whenever }x_i\ge b\text{ for every }i\in S.
$$

There are no restrictions outside $S$. Equality along $S$ means domination both ways.

## 1. Independent remainders

For a subfamily $A$ of mixed recipes write $v_A=\sum_{a\in A}a$ and $w(A)=\sum_{a\in A}(|a|-2)$, with $|\cdot|$ the coordinate sum. Let $[z]$ denote the binary residue vector. Then

$$
|x|-2C_F(x)=\min_{v_A\le x}\{w(A)+|[x-v_A]|\},
$$

where only subfamilies independent over $\mathbb F_2$ need be considered.

**Proof.** Among optimal packings minimize mixed uses. A nonempty submultiset of mixed uses summing to zero modulo two can be replaced on exactly its stock by doubles. Their number is at least the number removed, a contradiction. Thus repetitions disappear and the remaining vectors are independent. Filling by doubles gives the formula, since every eligible choice is feasible. In particular $v_A\le d\mathbf1$. ∎

## 2. A transfer test on individual recipes

For an inventory $z$ define

$$
D_{F,S}(z)=\min_{(v_A)_{S^c}\le z_{S^c}}
\{w(A)+|[z-v_A]|\}
$$

over the same independent choices in $F$. Domination along $S$ holds exactly when

$$
D_{F,S}(g)\le |g|-2
$$

for each mixed recipe $g$ of $G$. When true, the common threshold $d$ suffices.

**Proof.** Adding a sufficiently large even amount on each coordinate of $S$ to $z$ makes the first formula equal to $D_{F,S}(z)$. This holds as soon as the resulting coordinates there reach $d$. In particular the test is necessary by taking one use of $g$ and using all added pairs.

The function $D_{F,S}$ is subadditive. Add the same sufficiently large even padding to each summand, concatenate optimal packings, and use the sum of the paddings for their sum. A double costs zero in this function and unused stock $u$ costs at most $|u|$. Apply subadditivity to every use and the unused stock in a $G$-optimal packing of $x$. The tests imply $D_{F,S}(x)\le |x|-2C_G(x)$. Once the coordinates in $S$ reach $d$, the left side is exactly the deficit for $F$. ∎

## 3. Stability under shared extensions

Domination along $S$ is equivalent to domination along $S$ after every common extension by new types and mixed recipes, with the same threshold $d$ from the original system in the forward direction if the original tests hold and the extension uses no type in $S$.

**Proof.** Under unrestricted extensions the original tests still hold by using the original choices, and each new recipe passes its own test. Apply §2 with the enlarged dimension. When new recipes avoid $S$, retain their uses and all new-type doubles from an optimal extended $G$ packing. The original stock left over still meets the original threshold on $S$, so the old packing can be replaced without loss by §2. The empty extension gives the converse. ∎

## 4. Exact thresholds with competing demands

Choose a finite auxiliary set $J$ and $m$ subsets $E_i\subseteq J$, possibly empty. For each $i$ create two private pairs of distinct types $L_i,R_i$, disjoint across all pairs and from $J$. A half means one of these pairs. In $F$ allow all triples consisting of a half of block $i$ and one member of $E_i$. In $G$ add the quartets $L_i\cup R_i$. Both systems include all doubles.

For lower bounds $b\in\mathbb N^J$ the two capacities agree on all inventories with auxiliary stock at least $b$ exactly under the following test.

* Select any blocks $Q$ and any subset $H$ of the halves outside $Q$. Assign each half in $H$ to one allowed auxiliary, with load vector $l$.
* Choose any binary vector $r$ on $J$. Let $p_j$ be the least integer at least $\max(b_j,l_j+r_j)$ congruent to $l_j+r_j$ modulo two.
* Among the halves in $H$ and both halves of every block in $Q$, assign a subset to allowed auxiliaries with loads $l'\le p$. It must be possible to do this with the number of omitted halves plus $|[p-l']|$ at most $|r|$. Reassignments are allowed.

**Proof.** Stock exactly one of each private type in the indicated halves, zero elsewhere on private types, and $p$ on auxiliaries. The indicated $G$ packing gives $|Q|+|H|+(|p|-|l|-|r|)/2$ units. In $F$ private doubles are impossible. For $t$ triples with loads $l'$ the best count after filling with doubles is $(|p|+t-|[p-l']|)/2$. Matching or exceeding the indicated count requires $2|Q|+|H|-t+|[p-l']|\le |r|$, exactly the test.

Conversely, among optimal $G$ packings minimize the total number of triples and quartets. Two uses involving the same half can be replaced by two private doubles on that half, returning their other ingredients to unused stock. Hence the packing selects $Q,H,l$ as above. For actual auxiliary stock $y$ take $r=[y-l]$. Then $y-p$ is nonnegative and even. Keep every original private double. On the private stock reserved for triples and quartets and auxiliary stock $p$, the test supplies an $F$ packing matching or exceeding the indicated count by the preceding calculation. Restore the pairs of $y-p$ as doubles. This gives at least the original output, proving equality. ∎

## 5. Every monotone Boolean function occurs

For the systems of §4, equality along $S$ holds precisely when $S$ meets every $E_i$, even when $S$ can contain private types. For $m\ge1$ the uniform threshold $2m-1$ suffices and is best possible in general.

**Proof.** If every block has an allowed auxiliary in $S$, normalize an optimal packing as in §4. Plan to replace each quartet by two triples using a single such auxiliary. Total planned load including existing triples is at most $2m$. If feasible, each added pair of triples takes one quartet and one auxiliary double out of the packing, preserving output.

The only possible overflow has all $2m$ triples planned at one auxiliary with stock $2m-1$. If there were $q$ quartets then $q\ge1$ and the original count apart from private doubles and unrelated auxiliary doubles was $q+(2m-2q)+(q-1)=2m-1$. Omit one planned triple to match this count.

If $E_i$ misses $S$, give one unit to each private type of block $i$, zero elsewhere, then add arbitrarily many pairs on $S$. In $G$ the deficit is at most two. In $F$ no triple can touch those four odd coordinates, so the deficit is at least four. This separates the capacities at every threshold.

For sharpness take $m$ identical singleton clauses and pad only their common auxiliary. Give each private type one unit and the auxiliary $2m-2$ units. In $G$ take all quartets and $m-1$ doubles, giving $2m-1$ units. In $F$ every available use requires the auxiliary, so at most $2m-2$ units are possible.

Finally, for any increasing Boolean function on subsets of $J$, take the complements of its maximal false sets as the clauses $E_i$. A set hits every clause exactly when it is true. An empty clause gives constant false and no clauses give constant true. Thus the entire Boolean function is recovered by asking where two capacity functions eventually coincide. In particular the least number of auxiliary types that must receive a uniform guarantee equals the minimum hitting set size of the prescribed clauses. ∎

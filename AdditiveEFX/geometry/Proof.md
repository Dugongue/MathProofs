# Complete EFX from an abundant good of mixed support without an angular parameter

## Statement and context

There are $n$ agents, $t$ types of goods and arbitrary finite stocks. Utilities are nonnegative and additive. EFX means that observer $i$ weakly prefers her bundle to any other after **any** single deletion there, even a deletion of value zero to $i$. EF denotes the comparison with no deletion.

**Theorem.** Normalize each nonzero row to maximum one. Suppose some agents value type $c$ positively and some value it at zero. Write $B=\lceil 1/\eta\rceil$ for the reciprocal of the smallest positive entry rounded up. A polynomial $M(n,t,B)$ given below guarantees complete EFX whenever the stock of $c$ is at least $M$, independently of all other stocks. There is no restriction on nonzero differences or angles between distinct preferences.

This answers the **angular dependence** part of Question 1 at the end of [Xuyang Peng, *Which Goods Must Be Abundant to Guarantee Fair Division?*](https://hexagonmath.org/pdf/2612.00534v1) if the argument below holds. That preprint already proves sufficiency with an angular parameter. We trade larger polynomial factors for uniformity. We use the two inventory regimes, cheapest-good exchanges and population separation from Appendix D and adapt the signed trades of Lemma C.3. We give the entire construction, independently of the validity of any other theorem in that preprint.

Two changes are crucial. First, a payment at each observer's own minimum positive price can be implemented by **subtracting** goods from common reserves. The owner gets the stated value and every other observer with the same support sees at most that value in their own units. Second, when no one can absorb arbitrary remainders, assign binary remainders by highest bids, even out the resulting scores with a nearly cheapest type and correct the small price errors by balanced trades. This requires separating only coarse price categories.

If an agent values nothing, the following elementary argument suffices. Start all other agents empty. While someone strictly prefers the unassigned pool to their bundle, choose an inclusion-minimal subset strictly preferred by someone and give it to such an agent, returning the old bundle to the pool. All deletions are safe by minimality. Own values never decrease and their sum strictly increases through a finite set. Give the terminal pool to the indifferent agent. This also explains the partial-allocation device in [Chaudhury et al., *A Little Charity Guarantees Almost Envy-Freeness*](https://livrepository.liverpool.ac.uk/3122364/1/sicomp21EFX.pdf). Henceforth all rows are nonzero.

## 1. Tools on a set of available types

Let $J$ be a set of available types and $S_i$ the support of agent $i$ restricted to $J$. An active agent has $S_i\ne\varnothing$. For such an agent put $h_i=\min_{z\in S_i}v_i(z)$ and choose a minimizer $a_i$. Values on the support lie in $[1/B,1]$. All margins below are in maximum-one row units unless stated otherwise.

A **menu** is a common finite list of vectors. Each agent takes a favorite independently. This is weak EF. We may translate every vector by the same vector and discard coordinates zero to the recipient after making counts nonnegative. The observer's own comparison cannot deteriorate. We add such allocations componentwise. Margins add, and a new deletion from an added bundle must be checked separately.

### Payments with a common reserve

For an integer $k_i\in[0,B]$ give agent $i$ the vector

$$
T_i(k_i)=B{\bf 1}_{S_i}-(B-k_i)e_{a_i}.
$$

For two members of the same support, observer $i$ values $T_j(k_j)$ at most at $C_i+k_j h_i$, where $C_i=B\sum_{z\in S_i}v_i(z)-Bh_i\ge0$. Equality holds on her own award. Thus within this support a virtual token is worth $h_i$ to observer $i$. Every actual payment good is worth at least that much to her. For **any** active observer $i$ the value of another payment minus her own is at most $B$ since the other payment is coordinatewise at most $B$ and her own omits at most $B$ copies of one supported type from the common upper bound.

### Separating supports

Given a positive integer $R$, let $L=BR$ and $Q=B(L+R)$. For every $z\in J$ offer $Q$ copies of $z$ or $L$ copies of any one type in $J$. An active valuer of $z$ prefers the first by at least $R$, an active nonvaluer prefers a second option by at least $R$. Summing the menus gives weak EF with margin $R$ between different active supports, at cost at most $tQ$ per agent per coordinate.

### Separating sets of nearly cheapest types

Put $\epsilon=1/(64t)$ and $H=64t(nt+1)$. In $[1,1+\epsilon]$ take the midpoint $\theta$ of a largest gap between consecutive entries of the sorted list consisting of the endpoints and all active ratios $v_i(z)/h_i$ in that interval. The distance to every such ratio (also those outside the interval) is at least $1/(2H)$. Define

$$
N_i=\{z\in S_i:v_i(z)/h_i<\theta\}.
$$

For each distinct active support $S$ and $z\in S$ offer the signed options $-D e_z$ and $-E e_y$ for any $y\in S$, where $D=2H(BR+1)$ and $E=\lceil D\theta\rceil\le2D$. Let **every active agent** choose from these menus, regardless of her support. Translate by $2D$ on every coordinate and discard owner-zero goods. For an agent with support $S$ the best second option costs $Eh_i$. The difference in cost from the first is at least $(D/(2H)-1)h_i\ge R$ with the appropriate sign. All other menus are weak EF. Total per-coordinate cost per agent is at most $2ntD$.

Together these menus separate any two active agents with different $(S_i,N_i)$ by margin $R$. Use the bound

$$
W=tQ+2ntD
$$

per agent per coordinate even when only the support menus are used. All goods held from the menus are positive to their owner.


## 2. Settling arbitrary remainders when everyone is active

Consider a class with common $(S,N)$, size $s$. A type $b\in N$ is used for accounting. For each $z\in S$ suppose the class receives $sK+u_z$ copies with $0\le u_z\le n$ and

$$
K=tB+6t+2,\qquad V=K+n+tB+6t+2.
$$

**Claim.** Each member can receive at most $V$ copies per coordinate, with observer $i$'s envy toward every member at most $h_i$.

Write $p_{iz}=v_i(z)/v_i(b)$, so $p_{ib}=1$ and $p_{iz}\le B$. For each $z\ne b$ distribute the common integer quotient equally, then give the residue to distinct members with highest $p_{iz}$. Take a cutoff $\pi_z$ between winning and losing bids, using the maximum bid for zero residue. If $r_{iz}$ is the binary award, then

$$
p_{iz}(r_{jz}-r_{iz})\le\pi_z(r_{jz}-r_{iz}).
$$

Start scores at $\sum_{z\ne b}\pi_z r_{iz}\in[0,tB]$. Distribute all $sK+u_b$ copies of $b$ one by one to a lowest score, increasing that score by one. After raising everyone to at least the initial maximum (at most $stB$ steps), the spread is at most one and stays so. For the resulting scores $x_i$, each count of $b$ differs from its mean by at most $tB+1$. Envy in $b$ units is at most $x_j-x_i$.

To account for goods cheaper than $b$, write $d_{iz}=p_{iz}-1$ for $z\in N\setminus\{b\}$ and $e_i=\sum_z |d_{iz}|\le t\epsilon=1/64$. Every supported price is at least $1-e_i$ since a cheapest type lies in $N$. Use the following balanced form of the low-score trades in Peng's Lemma C.3. A member is low if $x_i\le\min_j x_j+1/4$. For each of these coordinates set $l_{iz}=2\operatorname{sgn}(d_{iz})$ for low members and zero otherwise. Subtract the ceiling of the column mean from every entry, and add one to as many distinct entries as needed to restore sum zero. This gives signed integers $m_{iz}$ of magnitude at most five. Trade $m_{iz}$ copies of $b$ for $m_{iz}$ of $z$, interpreting negative amounts in reverse. These trades conserve each type. The bounds on original holdings and $K$ leave all counts nonnegative, with final counts at most $V$.

The change in $i$'s envy toward $j$ is $\sum_z d_{iz}(m_{jz}-m_{iz})$. It is at most $5e_i$ in general, and at most $-e_i$ if $i$ is low and $j$ is high, by the gain $2e_i$ and a binary rounding difference at most $e_i$. In that case the new envy is at most $1-e_i$. In every other case the previous score difference is at most $3/4$, and $3/4+5e_i\le 1-e_i$. Thus envy is at most $\min_{z\in S}p_{iz}$ in these units, proving the claim. Any weak EF additions within the class supported on $S$ preserve this deletion guarantee.

## 3. Stocks and the two regimes

Let $P$ be the $p$ positive valuers of $c$ and $Z$ the $q$ others. Both are nonempty. The following deliberately loose integers suffice, with $W$ from Section 1 evaluated at the indicated $R$.

$$
\begin{aligned}
R&=tV+2B+4,\qquad Y=n+2B+2,\\
A&=n(2W+2B+V+Y+2)+n,\\
U&=tA,\quad F_0=BU,\quad X=t(A+n)+nF_0,\\
G&=X+F_0+tA+n,\qquad M=A+2nBG.
\end{aligned}
$$

Let $k_z$ be the inventories with $k_c\ge M$. Initially keep $J_0=\{z:k_z\ge A\}$. For each $z\in J_0$ other than $c$ put $l_z=\lfloor(k_z-A)/q\rfloor$.

* **Regime I.** Each agent in $Z$ has $\sum_{z:v_i(z)>0}l_z\ge F_0$ over the indicated noncoin coordinates. Take $J=J_0$. Each such agent independently chooses a favorite bundle of at most $F_0$ goods bounded coordinatewise by $l_z$, using only goods positive to herself. This is a common menu after deleting owner-zero coordinates. All choose $F_0$ goods, so they are active and their awards are weak EF and worth at least $U$. The remaining stock on each kept type is at least $A$. Put all goods outside $J$ in a pool $F$, of size at most $U$. Nobody in $Z$ envies $F$.
* **Regime II.** Some $i_0\in Z$ fails that inequality. Delete from $J_0$ all coordinates positive to $i_0$ to form $J$. Now $i_0$ is inactive, and $c\in J$. The total outside stock is at most $X$, since each removed coordinate costs at most $A+q-1+q l_z$, with sum of the corresponding $l_z$ below $F_0$. Apply Section 4 to allocate part of that outside stock to $Z$, leaving an unenvied pool $F$.

In both regimes $|F|\le X$. All activities and supports from now on refer to $J$.


## 4. Outside exchange in Regime II

Give each active member of $Z$ one virtual token, initially no outside goods. Inactive members have empty bundles. Initially the pool contains all outside goods. Active $i$ counts each own token at $h_i$. Whenever some member prefers the pool to her current award, choose an inclusion-minimal subset of the current outside pool $D'$ that someone strictly prefers. Every proper subset is weakly dominated by every member's current own award in their own valuation.

If an inactive agent strictly prefers $D'$, give it to one such agent. Otherwise choose an active demander $i$ and remove any one good $g$ from $D'$. The remainder together with $B$ tokens improves $i$ since $Bh_i\ge1$. Within this augmented multiset choose an inclusion-minimal subset improving **some** member with the same support as $i$, using each observer's own token price. Give it to such a member. It contains between one and $B$ tokens, since the outside part alone was unenvied. In either case leave unused outside goods in the pool, return the recipient's old outside goods to the pool and cancel her old tokens.

Own utilities never decrease and their sum strictly increases in a finite state space. At termination everyone in $Z$ weakly dominates the pool $F$. Within each active support, deleting any outside good or one token from another member's award leaves it unenvied by minimality and monotonicity of own values. Each active member holds at least one token, so the outside part of her award alone is unenvied even by **other** supports, as it came from a proper subset of $D'$ or is empty. Every inactive award is safe for all observers in $Z$ after any one deletion.

Implement the active awards by $T_i(k_i)$ of Section 1. This only increases own values. Within a support the common $C_i$ cancels, and any deletion of a payment good substitutes for a token deletion. The same holds for future deletions of supported goods after weak EF additions within the support. Across different active supports the envy is at most $B$, using the earlier bound on the outside part and $C_i\ge0$ (another payment is worth at most $C_i+B$). Inactive agents ignore all of $J$, hence have no envy toward active awards. Active agents can envy an inactive award by at most one and every deletion from that award is safe.

## 5. Giving the pool to the positive valuers

For $i\in P$ put
$$
d=\left\lfloor\max_{i\in P}\frac{v_i(F)}{v_i(c)}\right\rfloor,\qquad
r_i=\frac{v_i(F)-d v_i(c)}{h_i}.
$$

Here $0\le d\le BX$ and $0\le \max_i r_i\le B$. Choose a maximizer $w$ of $r_i$. Give $F$ to $w$, and $d$ copies of $c$ to every other member. Implement zero tokens for $w$ and $\lceil r_w\rceil$ tokens for each other member via Section 1, including the reserve even for $w$.

Within a support, nonwinners do not envy anyone since their virtual charge covers $r_i$ and they get identical token counts. If the winner compares to a nonwinner of her support her envy is less than $h_w$. All nonwinner goods are supported there, so every deletion is safe. Across supports initial envy from the pool versus the $d$ copies is at most one, and the payment vectors add at most $B$. Add support separation menus of margin $R$ within $P$. This gives strict EF across supports, preserving all same-support bounds.

For every $z\in J$ other than $c$, give each agent in $Z$ who values it as many copies as the largest number held by any member of $P$ from the menus and payments on this coordinate. These covers are weak EF in $Z$ and supported by their recipients. All of $Z$ now weakly prefer their own bundles to every bundle in $P$, since they already dominate $F$ and ignore $c$. Further additions to $Z$ only help these comparisons.


## 6. Finishing the zero valuers

Among active members of $Z$ add the menus of Section 1, separating $(S,N)$ in Regime I and supports in Regime II. These give strict EF across the separated classes, with at least $R-B$ margin. Inactive members receive none. We now prepare the remaining noncoin stocks in $J$ so they can be distributed in full rounds among **all** positive valuers of each type. For $z\ne c$ in $J$ write $d_z$ for that number and $q_z$ for the number in $Z$. Types with $d_z=0$ are set aside entirely until the end.

**Regime I.** For $q_z>0$ budget $K$ copies per positive valuer in $Z$ and an extra $u_z\in[0,d_z-1]$ so the unused stock becomes divisible by $d_z$. Designate any class valuing $z$ to take the extra amount. Apply Section 2 to each class with its designated extras (zero on its remaining support). Across classes the loss is at most $tV$, covered by the margins. Within classes all earlier awards were weak EF and used only supported goods, so all deletion tests hold. Set aside any tails modulo $d_z$ on types with $q_z=0$. Everyone in $Z$ ignores these tails.

**Regime II.** Among inactive members of $Z$ rotate bundles along cycles of strict envy until no such cycle remains. Own utilities never decrease, and the same bundles are still tested, so all previous deletion guarantees hold. Choose an inactive member unenvied by other inactive members. For each $z\in J\setminus\{c\}$ with $d_z>0$ give $Y$ copies to every member of $Z$ valuing it and the tail modulo $d_z$ of the remaining stock to this chosen inactive member. The common positive awards are weak EF among the active agents. Against the chosen inactive member each active agent gains at least $(Y-n)/B>1$ on some supported coordinate and loses nothing on the others. Thus even the augmented inactive bundle is unenvied. The other inactive bundles are unchanged as a collection apart from the rotation, and still safe after deletion. Inactive observers ignore all additions.

## 7. Accounting and completion

Set-aside globally valueless goods play no role in the bounded stock totals. The total charge per kept coordinate beyond the initial Regime I choices and excluding the $d$ coin awards is at most $A$ so far, including the set-aside tails with positive demand. Indeed, each agent uses at most $B+W$ for payments and menus, at most $B+W$ for covers, and at most $V+Y$ for the remainder steps plus a total tail of fewer than $n$ per coordinate. This verifies feasibility even when every kept type has stock exactly $A$ before the separate coin budget.

Give each member of $P$ another $BG$ coins. Together with the $d$ awards this uses at most $2nBG$ coins beyond the common budget. Now distribute the remaining stocks of positive demand in full rounds to all positive valuers on each type, leaving only the reserved noncoin tails in Regime I and fewer than $p$ excess coins. These rounds are weak EF. Within a support class each addition is supported and the previous bounds apply to deletions from it. Inactive members receive none. Between populations the comparisons from $Z$ to $P$ stay EF. Each observer in $P$ receives value at least $G$ from the special coin award, enough to cover **every** bounded bundle of $Z$, even including the tails. Indeed all outside goods count at most $X$, the initial choice costs at most $F_0$ per person, the other bounded noncoin stocks cost at most $tA$ in total, and there are fewer than $n$ excess coins. Full rounds were compared independently.

Finally rotate strict envy cycles in $Z$ to obtain an unenvied bundle there. This terminates since own values strictly increase on a cycle and the set of bundles is finite. Give it all remaining positive-demand tails including the excess coins. They are ignored by $Z$, and the comparison from $P$ holds for every old bundle so remains valid regardless of the rotation. All earlier deletion comparisons survive since tested bundles are only permuted and own values do not fall. If globally valueless goods were set aside, rotate strict envy cycles among all agents once more and give those goods to a globally unenvied bundle. This completes the proof.

The argument gives existence. No polynomial running time is claimed for the exchanges. In particular the stock polynomial may be very large. A type valued by everyone cannot supply the inactive population used to take excess coins. The argument does not imply existence at unrestricted stocks.


## 8. Reproduction

[Check.py](Check.py) constructs 300 allocations in each regime using exact rational arithmetic and type counts. It checks conservation, nonnegativity and every single-type deletion for every observer and recipient. Tests include close but unequal prices, varying supports, inactive awards and nonzero signed trades. The second regime tests use an agent who ignores all initially kept types, so the outside pool stays small enough for individual exchanges. This samples a subset of the cases covered by the proof.

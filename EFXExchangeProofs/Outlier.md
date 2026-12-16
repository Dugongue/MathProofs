# Complete EFX with one exceptional good

An exceptional good can be worth many times as much as any ordinary good. Giving its owner fewer ordinary goods helps the other agents, but how many turns should the owner miss? We choose the owner and the number of missed turns together. The key quantity is the average value of an initial set of goods per nonowner, measured separately by each agent.

## Setting and result

There are $n\ge 2$ agents with nonnegative additive valuations $v_i$, one exceptional good $x$, and a set $R$ of $r$ ordinary goods. Write $x_i=v_i(\{x\})$ and use $v_i(g)$ for the value of a single good. An allocation is complete if it assigns all goods. It is EFX if, for every pair of agents $i,j$ and every $g\in B_j$,

$$
v_i(B_i)\ge v_i(B_j\setminus\{g\}),
$$

where $B_i$ is the bundle held by $i$.

If $r<n$, give the goods to distinct agents. Otherwise put

$$
N=n-1,\qquad \ell_i=\min_{g\in R}v_i(g),\qquad
M_i=\max_{g\in R}v_i(g).
$$

**Theorem 1.** Suppose there is a set $T\subseteq R$ of $n-1$ goods such that every agent ranks each good of $T$ weakly below every good outside $T$, including $x$. Assume that the goods of $T$ can be listed in one order that is weakly decreasing in every agent's valuation. Suppose also that

$$
(3N-2)M_i\le (4N-2)\ell_i
\qquad\text{for every agent }i.
$$

Then a complete EFX allocation exists and can be constructed in polynomial time.

In particular, a factor of $4/3$ between the largest and smallest ordinary values in each row suffices for the numerical hypothesis, independently of the number of agents and the number of goods. The agents may disagree arbitrarily on the order of goods outside $T$. They need not rank $x$ first, and there is no upper bound on $x_i$. A common favorite and $n-1$ identical copies of a least preferred ordinary good satisfy the ranking hypothesis.

We also give a sufficient condition without any common ranking assumption in Theorem 2. Both are partial results on the [additive EFX problem](https://arxiv.org/abs/2608.08590).

## Allocating one class at a time

We use envy cycles and ordered choices as in [Biswas and Barman, *Fair Division Under Cardinality Constraints*](https://doi.org/10.24963/ijcai.2018/13). The following bound controls envy in units of value. It applies to any group of agents holding initial bundles, possibly empty.

**Lemma.** For each agent $i$ in the group fix $c_i\ge M_i-\ell_i$. Suppose

$$
v_i(B_j)-v_i(B_i)\le c_i
$$

for all agents $i,j$ in the group. We may allocate any number of disjoint classes of unassigned ordinary goods, each class of size equal to the group size, preserving these inequalities and giving each agent exactly one good from every class.

**Proof.** Draw an arc $i\to j$ when $i$ strictly prefers $B_j$ to $B_i$. On a directed cycle give each agent the next bundle. Each participant strictly improves. The set of bundles is unchanged, so the inequalities remain true. For a fixed collection of bundles each agent can strictly improve fewer times than there are bundles. Thus we reach an acyclic graph in polynomial time.

Visit the agents in topological order, each taking a favorite remaining good of the next class. If $i$ previously envied $j$, then $i$ chooses earlier and the gap cannot increase. Otherwise the new gap is at most $M_i-\ell_i$. This proves the bound. Rotating whole bundles preserves the one-per-class property already attained. Iterate over the classes. $\square$

## A choice of owner for a fixed initial set

For the rest of the proof assume $M_i\le 2\ell_i$ and $x_i\ge\ell_i$ for every $i$. These assumptions follow from the hypotheses of Theorem 1. Define

$$
b_i=\frac{N-1}{N}(M_i-\ell_i),\qquad
\tau_i=\ell_i-b_i,\qquad
A_i(D)=\frac{v_i(D)}{N}.
$$

Let $D$ contain $dN$ ordinary goods for some integer $d\ge0$. Fix an owner $h$ of $x$. Divide $D$ in decreasing order of value to $h$ into consecutive classes of size $N$. Starting from empty bundles, use the lemma on the $N$ nonowners with $c_i=M_i-\ell_i$. Write $P_j$ for the bundle of nonowner $j$ at this point.

Two bounds hold simultaneously.

* **From the owner's point of view**, each $P_j$ is worth at most $A_h(D)+b_h$. In each class the maximum exceeds the class average by at most $(N-1)/N$ times its range. The sum of the class ranges is at most $M_h-\ell_h$ because the classes occur consecutively in decreasing order. Sum the bounds and use the fact that $P_j$ contains one good from each class.
* **From a nonowner's point of view**, $v_i(P_i)\ge A_i(D)-b_i$. For the other $N-1$ bundles the value to $i$ exceeds $v_i(P_i)$ by at most $M_i-\ell_i$. Sum over all $N$ bundles and divide by $N$.

**Theorem 2.** Assume $M_i\le 2\ell_i$ and $x_i\ge\ell_i$. Suppose $|D|=dN$, the number of remaining ordinary goods is divisible by $n$, and some $h$ satisfies

$$
x_h\ge A_h(D)-\tau_h,\qquad
x_i\le A_i(D)+\tau_i\quad(i\ne h).
$$

Then a complete EFX allocation exists. Given $D$, the test and construction take polynomial time.

**Proof.** Give $h$ the singleton $x$ and use the bundles $P_j$ above. The owner envies any nonowner by at most $b_h+\tau_h=\ell_h$. Each nonowner $i$ envies the owner by at most $b_i+\tau_i=\ell_i$ and any other nonowner by at most $M_i-\ell_i\le\ell_i$. Now use the lemma with all $n$ agents and $c_i=\ell_i$ on arbitrary classes of size $n$ partitioning the remaining goods. Every good, including $x$, is worth at least $\ell_i$ to $i$. The resulting inequalities therefore imply EFX. $\square$

## Finding the initial set and assigning the last goods

We prove Theorem 1. Arrange the ordinary goods outside $T$ in any order, followed by $T$ in the common weakly decreasing order. Write $D_d$ for the first $dN$ goods, with $0\le d\le\lfloor r/N\rfloor$. The numerical hypothesis of Theorem 1 is equivalent to

$$
M_i\le 2\tau_i.
$$

In particular $\tau_i\ge\ell_i/2$, so $\tau_i\ge b_i$. Look for the smallest $d$ such that

$$
x_i\le A_i(D_d)+\tau_i\quad\text{for every }i.
$$

**If such a $d$ exists**, choose as $h$ any agent who failed the test at $d-1$, or any agent if $d=0$. For $d>0$ the average increased by at most $M_h$ when the last $N$ goods were added. Thus

$$
x_h>A_h(D_{d-1})+\tau_h
\ge A_h(D_d)-M_h+\tau_h
\ge A_h(D_d)-\tau_h.
$$

For $d=0$ the last inequality required of $x_h$ follows from nonnegativity. The construction of Theorem 2 can now proceed through every available full class of size $n$, in order. It leaves a suffix of $t<n$ ordinary goods, all in $T$. At this stage every envy gap for observer $i$ is at most $\ell_i$.

Eliminate envy cycles and give one remaining good to each of the **first** $t$ agents in topological order. A nonrecipient had no arc to a recipient, so she already covered the recipient's previous bundle. A recipient's own gain of at least $\ell_i$ covers her earlier envy of any bundle. From any augmented bundle, deleting any one good leaves value at most that of its previous bundle for every observer, since the added good is weakly cheapest there. Comparisons to untouched bundles still hold after any deletion. This proves EFX.

**If no such $d$ exists**, take $d=\lfloor r/N\rfloor$ and let $h$ be an agent failing the test there. Give $h$ the singleton $x$ and distribute $D_d$ among the other $N$ agents in classes as above. Since

$$
x_h>A_h(D_d)+\tau_h\ge A_h(D_d)+b_h,
$$

the owner weakly prefers $x$ to each whole ordinary bundle. There are fewer than $N$ goods left, all in the ordered suffix. Apply the preceding final step only to the $N$ nonowners, whose envy gaps among themselves are at most $\ell_i$. The owner still passes every deletion test because any augmented bundle after deletion is worth at most its previous value. No one can envy the owner's share after deletion from a singleton. This finishes the proof. $\square$

Finding a permitted ordering of $T$ when one exists can also be done in polynomial time. Sort ordinary goods lexicographically by their vectors of values in decreasing order, using a fixed order of agents. Whenever one good weakly dominates another for everyone and strictly dominates it for someone, it comes earlier. Thus an admissible terminal sequence, if it exists, occupies the last $n-1$ positions up to exchanges of identical value vectors. The comparisons with $x$ and the weak order can be checked directly.

## An extension with disagreements in the tail

Keep the numerical bound of Theorem 1 and assume $x_i\ge\ell_i$ for every agent. It suffices to have a list of the ordinary goods such that for each of its last $n-1$ positions, all but at most one agent rank that good weakly below $x$ and all earlier goods. The exceptional agent may differ at each position.

Use this list to choose the initial set and the full classes as before. In the crossing case every gap is at most $\ell_i$ before the last suffix, so EFX already holds. In the no-crossing case the nonowners have EFX among themselves, the owner covers their whole bundles and her singleton leaves nothing upon deletion. Thus we again start the suffix with EFX. In either case apply the [one-insertion argument](Pairs.md) successively to the remaining goods, using all agents. Only the final suffix needs this argument. Earlier choices used the numerical bounds alone.

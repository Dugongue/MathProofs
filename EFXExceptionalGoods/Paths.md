# The cost of keeping old bundles intact in an EFX extension

Consider a complete EFX allocation of old goods. Two goods $g,h$ arrive.
For each new good specify a set of exceptional agents. Everyone outside that
set must value the good at most as much as **each** old good. The two
exceptions in the main example are different agents, one per good.

An extension keeps the old bundles **intact** if goods originally together
stay together. It may permute or even merge old bundles. We impose no
lower bound on anyone's final utility. For $0\leq\alpha\leq1$, the
$\alpha$-EFX condition is

$$
v_i(X_i)\ \geq\ \alpha\,v_i(X_j\setminus\{x\})
\qquad (i\ne j,\ x\in X_j).
$$

All valuations here are additive and nonnegative. The condition includes
deletion of goods worth zero. At $\alpha=1$ it is EFX.

**Theorem.** For every $n\geq4$, if the union of the two prescribed
exception sets contains at least two agents, some instance admits no
intact extension with $\alpha>\sqrt{2/3}$. When one can choose distinct
exceptions, one from each set, the example below has optimal intact
factor exactly $\sqrt{2/3}$. Splitting just one two-good bundle restores
complete EFX and weakly improves every agent's original utility.

The assertion is about guaranteed extension from a specified starting
allocation. The example itself has a complete EFX allocation.

## Distinct exceptions

Write $r=\sqrt{2/3}$ and $t=50\sqrt6$, so that $rt=100$ and $150r=t$.
Take four agents $p,q,d,e$ and four old bundles $S,T,D,E$, in that
ownership order. Each bundle contains two goods. Each table entry gives
the values of the two goods in a fixed order.

| Agent | $S$ | $T$ | $D$ | $E$ | $g$ | $h$ |
| --- | --- | --- | --- | --- | ---: | ---: |
| $p$ | $(50,50)$ | $(t/2,t/2)$ | $(50,50)$ | $(95,95)$ | 50 | 0 |
| $q$ | $(50,50)$ | $(t/2,t/2)$ | $(120,70)$ | $(50,50)$ | 0 | 50 |
| $d$ | $(5,5)$ | $(99,1)$ | $(130,2)$ | $(5,5)$ | 80 | 1 |
| $e$ | $(5,5)$ | $(99,1)$ | $(5,5)$ | $(130,2)$ | 1 | 80 |

For each further agent $u$ add a two-good bundle $U_u$, initially owned
by $u$. Agents $p,q$ value its goods at $(50,50)$, and $d,e$ at
$(130,2)$. Each further agent values each good in her own bundle at
10, every other old good at 2, and both arriving goods at zero.

The initial allocation is EFX. Each agent's old utility covers every
singleton in another old bundle, using $120<t<130$ for $q$. Only $d$
needs an exception for $g$, and only $e$ for $h$.

### Upper bound without any utility guarantee

Suppose an intact extension satisfies $\alpha$-EFX for $\alpha>r$.
If a pair with an item worth $b$ to an agent stays intact, that agent
must have utility at least $\alpha b$. This holds by deleting its mate
when another agent holds it, and by monotonicity when the agent herself
holds it.

Thus $p,q,d,e$ must have utilities at least
$95\alpha,120\alpha,130\alpha,130\alpha$, respectively. Each further
agent needs at least $10\alpha$. These bounds all exceed what the
respective agents can get from $g,h$ alone. Consequently each agent
receives exactly one old bundle. Each further agent must receive her
own, since any other gives her only 4.

Agent $d$ must hold $D$ or hold $T$ together with $g$. Indeed $S$ and
$E$ give her at most 91 even with both extras, while $T$ without $g$
gives at most $101<130r$. Likewise $e$ must hold $E$ or hold $T$ with
$h$.

If $d$ holds $T$ with $g$, then $e$ holds $E$. Agent $p$ can get at
most 100 from $S$ or $D$ with the remaining good, yet deleting $g$
from the bundle containing $T$ leaves value at least $t$ to $p$.
This contradicts $\alpha t>100$. If $e$ holds $T$ with $h$, use $q$
and the same inequality. Hence $d,e$ hold $D,E$, respectively.

Now $T$ cannot receive $g$. Otherwise $d$ has at most 133, while
deleting the second good of $T$ leaves value at least $179$ to her,
and $179r>133$. The same argument for $e$ excludes $h$ from $T$.
Nor can an extra go to a further agent's bundle, since the respective
exception would face a remainder of value at least $130+80$.

If an extra goes to $D$, deleting it leaves at least 190 for $q$, who
can obtain at most 150 from $S$ or $T$ with the remaining extra.
This is impossible because $190r>150$. The same comparison for $p$
excludes $E$. Thus both extras go to $S$. The holder of $T$, either
$p$ or $q$, can delete the extra worth zero from the enlarged $S$,
leaving 150. This contradicts $t<150\alpha$.

### Attainment and a one-good repair

For equality give $p$ the bundle $T$, give $q$ the bundle $S\cup\{g,h\}$,
and leave all other old bundles with their owners. Only $p$ can have
an EFX violation. Her largest comparison after a deletion is 150,
and her utility is $t=150r$. In particular $d,e$ see at most 91 in
the entire enlarged $S$.

Write $D=\{D_1,D_2\}$ in the table's order. For exact EFX use

$$
X_p=T\cup\{D_2\},\qquad X_q=S\cup\{h\},\qquad
X_d=\{D_1,g\},\qquad X_e=E.
$$

Keep all further agents at their initial bundles. Utilities for the
four named agents are now $t+50,150,210,132$. Each weakly improves.
Agent $p$ sees at most 100 after any deletion in another bundle.
For $q$ the comparison with $X_p$ is at most
$\max(t,t/2+70)<150$, and every other comparison is at most 120.
For $d,e$ any other bundle after deletion has value at most 130.
Each further agent sees at most two remaining goods of value at most 2
each. This proves exact EFX. Only $D_2$ leaves its old bundle, with
the old bundles otherwise permitted to change hands.

For every fixed $\alpha>r$ the obstruction also occurs with strictly
positive rational values and strict comparisons between distinct
individual goods in each row. Indeed every intact allocation has a
strict $\alpha$-EFX violation, and there are only finitely many such
allocations. The initial and repaired allocations satisfy all EFX
comparisons between different agents strictly. All these strict
inequalities persist in a sufficiently small neighborhood. Within it,
slightly decrease the positive arriving values, raise the zero entries
to sufficiently small positive numbers, then perturb to distinct
rational values. This keeps every required old-good dominance strict.

## Both exceptions confined to one arriving good

If distinct agents cannot be chosen one from each set, a union of size
at least two means one set is empty. Call its good $h$ and choose two
exceptions for $g$. Give each agent six old goods, each worth 1 to
everyone. Set $v_i(h)=0$ for everyone, and $v_i(g)=3$ for the two
exceptions and zero for everyone else. The starting allocation is
envy-free.

In an intact extension at factor $\alpha>r$ each agent needs utility
at least $5\alpha>3$, so each gets exactly one old bundle. An exception
who does not get $g$ has utility 6. Deleting one old good from the
bundle with $g$ leaves value 8, contradicting $8\alpha>6$.

The two constructions cover every union of size at least two. In
particular, allowing arbitrary utility losses does not by itself
extend a method that moves whole old bundles to independent exceptions
for the two arrivals.

## How many old bundles must split for a larger batch?

The following separate family allows two exceptions for **each** new
good. Their pairs of exceptions are disjoint.

**Proposition.** For any positive integers $b,n$ with $2b<n$, there is
an envy-free starting allocation and a batch of $b$ goods for which
the minimum number of old bundles that must split is $b$. Every complete EFX
allocation requires at least $b(n-b)$ old goods to change owners.
Both minima are attained together while weakly improving all utilities.

Give each of the $n$ agents $n-b$ old goods, each worth 1 to everyone.
For each arriving good select a distinct pair of agents, with no
overlap between pairs. Both agents in the pair value the good at
$M>n(n-b)$, and all others value it at zero.

Every new good must be alone. One of its two interested agents lacks it,
and her utility is at most the value of the entire old supply. If the
good had a companion, deleting that companion would leave at least $M$.
Furthermore, a singleton new good must go to an interested agent.
Otherwise its owner would have zero utility and could object to an old
bundle of size at least two, which exists by counting.

The remaining $n-b$ agents divide all the old goods. Their bundle
sizes differ by at most one by EFX. Since their average size is the
integer $n$, each receives exactly $n$ goods. Two intact old bundles
would have size $2(n-b)>n$, so at most $n-b$ can remain intact.
Also, the $b$ singleton holders have relinquished all their old goods.

Conversely, give each new good to one of its interested agents. Each
singleton holder hands one old good to each remaining agent. Every
remaining agent now has $n$ old goods. The singleton holders value their
own goods above the entire old supply, and deleting any singleton leaves
the empty bundle. Thus the allocation is EFX and attains both bounds.

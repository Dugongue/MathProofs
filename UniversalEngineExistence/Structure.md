# Discovering EFX extensions by signed differences

**Transfer.** A structural predicate over disjoint sets certifies an
extension step for *any* starting EFX allocation. The predicate can
be discharged by order reachability, signed subset sums, integer
divisibility or clipping a finitely generated cone. It gives a route
from an arbitrary additive instance to a smaller residual instance.
A blocked residual can still have an EFX allocation.

Values are nonnegative and additive. Each agent compares her own bundle
to every bundle after every single deletion, including deletion of a
good worth zero. Write $S$ for the old goods. We seek a final block of
one or two goods outside $S$, with one designated exceptional agent $e$.
The exception can change at every step.

## The structural test

For an ordinary observer with row $v$, fix an old good $x$, write
$q=v(x)$ and form all differences

$$
 d=v(U)-v(W),\qquad U,W\subseteq S\setminus\{x\},\quad U\cap W=\varnothing .
$$

Thus each remaining old good enters with sign $-1,0$ or $1$. For a
singleton of value $a$, require $d\ge q\Rightarrow d\ge a$ for every
such choice. For a pair of values $a,b$ require the singleton test
for each, plus

$$
\begin{aligned}
 d+b\ge q &\Rightarrow d+b\ge a,\\
 d+a\ge q &\Rightarrow d+a\ge b,\\
 d\ge q+\max(a,b)&\Rightarrow d\ge a+b.
\end{aligned}
$$

A row passes if all its tests hold. A block passes when at most one
agent fails. For a family of rows the designated exception must work
throughout that family.

Here is the invariant behind those inequalities. Suppose the observer's
final bundle covers the value of an old set $V=W\cup\{x\}$. If the
observer receives a disjoint bundle using old goods $U$ and possibly
the other new item of value $b$, she covers $V+a$ after deleting $x$.
The premise and conclusion are exactly the first singleton test or
its shifted form. Deleting the appended item is automatic. If both
items join $V$, it suffices that she covers each of $V+a$ and $V+b$
before the merge. The last implication then handles deletion of $x$.
In each application only observers outside the new target bundle need
these arguments. Its owner passes by monotonicity.

## Extension theorem

If a block passes, one can append it to *any* complete EFX allocation
of $S$, keeping each old bundle intact inside some final bundle and
weakly increasing every agent's utility.

Draw an arrow $i\to j$ if $i$ strictly envies $j$. Every source bundle
is covered in full by every agent. Rotating bundles along a directed
cycle strictly improves each participant. This preserves EFX since
every observer weakly gains and the collection of bundles stays fixed.
Finitely many allocations ensure termination. For source paths it
suffices to choose one incoming arrow at each nonsource, rotate any
cycle found among those arrows and repeat until these chosen arrows
form a forest. Its roots are genuine sources. Full reachability tests
below use all envy arrows.

On a directed path from a source to an agent, give each predecessor
the old bundle of the next agent. Give the terminal agent a replacement
for the source bundle. If she weakly gains, only the replacement needs
fresh EFX checks.

**One item.** Take a source reaching $e$ and append the new good to
its bundle. If $e$ prefers the result, shift along the path so she
receives it. Otherwise leave it with the source owner. Each ordinary
observer outside the new bundle covers the old source by weak improvement,
so the structural test applies. The exception receives or covers the
whole new bundle. This proves the singleton step. In a pair the same
argument works at an old source even when the other new item is already
assigned, using the shifted test where necessary.

**Two items.** Name the items $g,h$ so that $e$ values $g$ at least
as much as $h$. Insert $g$ by the singleton step, then find source
paths again. If an old source reaches $e$ along the chosen path,
insert $h$ there. Otherwise the chosen source for $e$ is $B+g$ where
$B$ is old. Consider the ordinary agents strictly preferring $B+h$
to their present bundle.

1. **Nobody does.** Append $h$ at $B+g$, shifting to $e$ if she
   prefers the merge. Each ordinary observer covers $B+g$ and $B+h$
   in full and so passes the merge test.
2. **One such agent is reachable from $B+g$.** Shift along a path to
   that agent, replacing $B+g$ by $B+h$ and setting $g$ aside.
   Ordinary observers cover $B$, so the singleton test protects
   them. The exception covers $B+h$ since she covered $B+g$.
   Find source paths again. Insert $g$ at a source reaching $e$.
   At an old source the shifted test works. If the source is $B+h$,
   every ordinary observer now covers $B+h$ and still covers $B+g$
   by weak improvement, so the merge works.
3. **There are such agents but none is reachable from $B+g$.**
   Choose one, say $j$, and an old source $T$ reaching her.
   If $e$ covers $T+h$, append $h$ there. Otherwise $e$ strictly
   prefers $T+g$ as well. The paths from $B+g$ to $e$ and from $T$
   to $j$ are disjoint since an intersection would make $j$
   reachable from $B+g$. Shift both, giving $T+g$ to $e$ and
   $B+h$ to $j$. Both gain. The exception already covered $B+h$.
   Each ordinary observer covers $T$ and $B$, so the singleton and
   shifted implications protect all required comparisons.

This proves the extension theorem, including ties and empty old bundles.

## Discovery and a residual obstruction

Remove any passing block as a final block and repeat. The predicate is
hereditary under removing old goods because the possible differences
only shrink. Shrinking a pair to a singleton preserves the needed
singleton implications. Consequently a successful complete block
decomposition survives deleting arbitrary goods from it. In particular,
if a decomposition exists, any passing final block may be removed and
appended last to a decomposition of the residue.

The base case uses one agent or at most $n+1$ goods for $n$ agents.
With one agent give her everything. Otherwise let agents in order each
pick a favorite remaining good once until only the last agent remains
or goods run out. Give the last agent the residue. The only possible
two-item bundle is the residue. Each earlier pick covers each of its
items. If goods run out earlier all remainders are empty.

If more goods remain and every candidate block has two failing rows,
the obstruction rules out **every ordering under this particular
predicate and base case**. It does not rule out EFX. The discovered
tail can still be used with a different proof or solver for the core.

## How the engine establishes the invariant

* **Orders.** A pair $[i,j]$ in an agent's rules means $v(i)\ge v(j)$.
  Compute transitive closure. The row passes for all compatible
  valuations exactly when every old good dominates each new one.
  Sufficiency follows immediately from the implications. If $x$
  fails to dominate $g$, assign value one to all goods dominating
  $g$ including $g$ itself, zero elsewhere. This compatible row
  fails the singleton implication at $U=W=\varnothing$.
* **Integer rows.** Divide each row by its positive gcd if nonzero.
  The forbidden windows for a pair are the half-open intervals
  $[q,a),[q,b),[q-b,a-b),[q-a,b-a)$ and
  $[q+\max(a,b),a+b)$. The singleton uses just the first.
  Starting from $\{0\}$, adjoining an old value $z$ takes the union
  of the sum set and its translates by $\pm z$. The implementation
  uses either a bit vector with an offset or a sparse set.
* **Generated cones.** Each observer can independently use any
  nonnegative real combination of her supplied integer rays. Generate
  all signed differences **jointly** on the rays, keeping the same
  signs across coordinates. For each implication map a ray to the
  tuple of premise slacks followed by the negative conclusion slack.
  For a merge the tuple is $(d-q-a,d-q-b,a+b-d)$. Failure asks if
  a nonnegative combination makes every premise coordinate nonnegative
  and the last strictly positive. Checking the original rays separately
  would miss violations arising in their mixtures.

To clip a generated cone by coordinate $j\ge0$, keep all rays with
nonnegative coordinate. For each positive ray $p$ and negative ray $q$
add $p_j q-q_j p$. These boundary rays suffice. In a feasible combination
the total positive mass in coordinate $j$ covers the negative mass.
Pair each unit of negative mass with positive mass, splitting ray
coefficients as needed. Every canceled portion is a nonnegative
multiple of a boundary ray and the unpaired residue uses retained rays.
For equality keep only boundary and zero-coordinate rays. After
clipping each premise coordinate, a strictly positive last coordinate
is possible exactly when some surviving ray has it. The same operation
checks membership of an input row $v$ in the cone of the $r_i$ by
clipping $(r_i,0),(-v,1)$ to zero in all original coordinates and
seeking a positive last coordinate.

A shortcut proves the singleton test when $v(x)>0$ whenever $v(g)>0$
and every other old value is a fixed nonnegative integer multiple of
$v(g)$ throughout the cone. Every possible $d$ is an integer multiple
of $v(g)$. If $d\ge v(x)$ and $v(g)>0$, that multiple must be at least
one. This avoids enumerating signed differences.

## A family where the order test always stalls

Take any $n\ge3$ and $k\ge1$. Start with $n+1$ goods. For each agent $i$
choose an independent scale $h_i\ge0$. Good $i$ is worth any value
between $h_i$ and $2h_i$ in her row. Each other old good is worth
$2^{k+2}h_i$. Append $k$ goods in order with values
$2^{k+1}h_i,2^k h_i,\ldots,4h_i$ in that row. Each row is a cone on
two rays given by scale one and the two endpoints of its interval.

For every insertion, all old goods except the observer's cheap one
dominate the new good. For that one the integer-multiple shortcut
applies. Thus complete EFX exists for this whole family. With all
scales positive, no last block passes the order-only test. A singleton
or pair consisting solely of appended goods beats each agent's cheap
old good. A candidate containing an original good is valued above
a remaining appended good by at least $n-1$ agents if any appended
good remains. Otherwise the only additional case is one original and
the sole appended good together. The latter beats the retained cheap
good of at least $n-1$ agents. This illustrates a strict increase in
coverage of the proof method for unbounded populations and supplies.

## Interface

~~~python
import structure as s
n,k = 12,8
p = dict(kind="efx_conic",rays=[
    [[c if i==j else 2**(k+2) for j in range(n+1)]
     + [2**t for t in range(k+1,1,-1)] for c in (1,2)] for i in range(n)])
r = s.solve(p)
assert s.verify(p,r) and len(r["blocks"]) == k
values = [[x+y for x,y in zip(a,b)] for a,b in p["rays"]]
b = s.apply(p,r,values)
assert sorted(g for t in b for g in t) == list(range(n+1+k))

p = dict(kind="efx_order",n=3,m=6,orders=[[[j,5] for j in range(5)]]*3)
r = s.solve(p)
assert s.obstruction(p,r) and not s.verify(p,r)
b = s.extend(p,r,[[1]*6]*3,[[0,1],[2,3],[4]])
assert all(len(t)==2 for t in b)

v = [[3,4,6,6,6],[2,3,3,0,2],[5,2,4,5,1]]
r = s.discover(v)
assert s.verify(dict(kind="efx_signed",values=v),r)
~~~

Rows for execution use nonnegative integer entries and zero-based
individual good indices. Scale rational rows independently.
`solve` returns either `answer` true with a `core` and an ordered
list of `blocks` of the form `[goods,exception]`, or `status` equal to
`unknown`. In the latter case a `reason` of `limit` indicates an
inconclusive budget stop. Otherwise `obstructions` records two
objectors per core candidate. `verify` checks a proof by replaying
the displayed steps. `obstruction` separately checks the entire
residual obstruction and the tail. `apply` constructs the base and
lifts it. `extend` can instead start with any valid core allocation
using original good IDs. Both check every intermediate allocation
and every observer's utility against the previous step.

The final optional argument `limit` defaults to 100000. It charges
order closure, row scans, difference operations and generated ray
pairs. Cone membership at play time has a separate budget of that
size. Verification fails closed on exhaustion. Difference sets and
cone clipping may grow exponentially. The budget does not bound
integer bit complexity, path rotations or elapsed time.
`discover(values)` is shorthand for solving the concrete signed input.

# From a finite proof to arbitrarily many agents

Fix a positive integer $d$ and excess $k\ge0$. The question is whether
all additive profiles on at most $d$ types and $n+k$ goods admit complete
EFX for every $n\ge1$. Types have arbitrary multiplicities. Every deletion
is required, including deletion of a good worth zero.

## Favorite removal

For $d\ge2$ and $k\ge2$ put

$$
 B(d,k)=\max\left\{dk,\ k\binom{k+d-2}{d-2}\right\}.
$$

**Theorem.** Checking the question for $2\le n\le B(d,k)$ suffices.
For $d=1$ or $k\le1$ no checks are necessary.

First use strictly positive values. For each agent $i$ let $M_i$ be the
value of a favorite good. For each available submultiset $z$ of size
$2\le l\le k$ define

$$
 R(z)=\{i:v_i(z)>M_i\}.
$$

Call $z$ eligible if $|R(z)|\le k+2-l$. Call the union of these eligible
sets of agents $D$.

**Reinsertion lemma.** Remove any $i$ outside $D$ with one favorite good.
Every complete EFX allocation of the reduced instance extends by giving
that singleton to $i$.

Indeed, the other agents compare against the empty remainder. If $i$
fails a comparison, there is a bundle whose remainder $z$ after one
deletion beats $M_i$. In the reduced allocation every agent is
nonempty, since an empty holder would envy a positive remainder from
some bundle of size at least two. The total number of goods beyond
one per agent is still $k$. The offending bundle consumes $l$ of
these extras, so $2\le l\le k$ and there are at most $1+k-l$
nonsingleton holders. Every remaining member of $R(z)$ must be one
of those holders. A singleton is worth at most that agent's original
favorite and fails the same comparison. Counting $i$ too shows that
$z$ is eligible. This contradicts $i\notin D$.

**Counting lemma.** If $n>B(d,k)$ then some $i$ is outside $D$.
Designate one favorite type for each agent. More than $k$ agents
designate the same type $t$. No eligible $z$ uses $t$, since adding
even one other good to that favorite strictly improves its value to
each of those agents. Work now with $d-1$ coordinates, padding unused
types with zeros. Keep only coordinatewise maximal eligible vectors.
Monotonicity of $R$ preserves their union. These vectors form an
antichain. Increase their first coordinate until each has sum $k$.
Equal images would mean the originals differed in at most that
coordinate and were comparable. Thus there are at most
$\binom{k+d-2}{d-2}$ such vectors. Each contributes at most $k$ agents
to $D$, proving the lemma.

Apply both lemmas until the population reaches the cutoff. A single
agent takes everything. For $k\le1$ the list of remainders is empty
and removal works down to one agent. For $d=1$ split the goods into
counts differing by at most one. For fixed $n$ it suffices to check
sorted positive supplies with exactly $\min(d,n+k)$ parts. Any coarser
supply splits into that many types by labeling copies separately with
identical values. A solution merges back with all comparisons intact.

Nonnegative real profiles follow by taking a sequence of positive
profiles and a constant-allocation subsequence, since the comparisons
are closed. For integer input, the decoder uses
$v'_{it}=(m+1)v_{it}+1$ where $m=n+k$ at the start. Every strict
failure in the original units survives this perturbation because
bundle sizes differ by at most $m$. The decoder checks the returned
counts again on the original profile.

## A second route through quantified arithmetic

At fixed $d,k$ take **every** nonempty count row of size at most
$k+1$ as a catalog entry. There are $\binom{d+k+1}{d}-1$ entries.
Use the single stock equation $\sum_t s_t-n=k$. Strictly positive
profiles require nonempty bundles, and no such allocation can have a
bundle larger than $k+1$. The same closedness argument transfers this
restriction to the universal question with zeros. Thus the
[population sentence](Population.md) for this catalog has exactly the
same truth value as the family in the theorem. This transfer needs
no cutoff. It pays instead for all supports of a potentially large
catalog.

## Quantifiers that remain

Every unrestricted finite instance with at least as many goods as agents
has some $d,k$, for example one type per good. Fewer goods admit distinct
singleton recipients. Therefore unrestricted additive EFX is equivalent
to truth of **all** the family sentences above, or to validity of **all**
their finite cutoff cases. Equivalently every fixed-size counterexample
tensor in [the rank reduction](Export.md) must exceed its threshold.
These are infinite families. Neither reduction bounds $d,k$ uniformly
or gives a single finite sentence deciding their conjunction.

## Reproducible checks

The first two runs exercise the cutoff and reconstruct a profile above
it. The case counts include only maximal type refinements. No novelty
claim about these EFX classes is intended.

~~~python
import transfer as t
import efx
for k, cases in [(5,47),(6,69)]:
    p = dict(kind="efx_excess", types=2, extra=k)
    r = t.solve(p, 250000)
    assert r["answer"] and t.verify(p, r, 250000)
    assert len(r["evidence"]["evidence"]) == cases
    n = 2*k+10
    values = [[i%3, (2*i)%5] for i in range(n)]
    s = [n+k-1,1]
    b = t.apply(p,r,dict(values=values,supply=s),250000)["bundles"]
    assert efx.verify(n,s,values,b)
~~~

The cutoff route enumerates all retained stocks and solves each with
a separate [policy](Policy.md). It may run out of budget during any
one case. Decoding enumerates remainders up to size $k$ at each removal,
and is intended for small fixed $d,k$. The bound on search work does
not cap input reading or witness reconstruction.

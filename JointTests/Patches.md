# Rare local agreement suffices for Borel hyperfiniteness

A single Borel partition into uniformly finite classes may cut most of the edges of a graph. Even the probability that a random partition keeps a given ball together can tend to zero. The following criterion allows this probability to be as small as $\exp(-o(r))$ at radius $r$. It allows different vertices to use different radii, without a penalty for the length of the window of choices.

Use the bounded-degree Borel theorem of [Elek and Timár](https://hexagonmath.org/pdf/2701.00534v1) after [Wang](https://hexagonmath.org/pdf/2701.00126v1), as in [the increasing-graph assembly](../SingleTests/Windows.md). All hyperfiniteness conclusions below are conditional on that input. The row constructions are independent of it.

## The criterion

Let $G_i$ be increasing bounded-degree Borel graphs on the same standard Borel space, with no common degree bound required. For each $i$ cover the vertices by countably many Borel sets $S$, each with the following data relative to $G_i$.

For every $\eta>0$ and arbitrarily large $l$ there is a finite interval $[l,u]$ of integers with the following choices for **each** radius $r$ in it. Use a finite probability distribution on Borel vertex labellings, each with a uniform finite bound on the sizes of its label fibres. Bounds can depend on all the data. The labels can take values in standard Borel spaces. For each $x\in S$ at **some** radius in the interval require
$$
 \Pr[\text{the labelling is constant on }B_{G_i}(x,r)]\ \ge\ e^{-\eta r}.
$$
Then the component relation of $\bigcup_i G_i$ is Borel hyperfinite. No compatibility between the labellings for different radii or stages is required.

More generally a labelling may instead give each vertex a finitely supported probability vector on labels. Each label must occur in at most a uniformly bounded number of rows for that labelling. Assume Borel data, for example a Borel enumeration of the finite supports and weights. Success now means $\ell^1$ variation at most $\eta$ along all edges within the ball. Point labels correspond to point masses.

## Amplification

First work with a bounded-degree subgraph $H$ of $G_i$. Fix a set $S$ and a desired neighborhood width $L$. Successful balls remain successful in $H$. Index the candidates by $(r,j)$ with probabilities $p_{rj}$ separately summing to one for each $r$. Let $T_{rj}$ be the set of centers whose candidate succeeds in $H$ at radius $r$. Use distances in $H$. Give candidate $(r,j)$ weight
$$
 w_{rj}(x)=p_{rj}\exp\left(a(r/2-d(x,T_{rj}))\right)
$$
with zero for infinite distance. Choose $a>0$ small, $\eta<a/4$, then $l$ large. Within distance $L$ of $S$, the sum is at least $\exp(al/4-aL)$ by considering one successful radius of a nearest point of $S$.

On adjacent vertices each nonzero weight changes by a ratio between $e^{-a}$ and $e^a$ and the positive index sets coincide. Normalizing thus costs at most $e^{2a}-1$ in $\ell^1$ variation. Mix the probability rows using these normalized weights and **retain the candidate index in the column label**. For an edge $xy$ with $d(x,T_{rj})\le r-1$, both endpoints are in a successful ball for this candidate. The total unnormalized weight at $x$ of all other candidates is at most
$$
 \sum_{r\ge l}\exp(a-ar/2).
$$
This uses the probability normalization separately at each radius. Consequently the new variation on edges inside the neighborhood is bounded by
$$
 e^{2a}-1+\eta+
 2e^{aL-al/4}\sum_{r\ge l}e^{a-ar/2}.
$$
It is arbitrarily small, uniformly in $u$. Set the rows elsewhere to point masses with fresh individual labels when needed. All columns still meet a uniformly bounded number of rows by finiteness of the interval and lists.

To convert these to rows supported at bounded graph distance, split each column by the connected components induced by its support in $H$. This preserves edge variation exactly since adjacent rows using the same column stay together. Rename the pieces by their least vertex under a fixed Borel linear order, adding entries with the same name. This is a contraction and gives support radius at most the old column size bound. The choices are Borel by enumeration of finite sections. The same argument works for a finite collection of labellings with unrelated label spaces.

## Layers and unions

Add as a layer the edges of $G_i$ incident with $S$. For any finite prefix of an enumeration of the layers, reorder that prefix by increasing stage. Just after an addition, the current graph $H$ is a subgraph of the stage used. Assume the preceding graph has probability rows of bounded support radius with edge variation below $\epsilon/3$ for arbitrary $\epsilon>0$. The empty graph does. Choose $L$ with $2/L<\epsilon/3$ and use the new rows just constructed with variation below $\epsilon/3$ in the $L$-neighborhood.

Mix the new and previous rows with new weight $(1-d_H(x,S)/L)_+$. On old edges the weight variation costs at most $2/L$ and both contributing estimates apply whenever both weights are positive at both ends. If a weight vanishes at one end, charge only its difference and use the common mass for the estimates. On new edges the old weight vanishes at one end. Thus the result has variation below $\epsilon$ with bounded radius. Induction proves the row property for every prefix in the original enumeration. The [assembly proof](../SingleTests/Windows.md) puts these prefixes on successive levels of one bounded-degree graph and restricts its hyperfinite exhaustion back to the base. This proves the criterion.

## Changing generators with almost all choices allowed to fail

For example, take a finite distribution at radius $r$ on bounded-degree Borel graphs $T$ having the row property. Assign each a finite distance allowance $b_T\ge1$. For the ball to succeed require only that **every edge inside it** have its endpoints within $T$-distance $b_T$ for the sampled graph. The probability of this event may be as low as $e^{-\eta r}$ as above. Indeed take $T$ rows of variation at most $\eta/b_T$ along its own edges. A path gives the required estimate. Bounded degree and bounded support radii give the column bounds. The $T$ need not be subgraphs of the union. A single allowed choice could be a Borel automorphism graph, using uniform averages along forward iterates.

This includes the earlier changing-generator test. In that test form bounded-degree prefix graphs from edge layers with finitely many uniform bounds and failure schedules. For any fixed radius each such ball has a uniform finite edge bound. A late enough distribution gives probability at least one half of simultaneous success by the union bound, using the maximum of the finitely many distance allowances. The new condition also permits rare joint success directly.

## Recovering growth windows

The [earlier window argument](../SingleTests/Windows.md) can be used in the same criterion. To see the local conversion, suppose $|B(x,R)|\le e^{\delta R}$. Take $r=\lfloor R/4\rfloor$. Use rows proportional to $e^{-a d(y,z)}$ for $d(y,z)\le\lfloor R/2\rfloor$, zero beyond. At the ends of any edge in $B(x,r)$ both supports lie inside $B(x,R)$. On their overlap the unnormalized weights change by a factor at most $e^a$, and the two boundaries cost at most $2e^{\delta R-a\lfloor R/2\rfloor}$. Each row has unnormalized mass at least one. Normalization gives variation at most twice the sum of the relative overlap error $e^a-1$ and the boundary bound. Take $a$ small, $\delta<a/4$ and $R$ large. At a given $r$ there are at most four choices of $R$, so probability at least one quarter suffices. For locally finite stages first form the bounded-degree prefix layers of the earlier argument and use containment in the original stage when adding each layer. This permits mixing volume estimates, partition estimates and changes of generators in the same induction.

The hypotheses impose quantitative control of local agreements. Hyperfiniteness of each stage alone has not been used to assert such control.

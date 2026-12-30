# A minimal universal family of channels

## Theorem

For each $d\ge 2$, there are $d+1$ fixed finite connected graphs of common integer Shannon capacity $K$ with the following property.

Given an enumerator of rational points of the simplex on $d$ symbols, one can effectively specify $d$ equal-length strong products of the graphs for which the directions attaining capacity at some positive multiple are exactly the rational convex hull of the enumerated points. Every product uses every base graph. This includes empty hulls.

Among families with the common capacity identity below, $d+1$ is best possible under equal-length substitution. In particular **three fixed graphs suffice and two cannot suffice** to realize all computably enumerable rational intervals as two-channel finite-attainment sets.

For a single such triple, the following problems on pairs of equal-length products have these many-one completeness levels.

| Question | Complexity |
|---|---|
| Does the half-and-half mixture attain at some positive multiple? | $\Sigma^0_1$ |
| Are the direction sets of two given pairs identical? | $\Pi^0_2$ |
| Is the exact schedule monoid of a given pair finitely generated? | $\Sigma^0_2$ |
| Is the exact schedule monoid of a given pair semilinear? | $\Sigma^0_2$ |

Every computably enumerable Turing degree occurs as the degree of direction membership for an individual pair made from this triple.

We use the realization theorem of [Channel directions](ShahCone30.md). Compare [Ganz, §18](https://hexagonmath.org/pdf/2612.06949v1#page=54) and [Shah, Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17). The classification of exact schedules before repetitions remains open.

## Products and rays

Write $P(x)=\boxtimes_i G_i^{\boxtimes x_i}$ for a nonnegative integral vector $x$ with $m$ entries. The empty product is one vertex. The common capacity identity is $\Theta(P(x))=K^{|x|}$, where $|x|=\sum_i x_i$. Put
$$
S=\{x: \alpha(P(x))=K^{|x|}\},\qquad D=\{x/|x|:x\in S,\ x\ne0\}.
$$
Concatenation proves additivity of $S$. Repetitions bring witnesses to equal length and realize every rational convex combination of their directions. We use finite rational combinations throughout, with no topological closure.

Let $A$ have nonnegative integer columns of equal positive sum $L$. Substituting the products indexed by the columns gives the common capacity identity with $K^L$, and
$$
S_A=\{y:Ay\in S\},\qquad D_A=\{u\in\Delta_{d-1}(\mathbb Q):Au/L\in D\}.
$$
Here $\Delta_{d-1}$ denotes the probability simplex on $d$ coordinates. For the reverse direction, integral vectors on a common positive ray have a common integral multiple. The formula needs no rank assumption.

## Exposed sections

Let $C_e$ be the hull of all valid rational points printed by program $e$. In $\mathbb R^d$, take $s=4^{-e-1}$, $a=(s,s^2,0,\ldots,0)$ and $b=(2s,4s^2,0,\ldots,0)$. Use the $d$ affinely independent vertices $a,b$ and $a+e_j$ for the standard vectors $e_j$, $3\le j\le d$. The affine function
$$x_2-3s x_1+2s^2$$
vanishes on this simplex and is strictly positive on every other one by the sign of $(t-s)(t-2s)$. The coordinates belong to $[0,1]$. Embed this box into the interior of $\Delta_d$ by taking coordinates $(1+x_j)/(4d)$ and one final coordinate equal to the remaining mass. Write $F_e$ for the affine map taking the standard simplex vertices to the displayed vertices after embedding.

The hull $D$ of $\bigcup_e F_e(C_e)$ is computably enumerable by dovetailing computations and rational combinations. In a combination on the supporting hyperplane of index $e$ every positively weighted point must have index $e$. Thus $F_e^{-1}(D)=C_e$, even for empty $C_e$. Realize this single $D$ by the direction theorem. Clearing the denominators in $F_e$ gives the required positive integer columns. These columns depend only on $e$.

## Minimality

Try $m\le d$ base graphs. As two test sets take a small closed rational simplex strictly inside $\Delta_{d-1}$ of full relative dimension and the same simplex with one vertex removed, taking rational points only. Both have interior and miss the ambient boundary.

Any affine pullback producing either test set must have rank $d-1$ on the affine hull. Otherwise move from a rational interior member along a rational kernel vector to the boundary, contradicting the pullback formula. Hence $m=d$ and both maps are affine isomorphisms onto their image simplices. The entire base direction set must lie inside each image simplex. Indeed the segment from an interior image member to any outside base member meets the image boundary at a rational point still in the base set. This again contradicts avoidance of the boundary. The two test sets would then be rationally affinely equivalent. Only one is relatively closed in rational space, an impossibility.

## Complexity on one fixed triple

Take $d=2$ and identify a direction with its first coordinate. The exact monoid is decidable by finite search because the target integer is explicit. Direction membership is existential. Printing only $1/2$ upon halting proves completeness. Equality of direction sets is universal-existential by asking that each witness for one side have some witness for the other, in both directions.

Let $W_e$ range over computably enumerable subsets of $\mathbb N=\{0,1,\ldots\}$. Put
$$r_e=\tfrac14+\sum_{j\in W_e}4^{-j-2}.$$
Enumerate $[0,r_e)\cap\mathbb Q$ by strict comparison with finite partial sums. A first differing digit dominates all later digits, so equality of the intervals tests equality of the sets. Equality with the instance for $\mathbb N$ tests total enumeration. This is $\Pi^0_2$ hard since for any $\forall j\,\exists t\,R(e,j,t)$ with decidable $R$, we can print each $j$ when a witness is found.

The strict lower cut computes $W_e$ by testing against the sum of already identified digits plus the constant term and half the next weight. Conversely $W_e$ computes $r_e$ to arbitrary precision. If irrational, this decides each rational comparison by refinement. If rational, the cut is computable with that rational hardwired. This is an assertion about individual degrees, without a uniform rationality test.

## Exact monoids

Both remaining properties are $\Sigma^0_2$: guess a finite description and check equality at every integral input. A semilinear description is a finite union of translates of finitely generated additive monoids. Membership in one translate is decidable by discarding zero generators and bounding coefficients by total size.

We need two elementary facts for $S\subseteq\mathbb N^2$ additive and containing zero.

1. If its directions form a nondegenerate closed rational interval on rational inputs, then $S$ is finitely generated. Take actual witnesses $u,v$ for its endpoints. Write every member uniquely as $a u+b v$ with nonnegative rational coordinates. The determinant bounds denominators by a common multiple, so only finitely many fractional-part pairs occur. For each such pair the possible floor pairs are upward closed by addition of $u,v$. Each has finitely many minimal elements, since in increasing order of first coordinate distinct minima must have strictly decreasing second coordinates. These finitely many representatives together with $u,v$ generate $S$.
2. For any semilinear set with nonzero members the supremum of first-coordinate fractions is rational. Within each linear piece every fraction is a weighted average of the fractions of its nonzero base and nonzero generators. The base fraction is attained when defined, and each generator fraction is approached by repetition. Take a finite maximum.

For the reduction, at each stage $s\ge1$ when a new element enters $W_e$ add $2^{-(s+2)!}$ to an initial $1/4$, scheduling at most one entry per stage. Enumerate all rational points of the closed interval from zero to each current sum by dovetailing. For finite $W_e$ the final right endpoint is included. For infinite $W_e$ the supremum is irrational, since its binary expansion has infinitely many ones with unbounded and eventually increasing gaps. By the two facts, both properties of the exact monoid are equivalent on this family to finiteness of $W_e$.

For completeness, finiteness is $\Sigma^0_2$ hard. Given $\exists j\,\forall t\,R(e,j,t)$, at stage $s$ print the least $j\le s$ passing all tests $t\le s$, or $s+1$ if none exists. The outputs stabilize at the least witness if one exists and tend to infinity otherwise. Composing with the exposed sections proves the two lower bounds. This argument never assumes control of the first exact block length on a ray.

## A consequence for witness lengths

There is a fixed pair of connected graphs with no computable upper bound, as a function of primitive schedule length, on the first successful multiplier of the attaining directions. Indeed choose the pair with a complete computably enumerable cut. Such a bound would decide the cut by finite search. More strongly, the maximum of the first successful multipliers over all primitive schedules of length at most $n$ (zero for an empty maximum) has exactly the degree of direction membership. The converse reduction asks about finitely many primitive schedules, then searches only on the affirmative ones.


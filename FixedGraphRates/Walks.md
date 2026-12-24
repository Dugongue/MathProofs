# Halting information in geodesic counts on powers of one graph

Let $`G`$ be a finite connected simple graph. Write $`G_n=G^{\boxtimes n}`$ for its ordinary strong power. Let $`b_n`$ be the maximum size of a set of vertices of $`G_n`$ such that **every pair of distinct members has the same number of shortest paths**. The common number is free. Distances need not be specified or equal. There are no restrictions on which vertices can be used.

**Result.** Using [Goel's parallel repetition theorem and construction](https://hexagonmath.org/pdf/2612.03670v1#page=2), there is one graph $`G`$ of diameter three and positive integers $`a,f`$ such that

```math
\alpha(G_n)=f^n,\qquad e_n=a^n,\qquad
\lim_{n\to\infty} b_n^{1/n}=\lambda,\qquad
\deg_T(\lambda)=\mathbf 0'.
```

Here $`e_n`$ is the largest size of a set of vertices at pairwise distance three. Degree refers to arbitrary-precision rational approximation. In fact $`4<\lambda<a`$. The same $`\lambda`$ results if the sets defining $`b_n`$ must also be independent, or even have all distances three.

Thus unrestricted independence and fixed distance alone have elementary formulas at every length. The degree occurs upon requiring uniform geodesic multiplicity. This leaves open whether an ordinary Shannon capacity can have this degree.

## Realization theorem

Let $`A`$ be an alphabet of size $`a\ge 2`$ and $`w:A^2\to\mathbb Z^m`$ be symmetric with zero diagonal. Write $`D_n`$ for the largest number of words of length $`n`$ over $`A`$ such that for every pair $`x,y`$ in the family,

```math
\sum_{i=1}^n w(x_i,y_i)=0.
```

Concatenating families gives supermultiplicativity. Thus $`D_n^{1/n}`$ converges to its supremum. We construct a finite connected simple graph $`G`$ of diameter three with $`\alpha(G_n)=f^n`$, $`e_n=a^n`$ and

```math
D_n\le b_n^{(3)}\le b_n\le \max\{4^n,D_n+(n|V(G)|+1)^2+n|V(G)|+1\},
```

where $`b_n^{(3)}`$ requires distance three as well as uniform multiplicity. The term $`4^n`$ may be omitted for $`b_n^{(3)}`$.

An exact version uses $`W_n=(I+A_{G_n})^3`$, where $`A_{G_n}`$ is the adjacency matrix. The largest family satisfying

```math
W_n(x,y)^2=W_n(x,x)W_n(y,y)
```

on every pair has size exactly $`D_n`$. Neither version requires markings on the graph. The realization proof uses no undecidability input.

### Parameters

We will have one center per letter, each of degree $`d`$. Set $`K=1+3d`$. Choose a sufficiently large prime $`p`$. Work first modulo $`p`$, writing

```math
d\equiv d_*=\frac{a-1}{1-3(a-1)},\qquad t\equiv t_*=-7/5.
```

Here $`t`$ is another size parameter. We will use that the following quantities at $`d_*,t_*`$ are nonzero modulo $`p`$.

```math
1+3d,\quad 4ad,\quad 4d,\quad
dt,\quad 3+dt,\quad 4+d+dt,\quad
6+d+t(ad+1).
```

Indeed they are nonzero rational numbers before reduction. We have $`-1\le d_*<-1/3`$, $`1+3d_*=1/(1-3(a-1))`$, and $`6+d_*+t_*(ad_*+1)=23/5+d_*(1-7a/5)>0`$. Avoid the finitely many prime divisors of numerators and denominators and take $`p>11`$.

Choose a second distinct prime $`\ell>4a+7`$ and impose

```math
d\equiv -\frac{1+a(a-1)}{3a^2},\qquad t\equiv-1\pmod\ell .
```

In particular $`K\equiv(a-1)/a^2\pmod\ell`$ is a unit at the second prime as well. Choose multiplicatively independent positive rationals $`r_j`$ sufficiently close to one, with numerators and denominators one modulo $`L=3p\ell`$, so that

```math
\rho_{uv}=\prod_j r_j^{w_j(u,v)}\in(9/10,11/10).
```

For instance, take $`r_j=(1+N)/(1+2N)`$ successively with $`N`$ a sufficiently large multiple of $`L`$ and of all earlier numerators and denominators. The two new integers are coprime to each other and to all earlier ones. Now take $`d`$ arbitrarily large in its prescribed residues with $`K`$ divisible by the denominators of all $`\rho_{uv}`$. This is possible by the Chinese remainder theorem since those denominators are prime to $`3p\ell`$. The target integers $`m_{uv}=K\rho_{uv}`$ are units at both primes and congruent to $`K`$ at both.

### The graph

For every unordered pair of distinct centers $`u,v`$ use separate paths of parts

```math
u\longleftrightarrow R\longleftrightarrow S\longleftrightarrow v
```

with all edges between successive parts and no others for now. The intermediate parts are fresh independent sets of sizes $`r,s`$ congruent to one modulo $`p`$. Their vertices are called helpers. Each helper has a unique center as its root. Each path of parts gives $`rs`$ paths of length three at a degree cost of $`r,s`$ at the two ends.

We arrange exactly $`m_{uv}`$ such paths and total degree $`d`$ at each center. Fix $`h=1+10p\ell`$ and put $`b=d/(a-1)`$. For each pair start with

```math
k=\left\lfloor\frac{m_{uv}-b}{h^2-h}\right\rfloor
```

copies of sizes $`(h,h)`$ and $`m_{uv}-kh^2`$ copies of sizes $`(1,1)`$. The latter number grows without bound as $`d`$ grows, since it is at least $`(hb-m_{uv})/(h-1)`$ and $`\ell>4a+7`$. The degree cost at each end is between $`b`$ and $`b+h^2-h`$. Thus every center has bounded nonnegative excess over $`d`$. The excess is a multiple of $`p`$ since $`(a-1)K\equiv d\pmod p`$. It need not be a multiple of $`\ell`$.

For each unit of $`p`$ in a center's excess, choose an incident pair and replace $`p+1`$ singleton copies by one copy with sizes $`(1,p+1)`$, with the smaller part next to that center. This cuts its degree by $`p`$ without changing the opposite degree or any path count. The unbounded supply of singleton copies suffices even if both ends choose the same pair.

Finally adjoin an independent set $`Z`$ of size $`t`$ joined to all helpers and only to helpers. Take $`t`$ satisfying its two congruences and at least the total helper count $`H=ad`$. This completes $`G`$. Distinct centers have distance three, since their helper neighborhoods are disjoint, and exactly $`m_{uv}`$ paths of length three. A center reaches every helper in at most three steps via $`Z`$, and any two noncenters are within distance two.

There is an independent set of size $`f=t+a`$ consisting of the centers and $`Z`$. Match every helper to a different member of $`Z`$. These edges and the remaining singleton vertices give a clique partition with $`f`$ parts. Taking products of the set and of the partition proves $`\alpha(G_n)=f^n`$. Also the centers with their respective helpers partition the old graph into $`a`$ sets of diameter at most two in $`G`$. Add $`Z`$ to any part. In the strong power distance is maximum coordinate distance, by projecting paths and padding shorter paths with stays. Thus part indices distinguish every pair at distance three, giving $`e_n\le a^n`$, with equality on all center words.

### Divisibility tests

Write $`B=I+A_G`$ and $`W=B^3`$. A useful description of $`W(x,y)`$ is the number of ordered pairs in $`N[x]\times N[y]`$ that are equal or adjacent, where brackets denote closed neighborhoods. On centers the diagonal is $`K`$, since the open neighborhood is independent. The distinct-center entries equal $`m_{uv}`$. We claim

1. Every helper diagonal is divisible by $`p`$ and every off-diagonal entry is prime to $`p`$.
2. On the submatrix of centers and $`Z`$, exactly the diagonals of $`Z`$ are divisible by $`\ell`$.

For the first test reduce the counts modulo $`p`$. Each helper has one root, one opposite part and all of $`Z`$ as neighbors. In counts of intermediate vertices each part has size one modulo $`p`$. The diagonal at a helper is $`1+3(2+t)+2t=7+5t=0`$ modulo $`p`$, since the only edges in its open neighborhood run between the opposite part and $`Z`$.

For a center and a helper, the entry is $`dt`$ plus $`4+d`$ if the center is its root, $`3`$ if the center is the opposite root and zero otherwise. Indeed the $`dt`$ comes from the center's helpers paired with $`Z`$. At its root we count the center with itself and the helper, all its helpers with the root, and the given helper with itself and its opposite part. At the opposite root the three contributions involve the opposite part paired with the center, itself and the given helper.

For distinct helpers the pairs involving $`Z`$ contribute $`5t`$, from the two helper portions on each side and the diagonal of $`Z`$. The rest contributes an integer between zero and six modulo $`p`$. Within the same path of parts it contributes six, both for opposite sides and for distinct copies on one side. Indeed for opposite sides there are two diagonal contributions, two directed middle edges and two outer edges. For copies the three diagonal contributions and four directed edges of a single helper's closed neighborhood outside $`Z`$ lose the diagonal of that helper. For different paths of parts there can only be equality of the roots and incidences of a root with helpers on the other side, giving at most five. Since $`5t\equiv-7`$, all these entries are units.

For a member of $`Z`$ paired with a center, a helper or a different member of $`Z`$, respectively, the residues are

```math
4d,\qquad 6+d+t(H+1),\qquad 4H .
```

Indeed its closed neighborhood is itself and all helpers. Each helper there has one opposite neighbor modulo $`p`$. Pairing against a center's neighborhood gives $`d`$ from the member of $`Z`$, $`d`$ from the root incidences and $`2d`$ from the helper portions. Against a helper's neighborhood each of its two helper portions gives three, its root gives $`d`$, and each member of $`Z`$ gives $`H+1`$. For distinct members of $`Z`$ we count $`2H`$ between helpers and the two members, and $`2H`$ among helpers. These residues are all units by the choice of $`p`$.

For the second test write $`E=\sum_{u<v}m_{uv}`$ for the total number of edges between helpers, using any order of the centers. At a member of $`Z`$ the diagonal is

```math
1+3H+2E\equiv 1+3ad+a(a-1)K\equiv0\pmod\ell.
```

Between different members it is one less. Against a center $`u`$ the exact entry is $`3d+\sum_{v\ne u}m_{uv}`$, since the directed edges from helpers at $`u`$ to opposite helpers now contribute the indicated sum. This is congruent to $`3d+(a-1)K\equiv-1/a\pmod\ell`$. Both tests follow.

### Exact balance

Strong products give $`W_n=W^{\otimes n}`$. For center words $`x,y`$ the entry is

```math
K^n\prod_{j=1}^m r_j^{\sum_i w_j(x_i,y_i)}.
```

Multiplicative independence gives precisely the prescribed balance test for equality with $`K^n`$. Distinct center words are at distance three, so every walk counted by this entry is a shortest path. This proves the lower bounds.

Take any family satisfying the squared equality. For two words cancel identical positions. Every remaining cross entry is prime to $`p`$, so the first test rules out a remaining helper on either side. The second test now rules out a remaining member of $`Z`$. Hence any position containing a noncenter anywhere in the family is constant. Deleting such positions preserves distinctness, and on the remaining words the squared equality is precisely balance by positivity and multiplicative independence. Padding with a common letter if necessary gives the upper bound $`D_n`$.

### Arbitrary distances and a free common multiplicity

Consider a family with a common number $`c`$ of shortest paths on distinct pairs. We may assume it contains at least two words. If $`c=1`$, in each coordinate there can be at most one center, at most one member of $`Z`$, and at most two helpers. Indeed a pair projecting to different centers necessarily has distance three with more than one shortest path. A pair projecting to different members of $`Z`$ or nonadjacent helpers has distance two or three. In that coordinate alone there are at least two paths of length two through helpers or through $`Z`$, respectively. For distance three insert a stay, and in the other coordinates take any walks of the required length with stays allowed. The products are distinct shortest paths since one coordinate realizes the full distance. Thus the projected helpers form a clique, of size at most two. This proves the bound $`4^n`$.

Suppose $`c>1`$, so every pair has distance two or three. Put $`U_n=(I+A_{G_n})^2`$ and $`R=n|V(G)|+1`$. On the family form matrices $`P,Q`$ by taking entrywise logarithms of $`U_n,W_n`$, respectively, and subtracting $`\log c`$ from every entry. For $`U_n`$ use the following convention at zeros. Take the logarithm on the single graph, filling zero entries with any finite value, then sum these matrices over the coordinate projections. This gives the correct logarithm at all positive entries since $`U_n=(B^2)^{\otimes n}`$. The same coordinate sum works directly for $`W_n`$, which is positive. Each pulled-back matrix has rank at most $`|V(G)|`$, so $`P,Q`$ have rank at most $`R`$.

For each distinct pair, either the $`U_n`$ entry or the $`W_n`$ entry counts its shortest paths. Hence the entrywise product of $`P,Q`$ is diagonal. Its rank is at most $`R^2`$ by expanding both matrices into rank-one terms. Delete the at most $`R^2`$ words indexing nonzero diagonal entries. Every remaining word has $`U_n(x,x)=c`$ or $`W_n(x,x)=c`$. In both cases $`U_n(x,x)\le c`$ since adding a stay preserves a walk, and in fact $`U_n(x,x)<W_n(x,x)`$ since there is an incident edge and one can also leave and return in the last two steps.

The matrix $`U_n`$ is a Gram matrix of closed-neighborhood columns. On a pair at distance two these columns are nonproportional, so its entry would be strictly below $`c`$ by Cauchy–Schwarz. Thus every remaining distinct pair has distance three. Now $`Q`$ on this set is diagonal of rank at most $`R`$. Delete its nonzero diagonal positions. All surviving $`W_n`$ entries equal $`c`$, so exact balance bounds the remaining size by $`D_n`$.

If distance three is required from the start, the last argument with $`Q`$ alone works for every $`c`$, including one. This proves the stronger estimate $`b_n^{(3)}\le D_n+R`$.

### Why diameter three matters

For any graph of diameter two the same Gram argument and the logarithmic rank bound for $`P`$ give at most $`R+1`$ words when $`c>1`$. For $`c=1`$ and an independent family, every distinct pair has distance two. No coordinate may have adjacent letters in its projection, since either order of a stay and that edge would work. Every two distinct projected letters must also have a unique common neighbor. If $`s`$ is the maximum size of such an independent set in the single graph, the family has size at most $`s^n`$, attained by taking all words over such a set. Thus for the independent version of the uniform multiplicity problem the root limit in diameter two is always the integer $`s`$.

## Application to a fixed game

Take the fixed finite game of [D. Goel, Theorem 1.1](https://hexagonmath.org/pdf/2612.03670v1#page=2). We use the result of that preprint as an external input. For a game with $`m`$ players let $`A`$ consist of all accepted single-round question and answer records. For player $`j`$ let $`P_j,Q_j`$ be the question and answer projections. Use the integer vector

```math
w_j(u,v)=\mathbf 1_{\{P_j(u)\ne P_j(v)\}}-\mathbf 1_{\{Q_j(u)\ne Q_j(v)\}}.
```

A balanced family preserves the Hamming distance between each two question strings when they are replaced by the corresponding answer strings of the same player. In particular equal questions have equal answers. The resulting partial response functions extend to deterministic strategies, and no two records in the family have the same joint question string. Hence $`D_n\le M_n`$, the maximum winning question count for unrestricted deterministic strategies in $`n`$ parallel rounds.

The reverse rate comparison needs a property stronger than bijectivity. In [Section 4.2 of the construction](https://hexagonmath.org/pdf/2612.03670v1#page=9), fix the finite action and the chosen colors. For each player the honest family preserves Hamming distances.

* The strings $`V_g,U_g`$ are related by the action permutation, and the answer $`Y_g`$ is obtained from $`X_g`$ by that permutation. The players swapping the two masked strings in equation (4.1) use this permutation and its inverse, since the mask bits are transported as well.
* A probe report applies a composition of position permutations to its own received string. Declaration and color reports on fixed questions are fixed across the family, even when their entries vary from position to position.
* The bonus players copy their strings.

Thus every honest family in the lower bound for equation (4.2) is balanced. The number of bonus choices alone gives $`D_n\ge q^n`$ for a fixed integer $`q>8`$ by using the trivial action. By the [matching upper bound in Section 4.3](https://hexagonmath.org/pdf/2612.03670v1#page=10),

```math
\sup_n D_n^{1/n}=\sup_n M_n^{1/n}=\lambda.
```

The questions are uniform and independent, so the optimal probability is $`M_n/2^{mn}`$. Consequently $`\log_2\lambda=m-E`$ for the repetition exponent $`E`$ of that theorem. The computable changes of variables in both directions give the asserted degree. In particular $`\lambda\le a`$ cannot equal the integer $`a`$, and $`a\ge q`$ suffices for the distance-only formula.

### Delay without choosing a multiplicity

Put $`r_n=n^{-1}\log_2 b_n`$ and $`r=\log_2\lambda`$. For every total computable positive integer function $`F`$, for all sufficiently large $`j`$,

```math
1\le n\le F(j)\quad\Longrightarrow\quad |r_n-r|>2^{-j}.
```

Indeed the additive bound and $`M_n\ge q^n`$ give

```math
r_n\le n^{-1}\log_2 M_n+\frac{(n|V(G)|+1)^2+n|V(G)|+1}{nq^n\ln 2}.
```

By [Corollary 4.1 of the same preprint](https://hexagonmath.org/pdf/2612.03670v1#page=10) applied to the identity function, the deficit $`r-n^{-1}\log_2 M_n`$ eventually exceeds $`2^{-n}`$. The correction above is eventually smaller than half that deficit. Applying the corollary again at precision $`j-1`$ to $`i\mapsto F(i+1)`$ proves the claim for all sufficiently large lengths in the indicated window. Finitely many small lengths have a positive minimum absolute error because each $`r_n`$ is computable and $`r`$ is not. This proof does not assume that the off-diagonal maxima are supermultiplicative.

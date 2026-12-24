# Realizing every lower semicomputable rate in the unit interval

We give one vertex-transitive finite graph and computable stationary ergodic laws of entropy one bit. For each such law consider the minimum mutual information rate $`D_G`$ of two stationary copies required to be confusable at every time, as in [the variational formula](Sparse.md).

**Theorem.** On the fixed graph below, for each prescribed finite window length there is one common block law through that length such that the values of $`D_G`$ on computable ergodic inputs of entropy one having those block laws are **exactly** the lower semicomputable reals in $`[0,1]`$. A real is lower semicomputable if it is the limit of an increasing sequence of computable rational approximations, allowing repetitions.

We first use a three-symbol test with symbols $`0,1,*`$. The sole incompatible pair in this test is $`0,1`$. To ensure vertex transitivity of the ambient graph, add a fourth symbol $`\#`$ incompatible only with $`*`$, so the test graph is a square. The constructed inputs need only the first three symbols.

A letter of $`G`$ has coordinates $`(c,t,r,b)`$, with $`c,r,b`$ binary and $`t`$ a test symbol. Two letters are confusable exactly when

* their clock bits $`c`$ agree,
* their test symbols are compatible,
* if their $`r`$ bits agree, their $`b`$ bits agree.

This is the strong product of the edgeless graph on two vertices and two squares, since $`(r,b)`$ gives another square. Thus there are 32 vertices and the graph is vertex-transitive. Each factor admits both an independent pair and a cover by two cliques. Taking products yields $`\alpha(G^n)=8^n`$ and $`\Theta(G)=8`$. The theorem concerns the entire range for specified sources of entropy one. The unrestricted supremum is three bits.

## A closed set of possible relative phases

Write $`\mathbb T=\mathbb R/\mathbb Z`$, and let $`\|u\|`$ be circular distance from zero. Fix any symmetric effectively closed subset $`F`$ of the circle containing zero. This means the complement is given by an enumeration of rational open arcs. We construct a law $`\mu_F`$ with

```math
D_G(\mu_F)=1-2\max_{u\in F}\|u\|.
\tag{1}
```

The construction permits exactly the offsets in $`F`$ between the underlying rotations of two confusable copies. This includes closed sets with no effective approximation from inside.

Fix $`L\ge1`$ so that $`2^L`$ is at least the requested length. Assign levels $`e=L,L+1,\ldots`$ to a fixed effective listing, independent of $`F`$, of triples $`(m,k,s)`$ with $`m\ge3`$, $`1\le k<2^m`$, $`s\ge0`$. Write $`w=2^{-m}`$ and $`d=kw`$. A level is active if the first $`s`$ stages of the enumeration cover the closed arc of radius $`w`$ about $`d`$. This is a finite rational test. The union over active levels of the **open** arcs of radius $`w`$ about $`\pm d`$ equals the complement of $`F`$. In fact each such arc misses $`F`$ by symmetry. Every point outside $`F`$ lies strictly inside some sufficiently fine such grid arc whose closure misses $`F`$, by choosing the nearest grid point. Compactness gives a finite stage covering that closure.

Let $`T_{m,k}`$ on the circle read $`0`$ on $`[0,w)`$, $`1`$ on $`[d,d+w)`$, and $`*`$ elsewhere. The arcs are disjoint. Two readings at displacement $`u`$ are incompatible for some argument precisely when $`\|u-d\|<w`$ or $`\|u+d\|<w`$. In that case they are incompatible on a nonempty open interval of arguments. This follows by taking differences of the two half-open intervals. At a touching endpoint there is no conflict.

## The process

Take a Haar-uniform binary odometer $`x`$, an independent uniform circle phase $`\theta`$ and an independent two-sided sequence of fair data bits $`b_j`$. At time $`j`$ put $`y=x+j`$ and $`\phi_j=\theta+j\sqrt2`$ modulo one. Write $`e`$ for the number of initial zero digits of $`y`$ starting from the least significant digit numbered zero. Ignore the null exceptional clocks for which some $`y=0`$. Put

```math
c_j=\operatorname{digit}_{e+1}(y),\qquad
r_j=\mathbf1_{[0,1/2)}(\phi_j).
```

Use $`t_j=*`$ at levels below $`L`$. Otherwise read the next $`m`$ digits of $`y`$ starting at digit $`e+2`$ as an integer $`M`$ from zero to $`2^m-1`$. Use

```math
t_j=
\begin{cases}
T_{m,k}(\phi_j+Mw)&\text{if active},\\
T_{m,k}(Mw)&\text{otherwise}.
\end{cases}
```

The output is $`(c_j,t_j,r_j,b_j)`$. This is a stationary ergodic process. Indeed a character of the clock times circle has a dyadic rational frequency plus an integer multiple of $`\sqrt2`$, which is integral only for the trivial character. Fourier expansion gives ergodicity, and adjoining the independent mixing bit shift preserves it.

For computability of cylinder probabilities, removing levels above $`E`$ costs at most $`n2^{-E-1}`$ on a window of length $`n`$. The remaining levels require only a finite clock modulus, bounded stages of the enumeration and lengths of finite intersections of circle intervals with computable endpoints. Those lengths can be approximated to arbitrary accuracy by approximating the endpoints, since displacing finitely many endpoints by at most $`\epsilon`$ changes the resulting measure by at most a constant times $`\epsilon`$. The control track $`(c,t,r)`$ has entropy rate zero. Cutting off at a fixed level leaves a finite clock modulus and a finite interval partition for the rotation, with at most linearly many rotation names of length $`n`$ by counting translated endpoints. The entropy rate cost of restoring the omitted symbols is bounded by the binary entropy of the error probability plus that probability times the log alphabet size, by recording error flags and corrections. This tends to zero. Hence the output has entropy rate one.

A window of length at most $`2^L`$ contains at most one level at least $`L`$, since these positions are a single residue class modulo $`2^L`$. If present, condition on its position and level $`e`$, and on the clock digits there through digit $`e+1`$. These determine all other clock readings in the window, since the other levels are below $`L`$. Even conditional also on the phase, $`M`$ is uniform. The grid of $`2^m`$ translates of **any** phase hits each of the two half-open test intervals exactly once. Thus both active and inactive tests give probabilities $`w,w,1-2w`$ for $`0,1,*`$, independently of all the other readings including the $`r`$ bits. This proves exact common block laws. In particular the inactive case does not reveal which arcs have been enumerated.

## All allowed couplings

Lift any stationary confusable self-coupling to the hidden variables by taking conditional laws given each observed track. Such disintegrations exist on these standard Borel spaces. The clock tracks agree and hence the odometers agree almost surely, by the clock argument in [Stationary laws of prescribed degree](Degrees.md). Explicitly, equality along the dense integer orbit forces invariance almost everywhere of the clock reading under translation by the difference of the clocks, by local constancy off zero. A difference of valuation $`k\ge1`$ flips the reading on clocks of valuation $`k-1`$, and invariance under an odd difference would imply invariance under twice that difference.

Let $`u=\theta'-\theta`$. For an active level the times with that level and any one prescribed $`M`$ contain an entire arithmetic progression, since they specify finitely many clock digits. Along that progression the first rotation is dense. Thus any offset in either forbidden open arc produces a conflict. It follows that $`u\in F`$ almost surely. Conversely for every $`u\in F`$ the test tracks at common clock and relative phase $`u`$ are compatible at all times, including inactive times.

For any two starting phases the time frequency of unequal $`r`$ bits is $`2\|u\|`$ by equidistribution of irrational rotation and the length of the symmetric difference of two semicircles. This uses only interval equidistribution, which follows by summing a geometric series for each nonconstant Fourier character and approximating interval indicators from above and below by continuous functions. Bounded convergence and stationarity of the visible tracks imply that the probability of unequal bits is at most $`2\max_{u\in F}\|u\|`$. Given both control words, each time with equal bits permits at most one bit of joint data entropy, and each other time at most two. The control words together have entropy rate zero. The joint entropy rate is therefore at most

```math
1+2\max_{u\in F}\|u\|.
```

Choose a maximizing offset and use the same clock and that fixed phase displacement. Use identical fair data when the $`r`$ bits agree and independent fair data elsewhere, independently across times conditional on the controls. This stationary coupling has the required marginals and attains the bound. The offset need not be computable. Subtracting from twice the input entropy proves (1).

## Selecting the value

Given a lower semicomputable $`\rho\in[0,1]`$, use

```math
F=\{u\in\mathbb T : \|u\|\le(1-\rho)/2\}.
```

Its complement is effectively open by the increasing approximations to $`\rho`$. This includes the full circle when $`\rho=0`$ and the singleton zero when $`\rho=1`$. Formula (1) gives exactly $`\rho`$. For instance one may take the halting probability of a universal prefix-free machine. More elementarily, for the halting set $`K`$ one can take $`\sum_{i\in K}2^{-1}4^{-i}`$ and recover its bits by the geometric gap argument of [the degree construction](Degrees.md).

Conversely $`0\le D_G\le h(\mu)=1`$ by subadditivity and the diagonal coupling, and the effective upper bound on maximum joining entropy proved in [the same note](Degrees.md) gives lower semicomputability. This proves the classification.

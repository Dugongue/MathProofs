# Universal optimal rate sets by changing one receiver price

Fix $d\ge1$ and an odd $g\ge3$. A negative index for a closed subset of the unit cube enumerates rational open boxes deleting its complement. Use the closed vector-linear rate region of a single-unicast undirected index coding problem, with a rate for **every** receiver.

**Theorem 1.** There is one finite graph with positive rational receiver prices, one of which can vary, having the following property. Given a negative index for any nonempty convex closed $P\subseteq[0,1]^d$, one can choose a rational value of that one price so that the **whole maximizing face of the entire rate region** is rationally affinely isomorphic to $P$. The same graph, prices and identifications work over every field of characteristic different from two. The unknown-pair graph has maximum degree three, girth $g$, and maps to the $g$-cycle. All prices can stay in $[1,1+\epsilon]$ for any prescribed rational $\epsilon>0$. Even an open interval of prices works per index, with the same face throughout.

**Theorem 2.** On five subspaces over every field, a fixed flag of $d+4$ dimension observations has the same universality on its entire closed normalized region. The maximizing functional has the form $f+p h$ with fixed rational linear forms and one rational parameter. Normalization sets the last observation to one.

The index-to-price rules are computable for the fixed hosts. Both conclusions use only one linear optimization. In [the previous price construction](../RankGeometry/Observations.md) the optimization takes place inside a previously selected face. In general an exposed face of an exposed face need not be exposed in the original body. We give a linear error bound uniform over infinitely many choices of second objective.

## 1. A polygon enforced by ranks

Work on a space of dimension $D$ over any field. Use idempotents $E,Y$ and endomorphisms $T,U,V,R,B$ with equations
$$
 TE=ET,\quad TU=UT,\quad U=U(I-E),\quad VU=I-E,\quad U=TR,\quad T=UVT,
$$
$$
 E-Y=BTE,\qquad EY=YE=Y,\qquad TY=0.
$$
Write $X=\operatorname{rank}E$, $Z=\operatorname{rank}Y$. If each equation has residual of rank at most $\eta$, then for an absolute constant $C$ and **all** $n\ge2$,
$$
 \ell_n(X,Z):=\frac{2}{n-1}X-Z\ \le\ \frac{2D}{n(n-1)}+C\eta. \tag{1}
$$
Idempotence itself may be approximate. On the invariant kernel of $E^2-E$ retain $E$, extending by zero on a complement, and similarly for $Y$. This changes each operator by rank at most $\eta$, so costs only a fixed factor in (1) by telescoping. Likewise we may make $T$ block diagonal for $E$ by discarding two off-diagonal blocks of rank $O(\eta)$ by commutation.

Put $r_i=\operatorname{rank} T^i$ including $r_0=D$. Then
$$
 r_{i+1}=\operatorname{rank}(T^i U)+O(\eta)
 =\operatorname{rank}(UT^i)+O((i+1)\eta)
 =\operatorname{rank}((I-E)T^i)+O((i+1)\eta).
$$
Indeed $U=TR$ gives one inequality for the first step and $T=UVT$ the other. Commuting through the power costs $O(i\eta)$ and the final comparison uses $U=U(I-E)$ and $VU=I-E$. Since $T$ preserves both blocks, $r_i-r_{i+1}$ is therefore $\operatorname{rank}(T^i E)+O((i+1)\eta)$. The kernel of $T$ inside $E$ has dimension at most $Z+O(\eta)$ by $E-Y=BTE$. Each successive power on that block loses at most this many dimensions. Summing for $0\le i<n$ yields
$$
 D\ge nX-\binom n2 Z-O(n^2\eta).
$$
Division gives the uniform bound.

For each $m\ge2$ use one nilpotent shift chain of each length from one to $m$. Let $E$ select the longest chain and $Y$ its terminal position. Map the other chains by $U$ in order onto the final segments of the chains one longer, omitting their first positions. Kill the longest chain. This intertwines $T$ and maps the complementary block bijectively onto $\operatorname{im}T$. Use its partial inverse for $V$, lift $U$ through $T$ for $R$, and reverse the shift on the longest chain for $B$. All equations hold and the normalized pair is
$$
 (x_m,y_m)=\left(\frac2{m+1},\frac2{m(m+1)}\right).
$$
This saturates both (1) for $n=m,m+1$. Any strict convex combination of these two bounds has this unique equality pair at zero error, since the two lines intersect there. Thus the objective $pX-Z$ works for the entire interval $2/m<p<2/(m-1)$, with the same uniform error constant.

## 2. One common convex constraint

Enumerate deletion programs with indices $m\ge2$ and let $P_m$ be their surviving sets, allowing empty and nonconvex sets. Use the convex hull $H$ of zero and
$$
 (x_m,y_m,x_m z),\qquad z\in P_m .
$$
The generator set is compact by convergence to zero. At stage $s$ keep the finite-stage surviving sets through $s$ and bound the later terms by the cube $[0,x_{s+1}]^{d+2}$. These are decreasing finite unions of rational polytopes with the intended intersection. Their convex hulls intersect in $H$ by compactness of the coefficients and points in convex combinations of at most $d+3$ terms. Thus $H$ is co-c.e. closed. For $P_m$ nonempty convex, the slice at $(x_m,y_m)$ is exactly $x_m P_m$, since $p x-y$ strictly separates that generating component from every other one for $p$ in the indicated interval.

Use [Chen, Corollary 8](https://arxiv.org/pdf/2612.24922#page=20) in the form used in [the unweighted realization](../UnweightedRankUniversality/Proof.md), §6. A finite system of homogeneous linear constraints on subspace ranks gives the coordinates of $H$ up to a fixed integer scale on the closed total-rank-one section. Add the independent system of §1 on a space of the same dimension, equating the first two output proportions with the ranks of $E,Y$ divided by that dimension. Only the desired fibers need to lift. For those fibers take arrangements approaching the required point, and repeat them so the dimension is a multiple of $m(m+1)/2$. Place repeated triangular chains in that dimension. The two links then have vanishing relative error. No quantitative stability of Chen's system is being assumed.

## 3. The graph and its penalty

Use §§3–6 of [the unweighted realization](../UnweightedRankUniversality/Proof.md). In its §4 four-copy corner $e$ add the equations of §1 with identity $e$ and all their reversals, before concealing the input signs. Use corner matrix variables for the endomorphisms. Use two extra corner idempotents for $E,Y$ and link their ranks to the first two output projections by the rectangular inverse identities of that section. These are rank links only. For the forward construction put chains in an orthogonal basis for the chosen nondegenerate form, so $E,Y$ are self-adjoint. The other matrices and their reversed words are realized as a matrix and its adjoint by the four-copy formula. Rectangular comparisons tolerate the vanishing relative errors by matching up to the smaller dimension. The same finite-extension and restriction-of-scalars argument applies over finite fields. Conceal these extra signs just like all non-output signs. Thus the rank rigidity construction there applies unchanged, with precisely the original output coordinates visible.

Write $S$ for the cycle upper bound on the sum of rates and $b$ for the fixed scaling of the designated receivers. At equality in the sum bound all rates are fixed rational affine functions of the output vector in $H$, with the first two designated rates $r_x=x/b,r_y=y/b$. Every required fiber lifts by §2. We need in addition, on the **entire** region,
$$
 b\,\ell_n(r_x,r_y)\le 2/(n(n-1))+C'\left(S-\sum r_v\right) \qquad(n\ge2). \tag{2}
$$

For a code of broadcast length $c$ write $\delta=c(S-\sum r_v)$. Work modulo errors of rank $O(\delta)$, with constants for the fixed finite construction independent of field, length and $n$. Such errors are preserved under finite sums and multiplication by arbitrary matrices. Rank equalities below have additive errors $O(\delta)$. All idempotent repairs cost this much by the kernel argument of §1.

* On an even cycle the sum of edge slacks in dimensions is twice the cycle deficit, at most $2\delta$. For adjacent annihilating idempotents the rank of their sum minus identity is the slack. Thus the alternating labels are complements to this precision. The two matching links between copies give the two mutual inclusions in both product orders, hence agreement to this precision. Conflicts on labels hold modulo these errors.
* Each odd cycle position is a subevent of its label to this precision by its complementary link. For idempotents $A$ under $B$ this means $AB=BA=A$ modulo the errors, giving $\operatorname{rank}A\le\operatorname{rank}B+O(\delta)$ and equality of matrices modulo errors when ranks agree to this precision. Indeed $B-A$ is approximately idempotent and annihilates $A$ to this precision. Ranks of a fixed sum of pairwise approximately annihilating idempotents add within $O(\delta)$, by concatenating them into a row and column whose reverse product is approximately block diagonal, then sandwiching the sum to obtain the square of that reverse product. The three mutually conflicting labels have total rank at most $c+O(\delta)$. The odd cycle loses at most $\delta$ from its bound, so every position agrees with its label and the triple sum equals identity modulo errors (repair the approximately idempotent sum). Splitting longer partitions reverses by the same finite identities.
* All finite polynomial identities in the cited sign conversion therefore hold modulo these errors. In the rank comparisons the anticommuting partner gives conjugate opposite parts, hence equal dimensions up to $O(\delta)$. The spare blocks thus have the principal block dimension up to this error. Copies and sums in the rigid comparisons preserve their prescribed linear rank equations up to the same order. In particular if there are $b_0$ blocks then the principal block has dimension $c/b_0+O(\delta)$. The four equivalent corner parts give $\dim e=c/(4b_0)+O(\delta)$, with $b=4b_0$. The two designated output ranks inside this corner are $cr_x,cr_y$ up to $O(\delta)$ by the rank equations fixing the sign distributions. Rectangular inverse identities transfer these ranks to $E,Y$ since ranks of each product are bounded by the intervening supported dimension. One can compress to a repaired corner throughout, because the support equations lose only $O(\delta)$ rank.

Applying (1) in that corner and dividing by $c/b$ proves (2), since the coefficients are bounded uniformly. Closure preserves each inequality. For $2/m<p<2/(m-1)$ take the same strict convex combination as in §1. Maximize
$$
 M\sum r_v+b(p r_x-r_y)
$$
with one integer $M>C'$ sufficiently large. Leaving the sum face strictly loses, since that face attains the combined upper bound for the promised indices. Within it exactly the prescribed fiber maximizes. Divide prices by $M-b$ and choose $M$ large enough that $(M+2b)/(M-b)\le1+\epsilon$. Only the price of the first designated receiver changes. This proves Theorem 1.

## 4. A flag with one objective

Here are implementation details over arbitrary fields. Use the construction of [the sharp flag theorem](../IntrinsicUniversality/Flags.md), §3. We spell out why its finite tests control (1) linearly. Use three independent copies of the space $W$ spanned by the rank arrangement, together with graphs identifying the first with each other copy. The sum of the three copies is the new input ambient space. Require all extra variables contained in that sum. Add the linear constraints of §2 and use $d+2$ subspaces inside $W$ as the outputs, requiring the designated scaled dimensions. In this paragraph the cost of a failed containment is the dimension lost on intersecting with the proposed container. Use both directions for equality, and the dimension of intersection for independence.

Represent $A$ by the relation $(w,-Aw)$ between two copies. Require containment in their sum, zero intersection with the target and spanning the pair together with the target. For composable relations in slots $12,23$, their sum intersected with slots $13$ represents the product in application order, by cancellation in the middle. The identity links in either direction transport a relation to any ordered pair by changing one endpoint at a time through the spare slot (the six ordered pairs form a connected cycle under these changes). The link between copies two and three is obtained by composition. Thus all word equalities are term equalities. The rank of a map is the dimension of its image, obtained by adding the source to its graph and intersecting with the target. Use a new projection $F$ for $I-E$, requiring $F^2=F$, $EF=FE=0$ and $\dim\operatorname{im}F+\dim\operatorname{im}E=\dim W$. Replace $E-Y=BTE$ by just
$$
 \dim\operatorname{im}E-\dim\operatorname{im}(TE)\le\dim\operatorname{im}Y .
$$
This suffices for the sole use of that equation, the kernel estimate. The other equations are word comparisons, using $F$ in place of $I-E$. Link the image dimensions of $E,Y$ to the first two output dimensions.

If the sum of all costs and absolute dimension errors (positive parts for inequalities) is $q$, the same tests yield actual matrices on $W$ with errors $O(q)$. To see this, trim the second and third slots successively to independence and adjust their dimensions to $\dim W$ using fresh ambient directions if necessary. The changes cost $O(q)$ dimensions because the identifying graphs are required to complement each axis in the pair and the original slots are independent up to cost $q$. The dimension distance $\dim(A+B)-\dim(A\cap B)$ does not increase under adding or intersecting with a fixed space, by comparing nested spaces through their common intersection. Thus fixed terms incur only $O(q)$ change. Intersect each graph with its pair, discard the vertical kernel by choosing a complement and extend the resulting partial map on the missing source dimensions. All these losses are $O(q)$ by the three graph tests. For the identifying maps the remaining kernel is also $O(q)$, so modify there to obtain isomorphisms. Now equality of graphs up to this distance gives equality of maps up to rank $O(q)$ by their common graph. Repair $E$ to idempotence as before. From $EF=FE=0$ up to error, $F$ differs by rank $O(q)$ from its compression to the complementary block. There it is approximately idempotent of nearly full rank by the dimension equality, hence within rank $O(q)$ of identity. This proves the claimed accuracy and the kernel estimate survives making $T$ block diagonal.

For precision about normalization, let $a,h$ be the first and last observed dimensions and $\Delta=2a-h$. In the cited flag construction the sum of bad dimensions and good codimensions is $O(\Delta)$: each bad term is contained in $L$, each good term contains the intersection of good terms, and $\dim L+\dim V-\dim G\le\Delta$ there. Each containment cost is bounded by its bad dimension plus good codimension. Every slot identification, copied dimension and tested inequality thus loses only $O(\Delta)$ by the finite dimension comparisons in that construction. Explicitly, pair sums compare the three dimensions of each identification up to these costs, disjoint slots add up to their accumulated overlaps, and each injection test bounds its left dimension by the right plus the containment and intersection costs. This gives $q=O(\Delta)$ above. If $b'$ counts the outer slots, $h=6b'\dim W+O(\Delta)$ since the input span has dimension $3\dim W+O(\Delta)$. The first two successive increments $u,v$ after $a$ differ from $X,Z$ respectively by $O(\Delta)$ by the partial-sum estimate of §1 there. These are finite comparisons with constants independent of $n$.

Consequently on $h=1$,
$$
 6b'\ell_n(u,v)\le 2/(n(n-1))+C''\Delta .
$$
This homogeneous estimate passes to the closed cone. Maximize $6b'(pu-v)-M\Delta$ with integer $M>C''$. The exact limiting lifts of §2 give equality at the combined bound by the flag construction, and every optimizer must have $\Delta=0$. At zero defect the normalized increments record precisely the scaled output coordinates and no others. This gives the asserted face. The cyclic substitution of that theorem leaves all profiles unchanged on five variables.

## 5. An application to rational inputs

Use $d=4$ and the uniformly computable bodies for sentences of second-order arithmetic from [the orbit construction](../RankGeometry/Orbits.md), §5, rescaled into the cube. They have uniform negative indices, since disjointness of a closed rational box from a computably compact body is semidecidable. Use the same procedure for its fixed comparison body. Thus comparing the abstract face order at a varying rational price with the order at a **fixed rational price**, directly on one entire rate region or normalized flag, tests full second-order arithmetic truth on a computable sequence of prices. This makes no upper-bound claim on arbitrary price inputs.

These proofs are informal and depend on the realization and compression results cited above.

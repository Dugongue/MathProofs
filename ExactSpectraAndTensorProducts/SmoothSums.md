# Which compact sets have all finite sums universal with prescribed derivative modulus?

Write $\omega$ for any continuous nondecreasing concave modulus on $[0,\infty)$ with $\omega(0)=0$ and $\omega(t)>0$ for $t>0$. Put $\psi(t)=t\omega(t)$. This includes every Hölder exponent $0<\alpha\le1$, with $\psi(t)=t^{1+\alpha}$. Write $C^{1,\omega}$ for $C^1$ with derivative of modulus at most a constant times $\omega$ on compact intervals.

Let $A\subset\mathbb R$ be nonempty compact. Let $\mathcal S(A)$ consist of all finite real linear sums $S=a_1 A+\cdots+a_h A$, with independent choices of the points.

**Theorem 1.** The following are equivalent.

1. For every $S\in\mathcal S(A)$ and every measurable $E\subset\mathbb R$ of positive measure, some increasing $C^{1,\omega}$ diffeomorphism $f$ of the line has $f(S)\subset E$.
2. Every $S\in\mathcal S(A)$ satisfies both tests below. Constants may depend on $S$.
   * **Branching.** For some $0<\eta<1/4$ and integer $n$, $S$ contains no $\eta$-separated binary tree of depth $n$.
   * **Differences.** For some integer $N$ and all sufficiently small $r>0$, $(S-S)\cap[-r,r]$ can be covered by $N$ intervals of length $\psi(r)$.
3. In (1) one may additionally prescribe any $\varepsilon>0$ and require, for some $\lambda>0$,
$$
 f'|_S=\lambda,\qquad
 \sup_x|f'(x)/\lambda-1|<\varepsilon,\qquad
 |f'(x)-f'(y)|\le\varepsilon\lambda\omega(|x-y|)\quad(x,y\in\mathbb R).
$$

A tree of depth zero is one point. A tree of depth $n+1$ consists of two trees of depth $n$, with chosen points $a<b$ in the respective leaf sets, each leaf set of diameter at most $\eta(b-a)$. We impose no lower bound on relative scales at successive splits.

The two tests on **one** $S$ already suffice to embed that $S$ as in (3). If branching fails, one can avoid $S$ itself. If differences fail, one can avoid $(S-S)+(S-S)$. In both cases the avoiding target can be compact in $[0,1]$ with measure arbitrarily close to one. This distinction explains the quantifier over sums.

**Corollary 2.** An infinite compact metric space has a homeomorphic copy $A$ with property (1) if and only if some finite Cantor–Bendixson derivative is empty. In the positive case $A$ can be chosen inside any prescribed nonempty perfect subset of the line.

The fixed modulus changes the answer for Cantor sets compared with [Okechukwu, *Cantor sums in sets of positive measure*](https://hexagonmath.org/2701.00776v1) and [*Repeated Cantor summands without a summability assumption*](../GraphRanksAndUniversality/CantorSums.md). We use the finite tree test of Okechukwu and Yavicoli and a quantitative finite version of [Ganz's two-summand obstruction](https://hexagonmath.org/2612.05234v1). The positive direction replaces the variable-accuracy stages by boundedly many corrections on each branch.

## 1. How to move every child of a cluster

Fix $S$ satisfying the two tests. The singleton is immediate. We use $D=S-S$. The difference test implies the following estimate for every fixed $c>0$, all sufficiently small $R$, and every compact $F\subset[0,1]$. Put
$$
 G(F)=\{y\in F : \ \operatorname{dist}(y+d,F)\le c\psi(|d|)\text{ for all }d\in D,\ |d|\le R\}.
$$
This set is compact, with the empty case defined separately. For some constant $C$ independent of $F,R$,
$$
 |[0,1]\setminus G(F)|\le C|[0,1]\setminus F|+2R.                       \tag{1}
$$
Indeed a failure from $y\in F$ sending $y+d$ outside $[0,1]$ costs at most $2R$ in total. Otherwise charge it to a component of $[0,1]\setminus F$ of length $l>0$. We have $c\psi(|d|)<l$, even for a component meeting the boundary. Put $r=\min(R,\psi^{-1}(l/c))$. The possible shifts belong to at most $N$ intervals of length $\psi(r)\le l/c$. Thus the offending $y$ for this gap are covered by intervals of total length at most $N(l+l/c)$. Summation proves (1). No summability of the scales is needed.

We next construct a rooted tree of nonempty compact pieces of $S$. At each nonsingleton node $P$ of diameter $r$ partition into finitely many children of diameter at most $\eta r$ with pairwise distances at least $\kappa r$, for a fixed $\kappa>0$.

To see this for small $r$, take $N+1$ closed disjoint bands in $(0,r)$ of the form $[\eta t,t]$, scaled copies of the same fixed list at $r=1$. The gaps between bands are fixed positive multiples of $r$. Since $\psi(r)=o(r)$, some band misses $D$. The relation $|x-y|<\eta t$ on $P$ is an equivalence relation by the missing band and $2\eta<1$. Its classes work with a uniform lower bound on $t/r$. For larger pieces a finite preliminary construction suffices. Indeed $S$ contains no interval by branching, so cuts outside $S$ give finite partitions into compact pieces of arbitrarily small diameter. Iterate these partitions with child diameters at most $\eta r$ through the finitely many initial levels required. Decrease $\kappa$ to include their positive separation ratios.

The **rank** of a piece is the maximum depth of a separated binary tree in it, at most $n-1$. To ensure that at most one child can have its parent's rank, use the following more precise choice of partitions. For the small pieces just constructed, child diameters are at most $\eta$ times their mutual distance since they are below $\eta t$ and distances exceed $t$. For larger pieces one need not use the rank at all. Simply charge one step per preliminary level. At each small piece choose the unique child of equal rank if present, otherwise any one. Choose any child in the preliminary levels. Call these the preferred children. Every infinite or terminated branch takes at most $k$ nonpreferred steps for some finite $k\ge1$, by rank descent. Every piece has a representative obtained by following preferred children until termination or taking the unique point in the nested intersection. Preferred children have the same representative as the parent.

Set $D_0=\operatorname{diam} S$. Choose a small $c_0>0$ and then a small $\lambda>0$. Normalize the target for now to a compact $F_0\subset[0,1]$ of measure arbitrarily close to one, by a positive affine change of target, inner regularity and the density theorem. We need shifts $\lambda d$ of tolerance $\lambda c_0\psi(|d|)$, $d\in D$. To keep the constants in (1) independent of $\lambda$, apply the estimate in the original source units. More explicitly choose a fixed $R>0$ strictly inside the range of the small-scale estimate and put
$$
 F_{i+1}=\{y\in F_i : \ \operatorname{dist}(y+\lambda d,F_i)\le \lambda c_0\psi(|d|)\text{ for every }d\in D\}.
$$
For $|d|\le R$ the preceding gap argument with $l$ replaced by $l/\lambda$ has the same constant $N(1+1/c_0)$ in target units. For $|d|>R$ a charged gap must have $l>\lambda c_0\psi(R)$, so all offending points for that gap lie in an interval of length at most $l+2\lambda D_0\le l(1+2D_0/(c_0\psi(R)))$. Escapes from $[0,1]$ cost at most $2\lambda D_0$. Thus
$$
 |[0,1]\setminus F_{i+1}|\le C'|[0,1]\setminus F_i|+2\lambda D_0
$$
with $C'$ independent of $\lambda$. Taking $\lambda$ small and then the initial missing measure small gives $F_k\ne\varnothing$.

Assign the root representative a value in $F_k$. Whenever a representative has assigned value $y\in F_i$, give its preferred child the same value and index. At a nonpreferred child, if the representatives differ by $d$ (child minus parent), assign a point of $F_{i-1}$ within $\lambda c_0\psi(|d|)$ of $y+\lambda d$, and reduce the index by one. Here $i>0$ by the branch bound. Along any branch the representative eventually stays fixed and equals the limiting source point. This defines a map $g:S\to F_0$ consistently since a representative always follows the preferred branch from its node.

At the first divergence of $x,y$, the parent diameter $r$ is at most $|x-y|/\kappa$. The two paths from there use at most $2k$ corrections. By concavity, for $\kappa\le1$ we obtain
$$
 |g(x)-g(y)-\lambda(x-y)|\le 2k\lambda c_0\kappa^{-2}\psi(|x-y|).       \tag{2}
$$

On each bounded complementary gap $(u,v)$ of $S$, of length $l$ and secant slope $a$, integrate the derivative
$$
 \lambda+6(a-\lambda)t(1-t),\qquad t=(x-u)/l.
$$
Use slope $\lambda$ on the outer rays and on $S$. The integral gives the correct endpoint values. By (2), $|a-\lambda|\le K\lambda c_0\omega(l)$ where $K=2k\kappa^{-2}$. The derivative on the closed gap has oscillation between two points at distance $h$ at most $6K\lambda c_0(h/l)\omega(l)\le6K\lambda c_0\omega(h)$. Crossing gaps costs at most twice this bound by comparison at intervening endpoints. This gives continuity, and (2) gives differentiability on $S$ by splitting secants into gaps at the intervening endpoint. Choose $c_0$ initially so small that $12K c_0\max(1,\omega(D_0))<\min(\varepsilon,1/2)$. This proves (3) of the theorem after undoing target normalization, which scales $\lambda$ by the same factor. Inverse regularity follows from the derivative lower bound and concavity.

## 2. Necessity of the branching test

Suppose that arbitrarily deep trees occur for every $\eta$. They then occur with arbitrarily small total diameter for fixed $\eta$, by passing down a fixed number of levels. Fix $T\ge2$ and a deletion budget $\xi>0$. We will hit every proposed image in $[0,1]$ with
$$
 T^{-1}\le f'\le T,\qquad |f'(x)-f'(y)|\le T\omega(|x-y|)
$$
on the convex hull of $S$, using an open set of measure less than $\xi$ in $[0,1]$.

We use [Okechukwu, Lemma 6.2](https://hexagonmath.org/pdf/2701.00776v1#page=17), following [Yavicoli](https://arxiv.org/abs/2612.43180). On the full binary tree of depth $n$ give each internal vertex an independent uniform mark on the circle. A path must have a common parameter $t\in J=[1/2,3/4]$. Each left turn requires the corresponding mark to be within $\delta$ of $[0,1-t]$, and each right turn within $\delta$ of $[0,t]$, on the circle. The probability of any such path is arbitrarily small for suitable $n$ and $\delta>0$.

Choose a finite set $C$ of positive numbers with the interiors of $cJ$ covering $[1/T,T]$. Take the probability above less than $\xi/(2|C|)$. Choose $\eta$ small and select a depth-$n$ tree of diameter $r$ so small that $T(\eta+\omega(r))<\delta\min C$. At each vertex $v$ with chosen leaves $a_v<b_v$ write $d_v=b_v-a_v$. For each $c$ use independent uniform shifts $s_v$ and the marks at $y$
$$
 R_v(y)=y/(cd_v)+s_v\bmod1.
$$
For fixed $y$ these are independent uniform. Hence some shifts give a set of $y\in[0,1]$ admitting a path of measure below $\xi/(2|C|)$. This set is compact by finite union and projection with compact parameter. Union over $c$ and enlarge to an open set costing less than $\xi$.

For a proposed $f$ choose $c$ so $t=f'(x_0)/c\in J$ at a fixed leaf $x_0$. At $v$ go left if $R_v(f(a_v))\in[0,1-t]$, otherwise right. For the eventual leaf $z$, its mark on a left turn is within $T\eta/c$ of that tested mark. On a right turn its mark is within $T(\eta+\omega(r))/c$ of the tested mark plus $t$ modulo one, by the mean value theorem. Thus $f(z)$ belongs to the open set. Sum the deletion budgets over integer $T$ and take the compact complement in $[0,1]$. This proves the asserted avoidance.

## 3. A finite obstruction with room for nonlinear errors

The following version of the reverse frequency argument of [Ganz](https://hexagonmath.org/2612.05234v1) keeps a prescribed error on every entry. Write $\|x\|$ for distance to the nearest integer.

**Lemma.** Given $T\ge2$ and $0<p<1/16$, there are $q\in\mathbb N$, $\rho>0$ and $\sigma>0$ with the following property. Take $q+1$ points $z_0,\ldots,z_q$ and put $r_j=|z_j-z_0|>0$ for $1\le j\le q$. Suppose $r_1<1/T$ and $r_{j+1}\le\rho r_j$. There is a compact subset of $[0,1]$ of measure greater than $1-4p$ avoiding the following configurations. They comprise an anchor $x$, row centers $w_i$ for certain designated early indices $i$ and entries $y_{ij}$ for certain later indices $j$ assigned to those rows, as specified in the proof. They satisfy
$$
 r_i/T\le |w_i-x|\le T r_i,\qquad
 |y_{ij}-w_i-\tau(z_j-z_0)|\le \sigma r_q
$$
for one $\tau\in[1/T,T]$. In particular it suffices that the configuration be available for every $i<j$.

**Proof.** Put $L=T^2$ and use normalized scales $r_j/T$. Fix an integer $K>8/p$ and phases $\theta_j=j/K$ for $1\le j\le K$. Choose an integer $C>100L/p$ and let $m=(2C)^K$. Choose $H$ large enough that $(1-(8L)^{-m})^H<p$.

Use $Hm$ row scales $u_i=r_i/T$ in order, $m$ per stage $s=1,\ldots,H$. Append one buffer scale $u_{Hm+1}$. Use the following $HK$ normalized scales for columns, in **reverse stage order** $H,\ldots,1$ and in increasing local index $j=1,\ldots,K$ within each stage. This specifies $q=Hm+1+HK$. Write $d_{sj}$ for these scales and $v_{sj}$ for the corresponding signed differences $z_{\mathrm{index}}-z_0$. All rows of a stage use all its columns. Denote their entries by $y_{i,sj}$.

At stage $s$ enumerate the $m$ frequency corrections
$$
 B_{s,l}=\sum_{j=1}^K b_j/(C d_{sj}),\qquad b_j\in\{0,\ldots,2C-1\},
$$
using $1\le l\le m$, and put $B_{s,0}=0$. For every $A\in\mathbb R$ and allowed $\tau$ some $l$ satisfies
$$
 \|(A+B_{s,l})\tau v_{sj}-\theta_j\|<p/8\quad(1\le j\le K).
$$
Indeed choose digits from smallest scale to largest. The mesh at the current scale has magnitude between $1/C$ and $L/C$ and spans more than a period. Later digits change the phase by at most $2L\rho/(1-\rho)$. By the same geometric sum,
$$
 L\max_j d_{sj}\sum_{a>s}\max_l B_{a,l}\le 2L\rho/(1-\rho).
$$
Choose $\rho<1/2$ so small that this bound is below $p/16$, $100LHm\rho<p$, and $2L\rho<1$. Any sum of one correction per stage has magnitude at most $4T/r_q$. Choose $0<\sigma< p/(64T)$, so entry errors after multiplication cost less than $p/16$, and all entries are within $u_{Hm+1}$ of their centers.

At row position $i$ place a periodic mask of half-open intervals of length $u_i/2$ and period $4Lu_i$, with independent uniform shift. Give each $y$ a label $I_s(y)$ equal to the first local index of a mask in stage $s$ missing $y$, or zero if none. The probability of zero is $(8L)^{-m}$ independently across stages. By averaging fix masks for which the subset of $[0,1]$ never receiving zero has measure less than $p$, and discard it. Discard also all points within $2L u_{i+1}$ of any endpoint of mask $i$ for every $i$. This costs less than $p$ by the ratio bound, since at most $10/u_i$ endpoints per mask have these neighborhoods meeting $[0,1]$. Put
$$
 B(y)=\sum_s B_{s,I_s(y)}.
$$
Discard the points with $\|B(y)y+\gamma\|\le p/2$, for a shift $\gamma$ costing at most $p$ by averaging. Take a compact subset losing less than another $p$.

If the configuration survives, take a stage $s$ with $I_s(x)=0$. Each row center $w_i$ there agrees with the anchor on all earlier masks by the endpoint margins. Its displacement takes it outside mask $i$, being larger than the interval length and smaller than the intervening gap. Thus its local label equals its local row index $l$. Every entry of this row has all the center's labels by the endpoint margins at the center. Their common frequency is $A+B_{s,l}+R_l$, where $A$ is the sum from earlier stages, independent of $l$, and $0\le R_l\le\sum_{a>s}\max_h B_{a,h}$.

Choose $l$ by the frequency approximation for this $A$ and $\tau$. In its row each entry phase $B(y_{i,sj})y_{i,sj}+\gamma$ is within $p/4$ modulo one of $B(w_i)w_i+\gamma+\theta_j$ by the three error bounds. One of the latter phases has distance at most $1/(2K)$ to zero. This contradicts the phase deletion. $\square$

## 4. Necessity of the difference test

Let $D=S-S$. Suppose the covering numbers in the test are unbounded as $r\downarrow0$. Fix $T,p$ and the lemma's constants. For any constant $B>0$ the set $D\cap[-r,r]$ then has arbitrarily large subsets with mutual distances at least $B\psi(r)$ for arbitrarily small $r$. Otherwise covering by intervals of radius $B\psi(r)$ about a maximal separated subset and subdividing would give the missing bound.

Such a subset, sufficiently large, contains $z_0,\ldots,z_q$ as in the lemma. Here are details. Color increasing triples by whether their left gap is smaller than $\rho$ times their right gap, the right gap smaller than $\rho$ times the left, or neither. By finite Ramsey take a large homogeneous subset. In the third case each adjacent gap is at least $\rho/(2+\rho)$ times the diameter, by comparison with the larger of the two flanking intervals to the extreme points. This bounds the size. In either other case take the appropriate extreme point as $z_0$ and list $q$ others in decreasing order of distance from it. The desired ratios follow by considering triples with that extreme. We may suppose $2r<1/T$.

Consider $f$ satisfying the derivative bounds of §2 on the convex hull of $D+D$. Take
$$
 x=f(2z_0),\quad w_i=f(z_i+z_0),\quad y_{ij}=f(z_i+z_j),\quad \tau=f'(2z_0).
$$
The mean value theorem gives the row bounds and an entry error at most $2rT\omega(4r)\le8T\psi(r)$. Choosing $B>8T/\sigma$ makes this at most $\sigma r_q$. The lemma avoids all these images. Intersect the compact avoiding sets for integer $T$ with summably small budgets. Since $D+D\in\mathcal S(A)$, this proves necessity and finishes Theorem 1.

## 5. The topological consequence

Write $X^{(j)}$ for the $j$th iterated derived set, starting with $X^{(0)}=X$. If all finite derivatives are nonempty then every copy $A$ contains trees of every finite depth for every $\eta$. Indeed in any neighborhood of a point of $A^{(j+1)}$ choose two distinct points of $A^{(j)}$. Use disjoint neighborhoods so small that any chosen leaves in them are separated by at least half the distance of these points, and the two diameters are at most $\eta$ times that lower bound. Apply induction inside the neighborhoods. This contradicts branching.

Conversely suppose $X^{(k)}=\varnothing$. The space is countable, since each layer is discrete in a second-countable space. It has a clopen basis, using balls of radii outside the countable distance sets. It embeds in the compact space of binary sequences with at most $k$ ones. To see this, the last nonempty layer is finite by compactness. Partition into finitely many clopen pieces, each with just one point of this layer. Give each piece a distinct first-one position in an initial finite block. Inside a piece with top point $x$, use a decreasing clopen neighborhood basis at $x$ to partition the complement of $x$ into countably many compact clopen pieces of lower height. The same inductive encoding works with countably many top pieces by assigning each its own one position, starting subsequent codes strictly later. Explicitly, in the remaining coordinates send $x$ to all zeros, split each of the lower pieces by its finitely many top points and enumerate the resulting pieces, marking membership in piece $i$ by a first one at position $i$. Repeat after that position. The height drops at every marked step. Compactness and continuity at each all-zero tail, since these indices escape every finite set on approach to the top point, give the embedding.

Given a nonempty perfect $P\subset\mathbb R$, realize these sequences in $P$ as follows. Start at an arbitrary point and enumerate the vertices of the full binary tree with parents first. At vertex $j$ keep its point on the left, and choose a different point of $P$ on the right with absolute displacement $s_j>0$ so small that
$$
 s_j<2^{-j},\qquad s_{j+1}/s_j\longrightarrow0,\qquad s_{j+1}/\psi(s_j)\longrightarrow0 .
$$
Also impose $s_{j+1}<s_j/8$. Perfectness permits this recursion. The path map is continuous and injective by first separation and the tail bound, with values in $P$ by closedness. Let $A$ be the resulting copy.

For each fixed $S\in\mathcal S(A)$ the sums lie, up to translation, in a set of numbers
$$
 \sum_j e_j s_j,\qquad e_j\in F,\quad |\{j:e_j\ne0\}|\le H,
$$
for a finite real alphabet $F$ containing zero and some fixed $H$, since each input path turns right at most $k$ times. The same representation holds for $S-S$ with an enlarged alphabet and budget. We verify both tests for any such digit set.

Discard a finite initial block by treating its finitely many values as translations of the tail set. In that tail two different digit strings first differing at $j$ have distance between $a s_j$ and $b s_j$ for some fixed $a,b>0$ by the alphabet spacing and tail bound, ignoring singleton cases. For a translate of the tail set containing zero, fix the digit string giving zero. Any other point of modulus at most $r$ first differs from it no earlier than the first index $j$ with $a s_j\le r$. Fixing the digit there leaves diameter at most $b s_{j+1}\le\psi(r)$ for all small $r$, since $\psi(a s_j)\ge\min(1,a^2)\psi(s_j)$. Compact translates omitting zero do not contribute for small $r$. This proves the difference test when applied to the representation of $S-S$.

For branching, take $\eta<\min(1/4,a/b)$ and ensure the tail scales decrease. In any tree in a single translate, if the two chosen leaves first differ at $j$, all leaves in either child share that child's prefix through $j$ by the diameter bound. At least one child uses a nonzero digit there. Descending via such a child spends a new nonzero digit at every step, bounding depth by $H$. A finite union still has bounded depth. Indeed color each leaf by a translate containing it. At each internal node consider the vector of maximum monochromatic tree depths within its leaves, using $-1$ for absent colors. Two children with identical vectors force a strict increase for any present color by joining the two monochromatic subtrees. For this joining step take the original tree separation parameter smaller, say $\eta/3$, and measure monochromatic depths at parameter $\eta$. Chosen leaves in different children remain at distance at least $(1-2\eta/3)$ times the original split distance. If the vectors differ, the componentwise maximum strictly dominates at least one child. Thus one can descend decreasing the sum at each step, proving a uniform finite bound. This verifies branching for $S$ and proves Corollary 2.

## 6. A sharp smoothness threshold for the realizations

Let $M_0=1$, with $\mu_j=M_j/M_{j-1}\ge1$ nondecreasing and tending to infinity. Require the realizing maps to be increasing $C^\infty$ diffeomorphisms with $f'=\lambda>0$ on $S$, satisfying on every compact interval
$$
 \sup |f^{(j)}|\le C R^j M_j \qquad(j\ge0)
$$
for some $C,R>0$ depending on the map and interval. No weight constraint on the inverse is needed.

**Theorem 3.** For an infinite compact metric space $X$, a realization $A$ with universal images of all $S\in\mathcal S(A)$ under these maps exists if and only if $X$ has finite Cantor–Bendixson height and
$$
 \sum_{j\ge1}1/\mu_j<\infty .
$$
One may again require $A$ to lie in any given nonempty perfect set. In the positive direction one can even prescribe any $\varepsilon>0$ and require
$$
 \sup_{\mathbb R}|(f-\lambda\,\mathrm{id})^{(j)}|\le \varepsilon\lambda M_j\quad(j\ge1)
$$
with every derivative of order at least two zero on $S$. In particular there is a single realization using maps simultaneously of every Gevrey order greater than one. Take $\mu_j=j(1+\log j)^2$, since for every $\delta>0$ this is at most $C_\delta j^{1+\delta}$.

Necessity of finite height follows by Theorem 1 with $\omega(t)=t$. If the series diverges, the [Denjoy–Carleman theorem, Rainer, Theorem 3.6](https://www.tuwien.at/mg/arainer/wp-content/uploads/2025/03/survey-uet.pdf#page=13) gives quasianalyticity. On $S=A+A$ repeated Rolle applied to $f'-\lambda$ gives a flat jet of $f$ minus its tangent line at an accumulation point. Hence $f$ is affine. But the lemma of §3 avoids all positive-slope affine images of $A+A$ by taking $z_i$ from $A$ successively closer to an accumulation point $z_0\in A$. The entry errors are zero. As in §4 use summable budgets over $T$. Here the hypothesis of constant derivative on the source matters.

For sufficiency choose numbers $L_j\ge1$ tending to infinity so slowly that $\sum L_j/\mu_j<\infty$, possible by grouping the convergent tails. There is a smooth step $U$ equal to zero near $(-\infty,0]$ and one near $[1,\infty)$ with
$$
 B_j=\|U^{(j)}\|_\infty,\qquad (B_j/M_j)^{1/j}\longrightarrow0 .
$$
Indeed take the distribution function of a translate of a sum of independent uniform variables of interval lengths $a_j=cL_j/\mu_j$, choosing $c>0$ to fit the support strictly inside $(0,1)$. Differentiating the first $j$ interval averages of the continuous remaining distribution function gives $j$ normalized finite differences. Thus $B_j\le 2^j/(a_1\cdots a_j)$ as required.

Set $h(0)=0$ and $h(t)=\inf_{j\ge1}t^j M_j/B_j$ for $t>0$. This is continuous, positive for $t>0$ and increasing. On compact subintervals of $(0,\infty)$ the infimum is a finite minimum locally by the root limit. At zero it is bounded by each fixed positive integer power times a constant. Write $\chi(t)=h(t^2)$.

In §5 impose $s_{j+1}/h(s_j^4)\to0$ in the scale choices. The same proof gives the difference test with $\chi$ in place of $\psi$, since $h(s_j^4)\le\chi(a s_j)$ eventually for each $a>0$. The proof of §1 through the assignment of $g$ uses only that the gauge is continuous, strictly increasing, zero at zero and $o(t)$ there. Use $\chi$ throughout that part. Before invoking concavity in (2) it gives
$$
 |g(y)-g(x)-\lambda(y-x)|\le2k\lambda c_0 h((|x-y|/\kappa)^2)
 \le C_S\lambda c_0 h(|x-y|).
$$
The last bound follows directly for $|x-y|\le\kappa^2$, and then by compactness away from zero.

On a bounded gap $(u,v)$ of length $l$ use
$$
 f(x)=g(u)+\lambda(x-u)+(g(v)-g(u)-\lambda l)\,U((x-u)/l),
$$
keeping affine outer rays. For the perturbation from slope $\lambda$, the derivative of order $j\ge1$ is bounded on each gap by $C_S\lambda c_0 h(l)B_j/l^j\le C_S\lambda c_0 M_j$. For every fixed $j$ this bound before the last inequality tends to zero with $l$. Each such derivative extends continuously by zero on $S$ since only finitely many bounded gaps have length above any fixed threshold and the step is constant near endpoints. These are actual derivatives there. For the first order use the estimate on $g$ and split secants at gap endpoints. For higher orders use the same argument inductively, with data zero on $S$. Choose $c_0$ small enough to achieve the requested bounds and $f'\ge\lambda/2$. Undoing the normalization completes the proof.

*Status.* Informal proof. The negative result on crowded differences concerns a fourfold signed sum. The argument does not decide the ordinary affine similarity conjecture for an arbitrary single set.

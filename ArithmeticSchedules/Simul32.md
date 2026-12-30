# Exact multiplication at one marked use of a channel

Let $S(G,H)$ consist of the schedules $(a,b)$ for which
$\alpha(G^{\boxtimes a}\boxtimes H^{\boxtimes b})=K^{a+b}$, including $(0,0)$.
We impose the capacity identity $\Theta(G^{\boxtimes a}\boxtimes H^{\boxtimes b})=K^{a+b}$
for all schedules. This is the setting of [Shah, Open Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17)
and [Ganz, §18](https://hexagonmath.org/pdf/2612.06949v1#page=54).

**Theorem.** Let $P(a)$ be any existential arithmetic condition on a nonnegative
integer with polynomially bounded witnesses. More precisely, it has finitely
many nonnegative integer witnesses each bounded by $D(a+1)^d$, for fixed
positive integers $D,d$, and its matrix is a Boolean combination of comparisons
between integer polynomials. There are connected finite graphs $G,H$ with a common
integer capacity $K\ge2$ satisfying the capacity identity and
$$
 S(G,H)=\{(0,0)\}\cup\{(a,1):P(a)\}\cup\{(a,b): b\ge2\}.
$$
The construction is effective and one can also require the independence
number to be at least $(1-C^{-a-b})K^{a+b}$ for any prescribed integer $C\ge2$.

Thus even when **every** product using the second channel twice attains
exactly, its single-use section may consist of the squares, the composites,
or every sum of two squares. In all these examples the set of directions
attaining after repetition is the same. The proof uses the single visible
site to control a whole fixed space, including vectors other than the one
reading the counts.

## The transfer used here

We use the finite permutation transfer of [Exact Shannon schedules bounded by quadratic irrationals](../ExactScheduleRealization/ShahExactTiles31.md), §1, with the simultaneous reading modification
of [Exact schedules for every semilinear monoid in every finite dimension](../ExactScheduleRealization/SimultaneousReading.md),
sections on one basis and hidden counts. We recall the precise facts needed.

Sites have prescribed visible colors and hidden labels refining the colors.
The rules can prescribe allowed label transitions for finitely many permutations
and require a word in them and their inverses to fix all sites of given labels.
One may additionally constrain the joint hidden counts to a semilinear additive
monoid. The transfer gives connected graphs for the visible colors, with a
common integer base, the capacity identity and the approximation above.
Ordinary permutations satisfying the rules and count constraints suffice
for exact attainment. Conversely, exact attainment at positive length $N$
gives the following structure.

* On $H_0^{\oplus N}$ the label projections form an orthogonal partition
  respecting the given site colors. The generators act by unitaries mapping
  each label space into its allowed successor spaces, with the word rules
  holding pointwise on their specified subspaces.
* There is a single orthonormal basis $(h_j)$ of $H_0$ in which every
  label projection is diagonal at every site. Each
  $e_j=(h_j,\ldots,h_j)$ is fixed by all the unitaries. For each $j$
  the joint counts read from this basis obey the semilinear constraint.

For clarity, the last statement uses the all-blank basis in the simultaneous
reading proof. The patch comparison there holds for the entire basis,
and the row and column sums of each permutation matrix of projections are
the identity. The hidden-count argument applies to any choice of a basis
word, with common unit vector $e_j/\sqrt N$. No conditional word identity
on a classical array extracted from an attaining code is assumed.

## A product identity

Take a visible color $R$ occurring exactly once. Add flags for subsets
$X,Y,A$ with $X,Y\subseteq A$ and $X\cap Y=R$. Use generators $U,V,D,E$
preserving $A$ and its complement. On $A$ impose
$$
 UV=VU,\qquad DUD^{-1}=U^2,\qquad EVE^{-1}=V^2 .
$$
These are word rules, with ordinary operator composition. Require $V$
to preserve $X$ and its complement, and $U$ to preserve $Y$ and its
complement. On $A$ use two parity bits. The first flips along $U$
from every source outside $X$, the second along $V$ from every source
outside $Y$. There are no other parity requirements.

**Lemma.** In every simultaneous reading, the counts $x,y,z$ of $X,Y,A$
satisfy $xy=z$. Conversely, for any positive odd $x,y$ with $xy\le N$,
these rules admit ordinary permutations with those counts and $z=xy$.

**Proof.** Write the flag names also for their projections. Work on the
active subspace $A H_0^{\oplus N}$. Neither $U$ nor $V$ has eigenvalue
$-1$ there, since squaring permutes each finite spectrum. Any $U$-fixed
vector $w$ with $Xw=0$ vanishes. Indeed, applying the first parity sign
operator $J$ gives $UJw=-JUw=-Jw$ by the source rule. Likewise any
$V$-fixed vector killed by $Y$ vanishes.

Let $F$ be the joint fixed space of $U,V$ on this subspace. The map
$w\mapsto Rw$ is injective on $F$. If $Rw=0$, then $Xw$ is $V$-fixed
and $YXw=0$, so $Xw=0$, and then $w=0$. Since the red site is unique,
$R$ has rank $\dim H_0$. On the other hand the vectors $f_j=Ae_j$
belong to $F$ and restrict on that site to the entire basis $(h_j)$.
They therefore span $F$. They are orthogonal by simultaneous diagonality.

Let $P,Q$ project onto the fixed spaces of $U,V$ on the active subspace.
They commute by simultaneous diagonalization of the two commuting unitaries,
so $PQ$ projects onto $F$. For a fixed $j$, let $x,y,z$ denote its counts.
Then $Xf_j$ is $V$-fixed and $Yf_j$ is $U$-fixed. Consequently
$$
 1=\langle Xf_j,Yf_j\rangle
   =\langle Xf_j,QP Yf_j\rangle
   =\frac{xy}{z}.
$$
The first equality reads the unique intersection. The last uses that
$Xf_j$ and $Yf_j$ are orthogonal to every $f_i$ for $i\ne j$ and have
inner products $x,y$ with $f_j$ of squared norm $z$.

Conversely identify $xy$ sites including the red site with
$\mathbb Z/y\times\mathbb Z/x$, red at the origin. Let $U,V$ translate
the first and second coordinates respectively by one, and let $D,E$ double
those respective coordinates. Take $X$ where the first coordinate is zero,
$Y$ where the second is zero. On each coordinate alternate the corresponding
bit along the list $1,2,\ldots,m-1,0$ for modulus $m$, using just $0$ for
$m=1$. The only exempt edge starts at zero. Extend all permutations by the
identity outside the grid. This proves the lemma.

## Bounded arithmetic

First reduce $P$ to a system of semilinear constraints and a fixed list of
gates $uv=w$, all nonnegative unknowns and gate outputs bounded by $L(a+1)$
for some fixed integer $L$. Here are details to ensure that high degrees
do not require more sites.

Move negative terms to the other side of each comparison and evaluate
nonnegative polynomials using addition and multiplication. Enforce the
witness bounds by comparisons too. All intermediate values for witnesses
in range are bounded by a fixed polynomial in $a+1$. Choose the base
$B=1+\lfloor\sqrt{a+1}\rfloor$, enforced by
$(B-1)^2\le a+1<B^2$ and $B\ge2$. These two squares are linearly bounded.
Represent the intermediate values and witnesses by a fixed number $r$
of base-$B$ digits, enough because $B^2>a+1$ and $B\ge2$.
Represent the input and constants by the same scheme using Horner evaluation
equated to their actual values. Every such prefix is bounded by the final
value. Compare digit lists lexicographically, a finite Boolean combination
of linear conditions.

For a multiplication with digit lists $p,q,s$ impose for $0\le k<2r$
$$
 c_k+\sum_{i+j=k}p_iq_j=s_k+B c_{k+1},
 \qquad c_0=c_{2r}=0 ,
$$
where the indices in the sum are in $[0,r)$ and $s$ is extended by zeros.
The carries are nonnegative and bounded by $rB$, by induction using
$rB+r(B-1)^2\le rB^2$. Hence every elementary product, including the
carry product, is linearly bounded. Addition has the same equations with
$p_k+q_k$ instead of the convolution and carries at most one. Multiplying
each equation by $B^k$ and summing proves soundness. Ordinary division with
remainder supplies the carries for true products and sums. This proves the
reduction, taking $L$ large enough for every elementary quantity, including
the base and constants. Bounds may be explicitly imposed.

## Assembly

Use three visible colors, one a marker. Each first-channel use supplies $M$
sites of the first color. Each second-channel use supplies one marker and
$M-1$ sites of the third color. Choose $M\ge 8L+1$. These are implemented
by taking the corresponding strong products of the three transfer graphs.
Write $b$ for the marker count, $Ma$ for the first count and $N=M(a+b)$.

Represent every auxiliary quantity by the count of a separate flag on the
sites. Flags can overlap arbitrarily. For each elementary product $uv=w$
use independent grid flags and generators as above, always requiring
$X\cap Y$ to be the marker color. In the case $b=1$ impose the following
linear count equalities for this grid:
$$
 x=2u+1,\qquad y=2v+1,\qquad z=4w+2u+2v+1.
$$
The hidden count constraint is the union of the zero vector, the case
$b=1$ with all the reduced semilinear constraints and displayed equalities,
and the entire case $b\ge2$. In the middle case require the visible counts
to be as above, quantifying $a$ by the linear relation with the first count.
This is semilinear by the Presburger characterization of semilinear sets
(Ginsburg and Spanier, 1966) and is additive because any two nonzero members
sum into the last case. All flag counts are linear sums of joint label counts.

For $b=1$, exact attainment forces every product by the lemma, hence $P(a)$.
Conversely a witness permits all the flag counts to be placed, since each
grid has odd side lengths and area at most $8L(a+1)+1\le N$. They can be
placed independently sharing the one marker. For $b\ge2$ take $X=Y=A=R$
for every grid and all generators identity on the sites. Both parity rules
are then vacuous. For $b=0$ no nonzero vector is allowed. This proves the
claimed schedule. If the transfer base is $K_0$, the two final products
have common base $K_0^M$ and the relative error at length $M(a+b)$ is at
most the requested one. Connectivity is preserved by strong products.

## Fixed graphs with undecidable progression queries

There is a **single** such pair for which it is undecidable, given a
nonnegative integer $k$, whether any exact schedule belongs to
$$
 \{(2^{k+1}t+2^k-1,1): t\ge0\}.
$$
Moreover each such progression is either entirely missed or contains only
finitely many misses.

Indeed take a computably enumerable complete set $W$ and choose by the
Davis–Putnam–Robinson–Matiyasevich theorem an integer polynomial
$F(m,\mathbf u)$ whose nonnegative existential projection is
$\{2^k:k\in W\}$. Use the theorem above with predicate
$$
 \exists m,t,\mathbf u\le a+1:\quad
 a+1=m(2t+1),\qquad F(m,\mathbf u)=0 .
$$
On the displayed progression the only possible power of two $m$ is $2^k$.
If $k\in W$ a single fixed witness tuple works for every sufficiently large
term. If $k\notin W$ none works. Conversely the query is computably enumerable
by testing successive terms, so it is complete. Repetition erases this
distinction entirely, since twice every schedule with $b=1$ attains.

A second consequence is undecidability of semilinearity of the exact
schedule when the pair varies, even under the same promise on $b\ge2$.
Given an integer polynomial $f$, ask that $a$ be square and $f$ have a
nonnegative zero with all coordinates at most $a+1$. Without any zero the
schedule is semilinear. With a zero its single-marker section contains
exactly the squares above some threshold, up to finitely many exceptions.
That section is not ultimately periodic because its successive gaps grow
without bound. This gives the reduction from Hilbert's tenth problem.

For the Diophantine theorem see Yu. V. Matiyasevich, *Hilbert's Tenth
Problem*, MIT Press, 1993. These results concern the exact schedule.
They do not characterize all additive monoids in Shah's question.

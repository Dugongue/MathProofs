# Inner realization of arbitrary enumerable schedule monoids

Write $|v|=v_1+v_2$, $x(v)=v_1/|v|$ for $v\ne0$. For an additive monoid $M\subseteq\mathbb N^2$ containing zero, let $D(M)$ consist of the numbers $x(v)$ occurring in it and $L(M)$ be the group it generates. Here $\mathbb N$ includes zero. A channel monoid means the **exact** schedules
$$
 S=\{(a,b):\alpha(G^{\boxtimes a}\boxtimes H^{\boxtimes b})=K^{a+b}\}
$$
of two finite connected graphs satisfying the same capacity identity with $\Theta$ in place of $\alpha$ for every pair. We use an integer $K\ge2$.

## Theorem

Let $M$ be any computably enumerable additive monoid as above. If it has rank two, choose any closed nondegenerate interval $J=[l,r]$ with endpoints in $D(M)$, including every attained endpoint of $D(M)$. Write $M_J$ for zero and the members with direction in $J$. For any integer $B\ge0$ there exists a channel monoid $S$ with
$$
 M_J\subseteq S\subseteq M,\qquad
 S\cap\{v:|v|\le B\}=M_J\cap\{v:|v|\le B\},\qquad
 D(S)=D(M).
$$
Moreover $L(S)=L(M)$ and, on every closed interval with endpoints in $D(M)$, all but finitely many members of $M$ in that interval belong to $S$. The exceptional bound may depend on the interval. Rank at most one and rank two with both endpoints attained admit $S=M$.

Thus one can insist on **exact** agreement simultaneously along any prescribed finite list of directions, on any prescribed finite set of vectors, and on the entirety of each attained extremal ray. To do this enlarge $J$ to include the directions of the requested members of $M$. Nonmembers already stay out. The theorem also allows the opposite prescription of delaying every first witness outside a chosen core past an arbitrary finite horizon.

In particular every enumerable $M$ is the union of a countable family of channel monoids contained in $M$, each with its entire direction set and with equality up to finitely many exceptions on each individual ray. Take cores exhausting the interval of directions. No nesting assertion for the channel monoids is needed. This does not prove that one pair realizes $M$ in general. The question of [Shah, §8](https://hexagonmath.org/pdf/2612.11774v1#page=17) is about one pair without allowing any exceptions. Our proof is nonuniform in the original enumeration because some finite generating lists are chosen by existence.

We combine [Ganz, Theorem B](https://hexagonmath.org/pdf/2612.06949v1), [the channel direction theorem](../AttainmentDirectionsAndRealization/ShahCone30.md), and the [balance filter](BalanceFilters.md). All computation below is internal to the mathematical construction of a finite program. No experimental evidence enters the argument.

## Lattice facts

Direction sets are intervals on the rationals. Indeed sums of suitable positive multiples attain every intermediate rational direction. The real cone over an interval means zero and all nonnegative vectors having directions there.

If $u,v\in M$ span distinct rays, then the cut of $M$ to their closed cone is affine, meaning finitely generated. In coordinates on $u,v$ the nonnegative coefficients have denominators dividing $|\det(u,v)|$. For each possible pair of fractional parts the occurring integer parts are upward closed. There are only finitely many minimal pairs since increasing first coordinates of distinct minima force strictly decreasing second coordinates. Adjoin representatives of the minima to $u,v$. The same argument in one variable handles a single ray by taking the least positive multiplier and the least in each occurring residue. This proves the low-rank and closed-endpoint assertions by Ganz's theorem.

Every nondegenerate closed cut with endpoints in $D(M)$ generates $L=L(M)$. Given any $m\in M$, translate it far enough by a multiple of one member strictly inside the cut to write it as a difference of two members of the cut.

We will use a conductor on $\operatorname{cone}(u,v)$. The quotient $L/(\mathbb Zu+\mathbb Zv)$ is finite. The image of $M$ is a submonoid generating this finite group, so every residue has a representative in $M$. Choose one in each. In coordinates on $u,v$ choose nonnegative integer bounds $c_1,c_2$ at least the respective coordinates of every representative. Every lattice point in $L$ with both coordinates at least the corresponding bounds belongs to $M$, by subtracting the representative of its residue. Once a basis of $L$ is supplied, these bounds can be found by enumeration. On a closed subinterval strictly between the two directions, each coordinate is at least a positive computable constant times total length. This follows by evaluating the linear functionals at the two normalized endpoints. Consequently an effective length threshold suffices there.

## A single affine outer constraint protecting the core

We construct a finitely generated monoid $C$ containing $M$, contained in $L$, and agreeing with $M$ on the cone over $J$. Only this one auxiliary constraint will be required.

If neither endpoint is attained, take bracketing members of $M$ strictly outside $J$ on each side. The conductor gives $N$ such that every point of $L\cap\mathbb N^2$ of length at least $N$ in the core belongs to $M$. Take $C$ generated by all points of $L\cap\mathbb N^2$ of length at least $N$ and the shorter members of $M$. This has the required agreement by nonnegativity of lengths.

If only the left endpoint $l$ is attained, take $u$ there and $v$ with $x(v)>r$. In the coordinates on $u,v$, write the second coordinate as $b(w)$. It is a linear functional nonnegative on the sector $x\ge l$ including zero. In the core the first coordinate is at least a positive constant times length. Thus every core lattice point of $L$ with $b(w)\ge D$ is in $M$ for sufficiently large $D$: use the conductor and the fact that $b(w)$ is at most a constant times length. Take $C$ generated by

1. the affine cut of $M$ from $l$ to $x(v)$,
2. all nonnegative points of $L$ with $x\ge l$ and $b\ge D$,
3. the members of $M$ strictly to the right of $x(v)$ with $b<D$.

The last list is finite since $b$ is bounded below by a positive multiple of length on $[x(v),1]$. In a sum using any term of the second kind, $b\ge D$ persists, giving the required agreement on the core. Reflect for a right endpoint.

In both constructions the combined generating lists reduce to finite ones. Indeed the ambient lattice points in the rational sector have a finite generating set by the same two-ray argument, taking multiples of the rational extremal rays in the full-rank lattice. The points meeting the lower bound form an ideal therein, since the functional is nonnegative. Lifting to the nonnegative coefficient vectors of the finite generating set gives an upward closed subset with finitely many minima by Dickson's lemma. Equivalently every infinite sequence of such vectors has a componentwise nondecreasing infinite subsequence by successively extracting one in each coordinate. Let $a_i$ be the images of the minima and $w_j$ the ambient generators. If some functional values vanish, the translations $a_i+n w_j$ in a zero direction need a separate argument.

For the length bound every nonzero generator has positive value, so choose $k_j$ with $k_j w_j$ in the ideal and reduce the coefficients of $w_j$ modulo $k_j$ following the first $a_i$. The resulting finitely many remainders added to $a_i$, together with the $k_j w_j$, suffice. For the $b$ bound the only zero direction is the ray through $u$. A positive multiple of every generator on that ray lies in the first list, because $u$ belongs to it. Use these multiples for the same reduction, adjoining the finite first and third lists. This proves finite generation of $C$ in each case.

## An effective length gate

Here is the key strengthening of the direction argument. Suppose a rational set $A$ is enumerated and a partial algorithm on $y\in A$ returns a nonnegative integer $T(y)$, halting on every valid input. We may also permit a finite list of safe tile cycles with fixed color counts. Assume all proposed periodic counts in this construction satisfy the affine filter $C$, or require only the periodic witnesses whose counts do. We obtain the following properties simultaneously.

* Each safe cycle satisfying $C$ supplies its exact counts. Each $y\in A$ supplies its direction when some multiple of its periodic counts belongs to $C$.
* A nonzero attained count vector of length $n$ belongs to $C$. Its direction is a finite convex combination of safe directions and points $y\in A$ with $T(y)<n$.

For detail, the filtered transfer takes finite triple rules with two colors to graphs. A full code gives an operator model of dimension $nR^{2n}$ for a positive integer $R$ effectively determined by the finite construction. Permitted periodic tori with total counts in $C$ give exact codes. These are the two transfer implications used below. Dead tiles as in the direction theorem can ensure that every color centers a patch without admitting additional operator support.

Take disjoint modes constant horizontally and vertically. For each safe vector $(a,b)$ of positive length use a cycle of $a+b$ tiles with these color counts. Horizontal successor advances around the cycle, and vertical successor is the same tile. A torus of height one suffices. In any operator model the phase projections have equal ranks by conjugation. Thus the mode contributes precisely its indicated direction. Mode projections reduce both translations since each neighbor has the same mode.

Use one remaining mode for the recognizer of the direction theorem, with frequencies $(y,1-y)$. After successful semidecision but before halt, obtain $T=T(y)$ by the partial algorithm. With an extra counter initially zero, perform
$$
                  1+T R^{2T}
$$
unit increments of that counter, using other counters for the loop control. Then permit halt and reset. The extra counter may be kept zero until the delay. These finite procedures use only ordinary counter-program instructions. They do not affect existence of a periodic tiling for each accepted rational tuple. Indeed a finite accepting run still uses only finitely many denominator values, so the floor-difference construction with a common period applies. If a multiple of the count vector is needed, repeat the torus horizontally.

There is no circular choice of $R$. To spell this out, use a fixed effective compiler taking a finite counter program to the tile rules, the safe cycles and the balance filter, and computing the finite transfer parameter. It inspects syntax only, without simulating the program. In a standard enumeration of deterministic algorithms let $b(i)$ be the string of a counter program with the fixed guessing and frequency-reading prefix that then simulates algorithm $i$ on $(i,y)$ to obtain the requested number of increments, executes the increment loop and halts. The template reserves its extra counter apart from all simulation counters. The map $i\mapsto b(i)$ is total computable by literal insertion into a universal interpreter. Choose the algorithm of index $e$ which on $(i,y)$ first checks membership by semidecision, obtains $T$, runs the finite compiler on the string $b(i)$, and returns the displayed number of increments using the resulting $R$. For the actual program $b(e)$ the number used is therefore exactly the one for its own transfer. The compiler is only called on a finite string. This is the elementary self-description argument and needs no halting oracle.

For clarity, the spectral conclusion in the delayed mode is stronger than membership of its trace in a convex hull without length control. Let $U,V$ be the translations as in the direction theorem, $W=V^*$, and let $Y$ be the average of the first-color projection under powers of $U$. It commutes with $W$, the horizontal control projections and the horizontally constant auxiliary multiplier. Take any nonzero eigenspace of $Y$ with eigenvalue $y$. The second averaged color is $I-Y$. The auxiliary-clock determinant argument in §3 of that theorem forces a nonzero halt vector in this eigenspace: otherwise compression of the positive clock average gives a determinant identity $2^u3^{-v}=1$ with $u+v$ the positive dimension. A unit halt vector has a nonzero return matrix coefficient under some positive power of $W$ by finite dimensionality. Inserting branch projections at the intermediate steps and stopping at the first return gives a path of nonzero vectors in this eigenspace. Following the averaged counter updates along the path reads genuine integer counters, and the zero test on the accumulated guessed frequency identifies the input as $y$. Hence the path certifies $y\in A$.

In particular the averaged extra counter, a single self-adjoint operator, has eigenvalues $2^{-j}$ along this path for all increment counts $j$ from zero through $1+T R^{2T}$. This uses initialization at reset and multiplication by $1/2$ on increments, with every intermediate branch selection commuting with the averaged counter. Thus the whole model has dimension larger than $T R^{2T}$. Since $nR^{2n}$ increases strictly with $n$, this gives $n>T$. Taking the normalized trace and combining the modes proves the length gate.

## Assembly

Take as safe cycles the nonzero members of a finite generating list of $M_J$. Run the delayed mode on $A=D(M)\setminus J$, enumerated from $M$. For $y<l$ in $A$, find members of $M$ with directions strictly below $y$ and strictly above $l$. These exist because the left endpoint is missing whenever this case occurs. Use the conductor to obtain a length threshold on $[y,l]$. For $y>r$ do the same on $[r,y]$. Take $T(y)$ at least this threshold and at least $B$. This is an algorithm with the finite basis of $L$ as a fixed parameter.

The safe cycles and their sums give $M_J$. For each $y\in A$ a positive multiple of the delayed periodic counts belongs to $M$ since $y$ occurs in $M$. Thus a multiple belongs to $C$ as required. Conversely, if a nonzero attained vector is in the core, the filter gives its membership in $M$. If its direction $x$ is below $l$, some positively weighted contributing delayed direction $y$ satisfies $y\le x$. The length gate gives length exceeding $B$ and the conductor threshold for $[y,l]$. Membership in $C\subseteq L$ therefore gives membership in $M$. Reflect for $x>r$. This proves the inclusions, horizon and direction assertions.

Finally $L(S)=L$ by the group assertion for the core cut. Every attained endpoint already lies inside $J$. On the portion of any prescribed closed interval outside the core, its closure is strictly bracketed by directions of $S$ on both sides, since any endpoint of $D(M)$ there must be missing and the prescribed interval has endpoints in $D(M)$. Apply the conductor to $S$ with its own bracketing witnesses. This leaves only finitely many exceptions and proves the theorem.

## Application to arbitrarily slow sublinear costs

Let $f$ be a nonnegative integer-valued computable subadditive function on $\mathbb N$ with $f(0)=0$. Apply the theorem to $M=\{(a,b):b\ge f(a)\}$ with a core containing the vertical endpoint. Since $(0,1)\in S$, the exact set is upward closed in the second coordinate. To ensure a finite threshold at every $a$, include $(1,f(1))$ in the core as well. Thus
$$
 S=\{(a,b): b\ge g(a)\},\qquad g\ge f
$$
for a computable subadditive $g$ with $g(0)=0$. Search terminates since $(a,af(1))\in S$. The infima of $f(a)/a$ and $g(a)/a$ over positive $a$ agree by direction equality. Each infimum is the corresponding limit, by division with remainder at a fixed block length followed by taking the infimum.

In particular if $f(a)>0$ for $a>0$ and $f(a)=o(a)$, then every ray with both coordinates positive eventually succeeds at **all** multiples and the horizontal axis never succeeds. Yet the exact cost is bounded below by $f$. Given any computable nonnegative integer function $h(a)=o(a)$ with a supplied computable modulus, such an $f$ dominating $h$ at positive integers can be obtained as follows. Take strictly increasing positive thresholds $N_j$ for $j\ge1$ such that $h(a)\le 2^{-j}a$ for $a\ge N_j$. Let $b_j=j+\max_{1\le a<N_j} h(a)$ with the empty maximum interpreted as zero. For $a>0$ put
$$
 f(a)=\min_{j\ge1}\bigl(b_j+\lceil 2^{-j}a\rceil\bigr),\qquad f(0)=0.
$$
This is computable since $b_j\ge j$. It dominates $h$ and is sublinear by fixing arbitrarily large $j$. For subadditivity, the real lower envelope of the affine functions $b_j+2^{-j}x$ is concave and nonnegative. Its value at $x+y$ is at most the sum of its values at $x,y$ by applying concavity on $[0,x+y]$ twice. Rounding upward preserves the inequality and agrees with the displayed minimum at positive integers. Lowering the value at zero to zero preserves subadditivity. Hence there is no common effective sublinear upper rate for this class of exact two-channel costs.

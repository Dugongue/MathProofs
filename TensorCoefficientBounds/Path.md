# An upper bound by integration along the six pair types

A packet has one, two or three present entries among three rows. Present entries are nonnegative and sum to one per packet. Let $H$ be the integral of $\mathbf 1_{u+v+w<1}$ against the product of the three marginal measures of present entries, in row order. The same finite list of packets and nonnegative masses defines all three marginals. Singletons contribute nothing to $H$. Write $c$ for full mass and $b$ for total mass of pairs. Sort the three pair masses classified by omitted row as $\alpha\le\beta\le\gamma$ and put $T=\beta+\gamma-\alpha$.

**Theorem.** With $k=445451/10616832$,

$$
 H\le (2c+b)^3/12+kT^3. \tag{1}
$$

If $\alpha\ge 5T/6$ one has the stronger bound

$$
 H\le (2c+b)^3/12-T^3/1000. \tag{2}
$$

This is a computer-assisted proof. Sections 3–5 specify the entire finite certificate, implemented in [Midpoint.cpp](Midpoint.cpp) and [Triangles.py](Triangles.py). No assumption of random ordering is made.

In particular, let packet masses sum to one and let every row be present with probability $x=1-t$. If $p_i$ is the pair mass omitting row $i$ and $z_i$ the singleton mass retaining it, then $p_i=t-z_j-z_l$ for distinct $i,j,l$. Thus $p_j+p_l-p_i=t-2z_i$, so $T\le t$. Counting entries gives $2c+b=3x-1$. This proves the hypothesis used in [the tensor estimate](Finite.md). With no singletons all three $p_i$ equal $t$ and (2) applies.

## 1. A path inequality from the local counts

Use the reference counts and corrections of [the clipping argument](../ExactGenericBorderSubrank/Clipping.md), with the changes through Section 2 of [the reciprocal-pair calculation](../ExactGenericBorderSubrank/Reciprocal.md). The bounds there are homogeneous of degree three in the masses. To recall the convention, a success is an assignment of all three different rows to three labelled draws, giving present entries of sum strictly below one. Integrating the number of successes and dividing by six gives $H$. On triples with three, two, one or zero full packets and no singleton, the reference counts $4,2,1,1/2$ give $(2c+b)^3/12$ after integration.

Read the pairs in order of increasing smaller entry. Resolve a tie within a pair by designating one smaller row. At equal smaller values put types in a fixed order, splitting each atom continuously by auxiliary marks. The six types $i=(C,B)$ specify the omission $C$ and smaller row $B$. The remaining row is $A$. Let $X_i$ be the mass of type $i$ already read. These six coordinates follow a nondecreasing path, consisting of finitely many axis segments. Let $S=\sum X_i$ and let $R_C$ be total earlier mass with smaller row $C$. At a step of type $i$ put

$$
 q=R_C-S/2,\quad f=X_{(B,C)},\quad g=X_{(A,B)},\quad L=f-g.
$$

For the current pair $E=(1-e,e,*)$, write $h$ for the mass of full packets $D=(u,v,z)$ with $z>1-e$, and $m$ for the mass satisfying

$$
 u<1-e,\quad v<e,\quad e<z\le1-e.
$$

The first condition $z>1-e$ in the definition of $h$ already implies $u<1-e$ and $v<e$. From the reciprocal-pair calculation, the integrated surplus over the reference is bounded by integrating

$$
 -q^2+2hq-\tfrac12((h+m)^2+h^2)+mf
$$

against the current pair mass. In order, these terms come from the three-pair loss, the signed large-incidence rule, the two threshold losses for two full packets and a pair, and the remaining exceptional triples. A nonpositive neighbour square has been dropped.

There is a further loss $-mg$. Indeed, for $D$ counted by $m$ and an earlier $G=(*,a,1-a)$ counted by $g$, we have $a\le e$. The three possible sums for $D,E,G$ are $1-e+a+z$, $1-e+1-a+v$ and $e+1-a+u$. None is below one. This saves one against the reference. The pairs have different omissions, $E$ is inside $D$ and belongs to no outside set, and the later pair $E$ does not give a large incidence. Thus none of the other subtractions uses this triple, and the later pair is unique.

Bound the resulting expression by optimizing over two independent nonnegative variables at every step. Define

$$
 W_i(X)=\max_{h,m\ge0}\left(-(h-q)^2-hm-\frac{m^2}{2}+mL\right).
$$

We have proved

$$
 H-(2c+b)^3/12\ \le\ \sum_i\int W_i(X)\,dX_i .             \tag{3}
$$

If $T=0$ then $\gamma=0$ and the path is empty. Otherwise scale every mass by $N/T$ for $N=48$. The sorted final omission totals $a,b',c'$ now obey $b'+c'-a=N$ and all lie in $[0,N]$. In the following sections write these totals as $a,b',c'$ or as the three entries of a vector. At the end undo the scaling by multiplying cubic bounds by $(T/N)^3$.

## 2. Controlling the path between lattice points

The maximization has a strictly concave quadratic objective. On the two axes its candidates are $(q_+,0)$ and $(0,L_+)$, with $s_+=\max(s,0)$. In the interior the stationary point is $(2q-L,2(L-q))$. Comparing these, one obtains

$$
 W_i=\begin{cases}
 0 & q>0,\ L\le q,\\
 -q^2 & q\le0,\ L\le0,\\
 L^2/2-q^2 & L\ge\max(0,2q),\\
 (L-q)^2 & q>0,\ q<L<2q .
 \end{cases}
$$

The formulas agree at shared boundaries. The function $W_i+q^2$ is convex as a supremum of affine functions. The derivative of $W_i$ in its own coordinate is

$$
 A_i=\partial_i W_i=q-h_{\rm opt}=\min(q,(L-q)_+).
$$

Here $\partial_i q=-1/2$ and $\partial_i L=0$. Each coefficient in both $q$ and $L-q$ has absolute value $1/2$, since $f$ contributes positively to $q$ and $g$ negatively. Thus $A_i$ is $1/2$-Lipschitz in the sum norm. In particular $|dA_i|\le dS/2$ on the path.

Let $D$ on the nonnegative integer lattice be the maximum sum of midpoint scores along increasing unit-edge paths from the origin. Explicitly $D(0)=0$ and

$$
 D(y)=\max_{i:y_i>0}\big[D(y-e_i)+W_i(y-e_i/2)\big],       \tag{4}
$$

where $e_i$ is a coordinate vector. Extend $D$ by multilinear interpolation on each unit cube. Equivalently take the expectation of $D$ after rounding each coordinate independently to its adjacent integers with the correct mean.

**Interpolation lemma.** For the normalized path with endpoint $X^*$ and $S^*=\sum X_i^*\ge48$,

$$
 \sum_i\int W_i\,dX_i\le D(X^*)+S^*/2.                    \tag{5}
$$

**Proof.** Write $\theta_j=\{X_j\}$ and $\delta_j=1/2-\theta_j$. On an open step in direction $i$, the derivative $\partial_iD$ is the mean difference over parallel unit edges after independent rounding of the other five coordinates. By (4) this is at least the mean midpoint score. The mean point is $X+\delta_i e_i$, and the variance of $q$ there under the rounding is $\sum_{j\ne i}(1/4-\delta_j^2)/4$. Apply Jensen to $W_i+q^2$, then use the Lipschitz derivative along coordinate $i$ to get

$$
 \partial_iD\ge W_i+A_i\delta_i-\delta_i^2/4
      -\sum_{j\ne i}(1/4-\delta_j^2)/4 .
$$

This holds almost everywhere along every active segment, including segments lying on cube faces.

Use the continuous primitive $K_j=-\delta_j^2/2$, so $dK_j=\delta_j\,dX_j$ almost everywhere. Integration by parts gives

$$
 -\sum_j\int A_j\,dK_j
 \le -\sum_j A_j(X^*)K_j(X^*)+\int\sum_j\delta_j^2\,dS/4 .
$$

The initial derivatives vanish. The endpoint term is at most $S^*/8$. Indeed $(A_j)_+\le(q_j)_+$, there are two orientations per omission, and $\sum_C(R_C-S/2)_+\le S/2$ because the three $R_C$ sum to $S$. Also $|K_j|\le1/8$. Combining the inequalities cancels all off-axis squares, giving a total error at most

$$
 S^*/8+5S^*/16+\tfrac12\sum_i\int_0^{X_i^*}(1/2-\{u\})^2\,du .
$$

Each complete unit interval contributes $1/12$ to its integral and any partial interval contributes at most $1/12$. The error is thus at most $23S^*/48+1/4\le S^*/2$, proving (5).


## 3. The finite recurrence

For a triple of integer omission totals $(u,v,w)$ let

$$
 J(u,v,w)=\max_y \big(32D(y)+16(u+v+w)\big)
$$

over the six counts with those totals. The endpoint rounding in (5) needs only these values for totals through $N+1$. Indeed, rounding the two orientations of each class separately raises their sum by less than two. All earlier lattice states also respect this cap by monotonicity.

The program computes (4) in integer units of $1/32$. List the two counts in class $i$ by smaller rows $i+1,i+2$ cyclically, calling them $x,y$. If the class is next to receive one increment, write $a_0,b_0,c_0$ for the three class states cyclically beginning with it, and $s=x+y$ in each state. At the midpoint,

$$
 4q=2(y_{b_0}-x_{b_0}+x_{c_0}-y_{c_0}-s_{a_0})-1,
$$

and $4L$ is $4(y_{b_0}-y_{c_0})$ or $4(x_{c_0}-x_{b_0})$ according to the smaller row. These formulas and the four branches in Section 2 give the score directly. The additional $16(u+v+w)$ in $J$ is added in the second program.

Order states in each class by $s$, then $x$. In this triangular enumeration the predecessor indices are the current index minus $s+1$ or $s$, whenever the respective count is positive. Lexicographic iteration in the three classes respects all predecessors. With cap 49, the $50\cdot51/2=1275$ states per class give $2\,072\,671\,875$ states in total. A circular buffer of 51 slices along the first class suffices since its predecessor distance is at most 50. Address arithmetic stays below $51\cdot1275^2$ entries. Throughout, $|4q|\le300$, $|4L|\le200$ and there are at most 147 steps. Even the crude bound $147\cdot2\cdot500^2$ on accumulated absolute scores fits in signed 64-bit arithmetic. The remaining calculations use arbitrary precision integers.

## 4. Independent rounding and triangle coefficients

We must bound the expectation of $J$ for all admissible real endpoints, divided by $32N^3$. The rounding variables are independent between classes. Consider one real class total $l+d$, $l$ a nonnegative integer and $0\le d\le1$. Its rounded total has a distribution in the convex hull of

1. $l+\operatorname{Ber}(d)$,
2. $l+\operatorname{Bin}(2,d/2)$,
3. $l-1+\operatorname{Bin}(2,(1+d)/2)$, used only when $l\ge1$.

Indeed the two floors sum to $l$ or $l-1$ for an interior point. In the first case the two rounding probabilities sum to $d$, so their product ranges from zero to $d^2/4$. In the second their sum is $1+d$ and their product ranges from $d$ to $(1+d)^2/4$. The law depends affinely on the product, yielding the stated endpoints. At integer boundaries the same inclusion follows by continuity from the adjoining interval, or by inspection. Since expected cost is linear in each law, it suffices to bound every combination of the indicated laws.

On the plane $a=b'+c'-N$, use the unit squares in $(b',c')\in[0,N]^2$ cut by diagonals of slope $-1$, keeping triangles in $b'+c'\ge N$. This covers every sorted endpoint and permits either order of $b',c'$. On each triangle each of the three coordinates ranges over a unit interval with integral endpoints. For each coordinate choose the left endpoint as $l$. Its $d$ is affine with vertex values zero or one.

For clarity the following are the three control measures of each law in the quadratic Bernstein basis $((1-d)^2,2d(1-d),d^2)$, multiplied by four. Write $\epsilon_j$ for unit mass at $j$.

| Law | First | Middle | Last |
|---|---|---|---|
| 1 | $4\epsilon_l$ | $2\epsilon_l+2\epsilon_{l+1}$ | $4\epsilon_{l+1}$ |
| 2 | $4\epsilon_l$ | $2\epsilon_l+2\epsilon_{l+1}$ | $\epsilon_l+2\epsilon_{l+1}+\epsilon_{l+2}$ |
| 3 | $\epsilon_{l-1}+2\epsilon_l+\epsilon_{l+1}$ | $2\epsilon_l+2\epsilon_{l+1}$ | $4\epsilon_{l+1}$ |

To see the coefficient test directly, draw six triangle vertices independently according to the barycentric coordinates of a point. Group the draws into three consecutive pairs, one per omission class. For each class sum its two vertex values of $d$ to select control 0, 1 or 2 and divide that measure by four. Averaging recovers its law. Independence then recovers the desired expectation of $J$ by integrating against the three selected measures and averaging.

Conditional on the multiplicities of the three vertices, each ordering of the six draws has equal weight. Therefore the largest of these 28 conditional averages bounds the entire polynomial on the triangle. The code enumerates the $3^6$ orders by triangle shape, grouping together those with the same multiplicities and the same control choices. It divides by the number of orders in each multiplicity class, the control factor $4^3$, and $32N^3$.

## 5. Certificate and scope

The $1\,717\,548$ comparisons for $N=48$ give the following exact upper bounds.

| Domain | Largest normalized coefficient |
|---|---|
| All triangles | $445451/10616832$ |
| Triangles with minimum first coordinate at least 40 | $-60779/56623104$ |

The first maximum occurs on the triangle with vertices $(2,25,25),(1,25,24),(1,24,25)$ at multiplicities $(5,1,0)$. The second domain covers $a\ge40$ since the triangulation includes the line $a=40$. Combining (3) and (5) with these bounds and rescaling proves (1) and (2).

**A limit on this method.** The right side of (3) can be at least $T^3/24$ in the limit even before the lattice approximation. With $T=1$ take only types $(C,B)$ and $(B,C)$, alternating in equal increments $1/(2l)$, with $l$ occurrences of each type. Use strictly increasing smaller values below $1/2$. Uniformly along this path $q\to0$, $g=0$, and $f-S/2\to0$. The score therefore tends uniformly to $S^2/8$, which integrates to $1/24$. Yet here there are no full packets at all. The unrelaxed three-pair count already gives $H\le b^3/12$. Optimizing $h,m$ separately at each step has lost information. Refining the mesh in (5) alone cannot remove the cubic error. [The order potential](Potential.md) retains some of that information and isolates two configurations for further study.

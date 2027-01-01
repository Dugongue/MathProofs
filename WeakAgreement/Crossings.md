# Synchronizing approximate paths in one observation fiber

How closely can a Borel rule follow an arc that exists for every input but admits no Borel choice? The answer can depend sharply on the number of possible crossing times. With $k$ intermediate vertices, synchronizing the crossing costs a factor $k$. Allowing completely free timing reduces that factor to **three**, independently of $k\ge3$. With two possible times, randomization can already help.

We use the squared Hilbert correlation of [the approximation theorem](../ObservationFibers/Phase.md) and the small horizontal Navier–Stokes data of [the continuum construction](../ObservationFibers/Continuum.md). The discrete information determining which arcs exist comes from two consecutive pairings on a single rational affine cubic. Every finite truncation in the arithmetic problem has an integral solution. Over each local integer ring the entire towers are isomorphic.

## 1. The problem and the thresholds

There is one sequence of horizontal initial velocities, with paired permissions indexed by a binary input $x\in 2^{\mathbb N}$. Use unit coefficient vectors modulo sign and the vertical velocity $v_y(t)$ at the origin. Use the equivalence relation

$$
y\sim z\quad\Longleftrightarrow\quad
v_y(t)-v_z(t)=o(t^{-13/10})\quad(t\to\infty).
$$

For every $k\ge2$ there is a block with unconditional mutually orthogonal singleton names $U,V,E_1,\ldots,E_k$, all in one compact connected one-dimensional fiber $M_x$. We suppress $k$ from the notation. These are the only finitely supported directions in that fiber. An arc from $U$ to $V$ always exists. Every such arc passes through exactly one of the $E_i$.

Fix a set $D\subset(0,1)$ of $d\ge1$ distinct times, or take $D=(0,1)$ and write $d=\infty$. The path parameter is independent of physical time. Let $\mathcal A_D(x)$ consist of the continuous injective paths $z:[0,1]\to M_x$ from $U$ to $V$ whose visit to the intermediate vertex occurs at a time in $D$.

An answer $y$ is any continuous path of permitted unit directions from $U$ to $V$. It may leave the fiber and need not be injective. Its score is

$$
F_D(y,x)=\sup_{z\in\mathcal A_D(x)}
          \min_{0\le s\le1}|\langle y(s),z(s)\rangle|^2 .
\tag{1}
$$

Absolute correlation does not depend on the choice of representatives. The inner product is also the normalized $L^2$ inner product of the initial velocities. Paths use the uniform topology in the common projective Hilbert space, with missing coordinates set to zero. A deterministic rule is Borel in $x$. A randomized rule is a Borel probability kernel on the path space, evaluated by expected score separately at each $x$. For fixed $x$, (1) is continuous in the answer since the functions being maximized have a common Lipschitz bound. Take worst case over $x$ in both models.

**Theorem 1.** The optimal deterministic score is

$$
\boxed{\displaystyle
\frac{1}{2+\left\lceil (k-2)/d\right\rceil}}
\qquad (d<\infty).
\tag{2}
$$

For free timing it is $1/\min(k,3)$. The optimum can be reached by one path independent of $x$, in a fixed finite-dimensional subspace.

**Theorem 2.** The optimal randomized score is the following finite maximum. Use all ordered compositions $n_1+\cdots+n_r=k$ into positive parts with $r\le d$. For each take real $b_j\ge0$ subject to

$$
n_jb_j+\max_{i<j} b_i+\max_{i>j} b_i\le1
\qquad (1\le j\le r),
\tag{3}
$$

with empty maxima zero. The answer is

$$
\boxed{\displaystyle \max\frac1k\sum_{j=1}^r n_jb_j}.
\tag{4}
$$

Each composition gives a rational linear program, by taking all choices for the maxima. A finite distribution of paths independent of $x$ attains the bound. Randomization gives no improvement at one time or with free timing. For $k=5,d=2$ the two optima are $1/4$ and $7/25$ respectively.

**Theorem 3.** Fix a target $0<f<1$. The optimal worst-input probability of $F_D\ge f$ is $m/k$, where

$$
m=\begin{cases}
1& f>1/2,\\
\min\{k,2+d(\lfloor1/f\rfloor-2)\}& f\le1/2,\ d<\infty,\\
2& 1/3<f\le1/2,\ d=\infty,\\
k& f\le1/3,\ d=\infty.
\end{cases}
$$

At $f=1$ the probability drops to zero. At $f=0$ it is one.

These statements use the supremum in (1), so a comparison arc may approach the optimum arbitrarily closely. The upper bounds hold even for answers with unrestricted support. The paths attaining the first two theorems use no input bits. For high-confidence targets above $1/2$ in Theorem 3 the proposed paths may depend on the input bits.

## 2. A diagonal family of cubic chains

We need a property stronger than failure of Borel choice. For each $x$ there is a nonempty set $I(x)\subseteq\{1,\ldots,k\}$ with

$$
\text{for every Borel } j:2^{\mathbb N}\to\{1,\ldots,k\}
\text{ there exists }x\text{ with } I(x)=\{j(x)\}.
\tag{5}
$$

Moreover $I(x)$ is the set of possible first witness entries of a fixed effectively closed relation $C_k\subseteq 2^{\mathbb N}\times\mathbb N^{\mathbb N}$.

Indeed split $x$ by interleaving into $k-1$ codes for Borel subsets of the original Cantor space. Use the syntax in [Isomorphic local towers, §2](../ObservationFibers/Towers.md). Two bits per node of the tree of natural strings specify countable union, complement at child zero, the empty set or a basic cylinder indexed by the last entry of the node, using the empty set for a root atom. Active children are all children for a union, child zero for a complement and none for a leaf. A code is valid when the active tree is well founded. Every Borel set has such a code. A single union root can realize any cylinder with an atomic child at its index, and codes with non-atomic roots can be grafted under the two operations.

If all codes are valid, require the first index whose set contains the **whole** $x$, or $k$ when none does. If any code is invalid, allow all $k$ choices. A closed certificate supplies either an infinite active branch in one of the trees or a truth assignment for evaluation at $x$ on every active tree. For each true union supply an index of a true child, and for a false union require all children false. All violations use finite information and are effectively enumerable. Valid evaluations exist and are unique by recursion on a well-founded tree. This proves the closed representation. To obtain (5), take as codes the first $k-1$ inverse images of $j$ and feed their interleaving to the rule.

Now apply [the tower theorem, §§1–4](../ObservationFibers/Towers.md) to $C_k$. Its fixed cubic and elementary transvection work for all $k$. The stream is a leading zero followed by alternating bits of a fixed table and of $x$. The table can be chosen effectively and uniformly by marking a prefix pair of length $l$ when no forbidden initial pair has appeared by stage $l$. The allowed infinite chains start at the fixed prime, match consecutive image ideals and obey the prescribed output residues modulo four. The third destination prime records the first witness entry. Thus $i\in I(x)$ precisely when there is an infinite integral chain with that entry $i$. The finite chain models are the smooth affine models of the cited theorem, with isomorphisms respecting truncations over each $\mathbb Z_p$, and compatible continuous sections over each $\mathbb Z[1/p]$. These claims concern the arithmetic models before imposing the entry $i$. Equivalently the certificates can use integral solutions for differences of any fixed nonzero bilinear pairing by §6 of that theorem, since the homeomorphism there preserves the prime path.

For each $i$ we therefore have a uniform program forbidding finite prefixes of proposed chains relative to $x$, with a surviving sequence precisely for $i\in I(x)$. Allow an extra first natural entry, a free padding length ignored by the tests. The program checks a completed third destination for the required entry, using an effective vertex coding in which finite histories can be read from their assigned primes.

## 3. Constructing the fiber with two orthogonal halves

Use [Continuum, §§1–4](../ObservationFibers/Continuum.md) with the following modification. We give the details because orthogonality **between** the two halves, and sharing a coordinate **within** each half, have different roles.

Use two stars on the same intermediate names. The left star has edges $U E_i$ and the right star has edges $E_i V$. Give each star its own disjoint auxiliary coordinates, orthogonal to the primary coordinates $U,V,E_i$. On both edges with index $i$ use the program just described. In the compact graph construction a good binary string codes a surviving chain by its finite unary runs. At fixed input a good string gives a graph over $0\le t\le1$ joining the two ends. For a bad string the oscillating graph at the midpoint has a vertical interval of limit points but no path across it. The label is continuous away from the vertices and takes values in a totally disconnected space. Use the compact graph of §2 of the cited proof with edge index restricted to the star. In its triangular wave formula take the continuous distance function for the all-one tail starting at position $l$ to be $2^{-m}$ when the first zero at or beyond $l$ occurs at $m$, and zero when none occurs. This has the prescribed zero set and a uniform effective modulus. Keep the other distance functions, the indicators of complements of violation cylinders. This choice makes the role of padding transparent in §6.

Here are explicit changes to the quadratic realization. In each star use the paired expression variables and tails of §3 there, with logical constant $h_\pm$ for the two stars. Multiply every auxiliary coordinate in this block by the additional rational scale

$$
\eta=\frac1{k!\,(k+2)^k},\qquad C=\frac49\eta^2.
\tag{6}
$$

Use the first pair for the constant expression, so its actual first entry is $\eta h_\pm/2$ and is unpaired for permission purposes. The logical identities give squared auxiliary norm $C h_\pm^2$ in that star, and all its variables vanish if $h_\pm=0$. The oracle pairs in both stars read the same $x$. The geometric weights and tail relations are unchanged up to this common scale.

Write $X_w$ for the primary coefficient at vertex $w$ and $R=\sum_w X_w$. For each star use its logical indicator variables $y_{I_i}$ for edges and $y_{z_w}$ for the barycentric endpoint functions, zero on vertices outside that star. Use the equations

$$
\begin{aligned}
h_-h_+&=0,\\
X_U X_{E_i}&=h_- y_{I_i}^-,&
X_{E_i}X_V&=h_+ y_{I_i}^+,\\
h_\pm X_w&=R y_{z_w}^\pm,\\
X_U X_V&=0,& X_{E_i}X_{E_j}&=0\quad(i\ne j).
\end{aligned}
\tag{7}
$$

Include all these zero tests, the two star constructions' internal zero tests and the block mass form $\sum_w X_w^2+C(h_-^2+h_+^2)$. Zero tests here are the quadratic forms themselves when already quadratic. Distinct blocks have disjoint coordinates. The mass and internal tests force every other block to vanish in the fiber of a vertex.

With both constants zero (7) gives the vertices. Otherwise exactly one star is active. Its indicator and barycentric data give one edge, say from $P$ to $Q$. Choose the global sign with $R>0$. The unit direction then has representative

$$
aP+bQ+cZ,\qquad
a=R(1-t),\quad b=Rt,\quad
c=\sqrt{C ab},\quad
a^2+b^2+c^2=1 ,
\tag{8}
$$

where $0<t<1$ and $Z$ is a unit vector in that star's auxiliary space. Indeed $X_P X_Q=h_\pm^2$, and $h_\pm$ has either sign. Conversely every point in the indicated graphs works with either sign. For the positive choice of the constant, writing $H_\pm$ for the first constant coordinate direction,

$$
\langle H_\pm,Z\rangle=\frac{\eta}{2\sqrt C}=\frac34 .
\tag{9}
$$

This fixed component is shared by all positive arcs on that side.

The compact graphs with their ends identified give exactly this fiber, continuously by (8) and the uniform tails, with all interior logical coordinates recovered by ratios. The proof of [Continuum, §4](../ObservationFibers/Continuum.md) applies to this finite graph of stars. Each half of a bad graph accumulates on the same vertical interval, so the resulting space is connected. It has dimension one by the compact strips and midpoint slices in that proof. Every interior direction has infinite support from the tails. An injective path between vertices can change its label only at a vertex, and traversing between distinct vertices requires a good label. As each vertex can be visited only once, an arc from $U$ to $V$ must take $U E_i$ and then $E_i V$ for the same $i$. Such arcs exist exactly for $i\in I(x)$, and on both halves we may choose positive constants.

Finally [the velocity realization, §§1–4 and 8](../OneCubicAndOneSensor/Sensor.md) as used in [Continuum, §1](../ObservationFibers/Continuum.md) realizes this countable effective list of finite rational quadrics by one sequence, fixed before $x$. Equality of their values is precisely the stated observation equivalence. The fields are horizontal, smooth and band limited, orthogonal of equal norm, with small $H^4$ data on the unit sphere, and the unforced three-dimensional solutions at viscosity one are global and regular. The same equivalence holds replacing the little-oh comparison by $O(t^{-2})$.

## 4. Necessary inequalities from one path

Let $L_i$ be the span of $U,E_i$ and the whole left auxiliary space, and let $R_i$ be the span of $E_i,V$ and the whole right auxiliary space. These are closed subspaces of the full ambient space, including coordinates unavailable under the input. In particular $L_i\perp R_j$ for $i\ne j$. For an arbitrary answer define

$$
q_i(y,s)=\min\left\{
|\langle y(s),E_i\rangle|^2,\
\min_{t\le s}\|\Pi_{L_i}y(t)\|^2,\
\min_{t\ge s}\|\Pi_{R_i}y(t)\|^2
\right\},
\qquad
q_i(y)=\max_{s\in\overline D}q_i(y,s).
\tag{10}
$$

Here $\Pi$ denotes orthogonal projection and $\overline D$ is the closure in the unit interval. All functions are continuous in the relevant path and time variables, by uniform continuity along each path and stability in the uniform norm. If $I(x)=\{i\}$ then $F_D(y,x)\le q_i(y)$, by using the actual crossing time of any comparison arc.

Choose a maximizing time separately for each $i$, and group the indices by increasing distinct times into $J_1,\ldots,J_r$. There are at most $d$ groups. At the time for $J_j$, all its singleton projections are orthogonal. In addition take an index maximizing $q_i$ among all earlier groups and project onto its right space, and similarly take the left space for an index of maximum score among all later groups. These spaces and the singletons are mutually orthogonal. Thus

$$
\sum_{i\in J_j}q_i+
\max_{i\in J_1\cup\cdots\cup J_{j-1}}q_i+
\max_{i\in J_{j+1}\cup\cdots\cup J_r}q_i
\le1 .
\tag{11}
$$

Empty maxima contribute zero. Replacing every score in one group by their group average leaves its sum unchanged and can only decrease the other maxima. This proves $\sum_i q_i/k$ is bounded above by (4).

For a randomized rule take the Borel function of $x$ choosing the first index of minimum **expected** $q_i$. At an input supplied by (5), only that index is available. Its expected score is at most the average bound, proving the upper half of Theorem 2. This step avoids any measurability assumption on a choice of comparison arcs.

For a deterministic rule take the first index of minimum $q_i$ instead. If that minimum is $f$, then at every group

$$
\big(|J_j|+\mathbf1_{j>1}+\mathbf1_{j<r}\big)f\le1.
\tag{12}
$$

The integers in parentheses sum to $k+2(r-1)$. Their maximum is at least $2+\lceil(k-2)/r\rceil$, proving the deterministic upper bound, with $r\le k$ also in the free case.

For free timing and $k\ge3$ the sum of any three scores is at most one. Use their median maximizing time, projecting onto the middle singleton and using the earlier right and later left spaces, with equal times handled by singleton projections. Averaging over triples gives $1/3$. For $k=2$ the two scores sum to at most one by the same argument. At one prescribed time all the singleton projections already give the bound $1/k$.

## 5. Constructing paths attaining the bounds

We give one construction for both models. Suppose positive scores $b_j$ are to be guaranteed on groups $J_j$ of sizes $n_j$ at distinct prescribed times in increasing order, subject to (3). Assume the first and last groups each have size at least two, including the case of a single group. For every internal singleton group additionally assume that the earlier and later maxima are each at least $C$ from (6). We will verify that the required scores can be chosen this way.

Allocate disjoint small closed intervals around the marked times, inside $(0,1)$. In group $j$ write

$$
p=\max_{\ell<j} b_\ell,\quad q=\max_{\ell>j} b_\ell,
\quad b_*=b_j,\quad n=n_j,\quad S=n b_* .
$$

We describe a path of vectors of norm at most one and normalize it at each time. During this interval keep a component of at least $\sqrt p$ on $V$ for comparisons that have already finished, and at least $\sqrt q$ on $U$ for those yet to begin.

On the first half, ending at the marked time, let $(a,b,c)$ be (8) running from $t=0$ to $1$ at constant parameter speed. Use the vector

$$
Y_-=
\sqrt{q+S a^2}\,U+\sqrt p\,V+
\sqrt{b_*}\,b\sum_{i\in J_j}E_i+
\sqrt S\, c H_- .
\tag{13}
$$

On the second half use the same parameter run anew and take

$$
Y_+=
\sqrt q\,U+\sqrt{p+S b^2}\,V+
\sqrt{b_*}\,a\sum_{i\in J_j}E_i+
\sqrt S\,c H_+ .
\tag{14}
$$

These meet at the marked time, and both squared norms equal $p+q+S\le1$. They are positive in norm. For each available $i\in J_j$ use a true positive arc on the corresponding edge of each star with this same parameter. On the first half the correlation before normalization is

$$
a\sqrt{q+S a^2}+\sqrt{b_*}\,b^2+
\tfrac34\sqrt S\,c^2 .
\tag{15}
$$

For $n\ge2$ this is at least $\sqrt{b_*}$ since $3\sqrt{2}/4\ge1$. For $n=1$ the first term exceeds or equals $\sqrt{b_*}a^2$ plus

$$
a\,\frac{q}{\sqrt{q+b_*a^2}+\sqrt{b_*}a}\ \ge\ aq/2 .
$$

This covers the deficit $\sqrt{b_*}c^2/4\le Ca/4$ by the extra assumption. The second half follows by interchanging $a,b$ and $p,q$. Normalization never decreases the resulting positive correlation.

In the intervening gaps interpolate linearly between the indicated endpoint vectors, starting at $U$ and ending at $V$, and normalize. The vectors there are nonzero by nonnegativity and have norm at most one. After any group the component at $V$ at its exit is at least the square root of every score now finished. At the entry to the next group the same lower bound holds by definition of $p$. The corresponding assertion for $U$ follows from $q$ and the active mass at entry. Thus linear interpolation preserves the required bounds.

For an available $i$ the comparison just made uses a path waiting at $U$ until its interval and at $V$ thereafter. This suffices for (1). Its parameter along the true arc is a continuous nondecreasing surjection onto $[0,1]$ taking the marked time to $1/2$. Mix this parameter with an arbitrarily small positive fraction of a strictly increasing piecewise linear homeomorphism taking that time to $1/2$. The resulting injective comparisons converge uniformly to the waiting path by continuity of the arc. This proves score at least $b_j$ for every available index of group $j$.

### Deterministic choices

For $k=2$ use one group. For $k\ge3$ put $r=\min(d,k-2)$, also when $d=\infty$, and $m=2+\lceil(k-2)/r\rceil$. For $r=1$ use one group of size $k$. Otherwise choose first and last sizes between two and $m-1$, and interior sizes between one and $m-2$. This is possible since the minimum sum is $r+2\le k$ and the maximum is $r(m-2)+2\ge k$. Assign every index score $1/m$, using $m=2$ for $k=2$. These satisfy (3) and the singleton condition as $1/m\ge1/k>C$. Equations (13)–(14) prove Theorem 1.

### Randomized choices

Take an optimal composition and a maximizing vertex of its polytope (3). The constraints have integral coefficients of magnitude at most $k$ and right sides zero or one. By Cramer's rule and the determinant expansion, every positive $b_j$ is at least $1/(k!\,k^k)$, which exceeds $C$.

Omit the zero-score groups temporarily. The remaining groups still satisfy (3). If the first group has size one and another follows, merge it into its neighbor, averaging their scores with multiplicities. The constraint of the old second group already bounds the merged sum plus the maximum of the groups to its right. The other constraints can only weaken since the maximum among the merged groups does not increase. Likewise merge a singleton last group into its predecessor. This preserves the total, never adds a time, and retains the positive lower bound. If only one positive index was present, its total was at most one and the equal one-group solution on all $k$ indices does at least as well.

Now construct (13)–(14) on the positive indices only. No comparison is needed for a zero guarantee. Randomly permute the assignment of these roles and the omitted roles to the $k$ indices, uniformly. For each input fix any one available index in the analysis of the score. Its expected guarantee is the total divided by $k$, proving (4). This finite distribution does not depend on the input.

For $k=5$ and two times, a singleton endpoint group gives total at most one. For sizes $2,3$ the constraints are $2b_1+b_2\le1$ and $b_1+3b_2\le1$. Combining them with weights $3/5,4/5$ bounds $2b_1+3b_2$ by $7/5$, attained at $(2/5,1/5)$. Reversing the order makes no difference. This gives the claimed strict gap.

More generally for two times and $k\ge3$ the optimal expectation is

$$
\frac1k\left(2-\frac{k-2}{\lfloor k^2/4\rfloor-1}\right).
$$

Indeed for sizes $a,b$ the optimal total is $(2ab-k)/(ab-1)$, by taking $b_1=(b-1)/(ab-1)$ and $b_2=(a-1)/(ab-1)$. Optimality follows by weighting the two constraints by $b(a-1)/(ab-1)$ and $a(b-1)/(ab-1)$ respectively. The expression increases with $ab$, and the balanced split maximizes it. This gives a strict gain for every odd $k\ge5$.

## 6. Success probability and the endpoint jump

For a fixed proposed path count the indices with $q_i(y)\ge f$. For any two indices the sum of scores is at most one by (11) or by the median-time argument with two indices. Thus for $f>1/2$ at most one index qualifies. For $f\le1/2$ apply (12) just to the qualifying indices, discarding empty groups. For $r$ nonempty groups their number is at most

$$
2+r(\lfloor1/f\rfloor-2).
$$

The triple bound handles free timing. In all cases at most the displayed $m$ indices qualify. Apply (5) to the first minimizing index of the $k$ Borel probabilities $\Pr(q_i\ge f)$ to obtain the upper bound $m/k$.

For $m\ge2$, choose an $m$-subset uniformly and apply the deterministic construction on those indices only. Its guaranteed score is at least $f$ whenever one of them is available. The smaller scale in (6) still satisfies every required inequality. This gives success probability at least $m/k$.

### Following a single proposed index arbitrarily closely

For $m=1$ we show that for each fixed $i$ and each prescribed positive tolerance there is a Borel path, defined on **every** input, within that tolerance in uniform projective distance of a true comparison arc whenever $i\in I(x)$. The rule may use $x$. It does not have to decide availability.

Recall the compact graph from §3. Its scalar graph coordinate is a sum of triangular waves with weights $2^{-j}$, one for each distance function, evaluated at $1/(|t-1/2|+d_j)$ for the corresponding distance $d_j$. On a good string all denominators are positive. Choose a finite cutoff $J$. In both stars give the first natural entry the same large value $N$, so the binary string starts with $N$ ones and a zero. Choose $N$ larger than every tail start and every string position inspected by the first $J$ distance functions on either of the two edges. This is possible since each non-tail test in that list is a fixed finite cylinder, including any oracle bits used. The first $J$ distances are then independent of the suffix, and all are positive when the index is available. Indeed every actual chain accepts arbitrary padding.

For the proposed path use that binary prefix followed by zeros and the actual permission bits $x$. Use the wave sum only through $J$, replacing any zero distance there by one. This gives continuous functions of $t$ for each input. Supply the actual edge indicators and barycentric coordinates and evaluate the formal expressions on these cube values, irrespective of forbidden-box tests. All expressions are defined throughout the cube. The paired norm identities and the permission bits are still correct, so the positive-sign parametrization (8) gives permitted unit paths, glued at $E_i$ at any one prescribed time of $D$. These paths depend Borel measurably on $x$ by coordinate evaluation and the uniform geometric tail bound.

If $i$ is available, take any true chain for it and pad it by $N$ on both sides. Uniformly in $t$, the two graph coordinates differ from the proposed ones by at most $2^{-J}$ and the strings agree on their long prefix. All other cube data are the same. The map from cube values to the normalized positive auxiliary vector is uniformly continuous on the entire compact cube, by continuity of each expression and the uniform tail bound. Thus choosing $J$ and then $N$ sufficiently large gives the asserted approximation, uniformly over inputs. In particular any fixed score strictly below one is achieved on the available index. Guessing the index uniformly gives the lower bound $1/k$.

### Exact score

If $F_D(y,x)=1$, then $y$ stays inside the actual fiber. Indeed true comparisons approach it uniformly in projective distance since squared correlation approaches one uniformly, and the fiber is closed. No injectivity of the limiting path is needed.

For every continuous path inside the fiber, take its last visit to $U$ before its first visit to $V$. The first intermediate vertex visited between those times must have an available index. To see this, the segment from that last $U$ to the first intermediate vertex traverses one edge without visiting any other vertex, hence has a good label. A path cannot reach $V$ from $U$ without such a visit. The vertex index is Borel on these paths by the hitting-time argument of [Continuum, §7](../ObservationFibers/Continuum.md), using a default on other paths. Membership of a path in the fiber is Borel jointly in $x,y$, by testing the coordinate permissions and quadratic equalities at rational times and checking endpoints.

If a Borel kernel had positive success probability at **every** input, then at every input it would give positive mass to paths in the fiber. The first index with positive mass of such paths yielding that index would be a Borel choice in $I(x)$. This contradicts (5), applied to any Borel rule choosing a different index from the one just obtained. Thus some input has zero success probability. This proves the endpoint assertion.

The proofs are informal. The threshold uses the specified crossing-time convention and comparison with arcs, while the proposed path itself has no crossing or injectivity constraint. Local solubility and isomorphism concern the underlying arithmetic towers. The numerical scores concern paths in the real observation fibers.

# One null set for simultaneous sections at every magnification

We construct a Lebesgue null $F_\sigma$ set $P$ to test the size of unknown sets of slopes. Even a set of dimension zero can pass the size threshold. Once $P$ is fixed, there are **no exceptional magnifications**. We can also prescribe countably many tests on the same slope, including ones that depend on the translating center of an actual copy.

Here is a consequence independent of the similarity conjecture. One null $F_\sigma$ subset of the line works for every countable $A\subset\mathbb R\setminus\{0\}$. For almost every $x$, the set of $s$ such that $x+sA\subset P$ has Hausdorff dimension one in every open interval. The exceptional set of $x$ may depend on $A$. The result below allows restricting $s$ to a previously unknown compact set and retaining its size up to an arbitrarily slow loss. In the other direction it gives an all-dilation removal test for the Erdős similarity problem.

For general background on sections see [Mattila](https://arxiv.org/abs/2310.07538). Compare *Removing all affine copies by slicing the set of slopes*, which allows externally given templates and averages over directions, and *How many real maps can carry a common domain into a large compact set?* for random deletions controlling finite lists of maps. Here we design the test set itself. The elementary construction and the removal argument are included.

## 1. The section theorem

Fix any strictly decreasing sequence of lengths that are powers of two, $r_n\to0$ with $r_1\le1/2$, and any nondecreasing $L_n\ge1$ tending to infinity. Write
$$
 M_\sigma(r)=\sup_y\sigma([y,y+r]).
$$

**Theorem 1.** There exists a null $F_\sigma$ set $P\subset\mathbb R$ with the following property. Let $S\subset\mathbb R$ be compact, carrying a probability $\sigma$ with
$$
 M_\sigma(r_n)\le C2^{-n}\qquad(n\ge1). \tag{1}
$$

For each $j\ge1$ let $f_{j,s}(x)$ be a nonconstant polynomial in $x$ with Borel coefficients in $s\in S$ and degree bounded for each $j$. Require
$$
 \|f_{j,s}-f_{j,t}\|_{\rm coeff}\ge b_j|s-t|^{D_j}
 \quad(s,t\in S), \qquad b_j>0,\quad D_j\ge1, \tag{2}
$$
where the norm is the maximum absolute coefficient. For almost every real $x$ the simultaneous section
$$
 \{s\in S\mid f_{j,s}(x)\in P\text{ for every }j\}
 \tag{3}
$$
contains a compact set carrying a probability $\tau$ with
$$
 M_\tau(r_n)\le C_x L_n 2^{-n}\qquad(n\ge1).
 \tag{4}
$$
All data except the two numerical sequences may be chosen after $P$. The almost-everywhere quantifier comes last.

For ordinary translated sections use $f_{j,s}(x)=x+c_j s$ with arbitrary nonzero $c_j$. Another choice is $f_{j,s}(x)=b_j(s)+s(x+a_j)$ on a band of nonzero slopes, with arbitrary Borel offsets $b_j(s)$ and real $a_j$. If $b_j(s)$ is a common center of a copy, this tests the whole copy translated by $sx$.

To obtain the opening example take $r_n=2^{-n}$, $L_n=n$, and normalized length on each closed rational interval of positive length. Use the members of $A$ as the $c_j$, repeating if necessary. The bound (4) implies an interval bound by a constant times $r^\alpha$ for every $\alpha<1$ in $(0,1)$, hence dimension one by covering. Take a countable intersection of the full-measure sets of $x$. The empty pattern is automatic.

## 2. A finite test

Use the interval $[0,1]$ for $x$. For an integer $m\ge1$ let $\mathcal F_m$ consist of polynomials of degree at most $m$ with coefficients bounded by $m$ and at least one positive-degree coefficient of magnitude at least $1/m$. Put $T_m=m(m+1)+1$.

**Lemma.** For any $\delta,\epsilon>0$ there is a finite union $H$ of closed intervals in $[-T_m,T_m]$ such that $\psi=2{\bf1}_H-1$ satisfies
$$
 \left|\int_J\psi(f(x))\psi(g(x))\,dx\right|<\epsilon
 \quad(f,g\in\mathcal F_m,\ \|f-g\|_{\rm coeff}\ge\delta)
 \tag{5}
$$
for every interval $J\subset[0,1]$. We may also require $|\int_J\psi(y)\,dy|<\epsilon$ on all intervals in $[-T_m,T_m]$.

**Proof.** A polynomial $Q$ of degree at most $m$ and coefficient norm at least $b>0$ satisfies
$$
 |\{x\in[0,1]\mid |Q(x)|\le u\}|\le C_m(u/b)^{1/m}.
$$
If the length is $z>0$, greedily choose $m+1$ points separated by $z/(3m)$ in this set, since the forbidden intervals after $m$ choices have total length at most $2z/3$. Lagrange interpolation bounds the coefficient norm by $C'_m u z^{-m}$.

Partition $[-T_m,T_m]$ into cells of length $u=1/N$, choosing independent fair signs. Take the closed cells of positive sign for $H$. All endpoint conventions are immaterial to the integrals because the polynomials are nonconstant. For fixed data the expected integral in (5) is bounded in absolute value by $C_m(u/\delta)^{1/m}$, using the bound on $f-g$ where both values belong to one cell.

Changing one sign changes the integral by at most twice the total length of the two cell preimages. These bounds have sum at most four and maximum $O_m(u^{1/m})$, by the sublevel estimate applied after subtracting a cell endpoint. The probability of a deviation greater than $\epsilon/4$ is at most $2\exp(-c_m\epsilon^2 u^{-1/m})$. Indeed the conditional expectation increments on exposing successive signs have absolute values at most the respective bounds $d_i$ and conditional exponential moments bounded by $\exp(\lambda^2 d_i^2/2)$ by convexity. Multiply and optimize using $\sum_i d_i^2\le4\max_i d_i$. The linear interval tests have mean zero and the same deviation bound with adjusted constants.

Bin coefficients of pairs at mesh $u^{3m}$, using one admissible pair in each occupied bin. A change within a bin affects signs only on the preimages of the $(m+1)u^{3m}$ neighborhoods of the $O_m(1/u)$ grid boundaries, of total length $O_m(u^2)$ by the same sublevel estimate. Grid endpoints at spacing $u$ approximate all integration intervals at cost at most $2u$. There are only polynomially many tests in $1/u$ for fixed $m$. A union bound for large enough $N$ proves the lemma. $\square$

## 3. Choosing the null set

Choose strictly increasing integers $k_m\ge m$ so that
$$
 L_n\ge 2^m\qquad(n\ge k_m).
$$
Choose integers $l_m>k_{m+1}$ so large that
$$
 4^m 2^{-l_m}\le 2^{-6k_{m+1}}.
$$
Put $\delta_m=\min(1,r_{l_m})^m/m$.

At stage $m$ choose $H_m$ by the lemma with separation $\delta_m$. Choose the error sufficiently small that for every $1\le a\le m$ and any $f_i,g_i\in\mathcal F_i$ for $a\le i\le m$, with the final pair separated by at least $\delta_m$,
$$
 \left|\int_0^1\psi_m(f_m(x))\psi_m(g_m(x))
 \prod_{i=a}^{m-1}4{\bf1}_{H_i}(f_i(x)){\bf1}_{H_i}(g_i(x))\,dx\right|
 \le 2^{-6k_{m+1}}. \tag{6}
$$
Indeed the preceding product is bounded by $4^m$ and constant off finitely many endpoints on a uniformly bounded number of intervals, by counting roots for each boundary of each earlier $H_i$. Empty products equal one.

Fix a sequence of positive integers $j(m)$ taking each value infinitely often. When choosing the error also require
$$
 \left|\int_{[-a,a]\cap\bigcap_{a\le i<m,\ j(i)=j(m)}H_i}\psi_m(y)\,dy\right|\le 2^{-m}
 \qquad(1\le a\le m).
$$
These are finite unions of intervals known before stage $m$, inside $[-T_m,T_m]$. Define
$$
 P=\bigcup_{j,a\ge1}\left([-a,a]\cap\bigcap_{m\ge a,\ j(m)=j} H_m\right).
$$
Each compact piece is null, since at each relevant stage the remaining length is at most half its previous value plus $2^{-m}$. This gives the required null $F_\sigma$ set.

## 4. Retaining mass on the section

It suffices to work on $[0,1]$ for $x$. Integer translates of the argument preserve (2) up to a constant depending on the degree and shift, by invertibility on the coefficient space. Restrict $\sigma$ to a positive-mass compact subset and normalize so that all coefficient functions are continuous there. This follows from Lusin's theorem with summable losses. Rename this compact set $S$. Condition (1) persists with an adjusted constant.

Take $j(m)\le m$ in the construction. Assign each family $f_{j,s}$ a different positive integer label $l$ so large that whenever $m\ge l$ it belongs to $\mathcal F_m$ for every $s$ and
$$
 |s-t|\ge r_{l_m}\quad\Longrightarrow\quad
 \|f_{j,s}-f_{j,t}\|_{\rm coeff}\ge\delta_m .
$$
This is possible by compactness, nonconstancy and (2). Use the first family at unused labels. Write $F_{m,s}$ for the polynomial at label $j(m)$. Both properties hold for all sufficiently large $m$, including at unused labels.

For each sufficiently late starting index $a$ form measures on $S$ depending on $x$,
$$
 \sigma^a_{m,x}(ds)=
 \prod_{i=a}^m 2{\bf1}_{H_i}(F_{i,s}(x))\,\sigma(ds),\qquad m\ge a-1.
$$
Write $\Delta^a_{m,x}=\sigma^a_{m,x}-\sigma^a_{m-1,x}$ for $m\ge a$. For every finite measurable partition $\mathcal I$ of $S$,
$$
 \int_0^1\sum_{I\in\mathcal I}|\Delta^a_{m,x}(I)|^2\,dx
 \le (1+2C)2^{-6k_{m+1}}. \tag{7}
$$
Expand the square over pairs in the same part. For $|s-t|\ge r_{l_m}$ the inner integral is bounded by (6). Closer pairs have product measure at most $2C2^{-l_m}$ by (1), and the integrand has magnitude at most $4^m$. This proves (7).

Apply (7) to the trivial partition and the dyadic partitions of lengths $r_n$, $n\le k_{m+1}$, intersected with $S$. By Markov's inequality the measure of $x$ for which **any** increment on these parts exceeds $2^{-2k_{m+1}}$ in magnitude for any allowed $a\le m$ is at most
$$
 (1+2C)m(1+k_{m+1})2^{-2k_{m+1}}.
$$
This is summable. Fix a point outside the limsup and choose $a$ sufficiently late that all these bounds hold for $m\ge a$ and $\sum_{m\ge a}2^{-2k_{m+1}}<1/2$. The total masses stay between $1/2$ and $3/2$.

For $n\ge k_a$, let $k_m\le n<k_{m+1}$. Just before stage $m$ the mass of any dyadic part at level $r_n$ is bounded by $C2^m2^{-n}$ by (1). All later increments including stage $m$ sum in magnitude to at most $2\cdot 2^{-2n}$. Hence every subsequent measure satisfies a bound $O_C(L_n2^{-n})$ on these parts.

Take a weak subsequential limit on $S$ and normalize. Every closed interval of length $r_n$ is contained in an open interval meeting at most four dyadic parts of that length. The bound passes to the limit using this open interval, giving (4) after increasing the constant for finitely many early levels. The measure is supported on the compact intersection of the constraints from stage $a$ onward, by continuity in $s$. Each assigned label recurs infinitely often and each tested value belongs to a large enough $[-b,b]$ with $b\ge a$. Thus this intersection lies in (3). This proves Theorem 1.

## 5. A test for removing every dilation

Let $A$ be an arbitrary bounded infinite subset of the line, with distinct probes $a_i\in A$. Take
$$
 d_n=\min_{1\le i<j\le(n+1)^4}|a_i-a_j|,\qquad
 r_n\le 2^{-n}\min(1,d_n)
$$
with the lengths strictly decreasing powers of two. Use Theorem 1 with $L_n=n$. Define the Hausdorff gauge $h$ by linear interpolation of $h(r_n)=2^{-n/2}$, with $h(0)=0$ and constant above $r_1$.

**Theorem 2.** For a positive-length compact $E$ let
$$
 D=\{s\ne0\mid y+sA\subset E\text{ for some }y\}.
$$
Suppose $D$ is covered by countably many compact sets $S$. For each piece one may choose its own nonempty list of tests as in Theorem 1, finite or countable. Suppose the set of $x$ where (3) is sigma-finite for $\mathcal H^h$ has positive outer Lebesgue measure for each piece. Then arbitrarily small length loss suffices to obtain a compact subset of $E$ containing no translate of any nonzero dilate of $A$.

In particular one can use just the single test $x+s\in P$. Another option on compact slope bands is to test $x+c_j s\in P$ simultaneously for a dense countable list of nonzero $c_j$, with no distributional hypothesis on the $c_j$. The all-dilation conclusion here is conditional. We have not constructed a host passing the test for arbitrary $A$.

**Proof.** No piece carries a probability satisfying (1). Otherwise, by Theorem 1, for almost every $x$ the section supports a probability as in (4). An interval of length between $r_{n+1}$ and $r_n$ has mass at most $C_x n 2^{-n}$ whereas its gauge is at least $2^{-(n+1)/2}$.
Covering shows every set of finite $\mathcal H^h$ measure has zero outer probability, a contradiction.

Here are the deletion details, using the finite tree and random holes argument of *Removing all affine copies by slicing the set of slopes*. Intersect each piece with the bands $1/b\le |s|\le b$ for integers $b\ge2$. Fix one such intersection $S'$ and any large starting level $N$. Cover it by finitely many closed dyadic intervals at the lengths $r_n$, $n\ge N$, with total cost below one for prices $2^{-n}$. If this were impossible, the tree of dyadic intervals meeting $S'$ at those levels would carry a unit flow under these capacities. Indeed on each finite truncation, computing from the bottom the minimum of the node capacity and the sum of the child values gives both the maximum flow and the cheapest cut, starting with capacity at leaves. Sum over the first level. Each cut covers $S'$, and a diagonal limit gives the infinite flow. Following paths with these masses gives a probability on $S'$ obeying (1), since an interval of length $r_n$ meets at most three closed cells at that level. This is impossible.

Use the first probe as origin by subtracting it from $A$ and from every probe, leaving $d_n$ unchanged. Every surviving center $y$ now belongs to $E$. At each level used in the cover, mark grid cells of length $r_n$ independently with probability $1/n^2$, using a fixed bounded range containing every $y+sA$ under consideration. Remove their open enlargements by the factor $4+4\sup_{a\in A}|a|$ about their midpoints. The total expected length cost is $O_{A,b,E}(\sum_{n\ge N} n^{-2})$.

For a fixed center and one cover interval choose a representative slope of $S'$ in that interval, omitting unused intervals. The first $(n+1)^4$ points are separated by at least $d_n/b>r_n$ at late levels. Marking even one of their cells removes the same probe throughout the interval by the enlargement. The probability of survival anywhere in it is at most $e^{-n^2}$. Remove also all centers admitting remaining copies at slopes in $S'$. These centers form a compact set by projection of closed conditions on $E\times S'$, and the expected cost is at most $|E|\sum_{n\ge N}2^n e^{-n^2}$ by integration and the price bound. Thus the total cost can be arbitrarily small. Choose realizations with summable losses over the pieces and bands and take a compact subset of the remainder by inner regularity. This proves Theorem 2.

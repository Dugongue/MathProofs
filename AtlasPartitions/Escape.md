# Majority scales and a perfect-set obstruction for hyperfinite unions

Let $E=\bigcup_{n\ge1}E_n$ be an increasing union of hyperfinite Borel equivalence relations on a standard Borel space $X$. Fix arbitrary increasing finite Borel exhaustions $E_n=\bigcup_{k\ge0} F_{n,k}$, where finite refers to each class. This is the setting of [Gao and Xiao, Problem 2.12](https://arxiv.org/html/2404.17516v3). The question is whether $E$ must be hyperfinite.

We prove a dichotomy for testing the union with probabilities. On the negative side, if approximately invariant probabilities exist, their required scales must oscillate on a copy of Cantor space, in both directions between **every** two different branches. A second version detects escape from every countable list of moving finite sets in arbitrary separating coordinates. These are necessary conditions on a possible counterexample. We do not exhibit one or rule out all of them.

## The comparison

Let $p_n^x$ be Borel probability assignments on $[x]_{E_n}$, and suppose
$$
 \|p_n^x-p_n^y\|_{\rm TV}\longrightarrow0\qquad(xEy).
 \tag{1}
$$
Total variation here is the supremum over events. This requires one sequence for all rows. If one starts with such probabilities on $[x]_E$, push them to $[x]_{E_n}$ by sending each $z$ to the first element of a fixed Borel enumeration of $[z]_E$ in $[x]_{E_n}$. On $xE_n y$ the pushforward maps agree, so (1) persists. We use countable Borel enumeration throughout.

For $0<q<1$ define
$$
 r_n^q(x)=\min\{k : \exists z\in[x]_{E_n},\ p_n^x([z]_{F_{n,k}})>q\}.
$$
These numbers are finite by exhaustion and Borel by enumeration. For $q<q'$ and $xEy$, eventually $r_n^q(x)\le r_n^{q'}(y)$. The same holds on exchanging $x,y$.

**Majority criterion.** Suppose on a Borel set $Y$ there are Borel schedules $x\mapsto (I_x,g_x)$, where $I_x$ is an infinite subset of the positive integers and $g_x$ is a sequence of nonnegative integers. On each pair in $E|Y$ the schedules agree eventually, meaning the index sets have finite symmetric difference and the bounds agree eventually on their intersection. Suppose for each $x\in Y$ some $q_x>1/2$ with $q_x<1$ satisfies
$$
 r_n^{q_x}(x)\le g_x(n)
 \quad\text{for all but finitely many }n\in I_x.
 \tag{2}
$$
Then $E|Y$ is hyperfinite.

Indeed, at an active index take the least element in a fixed Borel linear order of the unique $F_{n,g_x(n)}$ class carrying more than half of $p_n^x$, using $x$ as fallback. These representatives belong to $[x]_E$. For $xEy$ in $Y$ the representatives eventually agree at all common active indices. If two distinct classes carried the two masses then total variation would exceed $q_x+q_y-1$, contradicting (1).

At stage $m$ require equality of all active indicators, active bounds and active representatives from index $m$ on, using fixed dummy entries elsewhere. This is a smooth Borel equivalence relation contained in $E|Y$, since each common tail has an active index. These relations increase and exhaust $E|Y$. The countable hypersmooth theorem of Dougherty, Jackson and Kechris, *The structure of hyperfinite Borel equivalence relations*, Theorem 5.1, proves the claim.

We may also use countably many Borel pieces, with unrelated schedules on different pieces. Indeed the saturation of a hyperfinite restriction is hyperfinite. Choose a Borel map from the saturation to a related point in the piece. Its fibers are countable, so number each fiber injectively in a Borel way. Pull back the finite exhaustion at step $j$ on points numbered at most $j$, leaving all others singleton. The result is a finite exhaustion of the saturation. Now disjointify the countable family of invariant saturations.

Conversely, for a hyperfinite union choose a finite exhaustion $L_n$ of $E$ and put a point mass at a representative of each $L_n\cap E_n$ class. Then (1) holds and $r_n^q=0$ for every $q<1$. Thus this is an equivalence when one may choose the probabilities. The threshold in (2) can even decrease to $1/2$ if the sum of the two excesses over $1/2$ eventually exceeds the pairwise error on every active pair.

## Two forced patterns of escape

Fix (1) and suppose $E$ is not hyperfinite. Use a compatible zero-dimensional Polish topology making the countably many $r_n^q$ for rational $q$ continuous. We use the standard Polish refinement theorem for Borel maps to countable discrete spaces. The topology need not be the original topology.

**Theorem.** There is a nonempty closed subspace $Z$ with the following properties.

1. On every nonempty relatively open $U\subset Z$, for every rational $1/2<q<1$, the numbers $r_n^q$ are unbounded on $U$ for **all but finitely many** indices $n$.
2. Fix any countable list of functions $H_j : \mathbb N^2\to\mathbb N$ and infinite subsets $I_j$ of the positive integers. There is a continuous injection $z:2^{\mathbb N}\to Z$ such that for all distinct branches $a,b$, every $j$ and every rational $1/2<q<q'<1$, infinitely many $n\in I_j$ satisfy
$$
 r_n^q(z(a))>H_j(n,r_n^{q'}(z(b))).
 \tag{3}
$$
The same assertion holds in the reverse direction. One may demand that the image be pairwise $E$-inequivalent.
3. On any prescribed infinite set of indices $I$ and for fixed rational $1/2<q<1$ there is a closed copy of $\mathbb N^{\mathbb N}$ in $Z$ on which the scale sequences restricted to $I$ escape every countable family of eventual upper bounds. More precisely a single branch can defeat every member of any given countable family, with the copy fixed before the bounds are given.

**Proof.** Remove the union of basic open sets with hyperfinite restriction. The removed part is hyperfinite by the countable union of pieces argument. The closed remainder is nonempty and has no nonempty relatively open subset with hyperfinite restriction. Otherwise an ambient basic open set meeting the remainder inside that subset would itself have hyperfinite restriction. If the scales on such a relatively open set were bounded separately at infinitely many indices, their suprema on those indices would give a common schedule, contradicting the majority criterion. This proves 1. In particular the remainder has no isolated points.

For 2, include the identity comparison $H(n,t)=t$ on all indices. For fixed $j,q,q'$ and cutoff $l$, the union over $n\in I_j$, $n>l$, of the strict inequalities in (3) defines a dense open subset of $Z^2$. Indeed in a given open rectangle fix any second point and choose $n$ with unbounded first scale on the first open set. The right hand side is now a single integer. Continuity makes the strict comparison persist on a smaller open rectangle.

Enumerate these dense open tests. Recursively split each current clopen set into two disjoint nonempty clopen subsets of diameter at most $2^{-k}$ at stage $k$ in a complete metric. Shrink the finitely many new sets so that all ordered products of distinct ones pass the first $k$ tests. Each individual shrinking is possible by density and openness and preserves previous inclusions. Nested intersections give the desired continuous injection. The identity tests contradict the eventual scale comparisons on an $E$-pair, proving inequivalence.

For 3, at each finite string $s$ choose $n_s\in I$ larger than its ancestors' indices with $r_{n_s}^q$ unbounded on the current nonempty clopen set. Make countably many disjoint nonempty clopen children with shrinking diameter by depth, each on a distinct constant value of this scale, strictly increasing with the child index. Their union is closed in the parent since any convergent sequence has eventually constant scale at $n_s$. The branch space is closed by this same argument at each successive depth, and reading the child index is continuous on the image. For bounds $g_i$ choose the child at depth $k$ with value exceeding $\max_{i\le k} g_i(n_s)$. This defeats every bound infinitely often. The two embeddings need not be the same. $\square$

## A binary version without an isolated frequency

Here is a version in which the scale is observed through four evaluations of one binary function. The motivation from [Synthetic arithmetic cohomology II](https://github.com/openai/math/blob/main/history.md#december-25-2026) is to keep the comparison after enlarging coefficients and passing to kernels. The argument uses ordinary Fourier analysis.

Let $V=\bigoplus_{i\ge1}\mathbb F_2$ and $K=2^{\mathbb N}$ with Haar probability. For each row choose a separating Borel cocycle $c_n:E_n\to V$. Thus $c_n(x,y)+c_n(y,z)=c_n(x,z)$ and zero occurs only on the diagonal. Such maps exist by labeling each finite exhaustion class injectively, then translating the labels of its constituent classes at a merger so their finite images are disjoint. Start with a diagonal stage. Choose translations by first available value in a fixed enumeration, ordering finitely many classes by their least points in a Borel linear order. Each old difference persists and the first common class gives the desired difference.

Suppose jointly Borel signs $f_n(x,t)$ satisfy for each $xEy$
$$
 \Pr_t[f_n(y,t)\ne(-1)^{\langle c_n(x,y),t\rangle} f_n(x,t)]\longrightarrow0
 \tag{4}
$$
on the tail where the pair belongs to the row. For a finite subspace $L\le V$ put
$$
 J_n(x,L)=\mathbb E_{s,t,h}
 f_n(x,s)f_n(x,s+h)f_n(x,t)f_n(x,t+h)
$$
where $s,t$ are independent Haar points in $K$ and $h$ is independently Haar on $L^\perp$.

**Four evaluations suffice under a scale bound.** If on a common infinite subsequence there are finite subspaces $L_n$ with $\liminf J_n(x,L_n)>1/2$ along it at every point, then $E$ is hyperfinite. The same holds on countably many pieces with their own subsequences and subspaces, and with schedules agreeing eventually on related points as above. There is no dimension or rate bound on $L_n$.

Indeed let $p_{n,x}$ be the squared absolute Fourier coefficients of $f_n(x,\cdot)$ on $V$. Parseval gives probability masses. By Cauchy–Schwarz applied to the difference of squares, (4) implies their total variation distance tends to zero after translation by $c_n(x,y)$. Orthogonality gives
$$
 J_n(x,L)=\sum_{C\in V/L}p_{n,x}(C)^2.
$$
To see this, first integrate in $s$ to get the absolutely convergent series $\sum_v p_{n,x}(v)(-1)^{\langle v,h\rangle}$, square using $t$, and average in $h$. Each surviving pair has sum in $L$. Directly, the collision sum is bounded by the largest coset mass, which is therefore eventually above half by a pointwise positive margin. For an active level choose the majority coset $a_n(x)+L_n$ when it exists, with Borel default $L_n$ otherwise. Eventually on each pair,
$$
 a_n(y)+a_n(x)+c_n(x,y)\in L_n .
$$

For a common schedule, impose these congruences at every active $n\ge m$ on $E_m$. The resulting increasing equivalence relations cover $E$. Each is smooth since at the first active index the countable coset label has finite fibers inside each class by separation and finiteness of $L_n$. Choose a least occurring label in an enumeration and break its finite tie by a Borel order. For varying schedules also impose equality of the schedule tails before applying the same argument. This proves the result by countable hypersmoothness. Conversely on a hyperfinite union take the representative $u_n(x)$ of the $L'_n\cap E_n$ class for a finite exhaustion $L'_n$ of $E$. Use the character with index $c_n(u_n(x),x)$. Then (4) holds eventually without error and $J_n=1$.

The Fourier test allows completely flat spectra. For example multiply such exact characters by the common sign $(-1)^{\sum_{i=1}^n t_{2i-1}t_{2i}}$. The two-bit sign has four Fourier coefficients of absolute value $1/2$, so the new squared coefficients are uniform on a coset of the first $2n$ coordinates. Every individual mass tends to zero while $J_n$ for that subspace is one.

Finally choose any increasing exhaustive sequence of finite subspaces $L_{n,k}$ separately for each row. Define the scale of $x$ to be the first $k$ with $J_n(x,L_{n,k})>q$. It is finite since the collision probability tends to one, and the collision sums are uniformly close on a fixed pair over **all** $k$ by translation invariance and the total variation estimate. Parts 1–3 of the escape theorem apply verbatim, using the four-evaluation criterion for a bounded schedule. One can even require (3) with different tests on its two sides, for any countable collection of such probability and Fourier comparisons. Refine the topology for all their scales before choosing $Z$. The first open set still gives unboundedness while the second supplies just a fixed integer.

No construction of a comparison with bounded majority scales on arbitrary towers is supplied. The escape patterns alone do not exhibit a nonhyperfinite union.

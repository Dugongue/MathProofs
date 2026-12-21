# All possible homology change times below one half

Let $V_m$ be the values of finite zero-one matrix games with exactly $m$ rows. Use

$$
v(B)=\max_p\min_j(p^\top B)_j
$$

over row probability laws. The column count is arbitrary and positive. Duplicate columns can be removed, leaving at most $2^m$ columns. Thus $V_m$ is a finite set of rational numbers by linear programming.

For any finite zero-one matrix $C$ put $Y_t=\{(p,q):p^\top Cq\le t\}$. Fix a field of coefficients. A birth at $t$ in degree $d$ means the inclusion map on $H_d$ from a sufficiently close smaller level has nonzero cokernel. A death means it has nonzero kernel.

**Theorem.** For each $d\ge1$ the possible birth and death times in $(0,1/2)$, ranging over all $C$, are precisely

$$
\begin{array}{ll}
\text{births}&V_{d+1}\cap(0,1/2),\\
\text{deaths}&V_{d+2}\cap(0,1/2).
\end{array}
$$

Each admissible birth can be realized with a contractible space before the change and the homotopy type of $S^d$ afterward throughout this interval. For deaths the roles reverse. The earliest positive death is $1/(d+2)$, and the earliest positive birth for $d\ge2$ is $1/(d+1)$. No degree-one birth occurs in this open interval.

## Necessity

By [Games.md](Games.md), the inclusion-induced homology maps are those of the row complexes. A face on $m$ rows enters at the game value on these rows. If an inclusion of complexes adds no $d$-simplices it is surjective on $H_d$, since all new cycles of degree $d$ already use old simplices. If it adds no $(d+1)$-simplices it is injective there, since all bounding chains of that degree already existed. Finiteness of the game values proves necessity.

A positive game value on $m$ rows requires each column to contain a one. Uniform mass on those rows forces value at least $1/m$, attained by the identity matrix.

## A delayed simplex for any game

Take a game $B$ on a row set $A$ of size $m$ with $0<v(B)<1/2$. Denote the family of zero sets of its columns by $\mathcal Z$. Every row lies in some such set and no set is all of $A$.

Use a separate copy $P$ of the barycentric subdivision of $\partial\Delta(A)$ with vertex labels the nonempty proper subsets of $A$. For a death let the core be $P$. For a birth let the core be the cone on $P$ with a fresh apex. In either case every nonface of the core contains a nonface pair, by the chain description of barycentric subdivision.

Take the core vertices and the original rows $A$ as vertices of a complex $L$. Keep the core and adjoin every face $T\cup\mathcal C$ where $T\subseteq A$ lies in some member of $\mathcal Z$, and $\mathcal C$ is any chain of labels from $P$ each containing $T$. Both parts are allowed to be empty. Let $C$ be the zero-one matrix of nonincidence between vertices of $L$ and its nonempty faces.

Below $1/2$ no nonface pair of $L$ can enter the row complex, since uniform mass on such a pair costs at least half. The core therefore stays unchanged. Every face using original rows must have the form $T\cup\mathcal C$ with $T$ nonempty and every label containing $T$. For each such candidate the exact value is $v(B|_T)$, restricting $B$ to those rows. Indeed each column of $C$ has zero set on $T$ contained in that of some column of $B|_T$, giving the lower bound. For the upper bound use a minimizing column law for $B|_T$ and replace each zero set $Z$ by the face $(Z\cap T)\cup\mathcal C$. If this face is empty use any nonempty face instead, since then the original column costs one on all of $T$ and there is no chain to cover. The expected cost is zero on chain labels and at most the game value on each row of $T$.

As in [Filtered.md](Filtered.md), for every proper nonempty $T$ present one can pair faces missing the label $[T]$ with those obtained by adding it. The value depends only on $T$. After omitting the full simplex on $A$ if present, remove these pairs in descending size of $T$ and then descending chain length. The proper part retracts to the core. The boundary of the simplex on $A$, once fully present, identifies up to homotopy with the subdivided boundary $P$ by the nested cones on the labels $[T]$.

Consequently before $v(B)$ the row complex is homotopy equivalent to the core. At that value and afterward below $1/2$ it has the homotopy type of the core with one $(m-1)$-cell attached along the inclusion of $P$. The death construction changes a sphere of dimension $m-2$ into a contractible space. The birth construction changes a contractible space into a sphere of dimension $m-1$. The conclusion for $Y_t$ follows from the row comparison.

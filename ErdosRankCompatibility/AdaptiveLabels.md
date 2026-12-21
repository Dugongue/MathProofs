# An adaptive maximal inequality for matching labels along a similarity

Consider points $x+a_i t$ with $a_1\ge a_2\ge\cdots>0$. A location $y$ is assigned labels, recorded by a nonnegative measure $G_y$ on a label space. Write $g(y)$ for its total mass. For example $G_y$ can be a point mass if $y$ is in a marked region and zero elsewhere. The decoder at $x$ can choose a label **after seeing the entire assignment**. What matters is whether the label at a sampled point matches the chosen label by the required shift for that row.

We give two matching rules, one exact and one tolerant of multiplicative error. In both, the maximal expected number of matches over all choices at the base has a weak $(1,1)$ bound and an $L^2$ bound independent of the number of rows.

## 1. Statements and consequence

Take a measurable kernel $y\mapsto G_y$ of finite Borel measures on $\mathbb R$. All statements for nonnegative functions permit infinite right sides. The variable $t$ is uniform on $[-1,1]$.

**Exact shifts.** Let $d_1,d_2,\ldots$ be real numbers such that
$$
           d_i\notin \mathbb Zd_1+\cdots+\mathbb Zd_{i-1}
                  \quad\text{for every } i ,
           \tag{1}
$$
where the initial subgroup is zero. There is a measurable majorant $M(x)$ such that for every label $\theta\in\mathbb R$,
$$
    \frac12\int_{-1}^1
             \sum_i G_{x+a_i t}(\{\theta+d_i\})\,dt
                      \le M(x).
                      \tag{2}
$$

**Separated distances.** Let $0<L_i\le U_i$ and $L_{i+1}\ge32U_i$. The same assertion holds with the left side of (2) replaced by
$$
    \frac12\int_{-1}^1
       \sum_i G_{x+a_i t}\{\sigma:L_i\le|\sigma-\theta|\le U_i\}\,dt .
       \tag{3}
$$
In either case, for locally integrable $g$ the majorant can be taken with
$$
 \|M\|_2\le C\|g\|_2,\qquad
 |\{x:M(x)>s\}|\le C\|g\|_1/s\quad(s>0).
 \tag{4}
$$
If $g\le1$ then also
$$
                |\{x:M(x)>s\}|\le C e^{-cs}\|g\|_1
                   \qquad (s\ge1).
                \tag{5}
$$
Here $C,c>0$ are absolute and the majorant does not depend on the query label. The query may depend on $x$, but is held fixed when averaging in $t$.

**Application to matching frequencies.** Take $0<a_i<1$, put $h_i=\log(1/a_i)$ and suppose $h_{i+1}\ge128h_i$. Mark a measurable set $D$ of finite length and assign an arbitrary measurable positive frequency $\lambda(y)$ to each marked location. Outside a set of bases of length at most $C|D|/s$, for **every** choice $\zeta>0$, the fraction of $t\in[-1,1]$ for which some row satisfies
$$
       y=x+a_i t\in D,\qquad
         a_i^{-1/2}\le\lambda(y)/\zeta\le a_i^{-2}
       \tag{6}
$$
is at most $s$. Indeed apply (3) with $G_y$ a unit atom at $\log\lambda(y)$ on $D$ and zero elsewhere, $\theta=\log\zeta$ and $(L_i,U_i)=(h_i/2,2h_i)$. A hit in (6) contributes at least one to the count. For exact matches $\lambda(y)a_i=\zeta$ one can instead use (2) with $d_i=h_i$ when (1) holds.

In particular for each fixed sufficiently sparse positive pattern one cannot cover all parameters in $[0,1]\times[-1,1]$ using arbitrarily small marked regions if a successful mark must have the matching frequency in (6), even with the base frequency chosen adaptively. The same reasoning permits a list at $y$ by summing point masses and charging the integral of the list sizes in (4). This concerns marks with the specified matching rule. Arbitrary deletions in the Erdős similarity problem need no such label match.

## 2. The dyadic inequality

Use a nested dyadic grid on the line, with $E_j$ denoting averaging over the grid intervals of length $2^{-j}$. For a finite list choose nondecreasing integer depths $k_i$, allowing repetitions. On the label space choose countable measurable partitions $\mathcal P_i$ for $0\le i\le n$, each **coarser** than the preceding one. Let $R_i$ be the relation that two labels lie in the same part at step $i$ but in different parts at step $i-1$. Set
$$
       T G(x)=\sup_\theta\sum_{i=1}^n
                   E_{k_i}\big[G_{\bullet}(R_i(\theta))\big](x),
       \qquad R_i(\theta)=\{\sigma:(\theta,\sigma)\in R_i\}.
$$
There are at most countably many distinct queries since only the initial part of $\theta$ matters.

**Energy bound.** We have $\|T G\|_2\le2\|g\|_2$. Test against nonnegative $f\in L^2$ and choose a measurable query $\theta(x)$ from finitely many representatives. Put $F_x=f(x)\delta_{\theta(x)}$. For a nonnegative measure kernel $H_x$ and a partition $\mathcal P$, define
$$
                \mathcal E(k,\mathcal P;H)
                    =\int\sum_{A\in\mathcal P}
                            |E_k[H_\bullet(A)](x)|^2\,dx .
$$
This increases when the spatial partition is refined, by Jensen, and when the label partition is coarsened, by nonnegativity of the cross terms. It is bounded above by the squared $L^2$ norm of the total mass.

For $H=F+G$, the increment from $\mathcal P_{i-1}$ to $\mathcal P_i$ at fixed depth $k_i$ counts the ordered pairs in $R_i$ under the averaged kernel. Its two mixed terms together are
$$
                2\int f(x) E_{k_i}
                      [G_\bullet(R_i(\theta(x)))](x)\,dx ,
$$
where the query inside an average is held fixed at the outside value. This follows by grouping the initial parts of $F$ and averaging each over the same spatial interval, using symmetry of $R_i$. The terms from $F$ alone and $G$ alone are nonnegative. The sum of the increments is at most $\|f+g\|_2^2$ by monotonicity in both arguments. Taking pointwise maximizing choices over finite representatives and passing to the limit gives
$$
                       2\int f\, T G\le\|f+g\|_2^2 .
$$
Normalize $f,g$ separately to unit norm when nonzero and rescale to obtain the bound.

**Weak bound.** Assume $g\in L^1$. Take the maximal dyadic intervals of average $g$ greater than $s$. Their union has length at most $\|g\|_1/s$. Replace $G$ on each interval by its average measure. Outside the union every grid average is unchanged. The new mass function has the same integral and is at most $2s$ almost everywhere by maximality and differentiation. The energy bound and Chebyshev give
$$
                   |\{TG>s\}|\le9\|g\|_1/s .
$$

**Exponential tail.** Assume $g\le1$. Truncate the defining sum just after each distinct depth, keeping the supremum. These partial maxima are nondecreasing with jumps at most one, since the relations $R_i(\theta)$ at a fixed query are disjoint, including within any one depth. Stop at the first depth giving a value above $s\ge1$. This gives disjoint stopping intervals. On such an interval $I$ the partial maximum is at most $s+1$. The remaining contribution is bounded by the operator for strictly later depths with $G$ restricted to $I$. The energy bound on that operator gives an integral over $I$ at most $2|I|$ by Cauchy–Schwarz. Hence
$$
                 |\{TG>s+5\}|\le\tfrac12|\{TG>s\}|.
$$
Iterate starting with the weak bound.

## 3. Passing to intervals and shifts

For the finite list choose dyadic lengths $r_i\in[8a_i,16a_i)$, nonincreasing. Use three nested grids, translated by $0,r_1/3,2r_1/3$. At every selected scale their boundary locations modulo $r_i$ are equally spaced thirds, because $r_1/r_i$ is a power of two. The whole interval $[x-a_i,x+a_i]$ is therefore contained in a grid cell for some grid at that scale. Its normalized integral for a nonnegative function is at most eight times that cell's average. Thus three dyadic operators, multiplied by eight and added, suffice for any nested label partitions as above.

For (2), it suffices to keep the countably many labels that are atoms of at least one of the measures $\int_{-j}^j G_y\,dy$, $j\ge1$. Indeed the integral over any interval at any other singleton is zero. Thus for the finite list one can also restrict queries to a countable set by subtracting the possible $d_i$ from these atoms. Use their combined countable label space, initially partitioned into singletons, and at step $i$ group labels by their cosets modulo $\sum_{j\le i}\mathbb Zd_j$. Condition (1) puts each required pair in $R_i$.

For (3) choose dyadic lengths $r'_i\in[8U_i,16U_i)$ on the label line and an initial dyadic length $r'_0<L_1$. Again use three grids, now translated by $0,r'_n/3,2r'_n/3$. They yield three sequences of coarsening partitions. If $L_i\le|\sigma-\theta|\le U_i$, the two labels cannot be in the same previous cell in any grid, as $r'_{i-1}<L_i$. But they are in one common current cell in at least one grid. Thus the target pair belongs to at least one of the three relations. All these dyadic estimates combine by a finite sum, using the triangle inequality and the union bound.

Finally let $M_n$ be the finite-list majorant supplied by the grid sums. Take $M=\liminf_n M_n$. Every finite partial test for any query is bounded by all sufficiently late majorants. Fatou's lemma on the squared functions and the corresponding upper level events gives (4) and (5). This proves the assertions. $\square$

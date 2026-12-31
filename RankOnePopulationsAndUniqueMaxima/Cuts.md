# Populations from signed graphs

This construction trades the exact powers in [Wide](Wide.md) for sparse equations and an explicit fractional certificate. It works for a total unique maximum with **any** polynomial-time bit attached to its winning word. See [Singleton](Singleton.md) for totalization. As throughout, a bound on an additional statistic is a sufficient condition, not a consequence of $M$.

## 1. Two signed graphs with a common optimal assignment

Use a vertex for each word or circuit bit and a root pinned at zero. A signed edge $e=uv$ prefers $x_u+x_v=b_e$ over $\mathbb F_2$. Cost is the number of violated edges with integer weights implemented by parallel copies. Compute validity, bit $b$ and score indicators $u_j=[\text{score}\ge j]$ for $1\le j\le s$ by a circuit with AND, NOT and copy gates. Pin validity to one. Use distinct vertices for gate inputs and output, inserting copies and pinned constants as needed. Let $w$ count all nonroot vertices and ensure $w\ge1$. A valid word has a unique consistent assignment.

NOT, equality and pins are single preferences. For $z=x\wedge y$ take three triangles with these preferences, using separate copies.
$$
\begin{array}{c|ccc}
 (x,y,z)& x\ne y & x=z & y=z\\
 (x,z,0)& x=z & x=1 & z=0\\
 (y,z,0)& y=z & y=1 & z=0
\end{array}
$$
Their total cost as an integer polynomial on bits is
$$
                   3+2(xy-2xz-2yz+3z).
$$
The term in parentheses is nonnegative and vanishes exactly for the correct AND output, by considering $z=0,1$. Each of the three triangles requires a violation. Thus their baseline is also certified by disjoint inconsistent cycles.

Choose a positive integer $a$, put $d=2a+w+4$, $R=(s+2)d$ and give all constraints above multiplicity $R$. Add $d$ preferences for each $u_j=1$ and $a$ preferences for $b=i$ in graph $G_i$, for $i=0,1$. Add an opposite pair of root preferences at each nonroot vertex for connectivity. Their total cost is constant. Both graphs have the same underlying multigraph with $m$ edges, differing in the signs of just the $a$ parallel preferences at the bit vertex.

Let $C$ be the total baseline from the gates and connectivity pairs. Write $h,b_*$ for the optimal score and bit. Then
$$
      \tau_i=\min_x\operatorname{cost}_i(x)
             =C+d(s-h)+a[b_*\ne i].
$$
Both have the same unique minimizer. A different valid assignment loses at least $g=d-a=a+w+4$ by uniqueness at the top. An inconsistent assignment costs at least $C+R$, which gives at least the same gap.

## 2. Rank-one points and a dominant flat

For each graph use the binary chart with $w$ labels and $m$ new bits $t_e$, one per edge copy. Impose only
$$
                         t_e(x_u+x_v+b_e)=0.
$$
Apply the symmetric linearization of [Singleton](Singleton.md). The zero slack assignment gives a known point for every labeling. At fixed labels the slack bits form a coordinate flat of dimension $m-\operatorname{cost}_i(x)$. Hence the population is
$$
       P_i=\sum_x 2^{m-\operatorname{cost}_i(x)}
          =2^{m-\tau_i}(1+\delta_i),\qquad
              0\le\delta_i\le2^{w-g}=2^{-a-4}.
$$
One flat carries at least a fraction $1/(1+2^{-a-4})$ of all points. The winning side satisfies
$$
                 P_{b_*}/P_{1-b_*}\ge 2^a/(1+2^{-a-4}).
$$
For fixed $0<\epsilon<1$ choose $a$ polynomially large so $a-1\ge D^{1-\epsilon}$ with matrix dimension $D=1+w+m$. This is possible because $D\le C_0 a$ for $a\ge w+4$ with a polynomial $C_0$ independent of $a$. All equations are sparse. One can also use a single selector variable in place of $i$ and the extra diagonal block of [Wide](Wide.md) to obtain two genuine hyperplanes. A verifier for larger population on either ordering gives both answer bits unambiguously.

## 3. A linear programming test

An inconsistent cycle has odd sum of edge signs. Allow two-edge cycles of parallel edges. Write $\lambda_i$ for the minimum $\sum_e y_e$ subject to $y_e\ge0$ and $\sum_{e\in C'} y_e\ge1$ for every inconsistent cycle $C'$. Its integer optimum is $\tau_i$. Every violation set hits all such cycles. Conversely after deletion of a hitting set assign labels by path sums from one fixed vertex of each component, respecting the pinned root. Consistency on every cycle makes the assignment well defined.

The fractional optimum is polynomial-time computable. In the parity double cover give both lifts of $e$ length $y_e$, switching sheets exactly when $b_e=1$. For each vertex $v$ require distance from $(v,0)$ to $(v,1)$ at least one. An odd closed walk contains an inconsistent cycle, proving equivalence. For each source use potentials zero there, at least one at the corresponding target and differing by at most $y_e$ on each lifted edge. Truncated distances, taking one on unreachable vertices, supply such potentials whenever the distance constraints hold. This gives a polynomial-size linear program.

* If $\tau_{1-b_*}-\lambda_{1-b_*}<a$, the **smaller** fractional optimum identifies $b_*$ deterministically since $\lambda_{1-b_*}>\tau_{b_*}\ge\lambda_{b_*}$.
* If $\tau_i-\lambda_i<g$ on just one fixed graph, guess a pinned assignment and test $\operatorname{cost}_i(x)<\lambda_i+g$. Precisely the common optimum passes. This gives a total unambiguous computation of the word and hence both answer bits on that promise.

For either inequality with threshold $t$, deletion of fewer than $t$ edge copies leaving no odd $K_5$ signed minor suffices. By [Guenin's characterization of weakly bipartite signed graphs](https://www.sciencedirect.com/science/article/pii/S0095895601920519) the remaining fractional program has an integral optimal hitting set. Its value is at most the original fractional optimum. Restoring the deleted copies raises the integer optimum by at most their number. No deletion set is needed by the algorithm.

## 4. A subset-orbit interpretation

On $2m$ letters take one disjoint transposition per edge. For a root-pinned labeling $x$, multiply the transpositions on the cut $x_u+x_v=1$. These products form an elementary abelian group $H$ of order $2^w$ by connectedness. A generating list is given by the individual vertex stars away from the root. Let $\sigma_i$ multiply the transpositions with $b_e=1$ for signing $i$. The two $\sigma_i$ commute with $H$.

Let $F_i$ count the $H$-orbits on subsets of the letters fixed **as orbits** by $\sigma_i$. Then
$$
                     F_i=2^{-w}\sum_x 2^{2m-\operatorname{cost}_i(x)}
                         =2^{m-w}P_i.
$$
Indeed average the number of fixed subsets of $\sigma_i h$ over $h\in H$. For each subset in a stable orbit the number of suitable $h$ equals its stabilizer size, so that orbit contributes one after averaging. No other orbit contributes. A product of $t$ disjoint swaps fixes $2^{2m-t}$ subsets, proving the formula. The same comparison is therefore encoded by two commuting permutations on the subset orbits of the same explicitly generated group.

One may even start the orbit construction from a simple bipartite graph. First take four copies of every original edge and then subdivide each copy once with its own midpoint. Give the two new edges signs whose sum is the original sign. For fixed old endpoints summing the slack weight over midpoint labels gives $4+1=5$ when the original preference holds, and $2+2=4$ otherwise. Thus the new population is
$$
                      5^{4m}\sum_x (4/5)^{4\operatorname{cost}_i(x)}.
$$
Since $(4/5)^4<1/2$, the estimate of Section 2 holds with at least the same gap, after summing away all midpoint bits. The orbit formula applies to the new graph with its own common prefactor. The number of letters is $16m$, so for any fixed $\epsilon$ the parameter $a$ can still ensure a ratio exceeding $2^{(16m)^{1-\epsilon}}$. The concentration in this last calculation is on the original labeling after marginalization.

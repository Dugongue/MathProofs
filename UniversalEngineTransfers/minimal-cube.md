# A Hilbert cube of minimal graph spectral points with independent graph coordinates

Let $\Delta$ be the asymptotic spectrum of finite simple graphs, with the topology of pointwise convergence. Its elements are nonnegative real graph invariants normalized at a singleton, additive under disjoint union, multiplicative under strong product and monotone under maps preserving distinct nonadjacent pairs. Write $\mathcal M$ for the pointwise minimal elements of $\Delta$.

**Theorem.** There are finite graphs $G_i$ of orders $B_i>1$, positive numbers $a_i$, and a continuous map $u:[1,2]^{\mathbb N}\to\mathcal M$ satisfying

$$
\frac{\log u(t)(G_i)}{\log B_i}=1-a_i t_i
\qquad(i\ge1).
\tag{1}
$$

In particular the minimal spectrum contains a copy of the Hilbert cube which is a retract even of the full spectrum. The coordinates of the retraction are single graph evaluations followed by continuous scalar functions. The result concerns an embedded subspace and does not identify the homeomorphism type of the entire minimal spectrum.

The proof uses three ingredients. We need logarithmic interpolation, a family of graph pairs distinguishing one field from all the other fields in a sequence, and a way of choosing minimal points continuously with exact coordinate values. The last step includes a separate check of minimality in the limit.

## 1. Interpolation and a selecting objective

We shall use the following elementary form of logarithmic interpolation. For finitely many points $\rho_i\in\Delta$ and probability weights $b_i$ there is $\rho\in\Delta$ satisfying

$$
\log\rho(F)\le\sum_i b_i\log\rho_i(F)
\tag{2}
$$

for every nonempty graph $F$. All such evaluations lie between one and the graph order.

Here is a proof to make clear the precise interpolation input. Omit zero weights. A type class consists of words of equal letter counts. Define
$$
A_n(F)=\max_T\prod_i\rho_i(F^n[T])^{b_i},
$$
where powers are strong powers and brackets denote induced subgraphs. Concatenation shows supermultiplicativity in $n$, so $\rho(F)=\lim_n A_n(F)^{1/n}$ exists and satisfies (2). Set $A_0(F)=1$ for nonempty graphs and $\rho(\varnothing)=0$. Distinction-preserving maps take a type class into a type class, which gives monotonicity. Normalization is immediate. For disjoint unions the decomposition by placements of the letters from the two parts gives
$$
A_n(F+H)=\max_k\binom nk A_k(F)A_{n-k}(H).
$$
Its root limit is $\rho(F)+\rho(H)$ by the binomial theorem. For the lower bound use the largest term with weights $\rho(F),\rho(H)$, where both indices tend to infinity and the term is at least the sum divided by $n+1$.

A joint type in a product lies within the product of its marginal types, giving submultiplicativity. For the reverse choose maximizing marginal type classes. Their Cartesian product splits into polynomially many joint types. A largest joint type has at least the reciprocal polynomial fraction of its vertices. Independent coordinate permutations in the two marginal words act transitively by automorphisms on this product of type graphs. Polynomially many translates of the chosen joint type cover the product, since a random translate covers each vertex with at least that reciprocal probability and the logarithm of the order is $O(n)$. Assigning each vertex to one covering translate and discarding edges between the resulting classes bounds each $\rho_i$ of the product by the same polynomial times its value on the chosen joint type. Taking weighted products and root limits proves multiplicativity. This proof of (2) uses only sums, products and type classes.

Enumerate the nonempty finite graphs up to isomorphism as $F_j$, and put

$$
J_0(\rho)=\sum_{j\ge1}2^{-j}\frac{\rho(F_j)}{|V(F_j)|}.
$$

This is continuous and strictly increasing under strict pointwise domination. The spectrum is compact metrizable by its defining closed conditions and the coordinate bounds. Fix a compatible metric. For any two distinct points, any interpolant from (2) with both weights positive has $J_0$ strictly below the weighted mean, by strict arithmetic-geometric mean at a differing coordinate. This remains true when we add to $J_0$ finitely many positive multiples of log evaluations.

## 2. A sequence of separating graph pairs

Take $\rho_0$ to be the fractional Haemers bound over the rationals, and $\rho_i$ the bound over $\mathbb F_{p_i}$ for primes chosen successively. We use that these are spectral points, as in [Bukh and Cox](https://arxiv.org/abs/1802.00476) and [Zuiddam](https://arxiv.org/abs/1807.00169), and are at most the rank of any fitting matrix over the field. A fitting matrix has diagonal ones and zeros on distinct nonadjacent pairs.

At stage $i$ we can prescribe an arbitrarily small $\delta_i>0$ before choosing $p_i$ and $G_i$. Write $H_i=\overline{G_i}$ and

$$
x_i(\rho)=\frac{\log\rho(G_i)}{\log B_i},\qquad
y_i(\rho)=\frac{\log\rho(H_i)}{\log B_i}.
$$

The following hold, including for all subsequently chosen fields.

$$
0\le x_i,y_i\le1,\qquad x_i+y_i\ge1,\qquad
x_i(\rho_i)\le\delta_i,\qquad
y_i(\rho_j)\le\delta_i\quad(j\ne i).
\tag{3}
$$

The middle lower bound follows from the diagonal code in $G_iH_i$. To obtain the upper bounds take a large prime $p=p_i$ larger than every earlier subset size and prime. Put $r=p^2-1$ and take the $r$-subsets of an $n$-set as vertices. Join distinct sets in $G_i$ when their intersection size is congruent to $r$ modulo $p$. Thus $B_i=\binom nr$, and $n$ will be taken sufficiently large after fixing $p$.

Over $\mathbb F_p$ the polynomial $1-(t-r)^{p-1}$ in the intersection size $t$ fits $G_i$. Over the rationals the polynomial
$$
\prod_{k=1}^{\lfloor r/p\rfloor}\frac{t-r+kp}{kp}
$$
fits $H_i$, and does so over every later field since its characteristic exceeds $r$. A degree $d$ polynomial in intersection size gives rank at most $\sum_{j=0}^d\binom nj$, by expanding in the incidence variables of one set and reducing them to multilinear monomials.

For an earlier prime $q$ take the smallest power $Q=q^b>p$. Then $Q\le qp$ and $pQ>r$. A matrix indicating $t\equiv r\pmod Q$ fits $H_i$ in characteristic $q$, since simultaneous congruences modulo $p$ and $Q$ force $t=r$. Its rank is at most $\sum_{j=0}^{Q-1}\binom nj$. Indeed the functions $\binom tj$ modulo $q$ for $0\le j<Q$ depend only on $t$ modulo $Q$, by the identity $(1+z)^Q=1+z^Q$ in characteristic $q$. On $0,\ldots,Q-1$ they form a triangular basis with ones on the diagonal. The matrix with entries $\binom tj$ factors through inclusion of $j$-subsets, giving the claimed bound.

Every degree or rank exponent above, divided by $r$, can be made less than $\delta_i/2$ by choosing $p$ large relative to the finitely many earlier primes. Then take $n$ large so that the logarithms of all the rank bounds divided by $\log B_i$ are below $\delta_i$. This proves (3).

## 3. Finite parameter domains

We choose $a_i$ inductively with $\sum_i4a_i<1$, and choose the graphs at step $i$ with $\delta_i<a_i/100$. Let $C_d$ be the set of points $\rho\in\Delta$ for which there are probability weights $b_0,\ldots,b_d$, with $b_i\le4a_i$ for $i\ge1$, such that for every nonempty $F$

$$
\log\rho(F)\le\sum_{i=0}^d b_i\log\rho_i(F).
\tag{4}
$$

The sets are compact by projection from the product with the compact weight simplex. They are downward closed and admit interpolation (2) by mixing the witnessing weights. Write $C_d^\eta$ for the relaxation adding $\eta\log |V(F)|$ to the right of (4).

For $t=(t_1,\ldots,t_d)$ in the larger parameter box $T_d=[1/2,5/2]^d$ minimize

$$
J_d(\rho)=J_0(\rho)+\sum_{i=1}^d W_i y_i(\rho)
\quad\text{over}\quad
\rho\in C_d,\qquad x_i(\rho)\le1-a_i t_i\ (1\le i\le d),
\tag{5}
$$

where the positive coefficients $W_i$ will be chosen inductively. There is a common strictly feasible point using (2) with weights $4a_i$ on all the positive indices and the remainder on zero. Indeed its $x_i$ is at most $1-4a_i(1-\delta_i)$. The optimum exists and is unique by the strict inequality for $J_0$ under interpolation. Write $V_d(t)$ for the value and $u_d(t)$ for the minimizer. It is minimal in the whole spectrum since the feasible set is downward closed.

Both $V_d$ and $u_d$ are continuous. Compactness gives lower semicontinuity of the value. Mixing a minimizer by a small positive proportion with the common strictly feasible point gives a point feasible in a neighborhood with cost arbitrarily close from above. This proves continuity of the value, and uniqueness plus compactness gives continuity of the minimizer.

We will use two uniform consequences of compactness at each fixed finite stage.

* Allowing $C_d^\eta$ in (5) lowers the minimum by at most $e_d(\eta)$ uniformly on $T_d$, where $e_d(\eta)\to0$ as $\eta\downarrow0$.
* If $\eta\to0$ and points in the relaxed domain satisfy the coordinate constraints and have cost at most $V_d(t)+o(1)$, their distances to $u_d(t)$ tend uniformly to zero.

Otherwise take a convergent subsequence of targets, points and weights. The limit satisfies (4) and the limiting constraints, contradicting continuity of the value or uniqueness. We take $e_d$ nonnegative and nondecreasing. At $d=0$ the box consists of one point and all statements hold with the coordinate constraints absent.

## 4. Adding one coordinate and forcing equality

We maintain the strict inequalities

$$
V_d(t)>V_d(t-\tfrac14 e_i)
\quad(1\le i\le d,\quad 1\le t_i\le2,\quad t\in T_d),
\tag{6}
$$

where here $e_i$ denotes the $i$th unit vector. Thus all earlier inequalities have positive uniform margins on compact domains. Condition (6) forces the corresponding constraint in (5) to bind. Indeed if there is slack, mix the current optimum by a sufficiently small positive proportion with the cheaper optimum at the relaxed target. The result satisfies the original constraints with strictly smaller cost.

At the next stage take $a=a_{d+1}$ arbitrarily small and choose a new graph pair as in (3) with $\delta=\delta_{d+1}<a/100$. Put

$$
W=W_{d+1}=\frac{\sqrt{a+e_d(4a)}}{a}.
$$

The following estimates are uniform for $t\in T_d$ and $v\in[1/2,5/2]$.

$$
\begin{aligned}
V_{d+1}(t,v)&\ge V_d(t)-e_d(4a)+Wav,\\
V_{d+1}(t,v)&\le V_d(t)+C_d' a+W(av+a/16+\delta).
\end{aligned}
\tag{7}
$$

Here $C_d'$ is a fixed constant of the preceding stage. For the lower bound, moving the new weight to index zero puts every point of $C_{d+1}$ in $C_d^{4a}$, since all log evaluations lie between zero and $\log|V(F)|$. Also $y_{d+1}\ge1-x_{d+1}\ge av$.

For the upper bound, first interpolate the old minimizer with the old common strictly feasible point to secure margin $3a$ in each old coordinate. The common margin is fixed and positive, so this costs only $O_d(a)$ in $J_d$. When $d=0$ omit this step. Every point of $C_d$ has $y_{d+1}\le\delta$ by (3)–(4). Now interpolate with the new $\rho_{d+1}$ at weight $b=av+a/16<3a$. This fits the new weight cap and retains the old coordinate bounds. The new $x$ is at most $1-b(1-\delta)\le1-av$ for small $a$, while the new $y$ is at most $b+\delta$. The cost increase in $J_d$ is again $O_d(a)$ because $J_d$ is bounded on the entire spectrum. This proves (7).

Since $Wa\to0$, the new value converges uniformly to the old value ignoring the last parameter. All earlier strict gaps in (6) therefore persist for sufficiently small $a$. For the new parameter compare the lower estimate at $v$ with the upper estimate at $v-1/4$ for $1\le v\le2$. The difference is at least

$$
W(3a/16-\delta)-e_d(4a)-C_d'a>0
$$

for small $a$, since $Wa=\sqrt{a+e_d(4a)}$. This proves (6) at the new stage. Moreover $u_{d+1}(t,v)$ is uniformly close to $u_d(t)$ as $a\downarrow0$ by the second compactness consequence, applied to $J_d$ and the upper estimate. These estimates are independent of the particular new prime and graph orders.

## 5. The limit remains minimal

At each induction step choose $a_{d+1}$ small enough for the preceding conclusions, with $4a_{d+1}<2^{-d-2}$. Impose also, uniformly in all parameters,

$$
\operatorname{dist}(u_{d+1},u_d)<2^{-d-1},
\qquad
|J_i(u_{d+1})-J_i(u_d)|<2^{-d-1}\quad(0\le i\le d).
$$

This is possible by uniform closeness and continuity of the finitely many previous objectives. At each completed stage $i$ choose $\eta_i>0$ with $e_i(\eta_i)<2^{-i}$. At later stages $j>i$ require in addition $4a_j<2^{i-j}\eta_i$. Only finitely many restrictions occur at any one step, and $\sum_{j>i}4a_j\le\eta_i$.

Extend the maps to the infinite product box by ignoring later coordinates. They converge uniformly to a continuous map $u$. On $[1,2]^{\mathbb N}$ the equality (1) holds since every finite-stage constraint binds there by (6). For each fixed $i$, the limit lies in $C_i^{\eta_i}$ by moving all later weights to index zero and taking limits. Moreover

$$
J_i(u(t))\le V_i(t_1,\ldots,t_i)+2^{-i}.
$$

If a different point $\rho$ were below $u(t)$ coordinatewise, it would satisfy the same relaxed constraints at every stage, so $J_i(\rho)\ge V_i(t_1,\ldots,t_i)-2^{-i}$. On the other hand $J_i(u(t))-J_i(\rho)$ is at least the fixed strictly positive $J_0(u(t))-J_0(\rho)$, a contradiction as $i\to\infty$. Thus the image really lies in $\mathcal M$.

Finally clamp each $(1-x_i(\rho))/a_i$ to $[1,2]$. These coordinates give a continuous map from $\Delta$ to the infinite box which is a left inverse to $u$. Composing with $u$ gives the retraction. This proves the theorem.

The logarithmic method is related to [Vrana's probabilistic refinement](https://arxiv.org/abs/1903.01857) and [Vrana and Zuiddam's general interpolation framework](https://arxiv.org/abs/2611.34664). Only the elementary interpolation inequality proved in Section 1 is used here.

# Which individual edges can matter at the same time?

## Realizing an activation complex by deleted edges

Fix a finite simplicial complex $K$ on $[s]$, with $s\ge1$. We construct a public confusability graph $A$ with $s$ pairwise disjoint specified edges $e_i$. Let $A_S$ delete precisely the edges with indices in $S$, so $A=A_\varnothing$. A code in a strong product is a set of words in which each distinct pair has distinct nonadjacent letters in some coordinate. The independence number $\alpha$ is the largest code size. Use $\Theta(A)=\lim_n \alpha(A^n)^{1/n}$ for Shannon capacity in multiplicative units. Products and powers of graphs are strong, $+$ denotes disjoint union and $\vee$ complete join.

For fixed public graphs $W_1,\ldots,W_{2s}$ and positive rational controls $\lambda_j=p_j/q$, define the two tests by
$$
 C_{\mathrm{sum}}(B,\lambda)=q^{-1}\Theta\left(qB+\sum_{j=1}^{2s}p_jW_j\right),\qquad
 C_{\mathrm{rate}}(B,\lambda)=\Theta\left(B^q\prod_{j=1}^{2s}W_j^{p_j}\right)^{1/q}.
$$
The second test varies the numbers of auxiliary channel uses relative to the main channel. We use the unique continuous extensions to positive real vectors, justified below. For either test call $i$ active if $C(A_{\{i\}},\lambda)>C(A,\lambda)$.

We also consider a spectral point $\phi$, meaning a nonnegative graph parameter normalized on a singleton, additive on disjoint union, multiplicative on strong product and monotone for maps preserving distinct nonadjacency. The spectrum $\mathcal D$ has the pointwise topology. Let $\mathcal M$ be the subset of pointwise minimal spectral points. The spectral test is just $C(B,\phi)=\phi(B)$, with the same definition of activity.

**Theorem.** For one choice of $A,e_i,W_j$, the following hold in all four parameter spaces, namely the two positive control orthants, $\mathcal D$, and $\mathcal M$.

1. The possible **exact sets** of active indices are precisely the faces of $K$, including the empty face. Every such profile occurs in a nonempty open region of parameters. For the channel tests each profile therefore occurs at rational controls.
2. For every nonempty $S$, the region where all $i\in S$ are active, allowing others to be active as well, is empty for a nonface and contractible for a face.
3. Deleting a set of edges gives a strict gain exactly when it contains an active index. The region of strict gain from deleting all specified edges has homotopy type $|K|$.

The same construction has a common independent alphabet $I$ of size $M$ in every $A_S$. For every $n\ge1$ in any mixed product of $n$ of these graphs the entire list of codes larger than $M^n-M/2$ consists of the subsets of $I^n$ of these sizes. All $\Theta(A_S)=M$. All the graphs are connected of diameter two. The construction is effective, with no bound asserted here on practical size.

The starting point is [Ganz, *Universal inequalities for zero-error codes, Shannon capacity and field bounds*, Theorem 7.1](https://hexagonmath.org/pdf/2612.03090v1), which constructs intersections of spectral sublevel sets with prescribed nerve. We give the modular construction needed for exact profiles, and prove the assertions about deleting individual edges, the minimal boundary and the two families of channel tests.

## 1. Background on the spectrum

We use [Zuiddam's duality theorem](https://arxiv.org/abs/1807.00169),
$$
 \Theta(B)=\min_{\phi\in\mathcal D}\phi(B).
$$
Thus the scores are respectively the minimum of $\phi(B)+\sum_j\lambda_j\phi(W_j)$ and the exponential of the minimum of $\log\phi(B)+\sum_j\lambda_j\log\phi(W_j)$. These formulas show independence of the denominator and continuity in the controls by compactness. Compactness itself follows from the closed spectral axioms and the bounds $\alpha(B)\le\phi(B)\le |B|$.

We recall two results from [Vrana](https://arxiv.org/abs/1903.01857) and [Vrana and Zuiddam, §7.1](https://arxiv.org/abs/2611.34664). Spectral points assign the maximum of the two values to a join. The logarithms of values on the countably many nonempty vertex-transitive graphs identify the spectrum homeomorphically with a compact convex set. The order on this set is the coordinate order. Indeed the type classes of words in $B^n$ with specified counts of each letter are transitive. There are at most $(n+1)^{|B|}$ such classes. By deleting edges between them, the largest class price lies between $\phi(B)^n/(n+1)^{|B|}$ and $\phi(B)^n$. Hence comparison on transitive graphs implies comparison everywhere. We will use only coordinate sublevels and finite projections of the convex set.

Here is the elementary topological point concerning minimality. Write $D$ for the compact convex coordinate model, rescaling each log coordinate by a fixed positive factor so $D\subset[0,1]^\mathbb N$. Given $x\in D$ let $r_\epsilon(x)$ minimize
$$
 \sum_{i\ge1} 2^{-i}\left((y_i-x_i)_+^2+\epsilon y_i^2\right)
 \quad\text{over }y\in D,\qquad\epsilon>0.
$$
The objective is continuous and strictly convex in $y$. The minimizer is unique, continuous in the parameters by compactness, and minimal by strict increase in the nonnegative coordinates. If $x_k\to x$ with $x$ minimal and $\epsilon_k\to0$ through positive values, comparison with $y=x_k$ implies every subsequential limit is at most $x$ and hence equals $x$.

Any nonempty intersection $U$ of finitely many strict coordinate sublevels in $D$ contains a minimal point $x_*$, by minimizing $\sum_i2^{-i}y_i$ below any point of $U$. Further $U\cap\mathcal M$ is contractible. Write its defining sublevels as $x_i<c_i$ for $i\in J$, $J$ finite and nonempty. For $x$ minimal in $U$ let $z=(1-t)x+t x_*$. Apply $r_\epsilon$ to $z$ with
$$
 \epsilon=\tfrac14\, t(1-t)\min_{i\in J}2^{-i}(c_i-z_i)^2 .
$$
For $0<t<1$ comparison with $y=z$ keeps the minimizer in every sublevel. The preceding limit gives a continuous extension by $x$ and $x_*$ at the two ends. This proves the assertion. The unrestricted intersection in $D$ is of course convex.

## 2. A family of transitive graphs with a gap

Choose a distinct prime $p_F$ for every face, including $\varnothing$. Choose $r$ large with
$$
 \max_F p_F< r/(100s^2),\qquad
 \min_F p_F>100s^2,\qquad
 r<\min_{F\ne F'}p_Fp_{F'}.
$$
For example take one prime in each of finitely many consecutive doubling intervals starting at a sufficiently large even number $P$, and use $r=P^2/2$. On all $r$-element subsets of $[n]$ define a graph $V_i$ by declaring distinct $S,T$ adjacent if
$$
 p_F\mid r-|S\cap T|\quad\text{for some face }F\ni i.
$$
The graphs and their complements are transitive under permutations. Choose $n$ a sufficiently large power of two with $\log_2 n$ divisible by $8s$. Set $L=r\log n$, $\zeta=1/(50s^2)$ and $b=e^{L/(4s)}$, an integer. We need the following bounds.

* At each face $F$ there is a spectral point at which all $V_i$ for $i\in F$ and all $\overline V_i$ for $i\notin F$ have price at most $e^{\zeta L}$.
* For every spectral point, $\phi(V_i)\phi(\overline V_i)\ge\binom nr\ge e^{0.9 L}$. For every nonempty nonface $J$, $\prod_{i\in J}\phi(V_i)\ge\binom nr$.

The second assertion uses the diagonal codes. In a nonface product any two different labels are distinguished, since the positive difference $r-|S\cap T|$ is at most $r$ and divisible by at most one of the chosen primes. If they were adjacent in every coordinate, a single face would contain $J$.

For the first assertion use the fractional Haemers bound in characteristic $p_F$ as a spectral point, as in [Zuiddam](https://arxiv.org/abs/1807.00169) and [Bukh and Cox](https://arxiv.org/abs/1802.00476). It is at most the rank of any fitting matrix with diagonal one and zeros at distinct nonneighbors. When $i\in F$, $1-u^{p_F-1}$ with $u=r-|S\cap T|$ fits $V_i$. Otherwise $1-u^{p_F-1}$ fits $\overline V_i$, since each edge of $V_i$ has positive $u$ divisible by another prime and thus nonzero modulo $p_F$. A polynomial of degree $a$ in $u$ has rank at most $\sum_{j=0}^a\binom nj$ by expansion of the intersection count and idempotence of membership indicators. This gives the required bound for all sufficiently large $n$. The numerical conditions used here and below can be met effectively by taking powers of two and using the rational exponent inequalities.

In particular, at the witness for $F$ all $V_i$ for $i\notin F$ cost strictly more than $b$, by the complement bound. The same profile survives passage to a minimal point below it since all designated small values remain small and the complementary inequalities still hold.


## 3. Implementing activity by deletions

Use a graph $X_i$ given by the join
$$
 (E_b+K_2)\vee(V_i+E_2)
$$
where $K_2$ is the complete graph on two letters, and let its sole internal edge be $e_i$. Write $X_i^+$ for the result of deleting that edge. At any point the resulting increase is
$$
 \phi(X_i^+)-\phi(X_i)=\min(1,\max(0,b-\phi(V_i))).
$$
Put $m=1+\sum_i|X_i|$, $T=e^{L/2}$ and $M=4msT$. Take
$$
 A=E_M\vee\left(m\sum_i\overline V_i+\sum_i X_i\right).
$$
If any $\phi(V_i)<b$, then $\phi(\overline V_i)\ge e^{0.9L}/b>4sT$ for large enough $n$. Thus the outer join preserves all positive changes. If no such inequality holds, nothing changes. Consequently
$$
 \phi(A_S)-\phi(A)=\sum_{i\in S}\min(1,\max(0,b-\phi(V_i))). \tag{1}
$$
Properties 1 and 3 for both spectral tests now follow from §2 and the nerve lemma once property 2 is checked. A simultaneous strict sublevel for a nonface is empty since $b^s=e^{L/4}<\binom nr$. On a face it is nonempty in both spaces and contractible by §1.

At the witness point for the empty face the entire outside graph of every $A_S$ has price at most $ms e^{\zeta L}+m\le M/2$. For a partial code on graphs $Z_j$ with blanks allowed and distinctions required at commonly occupied positions, the inequality
$$
 \sum_w \prod_{j\text{ occupied}}\phi(Z_j)^{-1}\le1
$$
holds at every spectral point. Indeed concatenate $h$ words and group by the counts $a_j$ of occupied slots of each type. A class of size $D'$ viewed as an independent alphabet, times the graphs $\prod Z_j^{h-a_j}$, maps into $\prod Z_j^h$ by filling the blanks in order. Distinctions survive so $D'\le\prod\phi(Z_j)^{a_j}$. Sum over at most $(h+1)^n$ classes for $n$ types and take $h$th roots.

In a mixed product fix a word of the pure independent alphabet $I=E_M$. Keep words agreeing with it at each of their pure letters and erase those letters to blanks. The retained words form a partial code on the outside alphabets. A present pure word precludes all retained outside words. At a missing pure word the sum of $M^{-a}$ over retained words having $a>0$ outside letters is at most $1/2$ by the inequality. Each outside word occurs over exactly $M^a$ missing words. Thus there are at most half as many outside words as missing pure words. One outside word forces at least $M$ missing words, proving the list assertion and the capacity claims.

## 4. Varying the channel controls

List the graphs $V_1,\ldots,V_s,\overline V_1,\ldots,\overline V_s$ as $P_1,\ldots,P_{2s}$ and use $W_j=E_1+P_j$. Write $D_0$ for the compact convex range of the coordinates $x_j=\log\phi(P_j)$. The unedited price $\phi(A)$ is a function $B(x)$ on $D_0$, the maximum of finitely many affine forms in the $e^{x_j}$ with nonnegative coefficients, since sums distribute over maxima. Both $B$ and $\log B$ are convex, the latter by the log-sum-exp inequality. By §1 the two optimizations for $A$ take the common form
$$
 F(x,\lambda)=f(x)+\sum_j\lambda_j g(x_j),\qquad x\in D_0,
$$
where
$$
 (f(x),g(u))=(B(x),1+e^u)
 \quad\text{or}\quad
 (f(x),g(u))=(\log B(x),\log(1+e^u)).
$$
In the second case the minimum gives the logarithm of the score. The minimizer $p(\lambda)$ is unique by strict convexity of $g$, and continuous by compactness. Both choices of $g$ have strictly positive derivative.

Put $a=\log b$. The active set is precisely
$$
 \{i:p_i(\lambda)<a\}.
$$
Indeed (1) implies pointwise nondecrease of the objective after any deletions. If its value increases at the unique minimizing vector, the minimum must increase, since equality of minima would give a common minimizer with unchanged value. Otherwise that vector still works. This proves the assertion for one deletion and for every set of deletions.

The nonface inequality of §2 again rules out all nonfaces. To realize the exact profile $F_0\in K$, assign the same very large weight $t$ to the $s$ coordinates corresponding to $V_i$ for $i\in F_0$ and $\overline V_i$ for $i\notin F_0$, and weight one to the others. At the witness from §2 their total $g$ cost without the weight is at most $s g(\zeta L)<g(a)$ in both models once $n$ is sufficiently large. This last inequality follows from $\zeta s<1/(4s)$ and the formulas for $g$. The remaining costs are bounded independently of $t$, so at the minimizer all designated coordinates are strictly below $a$. The opposite coordinates are strictly above it by the complement bound. This persists on a whole neighborhood by continuity.

## 5. Contracting an intersection in the control orthant

Here is a useful general fact. In the last optimization suppose $D_0$ is any compact convex set, $f$ is continuous and convex, and $g$ is continuously differentiable and strictly convex with $g'>0$. For positive weights let $p$ be the unique minimizer. For any finite set of indices $J$ the nonempty region
$$
 U=\{\lambda>0:p_i(\lambda)<a_i\ (i\in J)\}
$$
is contractible. A penalty will keep the optimizer inside all the sublevels while the original weights change.

Fix $\lambda^*\in U$. Given $\lambda\in U$ set
$$
 b_i=\tfrac12(a_i+\max(p_i(\lambda),p_i(\lambda^*))),\qquad
 P(x)=\sum_{i\in J}(x_i-b_i)_+^2.
$$
The case of empty $J$ is immediate, so take $J$ nonempty. Put $\lambda_t=(1-t)\lambda+t\lambda^*$. Choose $H$ continuously in $\lambda$ so that $H\min_{i\in J}(a_i-b_i)^2$ is greater than the oscillation of $F(x,\lambda_t)$ on $D_0$ for every $t$. For example use one plus the sum of the two endpoint oscillations as numerator and the displayed minimum as denominator. Let $z_t$ minimize $F(x,\lambda_t)+HP(x)$. This minimizer is unique and continuous in $(\lambda,t)$. Comparison with $p(\lambda)$, where $P=0$, implies $z_{t,i}<a_i$ for every required index. The endpoint minimizers are unchanged by the penalty.

Define a new path of positive weights by
$$
 \widetilde\lambda_{t,i}
  =\lambda_{t,i}+\frac{H\,\partial_i P(z_t)}{g'(z_{t,i})}.
$$
The added term is nonnegative and continuous and vanishes at both endpoints. At $z_t$ the original objective with these weights has exactly the same one-sided directional derivatives toward all points of $D_0$ as the penalized objective. They are nonnegative by minimality, so convexity gives $p(\widetilde\lambda_t)=z_t$. This argument uses no differentiability of $f$ because the nonsmooth term is the same in both expressions. The path stays inside $U$ continuously in the initial weights and ends at $\lambda^*$. It fixes $\lambda^*$ throughout if that was the starting point. This proves the general fact.

Apply this contraction to each face intersection. All four activity covers are finite open covers of their unions in metrizable spaces, with the same nerve and all nonempty intersections contractible. The nerve lemma now gives the claimed homotopy type in each case. More generally, deleting just the edges indexed by any subset gives a strict-gain region with the homotopy type of the induced subcomplex on that subset, by taking the corresponding subcover.


# Auxiliary tests for Shannon capacity and a one-edge computability reduction

## Results

Use finite nonempty simple graphs. Write $\alpha$ for independence number, $\Theta$ for Shannon capacity in multiplicative units, $+$ for disjoint union, juxtaposition for strong product and $\vee$ for complete join. Let $\mathcal D$ be the asymptotic spectrum of graphs and $\mathcal M$ its set of pointwise minimal elements. A spectral point is a nonnegative function normalized on a single letter, additive on sums, multiplicative on products and monotone for maps preserving distinct nonadjacency.

**Theorem 1.** For arbitrary graphs $A,B$,
$$
\begin{aligned}
 \sup_W\frac{\Theta(AW)}{\Theta(BW)}
   &=\sup_{\phi\in\mathcal M}\frac{\phi(A)}{\phi(B)},\\
 \sup_W\big(\Theta(A+W)-\Theta(B+W)\big)
   &=\sup_{\phi\in\mathcal M}\big(\phi(A)-\phi(B)\big).
\end{aligned} \tag{1}
$$
A single sequence of finite auxiliaries can recover all spectral values at any given minimal point by either normalization. In particular a strict comparison in some additive test exists exactly when a strict comparison in some multiplicative test exists. We prove below that $\mathcal M$ is contractible and, more strongly, an absolute retract for metrizable spaces.

**Theorem 2.** The following three algorithmic assertions are equivalent.

1. Shannon capacity of finite graphs given by adjacency matrices can be approximated to any prescribed positive rational absolute error.
2. There is an algorithm deciding the following promise problem. The input consists of $A$, a nonedge $e$ and an auxiliary graph $W$. Write $A'$ for $A$ with $e$ added. The difference $\Theta(A+W)-\Theta(A'+W)$ is promised to be either zero or one. Decide which.
3. The analogous promise problem for $\Theta(AW)-\Theta(A'W)$, promised zero or at least one, has an algorithm.

For each promise problem it is enough to have the algorithm on the following restricted inputs. The two base graphs are connected of diameter two and have the same known independent alphabet $I$ of size $R$. In every mixed strong product of $n$ copies of the base graphs, for every $n\ge1$, all codes larger than $R^n-cR$ in the additive case, or $R^n-c\sqrt R$ in the multiplicative case under the scale choice below, are exactly the subsets of $I^n$ above that cutoff, with a numerical $c>0$. Both base capacities are exactly $R$. The changed pair has identical open neighborhoods before insertion. The input sizes in the reduction are polynomial in the original graph order and inverse accuracy. The promises concern the test results. An oracle algorithm is allowed to behave arbitrarily outside its promise, including nontermination.

The open computability question here is for exact finite graphs, distinguished from channels given by real data by [Boche and Deppe](https://arxiv.org/abs/2010.06873). Related work on [initial graph powers and bounded auxiliary tests](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/) gives a different gap reduction for capacity relative to independence. [Alipour, Gohari and Taziki](https://arxiv.org/abs/2307.06155) study ratios with the one-use independence number in the tested products. The [Agentic Information Theory problem page, December 12 reduction](https://www.gokhanmergen.com/agentic-information-theory/problems/shannon-capacity-computability.html) discusses a different one-edge statistic, the superadditivity gap $\Theta(P+Q)-\Theta(P)-\Theta(Q)$ for two graphs differing by an edge. Here the objective in the additive reduction is the loss on replacing one graph in a sum with a third, common graph. Formula (1) uses capacity of the tested products. No resolution of unrestricted computability is assumed or claimed.

## 1. Measuring a minimal point by two sorts of tests

By [Zuiddam's theorem](https://arxiv.org/abs/1807.00169),
$$
 \Theta(H)=\min_{\phi\in\mathcal D}\phi(H).
$$
The spectrum is compact metrizable by the bounds $1\le\alpha(H)\le\phi(H)\le |H|$ and the closed axioms on the countable set of isomorphism classes. Also $\phi(H\vee K)=\max(\phi(H),\phi(K))$ by [Vrana](https://arxiv.org/abs/1903.01857). Indeed partition $(H\vee K)^n$ by the count $a$ of $H$ positions. The class with that count times $H^{n-a}K^a$ maps into $H^nK^n$ by keeping the original letters of each type at their original indices in separate arrays and filling the empty slots in order. A distinction in the class must occur within one type, while two identical original words retain every distinction of the fillings. Hence the class has price at most $\phi(H)^a\phi(K)^{n-a}$. Delete cross edges between classes, sum this bound and take roots, giving the upper bound. Induced inclusion gives the reverse.

Any spectral point dominates a minimal one. Minimize a convergent positively weighted sum of all normalized coordinates $\phi(H)/|H|$ on the compact set below that point. Hence the minimum formula can use minimal points. In particular minimizing the denominator graph or the subtracted graph at such a point gives the two upper bounds of (1).

Fix $\phi\in\mathcal M$ and an open neighborhood $U$ of $\phi$. For any $\psi$ outside $U$, some graph $H$ satisfies $\psi(H)>\phi(H)$. By compactness finitely many $H_i$ suffice, with
$$
 \max_i \psi(H_i)/\phi(H_i)\ge1+\epsilon
 \quad(\psi\notin U)
$$
for some $\epsilon>0$. Thus a graph $Q=\bigvee_i m_i H_i$, using integer $m_i=\lceil L/\phi(H_i)\rceil$ for sufficiently large $L$, satisfies $\psi(Q)\ge(1+\epsilon/2)\phi(Q)$ outside $U$. If the complement is empty, take the singleton graph. Consequently, given any finite family of graphs $H$, for all sufficiently large $n$ the minima defining the capacities of $H Q^n$, $H+Q^n$ and $Q^n$ are all attained inside $U$. Here a nonempty complement gives $\phi(Q)\ge1$ and the absolute difference between the two powers also tends to infinity.

At a minimizing point for $H Q^n$ and at one for $Q^n$, compare $\Theta(H Q^n)/\Theta(Q^n)$ with the values of $H$ at these points. It is at least the former value and at most the latter. The same squeeze works for $\Theta(H+Q^n)-\Theta(Q^n)$. Exhausting the countable graph list and shrinking the neighborhoods proves simultaneous convergence to $\phi(H)$ for each graph under both normalizations. This proves the reverse inequalities of (1) and the sequence assertion. The auxiliary sequence is an existence result without a computable rate.

## 2. Topology of the minimal boundary

The logarithms of the spectral values on nonempty vertex-transitive graphs embed $\mathcal D$ homeomorphically as a compact convex subset of a countable product of real lines, by [Vrana and Zuiddam, §7.1](https://arxiv.org/abs/2611.34664). Their coordinatewise order also agrees with the full pointwise order. In fact $H^n$ partitions into at most $(n+1)^{|H|}$ induced type classes of words with equal letter counts. Each class is transitive under permutations of the coordinates. The largest class value lies between $\phi(H)^n/(n+1)^{|H|}$ and $\phi(H)^n$, by deleting the edges between classes and using induced inclusion. Comparison and taking roots give the order claim.

Normalize each logarithmic coordinate by dividing by $1+\log |H|$ for its corresponding transitive graph. Write $C\subseteq[0,1]^\mathbb N$ for this compact convex set. For $x\in C$ and $\epsilon>0$ let $r_\epsilon(x)$ minimize over $y\in C$ the function
$$
 \sum_{i\ge1}2^{-i}\left((y_i-x_i)_+^2+\epsilon y_i^2\right).
$$
It is continuous and strictly convex in $y$, so the unique minimizer varies continuously in $(x,\epsilon)$ by compactness. It is minimal by strict increase under coordinatewise domination in the $y$ variable. If $x_n\to x$ with $x$ minimal and $\epsilon_n\downarrow0$, every subsequential limit of $r_{\epsilon_n}(x_n)$ is below or equal to $x$ by comparison with $y=x_n$. Thus $r_{\epsilon_n}(x_n)\to x$. The same proof works whenever positive $\epsilon_n$ tend to zero.

For any closed subset $F$ of a metric space $X$ and continuous map $f:F\to\mathcal M$, extend it first into $C$ using convex combinations. In detail, cover $X\setminus F$ by balls centered at $x$ of radius $\operatorname{dist}(x,F)/3$ and use a subordinate locally finite partition of unity with values $f(a_x)$ for points $a_x\in F$ at distance at most $2\operatorname{dist}(x,F)$ from $x$. At each boundary point all participating $a_x$ approach that point, giving a continuous extension $g$ by convexity in each coordinate. For $F$ empty use any constant map. Now use $r_{\operatorname{dist}(x,F)}(g(x))$ off $F$, keeping $f$ on $F$. This extends into $\mathcal M$ by the limit just proved. In particular $\mathcal M$ is an absolute retract for metrizable spaces. A direct contraction to a fixed minimal $x_0$ is $r_{t(1-t)}((1-t)x+t x_0)$ for $0<t<1$, with the identity at zero and the constant $x_0$ at one.


## 3. Two base graphs and complementary measurements

We use [Mergen's complementary pair](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html) $G,H$ on the 63 nonzero vectors of the even part of $\mathbb F_2^7$, with adjacency at distinct orthogonal vectors for $G$ and at dot product one for $H$. For all spectral points,
$$
 7\le\phi(G),\phi(H)\le9,\qquad \phi(G)\phi(H)\ge63,\qquad
 \Theta(G)=\Theta(H)=7. \tag{2}
$$
For the lower bounds use the seven vectors $\mathbf1+e_i$ for $G$ and the seven nonzero subset sums of three disjoint coordinate pairs for $H$. The diagonal words give the product bound. For the single-graph capacities, the binary Gram matrix of $\mathbf1+x$ has rank at most seven, diagonal one, and zeros at distinct nonneighbors in $G$. Tensor powers restrict to identity matrices on codes. For $H$ the adjacency matrix $A_H$ has row sum 32 and square $16I+16\mathbf J$ since the alternating form is nondegenerate. Thus $I+A_H/4\succeq\mathbf J/7$ in positive semidefinite order, giving the seven per copy by taking tensor powers, restricting to codes and testing the constant vector. Finally each graph is transitive by extension of a nonzero vector to a symplectic basis. Uniform translates of a seven-clique cover each vertex with probability $1/9$. Independent products of these cliques in length $n$ cover any word with probability $9^{-n}$, so $\lceil(1+n\log63)9^n\rceil$ such cliques can cover all words by the expected number missed. A clique cover bounds every spectral point by mapping colors to an independent alphabet. Take roots to obtain nine.

Let $F$ be the input graph of order $b$, and $p,q$ positive integers. Our weak comparison separates
$$
 \Theta(F)\ge p/q\qquad\text{from}\qquad
 \Theta(F)\le(p-2)/q. \tag{3}
$$
Use two choices $V_1=G,V_2=H$ and let
$$
 X=E_{p+2}\vee(qF+E_2).
$$
Edit one pair inside the first independent side. This makes that side worth $p+1$ at every spectral point, by the duplicate adjacent letters or the sum of a single edge with $p$ isolated vertices. Denote the edited graph by $X'$. Then
$$
 \phi(X)-\phi(X')=\min(1,\max(0,p-q\phi(F))).
$$
Take $m=8(p+qb+2)$ and a nonnegative integer $C$ specified separately for the two tests, omitting $E_C$ at zero. Set
$$
 R=C+15m/2,\qquad
 A_i=E_R\vee(E_C+mV_i+X),\qquad
 A'_i=E_R\vee(E_C+mV_i+X').
$$
These edits have identical open neighborhoods at their two endpoints before insertion. At each point with $\phi(V_i)\ge7.5$ the base edit has the full effect $\phi(X)-\phi(X')$. At every point the prices of both $A_i,A_i'$ lie between $R$ and $R+2m$ by (2).

At a point minimizing $V_i$ the outside alphabet costs at most $C+7m+m/8=R-3m/8$. A code in a product of copies of $A_i,A'_i$, with this same $i$, has size at most $R^n$, and any outside word costs at least $3m/8$ words. Here is the finite proof. For partial codes with blanks, where only shared occupied positions distinguish, one has
$$
 \sum_w\prod_{j\text{ occupied by }w}\phi(Z_j)^{-1}\le1
$$
on alphabets $Z_j$. Concatenate $l$ partial words and group by the counts $a_j$ of occupied slots of each type. A class of size $D$ regarded as an edgeless graph, multiplied by $\prod Z_j^{l-a_j}$, maps into $\prod Z_j^l$ preserving distinctions by filling blanks in order. Thus $D\le\prod\phi(Z_j)^{a_j}$. Summing over at most $(l+1)^n$ classes and taking roots proves the inequality.

For every pure word in $I^n$ with $I=E_R$, retain all codewords agreeing with it where pure and erase their pure letters to blanks. Distinctions survive in the outside alphabets. A present pure word allows no retained outside words. For a missing pure word the sum of $R^{-r}$ over retained words with $r>0$ outside letters is at most $1-3m/(8R)$ by the partial inequality at the selected point. Each outside word is counted for $R^r$ missing pure words. Thus the deficit is at least $3m/(8R)$ times the number missing. An outside word forces at least $R$ missing, proving the claim.

## 4. Forcing a unit loss in one of only two tests

Let $L=8q$ and for $i=1,2$ put
$$
 P_i(\phi)=L\phi(F)+i\phi(G).
$$
For the additive tests take $C=0$, $W_i=64m(LF+iG)$. For the product tests take
$$
 C=64m(Lb+18),\qquad W_i=LF+iG.
$$
In both cases a minimizing spectral point for the unedited test, with graph $A_i+W_i$ or $A_iW_i$, must satisfy
$$
 P_i(\phi)\le\min_\psi P_i(\psi)+1/16. \tag{4}
$$
For sums the variation in the base value is at most $2m$ while the test coefficient is $64m$. For products the ratio of the largest possible to the smallest possible base price is at most $1+2m/R$, and $\min P_i\le Lb+18$. This gives (4). In particular, comparing to a minimizer of $F$ and using (2),
$$
 \phi(F)\le\Theta(F)+(4+1/16)/L\le\Theta(F)+1/q.
$$

For at least one $i$, **every** point satisfying (4) for that $i$ has $\phi(V_i)\ge7.5$. If this fails for $i=1$, choose a point $\psi$ satisfying (4) there with $\psi(G)<7.5$. For any $\phi$ satisfying (4) for $i=2$, subtract the two comparisons $P_2(\phi)\le P_2(\psi)+1/16$ and $P_1(\phi)\ge P_1(\psi)-1/16$. This gives $\phi(G)\le\psi(G)+1/8<7.625$, so $\phi(H)\ge63/7.625>7.5$.

If the first case of (3) holds, the base edit has no effect at any spectral point, so both test differences are zero. In the second case of (3) take the index just proved. At an unedited minimizing point the edit lowers the base value by exactly one. Evaluating the edited objective at that same point gives a drop of at least one for sums, and at least $\phi(W_i)\ge1$ for products. The additive difference cannot exceed one at any point and thus equals one. This proves the weak comparison with two tests. In the sum construction $R=15m/2$, and in the product construction $R=O(m^2)$ since $qb\le m/8$. Thus the cutoff constants in Theorem 2 are numerical. All vertex counts are polynomial in $p,q,b$.

## 5. Promise-safe approximation

If capacity is computable, approximate the two tested capacities within $1/8$ and compare their difference with $1/2$. Conversely suppose one of the promise algorithms exists. Run the two tests in parallel for a threshold $p/q$. Report low as soon as either reports a positive gap, or high when both report zero. In the high case of (3) both calls are promised zero. In the low case at least one is promised positive, hence a wrong zero from the other cannot force a high report. The combined procedure halts correctly in both promised cases of (3). At intermediate values it may fail to halt.

Start with $[1,b]$. At each interval $[a,b']$ of width $w$ exceeding the requested accuracy, choose $q=\lceil 48/w\rceil+1$ and two rational thresholds of denominator $q$ nearest to $a+w/3$ and $a+2w/3$. Their open uncertainty intervals $(p/q-2/q,p/q)$ are disjoint and lie inside $[a+w/4,a+3w/4]$. Run the two combined procedures in parallel, accepting the first completed report. At least one must halt. A low report permits replacing the upper endpoint by $p/q$, and a high report permits replacing the lower endpoint by $p/q-2/q$, even if the accepted report came from within its uncertainty interval. Thus every update remains valid and shrinks width by a factor at most $3/4$. This proves Theorem 2 including the stated graph-size bound.

## 6. Exact threshold without a promised margin

For the two graphs $A_i$ constructed with $C=0$ one also has
$$
 \Theta(F)<p/q
 \ \Longleftrightarrow\
 \exists i,W\quad\ \Theta(A_i+W)>\Theta(A'_i+W)
 \ \Longleftrightarrow\
 \exists i,W\quad\ \Theta(A_iW)>\Theta(A'_iW).
$$
Indeed choose a minimal point minimizing $F$. At least one of its two complementary prices in (2) exceeds $7.5$, so a strict threshold violation gives positive base loss there. Formula (1) now applies. In the reverse direction the edit cannot be detected at any point when $\Theta(F)\ge p/q$. This last existential version has no asserted bound on the witness size. It does not require repeated queries on inputs in an uncertified promise interval.


## 7. What a capacity oracle computes on the minimal boundary

There is a further equivalent assertion, concerning the effective content of the spectral formula discussed by [Boche and Deppe](https://arxiv.org/abs/2010.06873).

**Theorem 3.** Relative to any oracle, the following are equivalent.

* Capacity of finite graphs is uniformly computable to arbitrary rational accuracy.
* There is a sequence of minimal spectral points dense in $\mathcal M$ in the pointwise topology, with evaluations uniformly computable in the point index, graph and accuracy.

The sequence constructed from capacity has a uniform finite-difference formula. To prove this, enumerate the nonempty graphs as $H_j$, $j\ge1$, put $w_j=2^{-j}/|H_j|^2$, and fix a graph $Q$ and positive rational $\epsilon$. Consider on the spectrum
$$
 J(\phi)=\phi(Q)+\epsilon\sum_{j\ge1}w_j\phi(H_j)^2.
$$
The series converges uniformly, with tail at most $\epsilon 2^{-k}$ beyond index $k$. Every minimizer is minimal by strict increase in all coordinates. Moreover for any points $\phi,\psi$ there is a spectral point $\mu$ with $\mu(H)\le\sqrt{\phi(H)\psi(H)}$ simultaneously for all graphs. Indeed take their midpoint in the transitive log coordinates. Compare values on each type class of $H^n$ using that equality, bound each factor by the full power value, and sum over the polynomial number of types before taking roots.

It follows that
$$
 J(\mu)\le\tfrac12(J(\phi)+J(\psi))
       -\tfrac\epsilon2\sum_j w_j(\phi(H_j)-\psi(H_j))^2 .
$$
Thus there is a unique minimizer $\phi_*$ and for every $\psi$,
$$
 J(\psi)-J(\phi_*)\ge\epsilon w_j|\psi(H_j)-\phi_*(H_j)|^2 .
$$
Given a target $H_j$ define $m(t)=\min_\psi(J(\psi)+t\psi(H_j))$ for nonnegative rational $t$. Both $m(0)$ and $m(t)$ are computable from capacities by truncating the series, clearing denominators, and taking the capacity of a disjoint sum of copies of $Q$, the squares $H_i^2$ and $H_j$, divided by the common denominator. The root accuracy is controlled solely by the displayed tail and the requested accuracy for that capacity. In particular for $t>0$,
$$
 0\le\phi_*(H_j)-\frac{m(t)-m(0)}{t}\le\frac{t}{4\epsilon w_j}.
$$
The upper estimate on the difference follows by minimizing $\epsilon w_j z^2+t z$ over real $z$ with $z=\psi(H_j)-\phi_*(H_j)$. This proves uniform evaluation using two sufficiently accurate finite capacity values.

Enumerate all $Q,\epsilon$. Every neighborhood of a minimal point contains all minimizers of some $Q$ by the separation argument in §1, with a strict gap outside that neighborhood. Small enough $\epsilon$ leaves the regularized minimizer inside. This proves density. Conversely the infimum of the sequence's evaluations on $H$ is $\Theta(H)$ by density and the existence of minimal minimizers. Upper approximations from this sequence and lower approximations from finite powers eventually meet to any requested accuracy. This gives the converse without a modulus of density. Both directions are uniform relative to the chosen oracle.


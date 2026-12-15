# What can be recovered from Shannon capacities?

Fix a list of nonempty finite graphs. Suppose one knows the Shannon capacities of disjoint unions formed by repeating the entries of the list in all possible proportions. How much can one infer about products? What changes if one can also bring in arbitrary auxiliary graphs?

We prove three results.

* **Exact comparison.** The worst log error on unions equals the worst log error per factor on mixed products. It also equals the worst error per degree on all expressions formed using strong products and perfect graph substitution. A finite family of unions with square multiplicities gives a uniform quadratic bound in the mesh size.
* **Simultaneous comparisons.** A single auxiliary graph can approximate the action of any minimal spectral point on any finite list. Conversely, optimizing the ratio of two capacities over all auxiliary graphs sees precisely the closure of the minimal spectral points, in the sense of a smallest closed testing set.
* **One use versus capacity.** For independence numbers the corresponding set of multiplicative limits has an intrinsic characterization by independent vertex blowups. This set gives the regularization of the relative fractional independence number.

All results concern ordinary graphs. We use no arithmetic hypothesis on the capacities.

## 1. The mixed product region

Use $+$ for disjoint union, juxtaposition for strong product, $1$ for a single vertex and $mX$ for $m$ disjoint copies. In a strong product two vertices are distinguished if they have distinct nonadjacent letters in at least one position. Write $\alpha$ for the independence number and

$$
\Theta(X)=\lim_{n\to\infty}\alpha(X^n)^{1/n}.
$$

The limit is a supremum by concatenation. All logs are natural.

A spectral point is a normalized additive and multiplicative real graph parameter $\phi$ monotone under maps preserving distinguished pairs, also called cohomomorphisms. Write $\mathcal S$ for their space. Every value on a nonempty $X$ lies between $1$ and $|V(X)|$ by the maps from a single vertex and into an edgeless graph. Thus $\mathcal S$ is compact in pointwise convergence, being closed in a countable product of compact intervals indexed by isomorphism types. We use [Zuiddam's spectrum theorem](https://arxiv.org/abs/1807.00169),

$$
\Theta(X)=\min_{\phi\in\mathcal S}\phi(X).
\tag{1}
$$

For $G=(G_1,\ldots,G_d)$ let $G^a=\prod_i G_i^{a_i}$. Set

$$
v_\phi(G)=(\log\phi(G_i))_i,\qquad
h_G(x)=\min_{\phi\in\mathcal S}x\cdot v_\phi(G)\quad(x\ge0).
$$

By (1) this is the continuous homogeneous extension of $\log\Theta(G^a)$ from integral $a$. It is concave. Put

$$
K_G=\{w:w\cdot x\ge h_G(x)\text{ for all }x\ge0\}
=\operatorname{conv}\{v_\phi(G):\phi\in\mathcal S\}+\mathbb R^d_+ .
\tag{2}
$$

The second set is closed by compactness. A strict separating lower bound for a point outside it must have nonnegative normal, proving equality. In particular one may truncate any coordinate of $K_G$ at $\log |V(G_i)|$.

For nonnegative real $b\ne0$ define

$$
U_G(b)=\min_{\phi\in\mathcal S}\sum_i b_i\phi(G_i).
$$

This is continuous, homogeneous and equals $\Theta(\sum_i b_i G_i)$ for integer weights. Let $\Delta$ be the probability simplex and $H(p)=-\sum_i p_i\log p_i$. A term with zero mass contributes zero. We have

$$
\log U_G(b)
=\max_{p\in\Delta,\ \operatorname{supp}p\subseteq\operatorname{supp}b}
\left(h_G(p)+H(p)+\sum_{i:b_i>0}p_i\log b_i\right)
=\log\min_{w\in K_G}\sum_i b_i e^{w_i}.
\tag{3}
$$

For integer weights, partition the $n$th power of the union by sequences of component labels. Different sequences are completely distinguished. The contribution at counts $a$ is

$$
\binom n{a_1,\ldots,a_d}\prod_i b_i^{a_i}\,\alpha(G^a).
$$

There are polynomially many count vectors. If $a/n\to p$ then $n^{-1}\log\alpha(G^a)\to h_G(p)$. For rational $p$ repeat a common integral block and use the capacity limit. Rounding changes the log by at most $\sum_i|\delta a_i|\log|V(G_i)|$, by fixing or partitioning according to extra letters. Approximation gives the general case. Stirling's formula and compactness give the first equality, extended by scaling and continuity on each fixed support.

For the second equality minimize the sum of exponentials at $w$, possible by truncation. Put $T=\sum_i b_i e^{w_i}$ and $p_i=b_i e^{w_i}/T$. The gradient condition says $p\cdot w=h_G(p)$. Substitution gives $\log T$ in the maximum. At any other $q$ the objective is at most $\log T-D(q\Vert p)$ by $h_G(q)\le q\cdot w$, where $D(q\Vert p)=\sum_i q_i\log(q_i/p_i)$ is relative entropy. This proves (3) and uniqueness of $p$.

**Simultaneous realization.** Every coordinatewise minimal $u\in K_G$ equals $v_\phi(G)$ for a single spectral point. First, the minimizer of $\sum_i b_i e^{w_i}$ for positive $b$ is unique by strict convexity and is such a vector by (3). To approximate $u$, minimize $\sum_i e^{k(w_i-u_i)}$ for integers $k\to\infty$. A minimizer $w_k$ has each coordinate at most $u_i+(\log d)/k$, by comparison with $u$. Every limit point therefore equals $u$ by minimality. Moreover the positive gradient $g$ of this objective supports $K_G$ at $w_k$. Choosing $b_i=g_i e^{-w_{ki}}$ yields the same minimizer for the original sum. Compactness proves the claim.

## 2. Exact comparison and finite recovery

An expression $F$ uses the generators and $1$, products, and substitutions into nonempty perfect graphs. Substitution replaces vertex $i$ of a template $T$ by a child graph $X_i$, joining blocks completely across edges. Define a function $f_F(z)$ by assigning $z_i$ to generators and one to $1$, multiplying at products, and at substitutions taking

$$
\max_{I\text{ independent in }T}\sum_{i\in I} f_{X_i}(z).
$$

Distribute to obtain a finite maximum of polynomials with nonnegative integer coefficients. Its degree $r(F)$ is the largest total degree so obtained. In particular, a union of generators has degree one regardless of its size.

**Substitution lemma.** The mixed product region determines the capacity via

$$
\Theta(F(G))=\min_{w\in K_G} f_F(e^w).
\tag{4}
$$

Here and below exponentials of vectors are coordinatewise. For each spectral point its value on the expression dominates the recursive rule at its own prices, by taking induced disjoint unions over independent sets at every substitution. Thus (1) gives the lower bound.

For the upper bound fix $w\in K_G$ and price the entire expression by the recursive rule at $e^w$, with root price $Z$. At each substitution in the unfolded tree, independently choose a random clique of the template containing each child with probability its price divided by the node price. These marginals exist by the [perfect graph polytope theorem, Theorem 3.4](https://web.math.princeton.edu/~pds/papers/perfectprogress/paper.pdf#page=3) applied to the complement, since their sum over any independent set is at most one.

Take any code in $F(G)^n$ and partition by counts $a_i$ of generator leaves visited by a word. A word visits both children of a product and the specified child of a substitution. Retain it if every visited substitution chose a clique containing the specified child. Within a count class the retention probability is $e^{w\cdot a}/Z^n$ by cancellation. Every two retained words must be distinguished at a common visited generator leaf, since divergent choices at a substitution are adjacent.

Suppose $M$ words are retained in a class. If $a=0$, then $M\le1$. Otherwise discard unused leaf types and pad the layout with blank slots so its total counts are $ba$ for an integer $b\ge2$. Concatenate $k$ retained words, and for each resulting outer word use the slots left blank in order by type for a maximum code on $G^{k(b-1)a}$. Distinct outer words remain distinguished at a common leaf. For equal outer words the slots for the added code agree. Thus

$$
M^k\alpha(G^{k(b-1)a})\le \alpha(G^{kba}).
$$

Taking roots gives $M\le\exp h_G(a)\le e^{w\cdot a}$. Taking expectations bounds the original class by $Z^n$. There are polynomially many classes for fixed $F$, so taking $n$th roots gives the upper bound in (4). A minimizing price exists by truncation.

**Theorem 1.** For two lists $G,B$ of equal length the following four numbers coincide.

$$
\begin{aligned}
D_*&=\max_{p\in\Delta}(h_G(p)-h_B(p))\\
&=\sup_{0\ne a\in\mathbb Z_+^d}
\frac1{\sum_i a_i}\log\frac{\Theta(G^a)}{\Theta(B^a)}\\
&=\min\{\delta\in\mathbb R:K_B+\delta\mathbf1\subseteq K_G\}\\
&=\sup_{0\ne m\in\mathbb Z_+^d}
\log\frac{\Theta(\sum_i m_iG_i)}{\Theta(\sum_i m_i B_i)} .
\end{aligned}
\tag{5}
$$

Here $\mathbb Z_+$ includes zero. Taking the maximum of (5) and zero gives exactly

$$
\sup_{F:r(F)>0}\frac{1}{r(F)}
\log\frac{\Theta(F(G))}{\Theta(F(B))}.
\tag{6}
$$

The same supremum is already obtained by complete joins of blocks $m_iG_i$ if a constant block $1$ is also permitted. The symmetric uniform log error is obtained by taking both directions.

**Proof.** Rational density and (2) give the product and inclusion identities. By (3) the union ratio has log at most $D_*$. Choose a maximizing $p$ and $w\in K_B$ with $p\cdot w=h_B(p)$. Set $b_i=p_i e^{-w_i}$. Then $U_B(b)=1$ by (3), and the same $p$ gives $\log U_G(b)\ge D_*$. Approximate by rational weights and scale.

For (6) apply (4) at a minimizing point for $B$ translated by $\max(D_*,0)\mathbf1$. Each monomial increases by at most the claimed factor. Unions give the reverse bound when $D_*\ge0$, and a join of a generator with a sufficiently large edgeless graph gives ratio one. For joins alone, use the same supporting $w$ and weights $b_i=e^{-w_i}$. The minimum of $\max_i b_i e^{v_i}$ over $K_B$ is one, since its log dominates $p\cdot(v-w)$. Over $K_G$ the same bound gives at least $D_*$ on the log scale. Approximate by scaled integer blocks as before. A constant block can give ratio one when needed. $\square$

**Theorem 2.** Let $M$ be a positive integer and $V=\max_i |V(B_i)|$. Restrict the last supremum of (5) to

$$
m_i\in\{0,1^2,2^2,\ldots,M^2\},\qquad \max_i m_i=M^2 .
$$

Writing $D_M$ for this maximum, one has

$$
0\le D_*-D_M\le 2dV/M^2 .
$$

Thus at most $(M+1)^d-M^d$ union comparisons suffice. Uniform additive errors in the observed log ratios add at most their uniform bound to the recovery error.

**Proof.** Rescale the maximizing $b$ in Theorem 1 to $\max b_i=1$, so $p_i=b_i e^{w_i}/U_B(b)\le Vb_i$ using a truncated $w$. Take $y_i=\lceil M\sqrt{b_i}\rceil^2/M^2$. On the support put $t_i=y_i/b_i\ge1$. In (3) keep $p$ for $G$ and $w$ for $B$. Thus the loss is at most

$$
\log\sum_i p_it_i-\sum_i p_i\log t_i
\le\sum_i p_i(t_i-1-\log t_i)
\le 2V\sum_i(\sqrt{y_i}-\sqrt{b_i})^2 .
$$

The last inequality uses $t-1-\log t\le 2(\sqrt t-1)^2$ for $t\ge1$, by differentiation. This proves the bound. $\square$

There is also local recovery. Let $L(s)=\log U_G(e^s)$, and let $p_s$ be its optimizing distribution. For $a=t-s$ the proof of (3) gives

$$
D(p_s\Vert p_t)
\le L(t)-L(s)-a\cdot p_s
\le \log\sum_i p_{s,i}e^{a_i}-a\cdot p_s .
$$

Indeed the first gap bounds the loss of using $p_s$ at $t$ and the upper bound uses the old minimizing price at $t$. The right side is $O(\|a\|_\infty^2)$ by Taylor expansion. Thus $\nabla L(s)=p_s$, and the unique log price is $w_i=L(s)+\log p_{s,i}-s_i$. Even the optimizing distributions alone determine $L$ up to one additive constant by integration.

## 3. Arbitrary auxiliary graphs

Order spectral points by their values on **all** graphs. Write $\mathcal M$ for the closure of the minimal points. Every spectral point dominates a minimal one. Indeed minimize a summable strictly positive weighted sum of the values divided by graph orders over the compact set below the given point. Thus (1) still holds with $\mathcal M$.

**Theorem 3.** For nonempty graphs $X,Y$,

$$
R_\Theta(X,Y):=\sup_A\frac{\Theta(AX)}{\Theta(AY)}
=\max_{\phi\in\mathcal M}\frac{\phi(X)}{\phi(Y)} .
\tag{7}
$$

For every $\phi\in\mathcal M$ there is a single sequence $A_j$ such that

$$
\lim_j\frac{\Theta(A_j X)}{\Theta(A_j)}=\phi(X)
\quad\text{for every }X .
\tag{8}
$$

The set $\mathcal M$ is the smallest closed subset of $\mathcal S$ giving (7) for all pairs. In fact every closed subset giving even (1) for all graphs contains $\mathcal M$.

**Proof.** Fix a minimal $\phi$. Enumerate all graphs and take the first $j$ as a list. Choose a minimal point $u_j$ of the corresponding $K$ below the restriction of $\log\phi$. By Section 1 the point $u_j$ is a limit of unique minimizing log vectors for positive union weights. These weights may be taken integral after scaling. Indeed uniqueness and compactness of the truncated box imply convergence of minimizers under approximation by positive rational weights.

Choose an integer union $W_j$ such that all spectral minimizers on $W_j$ have log vectors within $1/j$ of $u_j$ in maximum norm. Any sequence of such spectral minimizers converges to $\phi$, because each cluster point is below $\phi$. This already proves the assertion about closed subsets giving (1).

For fixed $W,X$ compactness gives

$$
\lim_{n\to\infty}\frac{\Theta(W^n X)}{\Theta(W)^n}
=\min_{\psi\,\mid\,\psi(W)=\Theta(W)}\psi(X).
$$

Indeed the left ratio minimizes $(\psi(W)/\Theta(W))^n\psi(X)$. It is bounded above by the right side, and every cluster point of minimizers minimizes on $W$, since $\psi(X)\ge1$. Take $A_j=W_j^{n_j}$ with the limit approximated within $1/j$ on the first $j$ graphs. This proves (8) for minimal points. Diagonal approximation extends it to their closure.

Equation (8) gives the lower bound in (7). For the upper bound take a minimal spectral minimizer on $AY$ and evaluate $AX$ at that same point. Finally a closed subset giving (7) also gives (1), by setting $X=1$. $\square$

In particular, for any two finite lists the strongest comparison on mixed products **with an unrestricted common auxiliary** is

$$
\sup_{A,\ a\ne0}
\frac1{\sum_i a_i}\log\frac{\Theta(AG^a)}{\Theta(AB^a)}
=\max_i\log R_\Theta(G_i,B_i)
$$

for nonnegative integral $a$. This follows by taking the maximum of a weighted average in (7). A comparison on each generator now suffices.

## 4. The one-use comparison

The [relative fractional independence number of Alipour, Gohari and Taziki](https://arxiv.org/abs/2307.06155) is

$$
R_\alpha(X,Y)=\sup_A\frac{\alpha(AX)}{\alpha(AY)} .
$$

Let $X[k]$ replace each vertex by $k$ independent twins, joining two fibers completely precisely over an edge. Put

$$
\mathcal B=\{\phi\in\mathcal S\mid \phi(X[k])=k\phi(X)
\text{ for every }X,\ k\ge1\}.
$$

**Theorem 4.** For a spectral point $\phi$ the following are equivalent.

1. $\phi\in\mathcal B$.
2. $\phi(X)/\phi(Y)\le R_\alpha(X,Y)$ for every pair.
3. There are graphs $A_j$ with $\alpha(A_jX)/\alpha(A_j)\to\phi(X)$ simultaneously for all graphs $X$.

Furthermore

$$
R_\Theta(X,Y)
\le \lim_{n\to\infty} R_\alpha(X^n,Y^n)^{1/n}
=\max_{\phi\in\mathcal B}\frac{\phi(X)}{\phi(Y)}
\le R_\alpha(X,Y).
\tag{9}
$$

**Proof.** Write $X\preceq Y$ when $\alpha(AX)\le\alpha(AY)$ for every $A$. A spectral point is monotone for this order exactly when it satisfies 2, by comparison of $qX$ with $pY$ for positive integers $p,q$. Each ratio is finite by fixing the $X$ letter.

We show that 1 implies this monotonicity using the weighted complement argument behind the relative fractional independence linear program. For each $x\in V(X)$ choose an independent set $S_x$ of $Y$, possibly empty. Require all cross pairs from $S_x,S_{x'}$ to be distinguished whenever $x,x'$ are distinguished. For every nonnegative weight vector $b$ on $V(X)$,

$$
\max_{(S_x)}\sum_x b_x |S_x|\ \ge\ \sum_x b_x\qquad(X\preceq Y).
$$

It suffices by approximation to treat nonzero integer weights. Take $A$ to be the complement of $X$ with each $x$ replaced by $b_x$ independent twins, dropping zeros. The diagonal gives $\alpha(AX)\ge\sum_x b_x$. In a maximum code on $AY$, select for each $x$ a twin having the most $Y$ letters, taking the empty set for missing vertices. These letters form a feasible assignment and the weighted sum dominates the code size.

By separation the convex hull of feasible count vectors meets $\mathbf1+\mathbb R_+^{V(X)}$. Otherwise a separating normal could be chosen nonnegative and would violate the displayed bound. Since the constraints are rational, take a rational convex combination and clear denominators. We obtain $k$ assignments with total size at least $k$ at every $x$. Map the $k$ twins over each $x$ to distinct available letters across the $k$ respective copies of $Y$. Within a fiber the images are distinguished, and the cross conditions give a cohomomorphism $X[k]\to kY$. Assumption 1 now gives $\phi(X)\le\phi(Y)$.

For 2 implies 3, restrict the vectors $r_A(X)=\alpha(AX)/\alpha(A)$ to a finite list including $1$. Their closure is convex since disjoint unions of auxiliaries realize mixtures with weights proportional to their independence numbers, dense in all mixture proportions by repetition. The vectors are bounded coordinatewise by graph orders. If the restriction of $\phi$ were outside this compact convex set, strict separation and rational approximation would give a rational linear functional positive at $\phi$ and negative on every $r_A$, absorbing the constant into coordinate $1$. Clear denominators and split the signs into two disjoint unions, adding $1$ to both sides if needed. This gives $X\preceq Y$ with $\phi(X)>\phi(Y)$, a contradiction. Exhaust the graphs by finite lists to obtain 3.

Finally $\alpha(AX[k])=k\alpha(AX)$ for every $A$. Replicate each codeword in the $k$ twins for the lower bound and partition by twin index for the upper bound. Thus 3 implies 1. This identity also gives the converse to the finite construction above, hence

$$
X\preceq Y\quad\Longleftrightarrow\quad
\text{there exists a cohomomorphism }X[k]\to kY\text{ for some }k\ge1.
$$

Indeed multiplying this map by any $A$ gives $k\alpha(AX)\le k\alpha(AY)$. Iterating the twin identity on the factors of a power gives $\Theta(AX[k])=k\Theta(AX)$ for every $A$. By (8) this implies $\mathcal M\subseteq\mathcal B$.

For (9) we use [Strassen's asymptotic preorder duality, Theorem 3.22 in Wigderson and Zuiddam](https://www.math.ias.edu/~avi/PUBLICATIONS/Wigderson_Zuiddam_Final_2025.pdf#page=39). The semiring of nonempty graphs with $\preceq$ meets the hypotheses. The order contains cohomomorphisms, is preserved by addition by distributivity and additivity of $\alpha$, and by multiplication by absorbing the factor into $A$. It agrees with natural order on positive integers and $1\preceq X\preceq |V(X)|$. Its monotone normalized homomorphisms are precisely $\mathcal B$ by the equivalence just proved. This set is compact.

If a positive rational $p/q$ exceeds the maximum in (9), every such homomorphism orders $qX$ below $pY$. Duality gives positive integers $c_n=\exp(o(n))$ with $(qX)^n\preceq c_n(pY)^n$. Hence $R_\alpha(X^n,Y^n)\le c_n(p/q)^n$. The matching lower bound follows from 2 and multiplicativity. This proves the limit formula, and the outer inequalities follow from (7) and 2. $\square$

**What equality would mean.** The first inequality of (9) is an equality for every pair exactly when $\mathcal M=\mathcal B$. Indeed if $\phi\in\mathcal B\setminus\mathcal M$, finitely many coordinates separate it from the compact set $\mathcal M$ by a positive Euclidean distance. In those coordinates the polynomial $\epsilon-\|x-\phi_{\rm proj}\|_2^2$ is positive at the projected $\phi$ and negative throughout the projected $\mathcal M$ for sufficiently small $\epsilon>0$. Approximate its coefficients by rationals, preserving these strict signs. Clearing denominators and splitting positive and negative monomials yields graphs $X,Y$ with $\phi(X)>\phi(Y)$ and $\psi(X)<\psi(Y)$ on $\mathcal M$. Products and disjoint unions implement the monomials and sums. The same argument shows that the regularized comparison agrees with the maximum over the full spectrum for every pair exactly when $\mathcal B=\mathcal S$. We do not assume either set equality.

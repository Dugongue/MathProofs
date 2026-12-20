# Recovering branch products across several missing weights

The ordinary chromatic symmetric function distinguishes the following trees from all other trees. This is a sufficient condition for [Stanley's question](https://doi.org/10.1006/aima.1995.1020). We give written proofs. The general question remains open here.

Root a tree of order $n\ge3$ at its unique centroid. Let $b$ be its maximum branch order and suppose $m\ge2$ branches have that order. Removing those branches leaves the centroid and a rooted tree $H$ of order $h=n-mb$. Count terminal leaves as nonroot vertices without children in $H$.

**Theorem.** Suppose
$$
h+m+1\ge b.
$$
It suffices that $H$ have at most $m$ terminal leaves. Alternatively it suffices that the histogram of descendant subtree orders at its nonroot vertices determine $H$ as a rooted tree.

In particular there is no shape condition on any part of the tree when $b-m-1\le h\le m+1$. The large branches can be mutually different. For example choose $m\ge3$, $b=2m+2$ and $h=m+1$. Attach any $m$ rooted trees of order $b$ to the root of any tree of order $h$. The root is the unique centroid since all branches have order below half the total. For a different example take $m=2$, $b\ge6$ and let $H$ be a path of order $b-3$ rooted at an end. Both large branches are arbitrary.

The proof builds on [Cinna Davis and collaborators' centroid layers](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/), including their geometric substitution and two-point polynomial argument, [Burghart's rooted invariant](https://arxiv.org/abs/2302.08394), and the [earlier inverse moment method](../AtlasTensorReturns/Stanley.md). We first isolate the smaller branches by counting cuts instead of removed vertices. We then cancel them before applying the two-point argument. This lets the order of the smaller part contribute to the bound even with few large branches.

## The available product

Let $U_A$ sum over spanning forests obtained from edge subsets of a tree $A$, using one variable $x_j$ for each component of order $j$. The chromatic symmetric function gives $U_A$ by inclusion-exclusion over monochromatic edges. Each component contributes the power sum of its order and a forest with $k$ components has sign $(-1)^{|A|-k}$. The power sums indexed by partitions are a basis over the rationals.

The two-component terms give all edge splits. The largest smaller side equals $b$ and occurs $m$ times. Indeed on orienting toward the larger side there is one sink, since no vertex can have two outgoing edges toward disjoint larger halves. There are no ties since the centroid is unique. Away from the sink descendant orders decrease strictly. The same data therefore give the same centroid parameters in any rival.

For a rooted tree $A$ let $P_A$ omit the root component variable in each term of $U_A$. Give $x_j$ weight $j$, write $[P]_i$ for weight $i$, and separately count ordinary degree by giving each variable degree one. Keeping or cutting each attachment gives
$$
P_A=\prod_{C}(P_C+U_C),\qquad U_A=\sum_{i=0}^{|A|-1}x_{|A|-i}[P_A]_i,
$$
where $C$ runs through the child branches. Every component of order greater than $b$ contains the centroid. Removing its variable in $U_T$ supplies $P_T$ through weight $D=n-b-1=(m-1)b+h-1$.

Writing $A_i$ for the largest branches, we have
$$
P_T=L\prod_{i=1}^m(x_b+V_i),\qquad L=P_H,\qquad V_i=P_{A_i}+U_{A_i}-x_b.
$$
Here $L,V_i$ involve only smaller variables and have constant one.

## Recovering the smaller tree by ordinary degree

All series below are formal over the rationals. Because weights are positive, taking the logarithm preserves knowledge through weight $D$. For each $1\le j\le m-1$ we know
$$
(-1)^{j-1}j[x_b^j]\log P_T=\sum_i V_i^{-j}
$$
through weight $D-jb\ge h-1$. With the known count $m$ these give every power sum of $W_i=1-V_i^{-1}$ up to exponent $m-1$ through weight $h-1$. Each $W_i$ has ordinary degree at least one in every term. Thus
$$
\log L=[x_b^0]\log P_T-\sum_{k\ge1}\frac{1}{k}\sum_i W_i^k
$$
is known through ordinary degree $m-1$ and weight $h-1$ simultaneously. Exponentiating preserves both cutoffs. Since $L$ has no term of weight above $h-1$, we now know **all** its terms of ordinary degree below $m$.

The linear coefficients count descendant orders, by making a single cut. This proves the alternative histogram criterion and in particular gives the number of terminal leaves from $[x_1]L$. If $h=1$, the residual tree is already known.

For a rooted tree $A$ use the substitution
$$
S_A(y,z)=\sum_{i=0}^{|A|-1} y^{|A|-i}[P_A]_i\big|_{x_j=z(1-z)^{j-1}}.
$$
Under this substitution $U_A=z$, by summing independently over kept and deleted edges. Consequently
$$
S_A=y\prod_C(z+S_C),\qquad S_A(1-z,z)=1-z.
$$
The first formula counts connected sets containing the root by order and number of boundary edges. Each excluded child branch contributes a boundary edge and contains a distinct terminal leaf. Thus the degree in $z$ is at most the terminal leaf count.

The recovered terms of $L$ give $S_H$ modulo $z^m$, since each substituted variable is divisible by $z$. If there are at most $m$ terminal leaves the same bound holds for a rival. The difference of their polynomials has form $z^m B(y)$, and substitution $y=1-z$ forces $B=0$.

For completeness, $z+S_C$ is monic in $y$, reduces to $y^{|C|}$ modulo $z$, and has constant coefficient $z$. Eisenstein's criterion at $z$ and unique factorization recover all such factors from $S_A/y$. Recursing determines $A$. This recovers $H$ and hence the exact $L$.

## The equal-order product with missing weights

Division by $L$ through weight $D$ is valid by its constant term. We prove the following product statement separately. For $m$ rooted branches of the same order $b$, their product $\prod_i(P_{A_i}+U_{A_i})$ determines the rooted multiset even if the highest $q$ weights are missing, provided $0\le q\le m+1$. Here the available weights are zero through $mb-q$.

Reverse the weights, multiplying each weight $j$ of the product by $y^{mb-j}$. Substitute $x_j=z(1-z)^{j-1}$ except that $x_b$ receives the extra summand $w$. Only the unrooted part of a factor can contain $x_b$, with coefficient one. The result is
$$
F(y,w)=\prod_i\big(w+z+S_{A_i}(y,z)\big).
$$
For two candidate products the difference $E$ of their transformed polynomials has degree at most $q-1$ in $y$ and at most $m-1$ in $w$, since the leading $w^m$ cancels. When $q=0$ it is already zero. Over $\mathbb Q(z)$ it vanishes to order at least $m$ at both $(0,-z)$ and $(1-z,-1)$, since every individual factor vanishes at both points.

Put $a=q-1$, $d=m-1$. Clearing denominators, form
$$
G(Y,W)=(1+Y)^a(1+W)^d
 E\left(\frac{(1-z)Y}{1+Y},\frac{-z-W}{1+W}\right).
$$
The first point forces every monomial to have total degree at least $m$. The second point gives the same lower bound for $Y^a W^d G(1/Y,1/W)$, because the reversed substitutions are regular at zero with the second point as value. Thus each monomial of $G$ has total degree at most $a+d-m=q-2<m$. This forces $G=0$, hence $E=0$ by invertibility of the substitutions. Factoring at $w=0$ now recovers the rooted multiset by the preceding Eisenstein argument.

## One extra coefficient for the ordinary tree

Plain division by $L$ gives $\max(0,mb-D)=\max(0,b-h+1)$ missing weights. The geometric perturbation in the centroid layer argument recovers one further coefficient directly in the transformed polynomial. Here are the details.

Apply the perturbed substitution above to $\sum_i y^{n-i}[P_T]_i$. The resulting expression is $J(y,w)=S_H(y,z)F(y,w)$ since no smaller branch contains an order-$b$ component. We know all powers of $y$ above $b$ from the available layers. At $y=1-z$ we have $J(1-z,w)=(1-z)(1+w)^m$. Restoring the root variable in the forest expansion gives the known perturbed value of $U_T$ as
$$
\frac{z}{1-z}J(1-z,w)+w[y^b]J(y,w).
$$
The second term accounts for the extra weight when the root component itself has order $b$. Hence the coefficient at $y^b$ is known too.

For any rival, $S_H$ is already the same. The difference of the two $J$ polynomials has degree at most $b-1$ in $y$. Since $S_H$ has degree $h$, the difference of the two $F$ polynomials has degree at most $b-1-h$ or vanishes. The two-point proof now applies with $q=\max(0,b-h)\le m+1$. Attaching the recovered branches at the root of the recovered smaller tree completes the proof.
# Removing a branch by differentiation and recovering a missing weight

These are sufficient conditions for Stanley's tree conjecture. They distinguish the indicated trees from **all** rival trees using the ordinary chromatic symmetric function. The unrestricted conjecture remains open here.

## Two families

Let $T$ have $n$ vertices and a vertex $v$ whose branches all have order strictly below $n/2$. A branch is rooted at the neighbor of $v$. Let $b$ be the largest branch order.

* **One large branch.** Suppose exactly one branch has order $b$, every other branch has order at most two, and $n\ge2b+3$. The large branch is arbitrary.
* **Several large branches.** Suppose $m\ge2$ branches have order $b\ge2$, and the other branches have total order $b-1$ and individually have order at most two. Any one of the following suffices.
  * $m=2$.
  * $m\le b+1$ and more than $m/2$ different numbers of terminal leaves occur among the large branches. A terminal leaf means a vertex with no children in the rooted branch.
  * The more general separation test below holds.

For example take $b\ge4$, with three branches of order $b$, two having different terminal leaf counts, and $b-1$ additional leaves. The three rooted shapes can otherwise be chosen freely. The proof allows repeated types. It also gives recursive tests beyond these two families.

The use of a guaranteed large component follows the [centroid layer approach](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/centroid-layers/). See also [recovery from two layers](../AtlasCrossProducts/Branches.md) for related product arguments. We focus on recovering a product even when its top weight is missing.

## Rooted data supplied by the tree

For a tree $A$ let $U_A$ sum over all spanning edge subsets, each contributing one variable $x_j$ per component of order $j$. Give $x_j$ weight $j$. Inclusion-exclusion for proper colorings expresses the chromatic symmetric function by replacing $x_j$ with the power sum $p_j$ and multiplying each term of ordinary degree $k$ by $(-1)^{|A|-k}$, since its forest has $|A|-k$ edges. The power-sum basis thus determines $U_A$.

Two-component terms count all edge splits. The largest smaller side is $b$, since directing edges away from $v$ puts every descendant subtree in a branch and the full branches occur. For any rival, orient each edge toward its larger side. No vertex has two outgoing edges since their larger sides would be disjoint. With $n-1$ edges there is exactly one sink. Its branches have order at most $b$, so the same center description applies.

For rooted $A$ let $R_A$ omit the variable for the root component in each forest. Write $[P]_i$ for weight $i$. Then

$$
U_A=\sum_{i=0}^{|A|-1}x_{|A|-i}[R_A]_i,\qquad
R_A=\prod_{B}(R_B+U_B),
$$

over child branches $B$. The two summands correspond to keeping or cutting the attachment. A factor for order $s$ is $F_B=x_s+V_B$, where $V_B$ involves smaller variables, has constant one, and agrees with $R_B$ below weight $s$. The factor is irreducible by monicity and linearity in $x_s$. Unique factorization and normalization by constant terms recover each $F_B$ from the full product. Its lower layers recover $R_B$, so by induction $R_A$ identifies the rooted tree. In particular two distinct rooted types of order $s$ have $V$ polynomials differing by weight $s-1$ at the latest.

Every component larger than $b$ contains the center. Therefore $[R_T]_i$ for $i\le D=n-b-1$ is the coefficient of $x_{n-i}$ in $U_T$, since no noncentral component can use that variable. These layers are known for the rival as well.

## Detecting hidden branches and removing a unique maximum

In any remaining product $P=\prod F_B$, let $N$ be the sum of the branch orders. The coefficient of the single monomial $x_j$ counts vertices with descendant subtree of order $j$, including each branch root. Indeed a forest with just one component away from the center is a single cut. Consequently the sum of these coefficients through weight $d$ equals $N$ exactly when every branch has size at most $d$. This certifies the size bound in a rival without any shape hypothesis on it. The largest index then gives the maximum order $s$ and its coefficient counts the branches of that order.

Suppose layers through $d\ge s$ are available and the largest branch $B$ is unique. Then

$$
\partial_{x_s}P=\prod_{C\ne B} F_C
$$

is known through weight $d-s$. If that suffices to recover the remaining branches, divide their full product out of $P$ through weight $d$. Formal division is valid since every constant term is one. This gives $F_B$ in full. The remaining total is known as $N-s$, so the preceding size certification can be repeated recursively at each step.

In the first family $D-b=n-2b-1\ge2$. Hence after differentiation the size certificate forces every remaining branch to have order at most two. The coefficient of $x_2$ counts two-vertex branches, and the remaining vertices are singleton branches. This proves the first claim.

## Separating a smaller remainder

Suppose now the maximum order is $s\ge2$, with multiplicity $m\ge2$, and the available weight is at least $ms-1$. Write

$$
P=L\prod_{i=1}^m(x_s+V_i),
$$

where $L$ is the product from smaller branches. The coefficient of $x_s^{m-1}$ is $L\sum_i V_i$ through weight $s-1$. For every $1\le j<s$ the coefficient of the single monomial $x_j$ in this last expression, minus its coefficient in $P$, equals

$$
(m-1)[x_j]L.
$$

Indeed the $V_i$ terms appear once on both sides while the constant term of their sum is $m$. Thus the entire descendant size histogram for the smaller branches is known. When all smaller branches have order at most two this recovers $L$ exactly, with no room for a larger branch in a rival. More generally any histogram identifying its rooted forest uniquely works.

In the second family $D=mb-1$, so this argument applies with $s=b$. Dividing out $L$ leaves the product of the $m$ large factors through weight $ms-1$. Only its last weight is missing.

## Reversing the weights

For $0\le d\le s-2$ partition the $m$ large branches by agreement of $R_B$ through weight $d$ and call the number of classes $h_d$. Our separation test is

$$
h_d\left\lceil\frac{2s-md}{s-1-d}\right\rceil>m
\qquad\text{for some such }d.
$$

To prove it, work over the field $K=\mathbb Q(x_1,\ldots,x_{s-1})$. Introduce indeterminates $z,t$ and set

$$
A_i(t)=\sum_{j=0}^{s}t^{s-j}[V_i]_j.
$$

Define $B_i(t)$ analogously for a rival. Each is monic of degree $s$ in $t$. Replacing $x_s$ by $t^{-s}z$ and the smaller $x_j$ by $t^{-j}x_j$, then multiplying the product by $t^{ms}$, turns the uncertainty at weight $ms$ into a polynomial independent of $t$. Thus

$$
\prod_i(z+A_i(t))-\prod_i(z+B_i(t))=Q(z)\in K[z].
$$

The coefficient of $z^m$ cancels. The coefficient of $z^{m-1}$ cancels as well. Indeed $\sum_i V_i$ is known through weight $s-1$ from the product, and these layers give $\sum_i R_i$ in full, writing $R_i$ for the large rooted polynomials. The formula for $U$ is linear in those layers, so the remaining layer $\sum_i(U_i-x_s)$ is also fixed. Hence $\deg Q\le m-2$ if $Q\ne0$.

Assume $Q\ne0$. Substituting $z=-A_i(t)$ gives a nonzero polynomial of degree $s\deg Q$, since $A_i$ is monic of positive degree. Thus no $B_j$ equals $A_i$. Let $\delta_{ij}$ be their first differing weight in the original $V$ polynomials. Then $1\le\delta_{ij}\le s-1$ by rooted factor recovery. Taking degrees in the remaining product gives

$$
\sum_j(s-\delta_{ij})=s\deg Q,\qquad
\sum_j\delta_{ij}\ge2s.
$$

For $m=2$ this is impossible. Otherwise if exactly $k$ rival branches match branch $i$ through weight $d$, the sum on the right is bounded above by $k(s-1)+(m-k)d$. Each of the $h_d$ classes therefore requires at least the ceiling in the test in rival branches. The classes are disjoint, contradicting the test. Hence $Q=0$. Factorization in $K[t,z]$ identifies the two multisets of $A_i$, and their coefficients recover the rooted branches.

For $s\ge3$ take $d=1$. The first layer records exactly the terminal leaf count times $x_1$. If $m\le s+1$ the ceiling is at least two, giving the stated leaf test. For $s=2$ all rooted types coincide, giving immediate recovery. This closes the second family. All arguments are written proofs.
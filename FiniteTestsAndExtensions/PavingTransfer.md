# Stanley's conjecture across a flat with paving contraction

**Theorem.** Let $F$ be a flat of rank $a\ge2$ in a finite rank-$r$ matroid $M$. Suppose the following conditions hold.

* $F$ admits probability weights giving each hyperplane of the restriction $M|F$ mass strictly less than $1/r$.
* $Q=M/F$ is paving of rank $s=r-a\ge3$ on $n\ge s+3$ points. Each hyperplane of $Q$ of size at least $s$ has size strictly less than $n/3$.

Then the independence $h$-vector of $M$ is a pure O-sequence. No representability hypothesis is imposed.

For example, a uniform restriction on $F$ with $|F|>r(a-1)$ satisfies the first condition. On the other side every sparse paving contraction on $n>3s$ points qualifies. Its circuit-hyperplanes can intersect. The theorem also works with the following weaker second condition, retaining the paving and rank and ground-set assumptions. For each hyperplane $H$ of $Q$ of size at least $s$ require

$$
 n-|H|\ge \frac{2n}{s+1}, \qquad \pi(H)<\frac13
 \tag{1}
$$

for a common probability distribution $\pi$ on $Q$ with all individual masses less than $1/3$.

This is a partial result on [Stanley's conjecture](https://math.mit.edu/~rstan/pubs/pubfiles/34.pdf) on matroid $h$-vectors, listed on [ProofAtlas](https://www.proofatlas.ai/open-problems/). The paving theorem of [Merino, Noble, Ramírez-Ibáñez and Villarroel](https://arxiv.org/abs/1008.2031) concerns the matroid itself. Here paving is only required after contraction. We build on [Cinna Davis's dense-flat project](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/), specifically the [exterior estimate](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/cogirth/), [weighted version](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/half/), [flat construction](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/flat/) and [laminar contraction theorem](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/laminar/). For other approaches to compatible families of monomials see [Klee and Samper](https://arxiv.org/abs/1406.1951) and [Oh](https://arxiv.org/abs/2609.17446).

The key change is that the integer controlling how far an outside monomial can extend may vary with the complex in which it is used. Variation by one is harmless because division on the flat frees one degree. In a paving contraction the only ambiguous degrees require exactly two consecutive choices. A pair of free variables handles the first such degree. A count of extensions in shifted families handles all subsequent degrees.

## 1. A linear algebra estimate

Write $u=t/(1-t)$ and $H_P(t)=(1-t)^q\sum_{I\text{ independent in }P}u^{|I|}$ for a matroid $P$ of rank $q$. Its coefficients form the independence $h$-vector. An order ideal of monomials is a divisor-closed family. It is pure if every maximal member has the same degree, in which case its degree counts form a pure O-sequence.

We give the exterior estimate needed for the proof, following Davis. In $m$ variables let $b<m$ and choose distinct real numbers $\tau_i$ and positive $v_i$. Kill the forms

$$
 \sum_i v_i\tau_i^j x_i,\qquad 0\le j<b .
$$

For $1\le k\le b$ put $d=b+1-k$. Let $U_d$ be the span of the first $d$ coefficient rows in $\mathbb R^m$, with orthonormal basis $u_1,\ldots,u_d$. Write
$\lambda_i=\sum_l |u_l(i)|^2$ and $\lambda(Z)=\sum_{i\in Z}\lambda_i$.

Any positive diagonal with entries less than one summing to $D<m$ (an integer) can be imposed for $U_D$ by choosing the $v_i$. Indeed for target $z_i$ minimize on $\sum y_i=0$ the function

$$
 \log\det(V\,\mathrm{diag}(e^{y_i})V^\top)-\sum_i z_i y_i
$$

where $V$ has the first $D$ unweighted rows. Cauchy–Binet expresses the determinant as a positive combination of exponentials of all $D$-subset sums. For nonconstant $y$ the largest such sum exceeds $z\cdot y$, since a small transfer of weight from a lower to a higher entry is possible. The gap on the unit sphere of the indicated subspace has a positive minimum. Thus the function tends to infinity and has a minimum. The gradient there is constant and sums to zero. Differentiating the determinant gives exactly the required projection diagonal for $v_i=e^{y_i/2}$. For every $d\le D$ the diagonal of $U_d$ is bounded above coordinatewise by that of $U_D$.

The degree-$k$ quotient of the polynomial ring by the $b$ forms identifies with $\bigwedge^k(\mathbb R^m/U_d)$. The map from exterior to polynomial coordinates sends an ordered wedge of distinct coordinate vectors indexed by $I$ to

$$
 \prod_{i<j,\ i,j\in I}(\tau_j-\tau_i)\prod_{i\in I}x_i
$$

for increasing order. Wedging a row of index $l<d$ (starting at zero) with the wedge for a $(k-1)$-set $J$ maps to zero. Indeed the linear factor has coefficients proportional to $v_i\tau_i^l\prod_{j\in J}(\tau_i-\tau_j)$, of polynomial degree at most $b-1$ in $\tau_i$ after removing $v_i$. Squarefree words span because a repeated variable can be expressed using variables outside the support by Vandermonde interpolation. Substituting once increases the support while retaining it. The dimensions on both sides are $\binom{m-d}k$, proving the identification. In particular words with dependent support for a matroid $P$ correspond to the span of wedges of dependent sets by this same substitution.

**Fixed exponent estimate.** Suppose $P$ has rank $q\le b$ and $\lambda(Z)<1$ for every proper flat $Z$ for each $d=b+1-k$, $1\le k\le q$. Then the coefficients through degree $q$ of

$$
 (1-t)^b\sum_{I\text{ independent in }P}u^{|I|}
 \tag{2}
$$

are the degree counts of a monomial order ideal in $m-b$ variables.

To see this, let $E_i$ be the span of the independent coordinate wedges in degree $i$. For fixed $k$ consider the spaces $E_{k-j}\otimes\mathbb R[y_1,\ldots,y_d]_j$ for $0\le j\le k$. The differential to the preceding space is the projection onto independent coordinates of $D_0=\sum_l (u_l\wedge-)\partial_{y_l}$. It squares to zero because discarded dependent sets remain dependent. At $j=0$ the cokernel of the incoming map has the dimension of the degree-$k$ polynomial quotient by the forms and all dependent monomials, as just proved.

Give distinct polynomial monomials orthogonal norm squared $\prod_i\alpha_i!$ for exponents $\alpha$. Then differentiation is adjoint to multiplication. On the full exterior space, anticommutation of wedge and contraction gives

$$
 \|D_0 X\|^2+\|D_0^*X\|^2
 =j\|X\|^2+\sum_l\|\iota_{u_l}X\|^2 .
$$

Indeed normal ordering gives the degree operator and the sum of wedge operators composed with their adjoints. Contraction preserves independence. For $j\ge1$ group $X$ by the closures $Z$ of its independent sets. Discarded wedges from different groups are orthogonal since a discarded support spans exactly its old closure. On a group $X_Z$ the discarded part uses precisely the restrictions of the $u_l$ to $Z$. Its norm squared is at most

$$
 \left(\sum_l\|u_l|_Z\|^2\right)\left(\sum_l\|\partial_{y_l}X_Z\|^2\right)
 =j\lambda(Z)\|X_Z\|^2
$$

by Cauchy–Schwarz and the norm of exterior multiplication. Hence no nonzero vector at positive $j$ lies in the kernels of both the projected differential and its adjoint. This proves exactness there. The alternating dimension sum at $j=0$ is

$$
 \sum_{j=0}^k(-1)^j\binom{d+j-1}{j} f_{k-j}(P),
$$

where $f_i$ counts independent sets. This is the coefficient of (2). Standard monomials for the polynomial quotient, truncated through $q$, give the order ideal.


## 2. Nested ideals on the flat

On $F$ use $m=|F|$. Every singleton belongs to a hyperplane of $M|F$, so $m>r$. The probability weights can be perturbed to be positive, preserving all strict inequalities. Scale them by $r$ to choose the diagonal for $U_r$ in Section 1.

Let $E$ be the ground set of $Q$ and $\rho$ its rank function. For $J\subseteq E$ independent in $M$, put $j=|J|$,

$$
 P_J=(M/J)|F,\qquad q_J=\operatorname{rk}P_J=a+\rho(J)-j.
$$

Every proper flat of $P_J$ is contained in a hyperplane of $M|F$, since spanning $F$ before contraction suffices to span afterwards. This also holds after contracting any independent $W$ of $P_J$ and keeping the contracted elements as loops. Thus the fixed exponent estimate applies with $b=r$ for $P_J$ and with $b=r-|W|$ after this further contraction. In particular choose $U_J$ to be the order ideal in $m-r$ variables given in degree $i\le q_J$ by the first

$$
 [t^i](1-t)^r\sum_{I\text{ independent in }P_J} u^{|I|}
$$

words in colex order. This is legitimate by Macaulay's compression theorem for monomial ideals, comparing the sorted index lists from the right, smaller first.

If $e\in E\setminus J$ raises $\rho$, it lies outside the closure of $F\cup J$, so $J+e$ is independent, $P_{J+e}=P_J$ and $U_{J+e}=U_J$. Otherwise suppose $J+e$ is independent. Then $q_{J+e}=q_J-1$. Every independent set on $F$ lost after adjoining $e$ contains a unique subset $W$ such that $W+e$ is a circuit in $M/J$. Grouping by these fundamental circuits, the difference of the series defining the counts for $J$ and $J+e$ equals

$$
 \sum_W t^{|W|}(1-t)^{r-|W|}
      \sum_{I\text{ independent in }P_J/W}u^{|I|}.
$$

Each summand has nonnegative coefficients through degree $q_J$ by the further-contraction estimate. Hence $U_{J+e}\subseteq U_J$.

For each $v\in U_\varnothing$ put $B=a-\deg v$ and

$$
 \Delta_v=\{J\subseteq E:J\text{ independent in }M,\ v\in U_J\}.
$$

These are simplicial complexes closed under additions raising $\rho$. With $T_i$ denoting truncation through degree $i$, the enumerator splits as

$$
 H_M(t)=\sum_{v\in U_\varnothing} t^{\deg v}
 \sum_{J\in\Delta_v}
 (1-t)^{s-\rho(J)} T_{B+\rho(J)}
       \left(\frac{u^{|J|}}{(1-t)^{s-\rho(J)}}\right).
 \tag{3}
$$

Indeed the summand of $J$ before splitting by $v$ is $t^j(1-t)^{s-\rho(J)}H_{P_J}(t)$. Recover $H_{P_J}$ by dividing the enumerator of $U_J$ by $(1-t)^{r-q_J}$ and truncating at $q_J$. Use $r-q_J=j+s-\rho(J)$ and $q_J+j-\deg v=B+\rho(J)$.

## 3. An auxiliary enumerator for paving matroids

Consider any simplicial complex $\Delta$ on $E$ containing the empty face and closed under rank-increasing additions in $Q$. In particular it contains all independent sets of $Q$. Define

$$
 G_\Delta(t,w)=\sum_{J\in\Delta}u^{|J|}((1-t)w)^{\rho(J)}
                           (1-tw)^{s-\rho(J)}.
$$

The cyclic part of a face is the union $C$ of all circuits of $Q$ it contains. The other elements are exactly the coloops of the restriction to that face. Hence faces with cyclic part $C$ are all $C\cup D$ with $D$ independent in $Q/C$. Conversely these unions belong by successive rank increases whenever the cyclic set $C$ is a face. Their contribution is

$$
 \frac{t^{|C|}w^{\rho(C)}}{(1-t)^{|C|-\rho(C)}}H_{Q/C}(tw). \tag{4}
$$

For $C=\varnothing$ this gives $H_Q(tw)$. For $C\ne\varnothing$ the rank is $s$ or $s-1$ since $Q$ is paving. If it is $s$ then $H_{Q/C}=1$. In rank $s-1$ put $H=\operatorname{cl}_Q(C)$ and $\ell_C=n-|H|$. Then $|H|\ge s$ and $H_{Q/C}(t)=1+(\ell_C-1)t$.

Let $N=n-s$ and $a_D=[t^D]G_\Delta(t,1)$. In degrees $D<s$ the only $w$-power is $w^D$ with coefficient $\binom{N+D-1}{D}$, since every set of size $<s$ is independent. From $D=s$ onwards only $w^{s-1},w^s$ occur. Write $L_D=[t^Dw^{s-1}]G_\Delta$ for $D\ge s$. Then

$$
 L_D=\sum_{C\, : \,\rho(C)=s-1}
      [t^D]\frac{t^{|C|}}{(1-t)^{|C|-s+1}},
 \qquad L_{D+1}\ge L_D,
 \qquad a_{D+1}\ge \frac{2n}{s+1}L_D .
 \tag{5}
$$

Here and below the sum is over cyclic faces of $\Delta$. The last inequality follows from (4), (1) and the nondecreasing coefficients of each summand. The term with $C=\varnothing$ vanishes in degree $D+1$.

### Standard monomials and nesting

Let $R_\Delta$ be the polynomial ring in the $n$ variables on $E$ modulo the squarefree nonface monomials. Work in characteristic zero over a field containing the reals. Kill $s$ generic linear forms, with the same choices for all $\Delta$. We justify that the quotient has Hilbert series $G_\Delta(t,1)$.

Filter $R_\Delta$ by the cyclic parts of monomial supports, larger parts first in a linear extension of reverse inclusion. This gives submodules since enlarging a face only enlarges its cyclic part. Within each part, group the $D$ from (4) by the lexicographically first basis of $Q/C$ containing $D$, for a fixed ordering of $E$. For a basis $K$, the sets choosing it form an interval $[D_0,K]$. In fact $D_0$ consists of those $e\in K$ replaceable in $K$ by a smaller element. Omitting such an $e$ allows an earlier basis, and if an earlier basis contains $D$, the least element of the symmetric difference is outside $K$ and replaces an element of $K$ outside that earlier basis, by basis exchange. Place later basis groups first to preserve the submodule property.

The resulting successive quotients are polynomial rings on $C\cup K$ shifted by $|C|+|D_0|$, with other variables acting by zero. Each $C\cup K$ spans $Q$ so the chosen forms are independent on it. They act as successive nonzero divisors, also on the filtered module by short exact sequences. Indeed injectivity on the two end terms implies injectivity in the middle and preserves exactness after reducing by that form. Thus quotienting multiplies the Hilbert series $\sum_{J\in\Delta}u^{|J|}$ by $(1-t)^s$, as required.

Use a common generic coordinate system $x_1,\ldots,x_N$ after killing the forms. Let $A(\Delta)$ consist of the standard monomials for graded reverse lexicographic order, with $x_N$ the smallest variable. In equal degree the leading monomial has smaller exponent at the last differing index. The standard monomials are a basis, form an order ideal by multiplication of relations, and are nested under inclusion of $\Delta$ since passing to a subcomplex adds relations.

We will use that replacing a factor $x_i$ by $x_j$ with $j>i$ preserves standardness. Here is the generic coordinate argument. Make the last coordinate change an invertible matrix of indeterminates over the field of the earlier coefficients. On its entries define a derivation $\delta$ such that each transformed original variable $l$ satisfies $\delta l=x_i\partial_{x_j}l$, keeping the $x$'s fixed for $\delta$. This just copies one row into another in the infinitesimal change. Then $x_i\partial_{x_j}-\delta$ maps the transformed ideal into itself, as it kills the transformed generators and is a derivation. For a leading monomial divisible by $x_j$, applying this operator to a monic relation replaces one $x_j$ by $x_i$ in the leading monomial. Its new coefficient is nonzero in characteristic zero and all other terms are smaller. This proves the assertion by contraposition.


### Two variables at degree $s$

Every degree-$s$ monomial divisible by $x_N$ or $x_{N-1}$ belongs to $A(\Delta)$. In fact there are no relations below degree $s$, and the degree-$s$ relations are spanned by the products for the dependent $s$-sets missing from $\Delta$. It suffices to show that the products for *all* dependent $s$-sets are independent modulo $s+2$ generic linear forms. Indeed the extra two forms can be taken as the last two generic coordinates, and every monomial involving either is smaller in the order than every monomial avoiding both. A leading term involving either would therefore contradict the independence after setting them to zero.

To prove independence it suffices to exhibit one specialization of full rank. In Section 1 take $m=n$, $b=s+2$, $k=s$, $d=3$, choosing diagonal $3\pi$ after a small positive perturbation preserving the strict inequalities. By the exterior identification we need the span of the dependent coordinate wedges to map injectively to $\bigwedge^s(\mathbb R^n/U_3)$. A vector $X$ in the kernel satisfies

$$
 \sum_{i=1}^3\|\iota_{u_i}X\|^2\ge\|X\|^2
$$

by expanding in an orthonormal basis starting with these three vectors. Every surviving term of $X$ in this expansion has at least one factor in $U_3$. But in the original coordinates group the dependent sets by their hyperplanes $H$. Distinct such hyperplanes meet in at most $s-2$ elements, so contraction images of the groups are orthogonal. Thus

$$
 \sum_{i=1}^3\|\iota_{u_i}X\|^2
 \le \sum_H \left(\sum_{i=1}^3\|u_i|_H\|^2\right)\|X_H\|^2
 =\sum_H 3\pi(H)\|X_H\|^2.
$$

Condition (1) forces $X=0$.

### Choosing the two possible values

For $D\ge s$ call a degree-$D$ monomial eligible if its product by $x_N$ belongs to $A(\Delta)$. There are at least

$$
 \frac{D+1}{N+D}\,a_{D+1}
 \ \ge\ 2L_D
 \tag{6}
$$

eligible monomials. To prove the first estimate draw a uniform monomial of degree $D+1$ on $N$ variables, remove one uniformly random occurrence and append $x_N$. The intermediate monomial is uniform in degree $D$ since the sum of deletion multiplicities for any result of degree $D$ is $\sum_i(\alpha_i+1)=N+D$. The output is uniform among monomials divisible by $x_N$. Standard input implies standard output by the replacement property. This proves the estimate since the fraction of all words divisible by $x_N$ is $(D+1)/(N+D)$. The second estimate follows from (5) because $(D+1)/(N+D)$ is nondecreasing and $N+s=n$.

For each $\Delta$ choose a function $g_\Delta$ on $A(\Delta)$ as follows. For degree $D<s$ use $g_\Delta=D$. For $D\ge s$ mark $L_D$ eligible monomials and set $g_\Delta=s-1$ on just the marked ones, $s$ elsewhere in that degree.

* At $D=s$ choose all marks within one parity of the exponent of $x_N$. This is possible by (6). Every word of degree $s-1$ extends by $x_N$ and by $x_{N-1}$, and at least one product is unmarked.
* At each $D>s$ avoid the $x_N$ multiples of the previous marks. At most $L_{D-1}\le L_D$ words are forbidden. This is possible by (6) and lets every marked word extend to an unmarked word.

We have now proved

$$
 \sum_{m_0\in A(\Delta)} t^{\deg m_0}w^{g_\Delta(m_0)}=G_\Delta(t,w).
 \tag{7}
$$

Within the order ideal, multiplying by a variable increases $g_\Delta$ by at most one. Every monomial with $g_\Delta<s$ has an extension raising that value by one, using fullness of the initial degrees and the two steps above. Furthermore for a common monomial in any two complexes these integers differ by at most one.

## 4. Assembly with varying integers

Use $s$ additional variables. For each $v\in U_\varnothing$ take exactly the monomials

$$
 v m_0 z,\qquad m_0\in A(\Delta_v),\qquad
 \deg m_0+\deg z\le B+g_{\Delta_v}(m_0),
$$

where $z$ is a monomial on those additional variables. Dividing $v$ by a variable enlarges the complex and increases $B$ by one, covering any possible decrease of the integer assigned to $m_0$. Dividing $m_0$ lowers the integer by at most one. This proves divisor closure. When the inequality is strict, multiplication by a new variable is possible. At equality below total degree $r$ we have $g_{\Delta_v}<s$, so $m_0$ admits a product raising its value. Thus all maximal elements have degree $r$.

Divide (7) by $(1-t)^s$ and apply the linear operation sending $f(t)w^k$ to $T_{B+k}f(t)$. The left counts the allowed $m_0 z$. On the right the binomial terms in $(1-tw)^{s-\rho(J)}$ shift the cutoff and degree equally, hence factor out of truncation as $(1-t)^{s-\rho(J)}$. The result is exactly the inner sum in (3). Multiplying by $t^{\deg v}$ and summing realizes $H_M$, proving the theorem. $\square$

## 5. Intersecting circuit-hyperplanes

For a concrete class outside the laminar contraction condition, choose two $s$-subsets meeting in one point on a set of $n>3s$ points, $s\ge3$. Declare all other $s$-sets to be bases. Basis exchange holds because among the replacements of a fixed element by elements from the other basis, at most one candidate is forbidden (two would meet in $s-1$ points), and if there is only one candidate it is that other basis. Every smaller set is independent, and each forbidden set is a circuit-hyperplane. All other hyperplanes have size $s-1$. This is a paving contraction covered by the theorem. It cannot be laminar. A bound violated by either minimal circuit must involve a set containing it with capacity $s-1$, which can only be the circuit itself since every proper superset spans. These two required sets intersect and neither contains the other. The theorem permits arbitrary interactions with the flat that yield this contraction.

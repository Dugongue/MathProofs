# Universal inequalities for zero-error codes, capacity and linear bounds

How much can the maximum code size, the asymptotic rate, and the standard linear upper bounds tell us about one another? For products of a finite list of graphs, we give a finite linear programming test for every universal linear inequality between their logarithms. The two sides can use different numbers of each graph. The test also allows a constant term.

For every sufficiently large $N$ there is a connected diameter-two graph on $N$ vertices with

$$
\Theta(G)=N^{o(1)},\qquad
\vartheta(G)=N^{1-o(1)},\qquad
\inf_F \mathcal H_f(G;F)=N^{1-o(1)} .
$$

The capacity can be an exactly known integer attained at length one. The infimum ranges over **all fields**, even if the field and block size are chosen after seeing the graph. The proof makes a different field available for each pattern of parts used in a code. Every single field has a large obstruction, but one can choose a field whose obstruction occurs very rarely in the given pattern.

## 1. The test

Use finite nonempty simple graphs. Products are strong products, so two words in a code must have distinct nonadjacent letters at some common position. Write $\alpha$ for maximum code size and $\Theta(G)=\lim_k\alpha(G^k)^{1/k}$ for Shannon capacity. The limit equals the supremum by concatenation. Write $\vartheta$ for the Lovász number and $\mathcal H_f$ for the fractional Haemers bound defined below.

Fix a finite downward closed set $E\subset\mathbb N_0^s$ containing zero and the unit vectors. Any finite collection of products can be treated by enlarging it to such a set and ignoring extra entries in the inequality. Put $Y(n)=\prod_iY_i^{n_i}$, $|n|=\sum_i n_i$, with the empty product a single vertex. All logs are base two.

Choose finitely many fields of pairwise distinct characteristic, possibly including characteristic zero. Record the following table.

* $f(n)=\log\alpha(Y(n))$ and $g(n)=\log\Theta(Y(n))$ on $E$.
* For each chosen field $F$, the row $h_F$ with entries $\log\mathcal H_f(Y_i;F)$. Its value on a product is $h_F\cdot n$.

One may replace the characteristic-zero row by the Lovász row with entries $\log\vartheta(Y_i)$, again additive on products. In particular the test applies to the Lovász number together with any finite list of distinct positive characteristics.

**Theorem 1.** The closure of the tables divided by arbitrary common positive scalars is exactly the following rational polyhedral cone.

1. All entries are nonnegative, $f(0)=g(0)=0$, and $f(n)\le g(n)$ for every schedule in $E$. Each recorded row $h$ satisfies $g(n)\le h\cdot n$.
2. $f(u+v)\ge f(u)+f(v)$ whenever $u+v\in E$.
3. For $n\in E$,
$$
g(n)\ge \sum_{v\in E\setminus\{0\}}\lambda_v g(v)
\quad\text{whenever}\quad
\sum_v\lambda_v v=n,\quad \lambda_v\ge0 .
\tag{1}
$$

The weight polytope is bounded, so its finitely many rational vertices suffice. An affine inequality $L(\text{table})\ge c$ for linear $L$ holds universally exactly when $c\le0$ and $L$ is nonnegative on this cone. Indeed complete graphs give the zero table, and violations of the homogeneous test can be made arbitrarily large. The latter witnesses can all be connected of diameter two.

The realization is stronger. Add a default row $h_\star$ satisfying condition 1 if neither characteristic zero nor Lovász was requested, and otherwise take that recorded row as default. The graphs realize the default simultaneously for Lovász and for **each fixed field** outside the prescribed positive characteristics. This simultaneous construction does not claim to classify inequalities with *separate* Lovász and characteristic-zero rows.

## 2. Certificates

A $d$-representation over $F$ is a block matrix indexed by vertices with diagonal blocks $I_d$ and zero blocks on distinguished pairs (distinct nonadjacent vertices). The infimum of rank divided by $d$ is $\mathcal H_f$. It bounds $\alpha$ by restriction to a code. We recall the multiplicativity argument of [Bukh and Cox](https://arxiv.org/abs/1802.00476). Tensor products give the upper bound. In a $d$-representation of $XY$ each diagonal group indexed by a fixed $X$ letter is a $d$-representation of $Y$, of rank at least $k=\lceil d\mathcal H_f(Y;F)\rceil$. Choose an invertible $k$-minor in each such group, retaining its rows and columns, and normalize the diagonal blocks. This gives a $k$-representation of $X$ of no greater rank, proving the converse.

We use the standard [Lovász theta semidefinite formulations](https://arxiv.org/abs/math/9312214). A positive semidefinite matrix $M$ with diagonal one and zeros on distinguished pairs gives upper bound $b$ if $M\succeq J/b$, where $J$ is all ones. The minimum $b$ equals the maximum of $\langle J,Z\rangle$ over positive semidefinite matrices of trace one vanishing on edges. These are semidefinite duals after scaling $M$ by $b$ and strict feasibility holds by taking a large multiple of the identity in the scaled problem. Tensoring the two kinds of certificates proves multiplicativity, and a normalized indicator outer product on a code gives the independence lower bound.

Both parameters thus bound capacity. On disjoint unions their upper bounds add, using block diagonals and, for the theta upper bound, weighted Cauchy–Schwarz. On induced subgraphs lower bounds persist in the larger graph. Adding a universal vertex preserves all quantities, including independence numbers in arbitrary products. Replace the new vertex by a fixed old letter in codes, or duplicate the corresponding rows and columns of upper certificates.

This proves the required inequalities in condition 1. Concatenation gives condition 2 and supermultiplicativity of capacity. Clearing denominators and using $\Theta(X^a)=\Theta(X)^a$ gives (1) on rational weights and hence everywhere.

## 3. A partition of pairs

The construction uses the modular method of [Alon and Lubetzky on privileged users](https://arxiv.org/abs/math/0608083). For the theta estimate we use the Hamming distance matrix approach of [Mergen, Lemma 2](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-capacity-complement-product.pdf), giving a direct proof at a large alphabet size.

Take any fixed finite set $P$ of positive primes and an extra label $\star$. On a common set of $t$ vertices construct graphs $D_j$ for $j\in P\cup\{\star\}$ partitioning the unordered distinct pairs. As $t$ grows they satisfy

* $D_p$ has a scalar fitting matrix of rank $t^{o(1)}$ over every field of characteristic $p$.
* $D_\star$ has such a matrix over every field of characteristic outside $P$, and $\vartheta(D_\star)\le t^{o(1)}$.

All estimates are uniform in the fields for fixed $P$. Take strings of length $k$ over $Q=k^{\lceil k^{1/3}\rceil}$ letters, $t=Q^k$. For each $p\in P$ let $q_p$ be the smallest power of $p$ at least $k^{2/3}$. Put a pair at Hamming distance $u>0$ in $D_p$ when $q_p\mid u$. This cannot happen for two primes since $q_p q_{p'}>k$ for $k>1$. Put all remaining pairs in $D_\star$.

Over characteristic $p$ the indicator of $q_p\mid u$ equals $\binom{u-1}{q_p-1}$ modulo $p$, including value one at zero. For $u>0$ take the coefficient of $z^{q_p-1}$ in $(1+z)^{u-1}$ using $(1+z)^{q_p}=1+z^{q_p}$. For each fixed row the same coefficient in

$$
(1+z)^{-1}\prod_{i=1}^k(1+z\,{\bf1}_{x_i\ne y_i})
$$

is a sum of functions depending on at most $q_p-1=o(k)$ coordinates of $y$. The dimension of this space is at most $2^k Q^{q_p-1}=t^{o(1)}$. For the default label take the polynomial in $u$

$$
\prod_{p\in P}\ \prod_{1\le a\le k/q_p}(1-u/(a q_p)).
$$

Its degree is $O_P(k^{1/3})$, so the same coordinate count applies wherever all denominators are invertible. The only outstanding characteristics outside $P$ are primes $\ell\le k^{1/3}$. For each use the divisibility indicator for the least power of $\ell$ strictly larger than $k^{1/3}$. This power is at most $k^{2/3}$, and none of its positive multiples up to $k$ can be a multiple of any $q_p$. Thus the indicator fits $D_\star$ with the required uniform rank.

### The theta estimate

Let $A_j$ be the distance-$j$ matrix and $D$ the set of distances assigned to $\star$, including zero for this calculation. Write $b(j)$ for the number of omitted distances from 1 through $j$, so $b(k)=O_P(k^{1/3})$. With $\delta=k^{-3}$ take

$$
M=\sum_{j\in D}\delta^j Q^{-b(j)} A_j .
$$

On the tensor subspace with $r$ constant factors and $k-r$ factors perpendicular to constants, $A_j$ has eigenvalue

$$
[z^j] (1+(Q-1)z)^r(1-z)^{k-r}
$$

by tensoring $I+z(J-I)$. For $j\le r$ the eigenvalue is at least $Q^j/2$ for large $k$. Indeed the leading term is $\binom rj(Q-1)^j$. Relative to it the term using $a$ factors from the second polynomial has magnitude at most $(k^2/(Q-1))^a$, by comparing consecutive binomial coefficients. The sum for $a\ge1$ is $o(1)$ and $(1-1/Q)^k\to1$. For $j>r$ the magnitude is at most $2k^{j-r}Q^r$. Here the term with $r-a$ powers from the first polynomial is bounded by $k^a k^{j-r+a}Q^{r-a}$, and we sum the resulting geometric series.

Take the largest $j_0\in D$ at most $r$. Its positive contribution is at least $\delta^{j_0}Q^{j_0-b(j_0)}/2$. The terms with $j>r$ together have magnitude at most

$$
2\delta^{j_0} Q^{j_0-b(j_0)}\sum_{l\ge1}(k\delta)^l
$$

because $b(j)\ge b(j_0)+r-j_0$ and $k^{j-r}\le k^{j-j_0}$. Hence $M$ is positive semidefinite. At $r=k$ its row sum is at least $\delta^k Q^{k-b(k)}/2=t^{1-o(1)}$. This gives $M\succeq J/t^{o(1)}$ and proves the estimate.

### How to use the partition

For a set $C$ of labels let $B(C)$ be the union on the same vertices of the $D_j$ with $j\notin C$. Call the labels of $C$ charged. A field uses its prime label if present and $\star$ otherwise. Theta uses $\star$. For an uncharged label its bound on $B(C)$ is at most $t^\eta$, with $\eta\to0$, since adding edges preserves the upper certificate. For a charged label the trivial bound is $t$.

If several sets $C$ together cover all labels, the corresponding product of $B(C)$ graphs carries the diagonal code of size $t$. Indeed each distinct pair has its unique label omitted somewhere. In particular $B(\{j\})D_j$ carries this code. Thus every parameter using label $j$ is at least $t^{1-\eta}$ on $B(\{j\})$ by multiplicativity.

## 4. The construction

It suffices to treat integral tables satisfying the three conditions, since rational points are dense in the cone and a common positive denominator can be absorbed in the scaling. Include a default row as above. If none was specified choose a sufficiently large constant in every coordinate. Denote the prescribed positive primes by $P_0$.

For every nonzero $v\in E$ create two lists of channel occurrences with rewards as follows.

* The first uses multiplicities $v$ with reward $f(v)$.
* The second uses multiplicities $T v$ with reward $T g(v)$, where $T>\max_{n\in E}|n|$ is an integer.

Index lists by $a$, denote their multiplicities by $v^a$ and rewards by $w_a$, and call each occurrence a role. A selector chooses one role in each list. For a large integer $L$ give every selector $L$ distinct fresh prime labels greater than $L$, all disjoint across selectors and outside $P_0$. Take $P$ to consist of the prescribed primes and these auxiliary primes. For fixed $L$ we can make $\eta$ as small as desired by increasing $k$.

Each role of list $a$ offers a product of $w_a$ factors of the form $B(C)$, one per digit. Assign charges as follows.

1. For each auxiliary prime, charge every digit at its selected role in each list and nowhere else in that list.
2. For every prescribed prime and for $\star$, distribute its charges for the $w_a$ digits among the roles, one role per digit, using at most $h_{ji}$ charges at a role of channel $i$ for label $j$. This is possible since $w_a\le h_j\cdot v^a$.

Use the resulting charged sets $C$ independently for every digit at every role. A zero-digit product is a single vertex. The product of the roles of list $a$ sends $t^{w_a}$ messages by using a separate diagonal code per digit. Each role of channel $i$ costs at most $t^{h_{ji}+\eta w_a}$ for the prescribed labels and the default label, using the corresponding upper bounds of Section 3.

Put $H$ equal to the maximum entry of all rows, including the default, and $W=\max_a w_a$. Form channel $Y_i$ as a disjoint union of the products offered by its roles, and also the following parts.

* For each $j\in P_0\cup\{\star\}$ include $B(\{j\})^{h_{ji}}$.
* For each auxiliary prime $p$ include $B(\{p\})^{h_{\star i}}$.
* Include two additional isolated letters.

Then add one universal vertex. We can ignore it by Section 2. If $J$ is the largest number of parts in any channel, the normalized log bounds for a field of label $j\in P_0\cup\{\star\}$, or for theta with $j=\star$, lie between

$$
(1-\eta)h_{ji}
\quad\text{and}\quad
h_{ji}+\eta(W+H)+\log_t J .
\tag{2}
$$

Here and below the normalization is division by $\log t$. The lower bound uses the corresponding extra part. The upper bound adds the costs of all parts. At an auxiliary prime the same lower bound holds with $h_{\star i}$, but some role may charge more than $h_{\star i}$. Auxiliary primes eventually avoid any fixed field.

### Bounding a product

Fix a schedule $n$ and a pattern specifying the part in each position. Write $m_{ab}$ for the number of occurrences of role $b$ of list $a$ and set $z_a=\min_b m_{ab}$. Choose a selector of minimizing roles. Among its $L$ primes choose a prime $p$ for which the corresponding extra part occurs at most $|n|/L$ times. Use a field of this characteristic just for this pattern.

Exactly $\sum_a z_a w_a$ role digits are charged there, and the extra parts contribute at most $H|n|/L$ charged digits. The total number of digits is bounded by $(W+H)|n|$. Hence the log code size in the pattern, divided by $\log t$, is at most

$$
\sum_a z_a w_a+\left(H/L+\eta(W+H)\right)|n|.
\tag{3}
$$

The consumed multiplicities obey $\sum_a z_a v^a\le n$ coordinatewise. The remaining positions need no reward. Summing over patterns increases the normalized bound by at most $|n|\log_t J$.

For $n\in E$ only first lists can contribute positively to the sum in (3), since not even one whole second list fits. By downward closure, nonnegativity and superadditivity, the sum is at most $f(n)$. The list for $n$ itself gives the matching lower bound $t^{f(n)}$ for $n\ne0$.

For a positive integer $r$ apply (3) to $rn$ with $n\in E$. A first list based on $v$ has reward at most $g(v)$ and a second list has reward $Tg(v)$. Divide consumed multiplicities by $r$ and use remaining unit vectors with nonnegative $g$ values to complete a decomposition of $n$ as in (1). Thus the reward sum is at most $r g(n)$. Taking roots gives the claimed capacity upper estimate. Conversely $Tn$ supports the second list itself, giving $\Theta(Y(n))\ge t^{g(n)}$ for $n\ne0$.

Let $L$ tend to infinity, choosing $k$ so large for each $L$ that $\eta$ and $\log_t J$ are below $1/L$. The errors in (2) and (3) vanish. For the constructed graphs the scalar Haemers bounds have the same normalized limits, since the upper certificates for fields have block size one. All tables are attained in the stated limiting sense. This proves Theorem 1.

## 5. Every field fails on the same graph

Take one channel, $E=\{0,1\}$, $f=g=0$, no prescribed primes and $h_\star=1$. The lists now have no digits. The channel contains one part $B(\{j\})$ for every label including $\star$, plus a bounded number of singleton parts and the universal vertex. With $N$ vertices we have

$$
t\le N\le Jt+1,\qquad
\Theta(Y)\le J t^{1/L+\eta},\qquad
\min\left\{\vartheta(Y),\,\inf_F \mathcal H_f(Y;F)\right\}\ge t^{1-\eta}.
$$

This time the lower bound is uniform, including every auxiliary prime. For an explicit version omit all lists and all singleton parts. There is now just one selector, the empty choice. In (3) its reward is zero and only the extra parts matter. Take exactly $L$ positive primes in the interval $[k^{1/3},2k^{1/3}]$, where

$$
L=\left\lfloor \frac{k^{1/3}}{2\log k}\right\rfloor .
$$

The prime number theorem ensures enough primes for all large $k$. Use $q_p=p^2$, which is between $k^{2/3}$ and $4k^{2/3}$. The proof in Section 3 remains valid with $\eta=10k^{-1/3}$. Indeed there are at most $L k^{1/3}\le k^{2/3}$ omitted distances, the coordinate dimensions are at most $2^k Q^{4k^{2/3}}$, and the theta upper bound is at most $2\delta^{-k}Q^{k^{2/3}}$. All are bounded as required for large $k$. Take $J=L+1$ for these parts.

Set

$$
R=J Q^{\lceil k/L\rceil+\lceil 10k^{2/3}\rceil}.
$$

Take the join of $Y$ with an independent set of size $R$, adding every cross edge. The resulting capacity is exactly $R$. Indeed $\Theta(Y)\le R$, and at length $n$ choose a uniform word of the independent side. Retain codewords agreeing with it on every position using that side. The remaining words must have a distinguishing position where both use $Y$. Regard the independent-side positions as blanks. For any fixed number $a$ of nonblank letters, a class of $M$ surviving words satisfies $M\le\Theta(Y)^a$. To see this, concatenate $l$ such words and fill the blanks in order with an optimal code on $Y^{(n-a)l}$. Distinctions between outer words persist, while identical outer words have the same blank pattern. Therefore

$$
M^l\alpha(Y^{(n-a)l})\le\alpha(Y^{nl}).
$$

Taking roots proves the assertion. Each codeword with $a$ letters from $Y$ survives with probability $R^{-(n-a)}$, so the original class with $a$ such letters has at most $R^n$ words by expectation. Summing over $a$ and taking roots gives the desired upper bound. The independent side attains it.

For given $N$ take the largest integer $k\ge2$ with $(k+1)t\le N$. The graph has at most $Jt+1+R\le N$ vertices for all large $N$, since $J=o(k)$ and $R=t^{o(1)}$. Pad with universal vertices. Put $x=\log N$. Since $\log t=k\lceil k^{1/3}\rceil\log k$, passing to $k+1$ multiplies this logarithm by at most $1+O(k^{-1/3})$. Thus $x=(1+O(k^{-1/3}))\log t$ and $k^{-1/3}=O((\log x/x)^{1/4})$. The graph has diameter two and, for an absolute constant $C$,

$$
\begin{aligned}
\log\alpha(G)=\log\Theta(G)&\le C x^{3/4}(\log x)^{5/4},\\
\log\min\{\vartheta(G),\inf_F\mathcal H_f(G;F)\}
&\ge x-Cx^{3/4}(\log x)^{1/4}.
\end{aligned}
$$

The lower bounds use the same induced parts as before. By multiplicativity the gap persists per use on every strong power.

## 6. Arbitrary intersection patterns away from the field bounds

In the asymptotic spectrum of graphs, a point $\phi$ is a nonnegative graph parameter normalized to one on a single vertex, additive under disjoint union, multiplicative under strong product and monotone under homomorphisms of complements. We use the [duality theorem of Zuiddam](https://arxiv.org/abs/1807.00169) that $\Theta(X)=\min_\phi\phi(X)$.

Fix any simplicial complex on $s$ vertices. There are graphs $Y_1,\dots,Y_s$ and a common threshold $b>1$ such that the relatively open sets

$$
U_i=\{\phi:\phi(Y_i)<b\}
$$

in the pointwise topology have precisely the given nonempty faces as their nonempty intersections, meaning $\bigcap_{i\in S}U_i$ is nonempty exactly for faces $S$ among nonempty subsets. Each $U_i$ excludes the Lovász number and every field's fractional Haemers bound by an arbitrarily large factor on $Y_i$.

Use the construction of Section 4 on the zero-one cube with $f=0$, no prescribed primes, and the default row all ones. Let $g(n)$ be the fractional packing number of the nonfaces contained in the support of $n$. Explicitly put nonnegative weights on nonfaces so each vertex in the support carries total weight at most one and vertices outside carry zero. Maximize the sum. These rational values satisfy (1) by combining optimal packings with the indicated coefficients. Clear denominators by scaling the whole table by a positive integer $D$.

For large parameters every face product has capacity below $b=t^{1/(2s)}$, while every nonface product has capacity at least $t$. The first assertion follows from the limiting table and the second from the second lists. All field bounds and theta on each single graph are at least $t^{D(1-\eta)}$ by the extra parts, even at auxiliary primes. A minimizing point on a face product belongs to every indicated set since all factors have value at least one. A point in the intersection for a nonface would give a product below $b^s<t$, impossible. Taking complexes of isolated vertices gives arbitrarily many distinct spectral points outside the indicated families.

## 7. A coding interpretation

In the undirected index coding problem with side-information graph $G$, each vertex wants its own independent $d$-vector and knows the vectors at its neighbors. Over a field $F$ the shortest linear broadcast length is the least rank of a $d$-representation. A basis of the rows of that matrix suffices, by subtracting the known contributions. Conversely recovery of a vertex's vector from a linear broadcast and its known coordinates gives a linear recovery on the image, since the observation kernel must lie in the kernel of the desired projection. Extend the recovery linearly to the whole observation space. Stacking the broadcast terms of these recoveries gives a fitting matrix of rank at most the broadcast length.

Thus even with optimal block length and choice of field, the linear broadcast rate for the graphs of Section 5 is at least $N^{1-o(1)}$ while the graph Shannon capacity is at most $N^{o(1)}$. This compares two different graph parameters. The proof does not compare linear and nonlinear index coding rates. The results above are written mathematical arguments.

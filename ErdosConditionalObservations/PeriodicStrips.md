# Escape from thin periodic strips

A family of short periodic intervals cannot cover a torus if its integer normal vectors have bounded density relative to rational rank. The periods may contain arbitrary powers of every small prime. We give a change of coordinates that handles this arithmetic issue, then apply the result to two models of sparse similarity patterns.

* In the ordered shift model, one may prescribe a separate active integer character and forbidden arc of length less than $1/67$ to every row, even infinitely many rows. There is a single array missing all the forbidden arcs, with the initial displacement specified in advance.
* On the real line, take any fixed number of points with sufficiently separated multiplicative scales as specified below. At each point one may prescribe an unrelated family of a bounded number of high-frequency periodic tests. A positive proportion of translation-dilation pairs pass all the tests. The permitted arc length depends on the number of tests per row, independently of the number of rows.

* **Every sequence of distinct real slopes admits a subsequence** on which arbitrary tests of this type leave a full-dimensional parameter set. One can supply the frequency lower bounds in advance, with arbitrarily slow divergence, and restrict to any given positive-area compact parameter set. See Theorems 5 and 6.

In each application a test is imposed only at its assigned row. The broad problem of hitting every similar copy with one small arbitrary open set is different. An open set may subject every row to many interacting tests.

## 1. Rank and torsion

Write $\mathbb T=\mathbb R/\mathbb Z$. For a finite list of nonzero vectors $v_i\in\mathbb Z^d$, suppose that for an integer $b\ge1$ every sublist satisfies
$$
 |J|\le b\,\operatorname{rank}_{\mathbb Q}\{v_i:i\in J\}. \tag{1}
$$
The word list allows repetitions. An arc may include both endpoints.

**Theorem 1.** There is $\delta_b>0$ depending only on $b$ such that for arbitrary arcs $A_i$ of lengths less than $\delta_b$, some $x\in\mathbb T^d$ satisfies
$$
 v_i\cdot x\notin A_i\qquad\text{for all }i .
$$
One may take $\delta_b\ge \exp(-Cb)$ for an absolute $C$, and may use $\delta_2=1/67$.

We first arrange a reduction in one fixed characteristic. Use the [matroid partition theorem of Edmonds](https://doi.org/10.6028/JRES.069B.004) over $\mathbb Q$ to partition the list into $b$ independent lists. Complete each to a basis with integer vectors, keeping all occurrences separate. Regard the vectors as rows.

**Reduction lemma.** For any given prime $p$, some nonsingular integer matrix $M$ has the following property. On writing
$$
 v_i M=p^{a_i} w_i,\qquad a_i\ge0,\quad w_i\in\mathbb Z^d\setminus p\mathbb Z^d ,
$$
the reductions $\bar w_i$ satisfy (1) over $\mathbb F_p$ instead of $\mathbb Q$.

**Proof.** Include the additional rows for the moment. Among nonsingular integer $M$, minimize the sum over the $b$ completed bases of the $p$-adic valuations of their determinants **after** normalizing each row as above. This is a sum of nonnegative integers. If a sublist of $s>br$ reduced vectors has rank $r$, choose an integer matrix $U$ invertible modulo $p$ such that all $s$ corresponding normalized rows times $U$ have their last $d-r$ coordinates divisible by $p$. This amounts to a basis change over the finite field and lifting the entries.

Now replace $M$ by
$$
 M U\,\operatorname{diag}(pI_r,I_{d-r}).
$$
Before the new row normalizations, relative to the old normalized rows, the determinants gain total valuation $br$. Each of the $s$ selected rows gains at least one factor of $p$ that must be removed in normalization, and no row loses any factors already present. The new sum is strictly smaller. This contradiction proves the bound even with the additional rows present. $\square$

**Finite-field step.** Choose a prime $p$ with $\log p>C_0 b$ for a sufficiently large absolute $C_0$. Any list of nonzero row vectors over $\mathbb F_p$ satisfying (1) over that field admits a vector missing one prescribed value in each dot product. Otherwise take an irredundant subcover by the corresponding affine hyperplanes. If there are $s$ hyperplanes with normals of rank $r$, the intersection of their underlying linear hyperplanes has index $p^r$. The [irredundant cover theorem of Nagy, Pach and Tomon](https://arxiv.org/abs/2205.03389) gives $r\log p\le C_0 s$, contradicting $s\le br$. By Bertrand's postulate a prime of this size can be chosen with $p\le\exp(C b)$ for an absolute $C$.

For $b=2$ use $p=67$ directly. Partition the reduced vectors into two independent lists over $\mathbb F_p$ by Edmonds' theorem, complete them to two bases with arbitrary extra forbidden values, and express the second basis in the coordinates of the first. The affine form of the Alon–Jaeger–Tarsi result, [Nagy and Pach, Theorem A](https://arxiv.org/abs/2107.03956), gives the desired vector for these two bases.

**Proof of Theorem 1.** Set $\delta_b=1/p$ and use the reduction lemma. We seek a point of the form
$$
 x=M\sum_{j=0}^{\max_i a_i}p^{-j-1}u_j\bmod1,\qquad
 u_j\in\{0,\ldots,p-1\}^d.
$$
Choose the digits in decreasing order of $j$. When $a_i=j$, the contribution of the present digit to $v_i\cdot x$ is $w_i\cdot u_j/p$, the contributions from larger indices are fixed and all smaller indices make integer contributions. At most one residue of $w_i\cdot u_j$ is forbidden. The finite-field step on this sublist chooses $u_j$. Once all indices have been processed every condition holds. $\square$

The normalization is needed because direct reduction of the original vectors can drastically lower the ranks, even when all individual vectors are primitive. The determinant argument permits changing which rows belong to which independent list during reduction.

## 2. Separate observations in the ordered model

Use the ordered free abelian group $\Gamma=\bigoplus_{i\ge1}\mathbb Z e_i$ with sign determined by the last nonzero entry. A point has circle coordinates indexed by $g\le0$ in $\Gamma$. Put
$$
 Y_i(g)=X_g+T_{g+e_i},\qquad T_h=0\ (h>0),\qquad T_0=t
$$
for any fixed $t\in\mathbb T$. This is the model of [Ordered shifts on a product of circles](../ErdosInfiniteCompatibility/OrderedStars.md).

**Theorem 2.** At each $i$ prescribe at most $k$ integer characters $\ell(Y_i)=\sum_g u_g Y_i(g)$ of finite support, each with its own forbidden open arc of length less than $\delta_{2k}$. Require that each character at row $i$ have some $u_g\ne0$ with $g\le-e_i$. There are $X,T$ with the given $T_0$ passing every test. For finitely many tests the forbidden arcs can be closed.

**Proof.** In any finite sublist retain one test per represented row, writing $J$ for the set of rows. Each retained form, after absorbing its constant into the arc, has an $X$ part and a free $T$ part. Put
$$
 p_i=\min\{g:u_g\ne0\},\qquad q_i=p_i+e_i\le0 .
$$
Here the coefficients in this formula are those of the test at $i$. The $X$ part has first nonzero coordinate $p_i$. The $T$ part has first nonzero coordinate $q_i$ if $q_i<0$ and vanishes if $q_i=0$. Thus the number of distinct $p_i$ and the number of distinct nonzero $q_i$ are each at most the rank $r$ of the retained forms. Indeed, a choice of one row with each distinct leading coordinate is independent in the corresponding projection.

The independent elements $e_i=q_i-p_i$ in $\Gamma\otimes\mathbb Q$ lie in the span of those two lists of at most $r$ elements. Hence $|J|\le 2r$. Returning to the entire sublist gives (1) with $b=2k$. Theorem 1 settles any finite family. For open forbidden arcs the passing conditions are closed, so compactness gives the countably infinite version. $\square$

The assumption on the support matters. A character supported entirely at coordinates $g>-e_i$ reads only the unchanged base. Many unrelated tests at different rows could then cover a single base coordinate with arbitrarily short arcs.

## 3. Real rows with unrelated periods

**Theorem 3.** Given $n,k\ge1$, a constant $c>0$, and $0<\rho<\delta_{2k}$, there exist $R>1$ and $\eta>0$ with the following property. Suppose $0<a_i<1$ for $1\le i\le n$ and
$$
 \prod_{i=1}^n a_i^{\epsilon_i}\notin [1/R,R]
 \qquad
 (\epsilon\in\{-1,0,1\}^n\setminus\{0\}). \tag{2}
$$
At each row $i$ prescribe at most $k$ real frequencies $\lambda$ with $|\lambda|a_i\ge c$, each with a separate closed arc $A$ of length at most $\rho$. Then the set of pairs $(x,t)\in[0,1]\times[1,2]$ satisfying all the conditions
$$
 \lambda(x+t a_i)\bmod1\notin A
$$
has area at least $\eta$. The phase change over the range of dilations can be bounded independently of $R$.

One can select such $a_i$ from any positive null sequence for any fixed $n,R$, by choosing each new term smaller than $R^{-1}$ times the product of all preceding ones. The tests may be chosen after the selection.

**Proof.** If the assertion fails, take examples with $R\to\infty$ and passing area tending to zero. After passing to subsequences fix the number $m$ of tests and their row assignments, and arrange convergence of all arc centers and lengths. For index $j$ of a test let $i(j)$ be its row. Suppress the example index on
$$
 P_j=\lambda_j,\qquad Q_j=\lambda_j a_{i(j)}.
$$
We regard these as real sequences. For each $w\in\mathbb Z^m$, by a diagonal subsequence assume $w\cdot P,w\cdot Q$ separately have finite limits or diverge in absolute value. For each pair of sequences among the $P_j$ and separately among the $Q_j$, also take subsequences on which the ratio of absolute values converges in $[0,\infty]$.

Let $L$ consist of those $w$ for which both linear combinations remain bounded. It is a saturated subgroup of $\mathbb Z^m$, so its annihilator $H$ in $\mathbb T^m$ is a torus. For example, extend a basis of $L$ to a basis of $\mathbb Z^m$ by the integer normal form. In these coordinates $H$ is just a coordinate torus. Write $v_j$ for the integer vector of the restriction to $H$ of the $j$th circle coordinate.

The laws of $Px+Qt\bmod1$ under uniform area on the given rectangle have a weak limit along a further subsequence. This limit is invariant by $H$. Indeed its Fourier coefficients at $w\notin L$ vanish, since at least one of the two one-variable exponential integrals tends to zero. At $w\in L$, translation by $H$ does not affect the coefficient. Trigonometric approximation proves invariance.

We show (1) for $v_j$ with $b=2k$. Given a sublist, again retain one test per represented row and let $r$ be the rational rank of their restricted characters. Since (2) implies $a_i<1/R$, all $|P_j|\ge cR$. Among their $P_j$ form classes by ratios tending in absolute value to a positive finite number. There are at most $r$ classes. In fact, choosing one per class gives independent characters since in any nonzero integer combination of the selected $P_j$ the fastest growing term dominates all the others and diverges in magnitude. Such a relation cannot belong to $L$. Likewise there are at most $r$ classes among the divergent $Q_j$.

Build a bipartite multigraph with the $P$ classes on one side and the divergent $Q$ classes plus one extra vertex on the other. Each retained test gives an edge from its $P$ class to its $Q$ class, using the extra vertex for bounded $Q$. All bounded $Q$ are comparable because $|Q|\ge c$. The graph is a forest. Around a cycle, including a possible pair of parallel edges, the alternating product of the quantities $a_{i(j)}=Q_j/P_j$ would have magnitude converging to a positive finite number, since the factors pair up by class. This contradicts (2).

A forest with at most $2r+1$ vertices has at most $2r$ edges. Restoring all tests in the sublist multiplies the count by at most $k$, proving (1).

Choose $\rho'$ strictly between $\rho$ and $\delta_{2k}$. Put closed arcs of length $\rho'$ about the limiting centers, and write $U$ for the open region passing all these tests in $\mathbb T^m$. By Theorem 1, each coset of $H$ meets $U$, since translating the coset merely translates each forbidden arc. Hence the $H$-invariant limiting probability gives $U$ positive measure. Indeed the support of such a probability is a nonempty union of cosets. By weak convergence the lower limit of the probabilities of $U$ is positive. For sufficiently late examples the prescribed arcs are contained in the enlarged ones, contradicting vanishing passing area. $\square$

If the frequency restriction is removed, one can use a common frequency and a family of slightly overlapping arcs covering the circle. With all $a_i$ sufficiently small, the perturbations $t a_i$ then preserve coverage. The role of the lower bound on $|\lambda|a_i$ is to prevent this collapse. The area bound and the required separation in Theorem 3 depend on $n$. There is no inference here of a positive-measure host containing an infinite real pattern.


## 4. Infinitely many rows at full dimension

The frequency cutoffs in the next result may depend on the row, but are fixed before the frequencies and arcs are chosen. The parameter set can have full dimension even with one independent test of **fixed positive width** at every row.

**Theorem 4.** Suppose the sequence of real slopes $(a_i)_{i\ge1}$ has linearly independent squarefree products over $\mathbb Q$, including the empty product. Thus distinct finite subsets of indices give linearly independent numbers $\prod_{i\in S}a_i$. Fix $k\ge1$ and $0<\rho<\delta_{2k}$. There are finite numbers $L_i>0$ such that for all of the following choices the passing parameter set has Hausdorff dimension two.

* At row $i$ specify at most $k$ arbitrary real frequencies $\lambda$ of magnitude at least $L_i$, each with a separate closed forbidden arc $A$ of length at most $\rho$.
* Require $\lambda(x+t a_i)\bmod 1\notin A$ for every test, with $(x,t)\in[0,1]\times[1,2]$.

This applies to algebraically independent slopes and also to algebraic examples such as $a_i=1/\sqrt{p_i}$ for distinct primes $p_i$. For the latter assertion, in a field generated by finitely many such square roots, the products of distinct square roots form a basis and each independent sign change acts by a field automorphism. Induct on the number of primes. If a new prime had a square root in the old field, that root would be a simultaneous eigenvector of all the previous sign changes, hence a rational multiple of a single basis product, impossible by unique factorization. This proves the degree doubling and permits extending the sign changes, closing the induction. Taking reciprocals of the individual square roots just multiplies the products by nonzero rational factors.

### A rank calculation for diverging frequencies

Take any finite family of tests as in Theorem 4, with frequencies now varying in sequences diverging in absolute value. As in Theorem 3 pass to subsequences giving limits, finite or divergent in magnitude, for integer linear combinations of the $P$ and $Q$ vectors. Define the lattice $L$ of simultaneous boundedness, the torus $H$ and its restricted characters $v_j$ as before. We claim that (1) again holds with $b=2k$.

It suffices to consider one test per row. Suppose a minimal sublist of $m$ such tests has restricted rank $r<m/2$. Relabel its slopes $a_1,\ldots,a_m$, and let $B$ be a rational matrix whose rows form a basis of the relation space of these $m$ characters. Thus $B$ has $m-r$ rows. For any nonempty set $S$ of its columns,
$$
 \operatorname{rank} B_S
 = |S|-r+\operatorname{rank}\{v_i:i\notin S\}
 \ge |S|-r+(m-|S|)/2 > |S|/2 .
$$
The identity follows by projecting the relation space to $S$ and counting relations on the complement. The inequality follows from minimality.

Partition the columns of $B$ into two independent lists by Edmonds' theorem. The matrix
$$
 \begin{pmatrix}
 B \\ B\,\operatorname{diag}(a_1,\ldots,a_m)
 \end{pmatrix}
$$
has full column rank over $\mathbb R$. Indeed select rows in the top and bottom blocks witnessing independence of the two respective column lists. In the determinant of this square minor, expansion by the bottom rows gives a rational combination of distinct squarefree products. The coefficient belonging to the second list is a nonzero signed product of minors. Thus the determinant is nonzero. On multiplying this fixed matrix by the column of varying frequencies one gets a bounded vector by the definition of $L$, since rational relations can be cleared of denominators. This contradicts divergence and proves the claim.

### Local averages and energies

Put $D=(0,1)\times(1,2)$. For this same family of diverging frequencies, let $U$ be the complement of a product-coordinate deletion in $\mathbb T^m$ given by a forbidden closed arc of length less than $\delta_{2k}$ in each coordinate. Here $m$ denotes the total number of tests in this family. Every coset of $H$ intersects $U$ by the rank calculation and Theorem 1. Compactness gives a continuous function $\phi:\mathbb T^m\to[0,1]$ supported inside $U$ with
$$
 \int_H\phi(y+h)\,dh\ge \tau>0\qquad(y\in\mathbb T^m)
$$
for normalized Haar measure $dh$. To see this, use finitely many translates by $H$ of a smaller open region with closure in $U$ covering the torus, then take a cutoff equal to one on the smaller region and integrate the covering inequality. Such a smaller region exists by slightly enlarging the forbidden arcs before using Theorem 1.

Write $Z_l(x,t)=P^{(l)}x+Q^{(l)}t\bmod1$ at sequence index $l$. After passing to a subsequence the functions $\phi(Z_l)$ converge weak-* in $L^\infty(D)$ to some $w$ with $\tau\le w\le1$ almost everywhere. Indeed replacing $\phi$ by its $H$-average does not change the weak-* limit. For characters trivial on $H$ the functions are unchanged. For each other character the integrals against $L^1(D)$ functions tend to zero by the Riemann–Lebesgue lemma, and uniform trigonometric approximation suffices.

Consequently for any bounded probability density $f$ compactly supported in $D$, there are uniformly bounded probability densities supported in $\operatorname{supp} f\cap Z_l^{-1}(U)$ converging weakly as measures to $f\,dx\,dt$. Take $f\phi(Z_l)/w$ and normalize, with normalizing integrals tending to one. These densities are used for sufficiently late indices only.

For $0<s<2$ the energies
$$
 I_s(\nu)=\iint |y-z|^{-s}\,d\nu(y)\,d\nu(z)
$$
of these probabilities converge to the energy of the original law. For a common density bound $C$ the part at distance below $h$ is bounded by $2\pi C h^{2-s}/(2-s)$, and the truncated kernel is bounded continuous.

### Choosing all thresholds

Fix $\rho<\rho_1<\rho_2<\delta_{2k}$ and $s_j=2-1/j$. We choose thresholds $L_i$ and finite energy bounds $C_i$ inductively. For the first $n$ rows with all allowed tests of widths at most $\rho_1$, require a bounded probability density compactly supported in $D$ passing all tests throughout its support, with $I_{s_j}<C_j$ for $1\le j\le n$. This requirement is empty of test and energy constraints at stage zero.

Given stage $n-1$, suppose no choice is possible at stage $n$. Take failed examples trying $L_n=C_n=l\to\infty$, keeping the earlier constants fixed. Pass to subsequences fixing the test counts, converging arc centers and widths, and splitting the frequencies into convergent finite ones and ones diverging in magnitude. The finite limits can occur only at earlier rows and obey their thresholds. By induction there is a bounded density $f$ satisfying those limiting finite tests on a compact support, with the previous strict energy bounds. The same support passes those tests for all sufficiently late examples by compactness and the closed forbidden arcs.

For the diverging family take the fixed arcs of length $\rho_2$ at the limiting centers, which contain the corresponding example arcs eventually. Use the preceding local averages to approximate $f$ by densities passing these tests too. If there are no diverging frequencies, just use $f$. The previous strict energy bounds persist by convergence. The new energy stays bounded, hence is less than $l$ eventually. This is a contradiction.

Finally take any prescribed infinite test family of widths at most $\rho$ and apply the finite stages with each arc enlarged concentrically to width $\rho_1$. Take a weak subsequential limit of the passing probabilities on the closed rectangle. Its support avoids all the original closed arcs, because for each test it avoids the interior of the larger one. By lower semicontinuity of energy it has finite $s_j$-energy for every $j$. This forces its support to have dimension two. Indeed at each exponent the potential $\int |y-z|^{-s_j}\,d\nu(z)$ is bounded on a subset of positive measure, giving a constant times $r^{s_j}$ as a ball mass bound for the restricted measure. This proves Theorem 4. $\square$

### A contrast for rational slopes

No such conclusion can hold for all sequences. With $a_i=1/i$, for any positive arc width $\rho<1$ and any thresholds $L_i$, take a large finite number $n$ of rows and set $\lambda_i=iR$ with $R$ large enough for the thresholds. The phases are $i u+v$ on the torus with $u=Rx$, $v=Rt$. Independent uniform centers of arcs of width $\rho/2$ miss a fixed torus pair in every row with probability $(1-\rho/2)^n$. A mesh of step at most $\rho/(8(n+1))$ needs only $O_\rho(n^2)$ points, so some choice covers the mesh. Doubling the widths covers the entire torus by the Lipschitz bound $i+1$ in maximum distance. This violates the conclusion with just one test per row.

The examples here concern *assigned* tests at each row. They do not transfer to an arbitrary common host of positive measure, and the squarefree-product hypothesis does not address rational sequences with very rapid decay.


## 5. A subsequence theorem without arithmetic assumptions

A change to the rank argument gives the following result even if **all slopes are rational**.

**Theorem 5.** Fix $k\ge1$. Every sequence of distinct real numbers has an infinite subsequence $(a_i)$ for which the conclusion of Theorem 4 holds whenever $0<\rho<\delta_{3k}/2$. The subsequence is chosen before the frequency thresholds. In addition, for any finite set of rows on this subsequence, with nonzero frequencies of arbitrary magnitude, a pair $(x,t)\in\mathbb R^2$ passes every test. In this last assertion the pair is unrestricted in size.

The point of the subsequence selection is to treat all frequencies at once. Direct rational rank need not be large. For instance, with rational frequencies and slopes the vectors $(\lambda,\lambda a_i)$ have rational rank at most two regardless of the number of rows.

### A property of finite slope lists

For a finite list $A$ of slopes, impose the following conditions on integer characters, identified with their vectors in $V=\mathbb Q^d$. Every character is nonzero. There are distinguished groups, at most one for each member $a$ of $A$, with at most $k$ characters in each group. In addition there may be any finite number of extra groups of at most $k$ characters each. Ignore empty groups.

1. There are real linear functionals $U,W$ on $V_\mathbb R$ such that for every distinguished character $v$ at slope $a$,
   $$
   U(v)\ne0,\qquad W(v)=a\,U(v).
   $$
   Let $R\subset V_\mathbb R\oplus V_\mathbb R$ be the span of $(-av,v)$ from all the distinguished characters.
2. For **every** choice of one representative $w$ per extra group, one can select one vector in each plane
   $$
      \{(s w,t w):s,t\in\mathbb R\}
   $$
   so that the selected vectors are independent modulo $R$.

Both conditions are inherited on deleting any characters or groups. For condition 2, extend a choice of representatives to the discarded groups, and observe that discarding distinguished tests can only shrink $R$.

Write $\mathcal P(A,p)$ for the assertion that every such list on every torus admits simultaneous escape from arbitrary closed arcs, one per character, of lengths less than $p$. It suffices to consider the rational span of the character list in checking the two conditions. Linear functionals extend from subspaces, and linear independence modulo $R$ is unchanged when the ambient space is enlarged.

First $\mathcal P(\varnothing,\delta_{3k})$ holds. Indeed in any sublist of rank $r$ at most $2r$ extra groups are represented, by condition 2 in a direct sum of two copies of the span. Thus Theorem 1 applies.

For $p\le\delta_{3k}$, if $\mathcal P(A,p)$ fails, it fails with **at most $3k|A|$ characters**. Among the characters of a failed example choose a sublist $D$ maximizing
$$
 |D|-3k\,r(D),
$$
where $r$ denotes rational rank. The maximum is positive by Theorem 1. Put $r=r(D)$. Counting the extra groups as above gives
$$
 3kr<|D|\le k|A|+2kr,
$$
so $r<|A|$ and the asserted size bound follows. This sublist alone must fail. Otherwise fix any point passing it. The connected subgroup annihilated by the rational span of $D$ is a torus, and on restriction to it the remaining characters have ranks $r(D\cup J)-r(D)$ for sublists $J$. This follows by completing a basis of the saturated lattice of integer vectors in that span to an integer basis. Maximality gives
$$
 |J|\le3k\big(r(D\cup J)-r(D)\big).
$$
Thus Theorem 1 on the subgroup, with the forbidden arcs translated by the values at the fixed point, would give simultaneous escape.

### Adding a new slope

We claim that if $\mathcal P(A,p)$ holds and $0<p'<p\le\delta_{3k}$, then $\mathcal P(A\cup\{b\},p')$ holds for all but finitely many real $b$.

Otherwise take distinct $b_l$ outside $A$ with failed examples of uniformly bounded size by the preceding argument. Pass to subsequences fixing the number $m$ of characters, their group assignments and all representative labels, and making the arc centers and lengths converge. In particular the new slope has a nonempty group, since otherwise there was already a contradiction.

Map each example's torus into $\mathbb T^m$ by its characters. Pass to a subsequence on which each integer relation among the characters eventually holds or eventually fails. The lattice $L$ of eventual relations is saturated, and the image Haar probabilities converge weakly to Haar probability on its annihilator $H$, by considering each Fourier coefficient. Put $V=\mathbb Q^m/\operatorname{span}_{\mathbb Q} L$. The images $v_j$ of the coordinate vectors in $V$ identify with the restricted characters on $H$ in rational coordinates, by the integer normal form.

For every sufficiently late $l$ there is a linear map from $V$ onto the rational span of that example's characters taking each $v_j$ to the corresponding character. Indeed a finite basis of $L$ consists of relations simultaneously true there. In particular all $v_j$ are nonzero. For each such $l$, conditions 1 and 2 hold on $V$ with distinguished slopes $A\cup\{b_l\}$. Pull back the functionals for condition 1. For condition 2, use the same coefficients $s,t$ as in the example, since a dependence modulo the distinguished span in $V$ would project to a dependence in the example.

Now let $R$ use **only** the distinguished characters for $A$. For each vector $v$ in the new group, at most one real $b$ can satisfy $(-bv,v)\in R$. Otherwise $(v,0)\in R$ by subtraction. A functional pair from condition 1 for any late example annihilates $R$ but evaluates nontrivially on $(v,0)$, a contradiction. Choose a late index $l$ avoiding all those exceptions. We may treat the entire new group as an extra group. For any representative $v$ of it select $(-b_l v,v)$, nonzero modulo $R$. For all other extra groups use condition 2 modulo the larger distinguished span that includes the new group. These choices together are independent modulo $R$.

Consequently $\mathcal P(A,p)$ gives simultaneous escape on $H$ from the limiting arcs, even if enlarged to a common length strictly between $p'$ and $p$. Their passing region is relatively open in $H$ and has positive Haar measure there. The corresponding open region in $\mathbb T^m$ therefore has positive mass eventually in the example laws by weak convergence. This contradicts failure since the enlarged arcs contain the example arcs eventually. This proves the claim.

Starting from the empty list, add successive members of the given sequence in increasing index order, using widths decreasing strictly from $\delta_{3k}$ to $\delta_{3k}/2$. The finite exception claim permits every step. The resulting subsequence satisfies $\mathcal P(A,\delta_{3k}/2)$ for every finite sublist $A$.

### Applying the finite property

For the assertion with unrestricted $(x,t)$ and finitely many tests, take the closure of their joint phase image in $\mathbb T^m$. It is the torus with relation lattice
$$
 L=\{w\in\mathbb Z^m:w\cdot P=w\cdot Q=0\},
$$
where $P_j=\lambda_j$ and $Q_j=\lambda_j a_{i(j)}$. Indeed averaging over expanding squares gives convergence to its Haar law by the Fourier argument of Theorem 3. The coordinates $P,Q$ define linear functionals on the rational character space $\mathbb Q^m/\operatorname{span}_{\mathbb Q} L$ with exactly the required distinguished slopes. There are no extra groups. Apply the finite property on the torus and use density in the open passing region.

For the dimension assertion repeat the energy argument of Theorem 4 using $\rho<\rho_1<\rho_2<\delta_{3k}/2$. Only the justification for escape on the limiting torus of the diverging tests needs to change. Its lattice $L$ now consists of relations giving **bounded** linear combinations of $P,Q$. Take a finite matrix $B$ whose rows form a basis of $L$. Put $D_a=\operatorname{diag}(a_{i(j)})$. The linear map
$$
 P\longmapsto(BP,B D_a P)
$$
is fixed along this subsequence of examples and its values are bounded. Orthogonal projection to its kernel changes the vectors $P$ by bounded amounts, since the map has a bounded inverse on the orthogonal complement onto its image. At a sufficiently late index the projected $P'$ has no zero entries because all the frequencies diverge. The functionals given by $P'$ and $D_aP'$ descend to the rational character space of the limiting torus and verify condition 1. Thus escape holds by the finite property, also on all translated cosets by adjusting the arcs. This supplies the local averages in Theorem 4 and finishes the proof. $\square$


## 6. Local and quantitative strengthening

The thresholds can be arranged in a different order. Assume a sequence of distinct slopes $b_j$ is supplied **with** positive lower bounds $M_j\to\infty$, growing as slowly as desired. Let $K\subset\mathbb R^2$ be any compact set of positive area. Let $g$ be a Hausdorff gauge with $g(r)/r^2\to\infty$ as $r\downarrow0$.

**Theorem 6.** For any $k\ge1$ and $0<\rho<\delta_{3k}/2$ there is a subsequence of the given pairs $(b_j,M_j)$ such that the tests of Theorem 4 at the selected rows, using their **supplied** lower bounds and arc widths at most $\rho$, leave a set in $K$ of dimension two and infinite Hausdorff $g$-measure. The subsequence is independent of the subsequent choices of frequencies and arcs.

In particular if $b_j\to0$ through nonzero values, one can require only $|\lambda b_j|\ge c$ for any fixed $c>0$ by taking $M_j=c/|b_j|$. Even the lower bounds $M_j=\log(2+1/|b_j|)$ are permissible. One may impose a positive-area restriction on the base and scale through $K$ before selecting the subsequence.

**Proof.** Suppose the earlier selected slopes form a list $A$ with $\mathcal P(A,p)$ for some $p>\delta_{3k}/2$. Try appending one new group with **varying** slope and frequencies tending to infinity in magnitude. As before some earlier frequencies may diverge as well. In the limiting torus $H$ for all diverging tests we can use the earlier distinguished slopes together with the new group as a single extra group. Indeed for a relation basis $B$ of the lattice of bounded combinations, both $BP$ and $BQ$ remain bounded, with $P$ the frequency vector and $Q$ the vector of frequencies times their respective slopes. Project $P,Q$ individually to $\ker B$ with bounded error. They now give functionals $U_l,W_l$ on the rational character space of $H$.

The constraints on the earlier distinguished characters have fixed coefficients. Their errors are bounded, since the corresponding slopes are fixed. Thus projecting the pair of functionals onto the annihilator of the earlier distinguished span $R$ changes them again by bounded amounts. All $U_l$ evaluations on the test characters still diverge in magnitude. For a sufficiently late index, condition 1 in Section 5 holds, and each new character $v$ has $(v,0)\notin R$. This supplies condition 2 for the single extra group. No boundedness of the new slopes is required. Thus the local averages argument works with this varying final group. For densities supported in $K$ use weak-* limits on any bounded open rectangle containing $K$, retaining support in $K$ by multiplying the original densities by the same cutoffs.

To incorporate a gauge, take a continuous increasing function $h$ on positive radii, zero in the limit at zero, with
$$
 h(r)/r^2\longrightarrow\infty,\qquad h(r)/g(r)\longrightarrow0,
 \qquad h(r)=O_s(r^s)\quad(0<s<2).
$$
For example put $m(r)=\inf_{0<u\le r} g(u)/u^2$ and, for sufficiently small $r$, take
$$
 h(r)=\int_0^r 2u\min\{\sqrt{m(u)},\log(1/u)\}\,du .
$$
For $0<u\le r$ we have $m(u)\le g(r)/u^2$ by monotonicity of $g$, and integration gives $h(r)\le 2r\sqrt{g(r)}$. The other assertions follow from the logarithmic bound and divergence of both factors in the minimum. Extend $h$ continuously and increasingly to larger radii.

For probabilities supported in $K$ define
$$
 J(\mu)=\sup_{z\in\mathbb R^2,\ 0<r\le1}
             \mu(\overline B(z,r))/h(r).
$$
This quantity is continuous under weak convergence with a common finite density bound. Small radii contribute uniformly little by the choice of $h$. On any remaining compact interval of radii bounded away from zero, one may restrict the centers to a compact neighborhood of $K$. Convergence of ball masses is uniform there, by passing to convergent subsequences of centers and radii and sandwiching between slightly smaller and larger balls, whose boundaries have limit measure zero.

Choose $C$ strictly larger than $J$ of normalized area on $K$. Choose widths $\rho<\rho_1<\rho_2<\delta_{3k}/2$. As in Section 4, require at each finite stage a bounded probability density supported in $K$ passing all tests of widths at most $\rho_1$ with the given thresholds, and with $J<C$. At the next stage all sufficiently late candidates from the supplied sequence permit the extension. Otherwise take a failing sequence of candidates, split the tests into convergent finite and diverging families as before, and use the local averages for the diverging family with widths $\rho_2$. The resulting bounded densities approximating an earlier passing density have a common bound and retain the strict inequality on $J$, a contradiction. Simultaneously retain $\mathcal P$ for the longer slope list with the next smaller width as in Section 5, which excludes at most finitely many choices.

For any infinite assignment, pass to a weak limit as in Section 4, enlarging each test to width $\rho_1$ beforehand. The limit is supported on the passing set and satisfies $\mu(B(z,r))\le C h(r)$ for open balls, by weak convergence. Every sufficiently fine cover of its support therefore has total $h$-cost bounded below by a positive constant, by enclosing each set in a ball with radius arbitrarily close to its diameter. The relations between $h$, $g$ and the powers $r^s$ give the assertion. $\square$

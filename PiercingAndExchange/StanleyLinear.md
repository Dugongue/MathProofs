# A linear ground-set bound for Stanley's conjecture one step below paving

**Theorem.** Let $M$ be a finite matroid of rank $r\ge3$ on $n\ge64r$ elements. If every set of size at most $r-2$ is independent, the independence $h$-vector of $M$ is a pure O-sequence.

There is no restriction on the cogirth, the size of the largest flat or representability. The bound is sufficient and no optimality is asserted. This is a partial result on [Stanley's conjecture](https://math.mit.edu/~rstan/pubs/pubfiles/34.pdf) (“Stanley Conjecture on Matroid h-Vectors as Pure O-Sequences” on the [ProofAtlas Top 500](https://www.proofatlas.ai/open-problems/)). It leaves unrestricted matroids open.

For paving matroids see [Merino, Noble, Ramírez-Ibáñez and Villarroel](https://arxiv.org/abs/1008.2031). The hypothesis here allows circuits of size $r-1$. For recent results in fixed rank and for constructions with compatible families of monomials see [Peng and Wu](https://hexagonmath.org/2612.01255v1) and [Oh](https://arxiv.org/abs/2609.17446). We use the method of [Cinna Davis's project on dense flats](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/), in particular its [transfer across a flat](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/flat/). The rank-two transfer argument is included below. In that argument the exponent in an independence polynomial must stay fixed as the rank varies. A two-layer shadow bound gives this uniformity for the minors encountered here. Outside the dense-flat case, all sufficiently large hyperplanes share one common flat when there is more than one such hyperplane. We use this to count extensions of independent sets rather than assume a uniform lower bound on their numbers of extensions.

## 1. Two final layers

For a rank-$q$ matroid $P$ on $m$ elements write $f_i(P)$ for its numbers of independent sets. Put

$$
 H_P(t)=(1-t)^q\sum_i f_i(P)\left(\frac t{1-t}\right)^i.
$$

Its coefficients $h_i(P)$ are nonnegative. Indeed a loop can be removed, a coloop can be contracted without changing the polynomial, and at any other element $e$ the polynomial is $H_{P\setminus e}+tH_{P/e}$ by splitting the sum. A pure O-sequence counts monomials by degree in a divisor-closed family in which every maximal member has the same degree. We allow trailing zeros.

Let $B_j(v)=\binom{v+j-1}{j}$ count degree-$j$ monomials on $v$ variables, with $B_0(v)=1$. In a fixed degree order these monomials by comparing the sorted lists of indices from right to left, smaller first. We call this colex order.

**Lemma 1.** Suppose $q\ge2$, all sets of size $q-2$ are independent, $b\ge q$ and $V=m-b\ge1$. Let $g_i$ be the coefficients through degree $q$ of $(1-t)^{b-q}H_P(t)$. If they are nonnegative, the first $g_i$ monomials of degree $i$ in colex order on $V$ variables together form a divisor-closed family.

*Proof.* Put $j=q-1$, and let $a,D$ count dependent $j$-sets and $q$-sets. With unrestricted subsets the generating series is $(1-t)^{-V}$. Therefore

$$
 g_i=B_i(V)\quad(i<j),\qquad g_j=B_j(V)-a,\qquad
 g_q=B_q(V)-D+(b-j)a.
$$

Group the dependent $j$-sets by their closures $F$, flats of rank $j-1$. In a flat of size $s$ the number of such sets is $a_F=\binom{s}{j}=B_j(u)$ with $u=s-j+1$. The number of $q$-sets containing at least one of them is

$$
 D_F=\binom{s}{q}+(m-s)a_F.
$$

If two distinct dependent $j$-sets occur in one $q$-set, their intersection is an independent $(j-1)$-set and spans both. Hence $\sum_F D_F\le D$. Also $u\le V$ for each contributing flat since $a_F\le a\le B_j(V)$.

Let $A$ be the first $a$ degree-$j$ monomials. Count the degree-$q$ multiples of members of $A$ by deleting the largest index of each multiple. This gives its earliest divisor of degree $j$, hence a member of $A$. A word $w\in A$ contributes $V+1-\max(w)$, a nonincreasing quantity along the list. The prefix of length $a_F$ has contribution

$$
 B_q(u)+(V-u)B_j(u)=D_F-(b-j)a_F.
$$

Partition $A$ into consecutive portions of lengths $a_F$. Each contributes at most as much as a prefix of its length. Thus at most $D-(b-j)a$ monomials are excluded upstairs. We may delete $A$ and keep any $g_q$ of the remaining monomials. This gives an order ideal. The standard Macaulay compression theorem for monomials gives an order ideal with the same counts consisting of the initial colex segments. $\square$

We will need the following direct covering version when $P=M$ and $b=r$. Put $d=r-1$, $N=n-r$. Let $a$ be the number of dependent $d$-sets. Suppose

$$
 a\le B_d(N-k)\quad \text{for an integer }1\le k\le N.
$$

Then it suffices for purity that

$$
 h_r(M)\ \ge\ \frac1k\sum_{i=0}^{k-1} B_d(N-i)-a. \tag{1}
$$

Indeed in the proof of Lemma 1 no deleted word involves any of the last $k$ variables. Every degree-$(d-1)$ word extends by one of them, and for each retained degree-$d$ word all its products by these variables are admissible upstairs. Give the last $k$ variables distinct residues modulo $k$, the others zero. The sum of the residues with multiplicities partitions the admissible degree-$r$ monomials involving a last variable into $k$ classes each covering every retained word. Exactly $ka$ words involving a last variable fail admissibility since each such failure has a unique last variable of multiplicity one. Thus the mean class size is

$$
 \frac{B_r(N)-B_r(N-k)}k-a,
$$

which equals the expression in (1). Take a smallest class and enlarge to $h_r(M)$ admissible words using Lemma 1's shadow bound. Their divisors have exactly the required counts.


## 2. Counting extensions away from a dense flat

A coloop can be contracted, giving a paving matroid to which the theorem of Merino and coauthors applies. Assume henceforth there are no coloops. Write $c$ for the smallest size of a hyperplane complement, so $c\ge2$. Let $m$ be the largest size of a rank-$(d-1)$ flat and $L=n-m$.

For this section assume one of the following alternatives.

* $d<8$ and $m<n/2$,
* $d\ge8$ and $Ld/n>3$.

In a restriction of rank at least $d$ to $h$ elements, let its largest rank-$(d-1)$ flat have size $h-u$. The proportion of dependent $d$-sets is at most

$$
 \min\left(1-\frac uh,\ \exp(-du/h)+\frac{u}{h-d+1}\right). \tag{2}
$$

Indeed the first $d-1$ draws without replacement span a flat of this rank, so at most $h-u-(d-1)$ of the remaining points cause dependence. For the second estimate first count samples contained in the largest flat. For samples whose first $d-1$ points span a different flat, this flat meets the largest one in at most $d-2$ elements. After the first draws at most $u$ further choices remain within it.

Apply (2) to $M$, and also to its restriction to a largest hyperplane when $c<4r$ and $cd/n\le2$. For these applications $h\ge15n/16$, and the proportion is at most $2/3$. In fact if $d<8$ then $h-u\le m<n/2$. Otherwise $du/h\ge1$ since $u\ge L-(n-h)$. When $u/h\ge1/3$ the first bound applies. On $[1/d,1/3]$ the convex function $x\mapsto e^{-dx}+(60/59)x$ dominates the second bound at $x=u/h$, and is less than $2/3$ at both endpoints.

In particular $a\le B_d(N-4)=\binom{n-6}d$, because a random $d$-set avoids six fixed points with probability at least $1-6d/n$. Thus by (1) with $k=4$ it will suffice to show

$$
 h_r(M)\ge h_d(M)-B_{d-1}(N). \tag{3}
$$

Indeed the saving from averaging the four terms instead of taking $B_d(N)$ is at least $\tfrac32 B_{d-1}(N-2)> B_{d-1}(N)$, using the ratio bound $1-2(d-1)/(n-2)$.

### Small complements

Suppose $c<4r$ and $cd/n\le2$. Write $P$ for the restriction to a largest hyperplane $H$, with $h=n-c$ and $a_H$ dependent $d$-sets. Then

$$
 h_d(P)=\binom{h-1}d-a_H\ge (1-d/h-2/3)\binom hd
 \ge \tfrac3{10}\binom hd.
$$

Split the independent-set sum according to the set $T$ chosen outside $H$. When $T$ is nonempty and independent, $H\cup T$ spans. Thus

$$
 H_M=(1-t)H_P+\sum_{T\ne\varnothing}t^{|T|} H_{(M/T)|H},
$$

the sum ranging over independent sets outside $H$. Each singleton contributes $tH_P$. Nonnegativity and $a_H\le a$ now give

$$
 h_r(M)\ge(c-1)h_d(P),\qquad
 h_d(M)-h_d(P)\le B_d(N)-B_d(N-c+1)\le(c-1) B_{d-1}(N).
$$

For $c=2$ this proves (3). For $c\ge3$ we even have $(c-2)h_d(P)\ge(c-1)B_{d-1}(N)$, as follows. We have $B_{d-1}(N)\le(d/n)\binom nd$. For $c=3$ use $\binom hd/\binom nd\ge1-3d/n$. For $c\ge4$ the ratio is at least $1-cd/n>1-7/16$ when $d<8$ (use $c<4r$). When $d\ge8$ it is at least

$$
 (1-c/(n-d+1))^d\ge(1-128/(63d))^d
 \ge(1-16/63)^8>9/100.
$$

Now $(3/10)(9/100)>3/(2\cdot64)$, as required.

### Larger complements

We will prove $f_r(M)\ge2f_d(M)$. This gives $h_r(M)\ge h_d(M)$ since

$$
 h_r(M)-h_d(M)=\sum_{i=0}^r (-1)^{r-i}(r-i+1)f_i(M),
$$

and the part through $i=d-1$ is nonnegative by pairing consecutive terms from the right, using $f_i=\binom ni$ there. If $c\ge4r$, every independent $d$-set has at least $4r$ extensions, and each basis is counted $r$ times. The remaining case has $c<4r$ and $x=cd/n>2$, so $d>32$.

Call a hyperplane large if its complement has size less than $5r$. At least one exists. We show that more than $2/5$ of all $d$-sets are independent and span a hyperplane which is not large.

If there is a unique large hyperplane, a random $d$-set lies in it with probability at most $e^{-x}$. A dependent set outside this event spans a rank-$(d-1)$ flat meeting the hyperplane in at most $d-2$ elements. Conditioning on the first $d-1$ draws as in (2), this adds probability at most $5r/(n-d+1)$.

If there are at least two large hyperplanes, all contain the same rank-$(d-1)$ flat $F$. Indeed any pair meets in more than $n-10r$ points, hence in rank exactly $d-1$. Any triple meets in more than $n-15r$ points and still has this rank, so the pair intersections agree. The hyperplanes through $F$ have the form $F\cup E_i$, where the $E_i$ partition the complement of $F$ into parallel classes in $M/F$. Put $p_i=|E_i|$, with $p_1$ largest. Then $\sum_{i>1}p_i=c$ since a largest hyperplane contains $F$. A random $d$-set lies in some $F\cup E_i$ with probability at most

$$
 e^{-x}+\sum_{i>1}\frac{dp_i}{n}e^{-(d-1)c/(n-1)}
 \le e^{-x}+x e^{-(1-1/d)x}
 \le e^{-2}+2e^{-31/16}<0.425 .
$$

The first term covers $F\cup E_1$. For each other class we designate a position hitting that class and require all remaining draws to avoid at least $c$ elements. The final inequality uses monotonicity for $x\ge2$. A dependent set outside this event spans a rank-$(d-1)$ flat different from $F$, hence meeting $F$ in at most $d-2$ points. This costs at most $10r/(n-d+1)\le10/63$ more probability.

Both cases prove the asserted fraction. Each such set has at least $5r$ extensions, so $rf_r(M)\ge 2r\binom nd$, finishing (3).


## 3. Nested monomial families over a dense flat

The remaining case has either $d<8$, $m\ge n/2$, or $d\ge8$, $Ld/n\le3$. Take a rank-$(r-2)$ flat $F$ of size $m$. Its restriction is uniform. Let $E$ be the other $L$ elements and $Q=M/F$ the loopless rank-two matroid on $E$, with rank function $\rho$. It has no coloops because any coloop there would be a coloop of $M$.

For $J\subseteq E$ independent in $M$ write $j=|J|$. Set

$$
 P_J=(M/J)|F,\qquad q_J=r-2+\rho(J)-j=\operatorname{rk}(P_J).
$$

We will realize the counts through degree $q_J$ of $(1-t)^{r-q_J}H_{P_J}$ by the colex initial segments $U_J$ on $V=m-r$ variables. In particular the alphabet is fixed as $J$ changes.

We first prove a stronger positivity statement. For $W$ independent in $P_J$ write $P'=P_J/W$ on the remaining $m'=m-|W|$ elements, $p=q_J-|W|$, $b=r-|W|$ and $w=b-p$. We have $2\le w=2+j-\rho(J)\le L$, since $J$ can be extended to span $Q$ by adding $2-\rho(J)$ points. Also $m'-b=V$.

Every proper flat of $P'$ has at most $r-3$ elements, since any $r-2$ elements of $F$ spanned $F$ originally. Every set of size at most $p-2$ is independent by the hypothesis on $M$, since $p-2+j+|W|\le r-2$. For $i=p$ or $p-1$ with $i>0$, at most a fraction $2r/(m-r)$ of the $i$-sets are dependent. Reveal the points in order. Only the final two draws can first create dependence, each with conditional probability at most $r/(m-r)$ by the proper-flat bound.

In these degrees

$$
 \frac{B_i(V)}{\binom{m'}i}
 =\prod_{\ell=0}^{i-1}\left(1-\frac{b+1-i}{m'-\ell}\right)
 \ge\exp\left(-\frac{(w+2)(r-w)}{m-r}\right)
 >\frac{2r}{m-r}. \tag{4}
$$

Indeed $\log(1-y)\ge-y/(1-y)$ and $m'-\ell-(b+1-i)\ge m-r$. The following estimates verify the strict bound.

* For $d<8$, $m-r\ge31r$ and $(w+2)(r-w)\le(r+2)^2/4$.
* For $d\ge8$ and $L\le d/2$, $m-r\ge125n/128$. The numerator is at most $(L+2)d\le(3+2/64)n$, so the exponential exceeds $e^{-3.2}>2/62$.
* For $d\ge8$ and $L>d/2$, we have $d^2<6n$, $m-r\ge39n/64$, and $(w+2)(r-w)\le(d+3)^2/4<1.54n$. Hence the exponential exceeds $e^{-2.6}>2/39$.

Thus $(1-t)^{b-p}H_{P'}$ has nonnegative coefficients through $p$, by the formulas of Lemma 1. For $p=1$ only the number of loops is subtracted from $V$ in degree one, and for $p=0$ the constant term suffices. In particular taking $W=\varnothing$ gives the required order ideals $U_J$ by Lemma 1 and the immediate rank-zero and rank-one cases.

The nesting step follows the dense-flat construction of Davis. If $e\in E\setminus J$ raises $\rho$, then $J+e$ is independent and $P_{J+e}=P_J$ since $e$ lies outside the closure of $F\cup J$. Otherwise, if $J+e$ is independent, $q_{J+e}=q_J-1$. The independent sets of $P_J$ lost on passing to $P_{J+e}$ contain a unique $W\subseteq F$ for which $W+e$ is a circuit of $M/J$, by the fundamental circuit property. With $u=t/(1-t)$ the difference of the two series defining the counts equals

$$
 (1-t)^{r-q_J}H_{P_J}-(1-t)^{r-q_{J+e}}H_{P_{J+e}}
 =\sum_W t^{|W|}(1-t)^{r-|W|}
       \sum_{I\text{ independent in }P_J/W}u^{|I|}.
$$

Every summand has nonnegative coefficients through degree $q_J$ by (4) and the argument just given. Thus $U_{J+e}\subseteq U_J$ by colex order, with equality on rank-increasing additions in $Q$.


## 4. Rank-two transfer and purity

Here we supply the required rank-two case of [Davis's transfer argument](https://itsdavis.com/solved-conjectures/results/stanley-pure-o-sequence/flat/), with a direct filtration by monomial supports to justify regularity.

For $v\in U_\varnothing$ of degree $i$ let $B=r-2-i$ and

$$
 \Delta_v=\{J\subseteq E:J\text{ independent in }M,\ v\in U_J\}.
$$

This is a simplicial complex closed under adjoining any point raising $\rho$. Write $T_k$ for truncation through degree $k$. Then

$$
 \begin{aligned}
 H_M&=\sum_{v\in U_\varnothing}t^{\deg v}W_v,\\
 W_v&=\sum_{J\in\Delta_v}(1-t)^{2-\rho(J)}
     T_{B+\rho(J)}\left(\frac{u^{|J|}}{(1-t)^{2-\rho(J)}}\right).
 \end{aligned} \tag{5}
$$

To see this, the contribution of a fixed $J$ is $t^j(1-t)^{2-\rho(J)} H_{P_J}$. Recover $H_{P_J}$ by dividing the enumerator of $U_J$ by $(1-t)^{r-q_J}$ and truncating at $q_J$. As $r-q_J=j+2-\rho(J)$ and $j+q_J-i=B+\rho(J)$ this gives (5).

### Auxiliary monomials

Let $\Delta$ be any complex on $E$ containing the empty face and closed under rank-increasing additions in $Q$. We construct a possibly infinite order ideal $A(\Delta)$, nested under inclusion of complexes. Let $E_1,\ldots,E_p$ be the parallel classes of $Q$. Over the rationals take the face ring of $\Delta$
$R_\Delta=\mathbb Q[x_e:e\in E]/(x_J:J\notin\Delta)$, where $x_J=\prod_{e\in J}x_e$. By grouping by support its Hilbert series is $\sum_{J\in\Delta}u^{|J|}$.

In each class retain all but one variable as $X_i$ and replace the remaining variable by the sum $\ell_i$ of all variables in that class. Quotient by two linear combinations of the $\ell_i$ whose coefficient matrix has every pair of columns independent, for instance columns $(1,i)^\top$. Use $Z$ for $p-2$ remaining independent sum coordinates, so that each $\ell_i$ becomes linear in $Z$. All these choices are common to every $\Delta$. Let $A(\Delta)$ consist of the standard monomials of this quotient in the $X_i$ and $Z$. Within a degree use larger total $X$-degree for the leading term, breaking ties by fixed lexicographic order. Thus a monomial is standard exactly when it lies outside the span of strictly smaller monomials of that degree in the quotient. These monomials form a basis by elimination. They are divisor-closed by multiplication of relations, and passing to a subcomplex can only remove standard monomials.

We give a filtration proof that quotienting multiplies the Hilbert series by $(1-t)^2$. The same proof applies upon restriction to any one or two classes, killing all sums in the restriction, with multiplier $(1-t)$ per class.

For a face $J$ let $C$ be the union of the circuits of $Q$ contained in $J$. Then $J\setminus C$ consists of the coloops of $Q|J$. Thus the supports with given $C$ are exactly $C\cup D$ for $D$ independent in $Q/C$. Indeed such $D$ can be adjoined by successive rank increases, and in the other direction all its members are coloops in the restriction. Order these groups of supports by reverse inclusion of $C$, larger first, extending arbitrarily to a total order. Each initial union spans a submodule since a circuit already present persists under support enlargement.

Further divide the independent sets of $Q/C$ by their earliest containing basis in a fixed basis order. In rank zero or one the resulting groups are intervals $[D_0,D_1]$ in the subset order, with $D_1$ a basis. In rank two, order the edges of the complete multipartite graph on nonloops so that each edge after the first meets an earlier edge. This is possible by connectedness. The first edge gets all its subsets. A later edge gets itself and at most one new vertex. These are again intervals. Place later basis groups first within each $C$ to preserve the submodule property, since enlarging a set cannot give an earlier containing basis.

Each successive quotient is now a polynomial ring on $C\cup D_1$ shifted by $|C|+|D_0|$, as a module with the other variables acting by zero. The chosen forms have full row rank there because $C\cup D_1$ spans. They act as successive nonzero divisors on each quotient. This property passes through the filtration: in a short exact sequence, injectivity of a form on both ends implies injectivity in the middle and exactness after reducing modulo the form. Iterating proves the series multiplier. In particular on one or two classes the restricted ring is free over the polynomial ring in its sums with basis the lifts of standard monomials modulo those sums. They span by induction on degree and the series multiplier gives dimension equality degree by degree.

### Counting the low degrees in a second grading

For a monomial $m_0$ let $I$ be the set of classes occupied by its $X$-part $m_X$, and set
$g(m_0)=\min(2,|I|+\deg_Z m_0)$. Multiplication by a variable increases $g$ by at most one and never lowers it. When $|I|+\deg_Z m_0\le2$ we claim

$$
 m_0\in A(\Delta)
 \quad\Longleftrightarrow\quad
 m_X\text{ is standard on the classes in }I\text{ modulo their sums}. \tag{6}
$$

A reduction of $m_X$ modulo the sums on $I$ lifts to the full ring with extra terms involving sums. After substitution these terms have smaller $X$-degree. This proves one direction. For the other, take the restricted face ring on $I$ and extend scalars from its sums to the polynomial ring on $Z$ truncated above degree $2-|I|$, substituting the specified linear forms. Map the full quotient there by killing all outside $X$ variables and sending the omitted variable in each outside class to its sum. A squarefree nonface could survive only if its support inside $I$ were a face and it used at most $2-|I|$ outside elements from distinct outside classes. But those additions raise rank successively, so the support would be a face. The map is well defined.

By the freeness proved above the target has basis the restricted standard monomials times the allowed $Z$-monomials, including the evident case $I=\varnothing$. In this basis reduction of an $X$ monomial can only lower $X$-degree or, in the same $X$-degree, follow reduction modulo the sums. Therefore a proposed expression of $m_0$ in smaller monomials cannot have its basis coefficient when $m_X$ is standard. This proves (6).

Whenever $m_0$ is standard and $g(m_0)<2$, it extends to a standard monomial raising $g$ by one. For $p>2$ multiply by any $Z$ variable, by (6). For $p=2$ choose a missing class and multiply by a variable from its $X$ list, which is nonempty by absence of coloops. On the enlarged set of classes the complex contains the join of the old restriction with the singletons of the new class. Modulo the sums the join ring is a tensor product, so this product monomial is standard there (the standard bases multiply, with the induced monomial order). Consequently it is standard on the larger complex. Apply (6).

The enumerator is

$$
 \sum_{m_0\in A(\Delta)} t^{\deg m_0}w^{g(m_0)}
 =\sum_{J\in\Delta} u^{|J|}((1-t)w)^{\rho(J)}(1-tw)^{2-\rho(J)}. \tag{7}
$$

At $w=1$ this follows by the Hilbert series multiplier. The constant coefficient in $w$ is one. Write $D_i$ for the sum of $u^{|J|}$ over nonempty faces in class $i$ alone. By (6) the coefficient of $w$ on the left is

$$
 (p-2)t+\sum_{i=1}^p\big((1-t)(1+D_i)-1\big)
 =-2t+(1-t)\sum_i D_i,
$$

as on the right. Both sides have degree at most two in $w$, giving (7).

### Assembly

Introduce two further variables, and let $z$ range over monomials in them. Take all

$$
 v m_0 z,\qquad v\in U_\varnothing,\quad m_0\in A(\Delta_v),
 \quad \deg m_0+\deg z\le B+g(m_0).
$$

Division in $v$ enlarges $\Delta_v$ and increases $B$. Division in $m_0$ lowers $g$ by at most one. Thus this is an order ideal. While the inequality is strict we can multiply by a new variable. At equality below total degree $r$, we have $g<2$ and can extend by raising $g$. Hence every maximal monomial has degree $r$.

Divide (7) for $\Delta_v$ by $(1-t)^2$ and send $f(t)w^\ell$ to $T_{B+\ell}f(t)$ linearly. The left counts the allowed $m_0z$. On the right each term from expanding $(1-tw)^{2-\rho(J)}$ shifts the cutoff and the degree by the same amount, so the binomial sum factors out as $(1-t)^{2-\rho(J)}$. The result is $W_v$ of (5). Multiplying by $t^{\deg v}$ and summing proves the required count and completes the proof. $\square$

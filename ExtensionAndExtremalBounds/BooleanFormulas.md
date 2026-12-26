# Local changes and large projections in bounded-width CNFs

Write $\log$ for the binary logarithm and $\ln$ for the natural logarithm. View a nonempty model set $A$ of a $k$-CNF on $n$ bits as a subset of $\mathbb F_2^n$. A **projection** through $x$ consists of all points obtained by flipping arbitrary unions of a fixed family of disjoint nonempty coordinate blocks at $x$. Its dimension is the number of blocks. Let $P(A)$ be the maximum such dimension and $D(A)$ the maximum dimension of an affine subspace in $A$. Thus $P(A)\le D(A)$. Width means at most $k$, and $k\ge 2$ is fixed.

[Frankl, Gryaznov and Talebanfard](https://doi.org/10.4230/LIPIcs.ITCS.2022.72) asked how many models force linear affine dimension. [Kintali](https://shivakintali.github.io/papers/3CNF.pdf) constructed large model sets of small affine dimension using residues on graphs. We give a counting argument in the other direction, using the critical clause trees of [Paturi, Pudlák, Saks and Zane](https://cseweb.ucsd.edu/~paturi/myPapers/pubs/PaturiPudlakSaksZane_2005_jacm.pdf). We also give two constructions.

## 1. Few projections imply few short changes

Write $x^B$ for flipping the coordinates of $B$. At $x\in A$, a **move** is a nonempty set $B$ with $x^B\in A$ and $x^S\notin A$ for every nonempty proper subset $S\subset B$. For a positive integer $h$, let $M_h(x)$ be the number of moves of size at most $h$. Let $P_h(A)$ be the largest projection dimension using only blocks of size at most $h$.

**Theorem 1.** For uniform $X\in A$ and any $0<p\le1$,

$$
\mathbb E M_h(X)\le P_h(A)/p + C_{k,h}np
$$

with a constant independent of the number of clauses. In particular, if $P_h(A)=o(n)$, a typical model can be made isolated out to distance $h$ by pinning $o(n)$ coordinates. More precisely, for each model $x$ there is a set $U(x)$ of at most $hM_h(x)$ coordinates such that every other model agreeing there differs in more than $h$ places.

**Proof.** Fix an ordering of the clauses. At any model $y$, at most $L=1+k+\cdots+k^{h-1}$ short moves contain a prescribed coordinate $i$. Start at $S=\{i\}$ and record every visited set. If $y^S$ fails and $|S|<h$, branch by adjoining one new variable from the first violated clause. For a target move $B$ containing $i$, each nonempty proper $S\subset B$ fails, and $y^B$ satisfies that clause. Hence one branch extends $S$ inside $B$. There are at most $L$ visited sets.

For each short move $B$ at $x$ choose a witness clause for the failure of each nonempty proper subflip. Let $W(B)$ consist of the outside coordinates of these clauses. Its size is at most $k2^h$. Call two short moves incompatible if they intersect or either meets the other's witness set. There are at most $nL^2(h+k2^h)$ incompatible pairs at $x$, by counting directed incidences. For a pairwise compatible family every proper nonempty subflip of any one block still fails after any collection of the other blocks has been flipped. The same witness clauses are violated.

A conflict is an inclusion-minimal family of pairwise compatible moves whose simultaneous flip fails. Its size $r$ lies between $2$ and $k$, since any clause violated at the final point must meet every block. We bound the **total** number of conflicts over all origins $x$ by $O_{k,h}(n|A|)$.

Distinguish one block $B$ in a conflict and call the others companions. Let $y$ be the model obtained from $x$ by flipping all companions. Encode $y$ and one coordinate $i\in B$. Every companion is a short move at $y$ since undoing it succeeds and its partial flips fail by the witness property. We show that bounded branching recovers the whole conflict.

Start with $S=\{i\}$ and no recovered companions. Let $z$ be $y$ with the recovered companions undone. At each node try finishing with $B=S$. In this case $y^S$ must fail, and its first violated clause meets every companion. Enumerate the at most $kL$ short moves at $y$ meeting that clause and try all subsets as the companion family. These determine $x$.

For continuation suppose $S$ is still a proper subset of the actual $B$. Then $z^S$ fails by the witness property. Its first violated clause is satisfied by $x^B$. It therefore meets either $B\setminus S$ or some as yet unrecovered companion. Branch by adding one of the at most $k$ possible coordinates to $S$, or by undoing a previously unrecovered short move at $y$ meeting this clause, with at most $kL$ choices. Stop a branch if the required clause does not exist. At most $h+k$ steps suffice along a correct branch. This second type of branch is essential because the first clause encountered at $z^S$ may depend on other blocks. The claimed count follows.

At each $x$ retain short moves independently with probability $p$. Delete one move from every surviving incompatible pair and every surviving conflict, skipping sets already hit. All unions of the remaining blocks flip successfully by minimality. The result is a projection through $x$. Every deletion was charged to an event of probability at most $p^2$. Averaging yields $P_h(A)\ge p\mathbb E M_h(X)-C_{k,h}np^2$. Finally take $U(x)$ to be the union of the short moves. A nonempty successful flip of size at most $h$ contains a move, proving the isolation assertion. $\square$

## 2. The model-count bound

Define $q_0(t)=0$ and $q_{j+1}(t)=(t+(1-t)q_j(t))^{k-1}$. Write $b_{k,h}=\int_0^1 q_h(t)\,dt$ and

$$
b_k=\sum_{m\ge1}\frac{1}{m((k-1)m+1)}.
$$

**Theorem 2.** If $P(A)=o(n)$ along a sequence, then

$$
\log |A|\le (1-b_k+o(1))n.
$$

In fact, for each $\varepsilon>0$, rate at least $1-b_k+\varepsilon$ forces a projection of dimension at least $\delta n$ with every block of size at most $h$, where $\delta>0$ and $h$ depend only on $k,\varepsilon$. This assertion holds for sufficiently large $n$.

**Proof.** First suppose $T$ is a set of models of a width-$k$ formula on $m$ bits and each member has distance greater than $h$ from every other model of the formula. The set $T$ need not exhaust its models. Reveal a uniform element $x$ of $T$ in order of independent uniform priorities on $[0,1]$, lowest first. We claim that each coordinate is logically forced by its predecessors with probability at least $b_{k,h}$.

Fix $x$, a coordinate $i$, and its priority $t$. Build a tree starting at $S=\{i\}$. At each node with $|S|\le h$ take a clause violated by $x^S$. It meets $S$ since $x$ satisfies it. Give the node one child $S\cup\{j\}$ for each coordinate $j$ of this clause outside $S$, at most $k-1$ children. Nodes at size $h+1$ are terminal. Any other model differing on $i$ must differ along some path to a terminal node, since at each step it has to repair the violated clause. Thus if every such path contains a coordinate revealed before $i$, the value at $i$ is forced.

At a node with $a$ further levels, the probability that every downward path to a terminal is hit strictly below the node is at least $q_a(t)$. The base bound is zero. Each child is hit immediately with probability $t$, and its deeper events are independent of its own label because coordinates never repeat on a path. The child success events are increasing in the independent indicators for earlier coordinates, so their joint probability is at least the product. For completeness, two increasing functions of one bit have nonnegative covariance since it is the product of their increments times the variance of the bit. Conditioning on one bit and inducting proves the assertion for any number of bits, then multiplying indicators proves it for any number of events. This yields the recursion, including nodes with no children. Integration proves the claim. In the entropy chain rule for each order a forced bit costs zero and any other bit costs at most one. Averaging gives $\log|T|\le m(1-b_{k,h})$.

Take $X$ uniform on $A$ and partition by $U(X)$ from Theorem 1 and the values there. Inside a class pin these bits in the original formula. Each class member is isolated as required in the restricted formula. Set $u=\mathbb E|U(X)|/n$. The entropy of the set of pinned positions is at most $nH_2(u)$ by subadditivity and concavity of binary entropy. Their values cost at most $nu$ bits on average. Hence

$$
\frac{\log|A|}{n}\le 1-b_{k,h}+H_2(u)+b_{k,h}u.
$$

For fixed $h$, Theorem 1 makes $u$ arbitrarily small when $P_h(A)/n$ is sufficiently small, by first choosing $p$ small.

To evaluate the limit put $d=k-1$. The recursion increases to the least fixed point $q$ of $q=(t+(1-t)q)^d$. For $d=1$ it is one almost everywhere. Otherwise for $0<z<1$ the threshold at which the least fixed point reaches $z$ is $t=(z^{1/d}-z)/(1-z)$. Indeed on writing $w=z^{1/d}$ this is $1-1/(1+w+\cdots+w^{d-1})$, strictly increasing. Integrating by horizontal slices gives

$$
\lim_{h\to\infty}b_{k,h}
=\int_0^1\frac{1-z^{1/d}}{1-z}\,dz
=\sum_{m\ge1}\left(\frac1m-\frac{1}{m+1/d}\right)=b_k.
$$

The formula also gives one for $d=1$. Taking $h$ large proves both claims. $\square$

For the critical affine exponent $c_k$ of Frankl, Gryaznov and Talebanfard this yields $c_k\le 1-b_k$. The finitely many smaller sizes in the definition cause no loss since two distinct models contain a line. In particular $c_3\le 2\ln 2-1<0.387$ by the integral, and $kb_k\to\pi^2/6$ by dominated convergence.

**Depth-three consequence.** Suppose a Boolean function takes both values on every affine space of dimension $s=o(n)$. Even if each width-$k$ CNF in an OR representation has its own invertible affine change of coordinates, at least $2^{(b_k-o(1))n}$ constituents are required. Indeed each constituent has affine dimension less than $s$ in its own coordinates, and the accepting set has size at least $2^{n-s}$ by partition into parallel $s$-flats. Apply Theorem 2 and sum.

## 3. The exact exponent for coordinate cubes

**Theorem 3.** If the largest contained coordinate cube has dimension $o(n)$, the largest possible asymptotic model rate is exactly $1-1/k$.

**Proof.** Apply the finite-height argument with $h=1$, so $P_1$ is precisely the dimension in question and $b_{k,1}=1/k$. For equality impose even parity on disjoint blocks of size $k$, pinning leftover coordinates. Each check is represented by excluding the odd patterns with individual clauses. No single flip succeeds, and there are $2^{(k-1)\lfloor n/k\rfloor}$ models. $\square$

## 4. Choosing signs independently in residue checks

Write

$$
p_k=2^{-k}\max_{a\in\mathbb Z/3}\sum_{j\equiv a\pmod3}\binom{k}{j},
\qquad \lambda_k=\log(1/p_k).
$$

Since $3$ does not divide $2^k$, $p_k>1/3$. At each check of size $k$, complement its incident bits independently and require their ordinary sum modulo three to be a fixed maximizing residue. Use fresh signs at every incidence, even for a variable shared by checks. Each check is a width-$k$ CNF by excluding all forbidden patterns. For $n$ variables and $m$ checks, some signing accepts at least $2^np_k^m$ inputs, by expectation. The structural bounds below hold for **every** signing.

Here is the relevant observation from Kintali's residue method, including the effect of signs. On an affine space with parameter $v\in\mathbb F_2^s$, write each coordinate as $a_i+\ell_i(v)$ over $\mathbb F_2$. In each check and for each fixed nonzero linear form $\ell$, the number of incidences with $\ell_i=\ell$ cannot be one. Indeed over $\mathbb F_3$ a possibly complemented bit has the expression $(1\pm(-1)^{\ell_i(v)})/2$. The characters are linearly independent since their pairwise products sum to zero for distinct forms and to $2^s\ne0$ for equal forms. A single incidence would give a nonzero coefficient in a constant function. The forms span a space of dimension $s$ by injectivity, hence at least $s$ distinct nonzero forms occur.

**Theorem 4.** For every fixed $k\ge4$ there exist width-$k$ formulas on $n$ variables with

$$
D(A)=O_k(n/\log n),\qquad \log |A|\ge (1-2\lambda_k/k)n-o(n).
$$

In particular $c_k\ge 1-2\lambda_k/k$, strictly improving the bound $1-2\log(3)/k$ from the unsigned fiber count. At width four the new lower bound is $1-\frac12\log(8/3)>0.292$.

**Proof.** Put $N=\lfloor 2n/k\rfloor$ and $g=\lfloor (\log_k N)/2\rfloor$. For large $N$ greedily form a maximal simple graph of maximum degree at most $k$ and girth at least $g$ on $N$ vertices. All vertices of degree below $k$ lie within distance $g$ of any one such vertex, since otherwise one more edge could be inserted. Thus only $O_k(k^g)=o(N)$ vertices are deficient. There are $n-o(n)$ edges.

Use one variable per edge and add distinct private variables to fill each deficient check at a vertex to size $k$. This changes the count of variables by $o(n)$. Each nonzero form occurs on a set of incidences with at least two at every vertex it meets. Any such form avoiding the private variables therefore uses at least $g$ edges by the existence of a cycle in a graph of minimum degree two. For the sharper claimed order, the number of private variables is $O_k(\sqrt n)$, so altogether $s\le n/g+O_k(\sqrt n)$. The number of variables is $N k/2$ plus half the total degree deficit. If below $n$, pin additional bits. If above $n$, fix the excess variables to their most frequent joint values and substitute. This loses at most one bit of log cardinality per removed variable and cannot increase affine dimension, by restoring the fixed bits. The signing count with $m=N$ proves the result. $\square$

## 5. Constant affine dimension and linear distance simultaneously

**Theorem 5.** Fix $k\ge4$ and $\varepsilon>0$. For all sufficiently large $n$ there exist width-$k$ CNFs with

$$
\log |A|\ge \left(1-\frac{3\lambda_k}{k+1}-\varepsilon\right)n,
\qquad D(A)\le C_{k,\varepsilon},
\qquad \operatorname{dist}(A)\ge \delta_{k,\varepsilon} n,
$$

where distance is minimum Hamming distance between distinct models and $\delta_{k,\varepsilon}>0$. Each variable is in at most three residue checks. In particular one can approach rate $1-\frac35\log(8/3)>0.15$ at width four while keeping dimension bounded independently of $n$.

**Proof.** Choose an integer $t\ge1$. Group $t$ checks into a path. Each of its $t-1$ edges is an internal variable shared by its endpoints. This leaves $b=t(k-2)+2$ available slots per path. Use $3M$ disjoint paths divided into three classes of $M$ paths each. Introduce $R=bM$ external variables. In each class independently place these $R$ variables by a uniform bijection onto its $R$ slots. There are

$$
n_0=M(t(k+1)-1)\quad\text{variables and}\quad 3Mt\quad\text{checks}.
$$

For some $\eta_b>0$ and all large $M$ one can choose the placements so that every nonempty set of at most $\eta_b R$ external variables meets some path in exactly one slot. To see this, fix a set of size $a\ge2$. In one class, failure requires its slots to lie in at most $j=\lfloor a/2\rfloor$ paths. For $a\le M$ the probability is bounded by

$$
\binom Mj(j/M)^a\le e^{a/2}(a/(2M))^{a/2}.
$$

Here the slots are sampled without replacement, and $e$ is the natural exponential base. Cubing for three classes and summing over $\binom Ra$ possible sets gives at most $(C_b\sqrt{a/R})^a$ for each $a$. Choose $\eta_b\le1/b$ small enough to make the base at most $1/2$. The sum tends to zero by domination by $2^{-a}$ and convergence for each fixed $a$. Singletons always succeed.

Consider now a nonempty set of variables hitting no check exactly once. It must contain an external variable, since a nonempty subset of path edges has a leaf. Moreover it cannot meet a path in exactly one external slot. With no selected internal edge there, this would give a singleton check. With selected internal edges, their forest has at least two leaves and the one external slot cannot cover both. Hence such a set uses more than $\eta_b R$ external variables.

Apply this to each nonzero form class from Section 4. Their external supports are disjoint, so $D(A)\le 1/\eta_b$. Applying it to the line through any two models gives distance greater than $\eta_b R$. The averaging argument gives rate at least $1-3t\lambda_k/(t(k+1)-1)$. Fix $t$ sufficiently large and round $M$ down to fit the requested $n$, pinning the bounded number of remaining variables. This proves all three estimates. $\square$

The two existence arguments count signings by averaging. Neither asserts an efficient deterministic choice of signs. The upper and lower bounds on $c_k$ leave a gap.

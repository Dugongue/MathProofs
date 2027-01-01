# Subgraph polynomials, paths and the parameterized clique polynomial

Consider the unrestricted circuit interpretation of [Grochow and Urisman, Question 1.11](https://arxiv.org/pdf/2606.26244v2#page=11). Over the complex numbers, the bound in that interpretation is equivalent to

$$
\mathsf{VFPT}=\mathsf{VW}[1].
$$

In fact, the assertion for **paths alone** is equivalent to the assertion for every graph, and either implies a bound $f(H)n^C$ with one absolute exponent $C$ for all graphs. This is an equivalence, leaving the class equality undecided. The substitutions in the proof need not preserve circuit symmetry.

We first prove an unconditional identity for the exponent of each fixed pattern. The proof gives a direct reduction from arbitrary edge-weighted sums on a graph $Q$ to subgraph polynomials for $H$. It suffices that some map on vertices sends some of the edges of $H$ onto all the edges of $Q$. The other edges may even have their endpoints identified. This flexibility makes *every* pattern with a matching of $e$ edges sufficient for all such sums on $e$-edge graphs.

## 1. Two polynomials

Use ordinary binary arithmetic circuits with field constants, addition and multiplication. Circuit sizes are nonuniform, as in [Bläser and Engels, Definition 4.7](https://arxiv.org/pdf/1907.12287#page=7), with arbitrary pattern-dependent prefactors. The polynomial identities below hold in characteristic zero.

Take finite simple graphs with at least one edge. For $H$ with $h$ vertices and $d$ edges put

$$
P_{H,N}(x)=\sum_{\phi:V(H)\hookrightarrow [N]}
\ \prod_{uv\in E(H)} x_{\{\phi(u),\phi(v)\}}.
$$

For $H$ without isolates and $N\ge h$ this is $|\operatorname{Aut}(H)|$ times the [orbit sum of Grochow and Urisman, §3](https://arxiv.org/pdf/2606.26244v2#page=23) with unused vertices padded out to $N$. Designated isolates in an injective count contribute only a falling-factorial scalar from the unused labels. We may delete them throughout. Edgeless graphs have constant polynomials. If ordered-pair variables are used with one chosen orientation per edge, the same proof applies. In the reductions from $P$ use the same substitution on either orientation. In the constructions of $P$ keep track of each orientation in the assigned edge weights.

For a simple graph $Q$ without isolates, fix an order of the ends of every edge. Give edge $e$ its own matrix of indeterminates $A^e$ of order $n$. Put

$$
Z_{Q,n}(A)=
\sum_{a:V(Q)\to [n]}\ \prod_{e=(i,j)\in E(Q)} A^e_{a(i),a(j)}.
$$

The labels $a(i)$ need not be distinct. These are colorful homomorphism polynomials, with the vertices of $Q$ providing the colors. For related polynomial extraction results see [Dwivedi, Pago and Seppelt, Lemmas 8.14 and 8.16](https://arxiv.org/pdf/2601.09343#page=44). The use of linear combinations of graph counts to isolate homomorphisms goes back in particular to [Curticapean, Dell and Marx, §3](https://arxiv.org/pdf/1705.01595#page=13).

Let $\mathcal Q(H)$ consist of the nonempty simple graphs $Q$ without isolates for which there exists a map $c:V(H)\to V(Q)$ such that every edge of $Q$ is the image of at least one edge of $H$. There is no condition on the images of the remaining edges. Equivalently one may delete edges, identify vertices, discard loops and parallel copies, and drop isolated vertices.

For a family $p=(p_n)$ let $\gamma(p)$ be the infimum of the $\beta\ge 0$ for which its circuit size is $O(n^\beta)$. The implicit constant may depend on the family. Writing $P_H=(P_{H,n})_n$ and similarly for $Z_Q$, our identity is

$$
\boxed{\displaystyle
\gamma(P_H)=\max_{Q\in\mathcal Q(H)}\gamma(Z_Q).}
\tag{1}
$$

The same identity holds separately for formulas and algebraic branching programs with variable or field-constant edge labels, counting size by gates or edges respectively.

## 2. Extracting independent edge weights

Write $q=|V(Q)|$ and $b=|E(Q)|$. For $Q\in\mathcal Q(H)$ we obtain $Z_{Q,n}$ as a linear combination of at most

$$
2^b(h+1)(d+1)
$$

affine substitutions into $P_{H,N}$ for $N\le (h+1)qn$. Each input is replaced by a constant or by $1+\lambda A^e_{a,a'}$ for a scalar $\lambda$. The bound on the number of calls is independent of $n$.

For an integer $z\ge1$ take $N=zqn$ host vertices indexed by

$$
(i,a,s)\in V(Q)\times[n]\times[z].
$$

For each $B\subseteq E(Q)$ substitute on pairs of distinct host vertices the following weights. If the first coordinates form an edge $e=(i,j)\in B$, take $1+tA^e_{a,a'}$, with $a$ read from the endpoint of color $i$ and $a'$ from the endpoint of color $j$. In every other case take $1$. In particular, two host vertices of the same color may be adjacent with weight one. Call the resulting polynomial $U_B(z,t)$.

Form

$$
U(z,t)=\sum_{B\subseteq E(Q)}(-1)^{b-|B|}U_B(z,t).
$$

The coefficient of $t^b$ retains exactly the terms choosing a variable contribution from one edge of $H$ above each edge of $Q$, and taking ones everywhere else. Indeed inclusion-exclusion requires each edge of $Q$ to occur, and degree $b$ then forces each to occur once. Thus every contributing assignment of colors $c$ covers all required edges and uses every color.

For a fixed assignment of the first two coordinates of the images of all vertices of $H$, let $r_{i,a}$ denote the number assigned to $(i,a)$. The number of possible choices of the third coordinates giving an injection is

$$
\prod_{i,a} (z)_{r_{i,a}},\qquad
(z)_r=z(z-1)\cdots(z-r+1),\qquad (z)_0=1.
$$

This proves polynomial dependence on $z$ of degree at most $h$. A nonempty factor has lowest power $z^1$ with coefficient $(-1)^{r-1}(r-1)!$. Since every color occurs in the selected terms, extracting $z^q$ forces exactly one occupied pair $(i,a)$ per color. In other words all vertices assigned color $i$ use one common value $a(i)$. This remains valid when two such vertices are adjacent, since their third coordinates are distinct in the original injections.

For a covering map $c$ let $r_i=|c^{-1}(i)|$ and let $m_e(c)$ count the edges of $H$ sent to $e$. We have proved

$$
[z^q t^b]U(z,t)=
(-1)^{h-q}
\left(\sum_{c\ \mathrm{covering}}
\prod_{i\in V(Q)}(r_i-1)!
\prod_{e\in E(Q)}m_e(c)\right) Z_{Q,n}(A).
\tag{2}
$$

Each term inside the parentheses is a positive integer. At least one occurs by hypothesis. Thus its value is nonzero in characteristic zero. Interpolate in $z$ at $1,\ldots,h+1$ and in $t$ at $0,\ldots,d$ to obtain the asserted linear combination after dividing by this signed scalar. The variable $z$ changes the host size, so the interpolation refers to the polynomial identity established by the falling factorials. No oracle with a formal number of vertices is required.

## 3. The reverse construction and exact exponents

For a partition $\rho$ of $V(H)$, sum the original edge products over all assignments constant on every block of $\rho$, allowing equal values on different blocks. Set diagonal edge entries to zero. Denote this sum by $D_\rho$. Then

$$
P_{H,n}=\sum_\rho
\left(\prod_{B\in\rho}(-1)^{|B|-1}(|B|-1)!\right)D_\rho.
\tag{3}
$$

For an assignment with equality partition $\tau$, the coefficient on the right factors over blocks of $\tau$. On a block of size $a$ the factor is the sum of signs over the permutations of $a$ elements, obtained by grouping permutations according to their cycle partitions. This is zero for $a>1$ and one for $a=1$, proving (3).

A block containing the two ends of an edge gives $D_\rho=0$. Otherwise collapse the blocks and replace parallel edges by a single edge to obtain $Q\in\mathcal Q(H)$. For every $e$ of $Q$, fill the entry $A^e_{a,a'}$ by the product of the original variables for all edges collapsing onto $e$ evaluated at these two labels, zero if $a=a'$. This substitution in $Z_{Q,n}$ gives precisely $D_\rho$.

Both (2) and (3) have only a constant number of summands for fixed $H$, with host order growing at most linearly in $n$. Affine substitutions and substitutions of products of bounded length have constant size per occurrence for fixed patterns. In a branching program one label $1+\lambda A$ can be realized by two parallel paths with single variable or constant labels, and a product by one path. Linear combinations use disjoint programs with scalar connections to a common source and sink. These observations give both inequalities of (1) for all three models, taking exponents arbitrarily near the respective infima.

These conclusions also hold for a fixed positive linear combination of injective counts for finitely many patterns whose vertex counts have the same parity, with the maximum in (1) taken over the union of their sets $\mathcal Q$. Here use real positive coefficients, the labeled injection convention for $P$, and the largest vertex and edge counts for interpolation bounds. Indeed (2) on each summand gives zero for an uncovered $Q$ and otherwise a nonzero multiple with sign $(-1)^{h-q}$. The sign is common, so no cancellation is possible. Formula (3) applies separately to each summand.

## 4. Matchings and paths

Let $M_j$ denote a matching of $j$ edges, and $\nu(H)$ the largest matching size of $H$. Since $\mathcal Q(M_j)$ is exactly the set of nonempty graphs without isolates having at most $j$ edges, (1) implies

$$
\gamma(P_{M_{\nu(H)}})\le\gamma(P_H)\le\gamma(P_{M_d}).
\tag{4}
$$

For the left inequality, map the two ends of one matching edge onto the ends of each required edge of $Q$ and assign all remaining vertices arbitrarily. For the right inequality, at most $d$ distinct edges can be covered. More generally (1) gives $\gamma(P_J)\le\gamma(P_H)$ whenever $J\in\mathcal Q(H)$, since the covering maps compose.

Thus among $d$-edge patterns a matching attains the largest exponent. A path of $2d-1$ edges already attains at least that exponent. For the particular target $Q=K_k$ with odd $k\ge3$, even a path of $\binom{k}{2}$ edges suffices to extract $Z_{K_k,n}$ by (2). Indeed a circuit traversing every edge of $K_k$ once gives the required vertex sequence since the graph is connected with all degrees even. For even $k$ one can first duplicate the edges of a perfect matching and traverse the resulting multigraph.

## 5. Equivalence for unrestricted circuits

For any class $\mathcal H$ of patterns with unbounded matching number, the following statements are equivalent over the complex numbers.

1. There is an absolute $C$ giving circuits of size $f(H)n^C$ for $P_{H,n}$ for every $H\in\mathcal H$.
2. The same holds for all finite simple graphs.
3. The parameterized clique polynomial belongs to $\mathsf{VFPT}$.
4. $\mathsf{VFPT}=\mathsf{VW}[1]$.

Here the word absolute means independent of the individual pattern and host size. The clique polynomial in [Bläser and Engels, Example 4.4](https://arxiv.org/pdf/1907.12287#page=6) is

$$
\operatorname{Clique}_{n,k}(E,X)=
\sum_{\substack{C\subseteq[n]\\ |C|=k}}
\prod_{\{a,b\}\subseteq C} E_{\{a,b\}}\prod_{a\in C} X_a.
$$

To obtain 3 from 1, fix $k\ge2$ and choose $H\in\mathcal H$ with a matching of size at least $\binom{k}{2}$. By (2) we have circuits of size $g(k)n^{O(1)}$ for $Z_{K_k,n}$, with a single exponent independent of $k$. The nonuniform convention permits the choice of $H$ to depend on $k$. For $i<j$ set the $(a,b)$ entry of the matrix of $ij$ to zero unless $a<b$, and otherwise to $E_{\{a,b\}}$. Also assign each vertex $i$ of $K_k$ one incident edge as its designated edge. Multiply the nonzero entries for each edge by $X_a$ if the first endpoint designated it and by $X_b$ if the second endpoint designated it. The surviving label sequences are strictly increasing. Each contributes the required edge and vertex factors exactly once. The cases $k=0,1$ are immediate.

Conversely, to obtain 2 from 3, take the clique polynomial of size $h$ on $hn$ vertices grouped into $h$ parts, one for each pattern vertex, each part indexed by $[n]$. Put the vertex weights equal to one. Use zero edge weight within each part and between any two equal labels. For distinct labels $a,b$ in different parts $i,j$, use weight $x_{\{a,b\}}$ if $ij\in E(H)$ and one otherwise. Every contributing clique chooses one vertex in each part and induces an injection. Its weight is the required product. This gives $P_{H,n}$ by projection. Clearly 2 implies 1.

The equivalence of 3 and 4 uses [Bläser and Engels, Theorem 7.22](https://arxiv.org/pdf/1907.12287#page=29) and [their Lemma 4.17](https://arxiv.org/pdf/1907.12287#page=10), giving completeness for $\mathsf{VW}[1]$ and closure of $\mathsf{VFPT}$ under the stated reductions. For inclusion of $\mathsf{VFPT}$ in $\mathsf{VW}[1]$, one can also use [their Definition 4.15](https://arxiv.org/pdf/1907.12287#page=9) directly, substituting an arbitrary fixed-parameter circuit polynomial into the one-variable identity with a single Boolean summation variable of required weight one. Known hardness for the matching family itself appears in [Bläser and Engels, Lemma 8.7](https://arxiv.org/pdf/1907.12287#page=34). Formula (2) works for arbitrary patterns containing large matchings.

For completeness, patterns of bounded matching number always satisfy 1. The endpoints of a maximal matching form a vertex cover $B$ of size at most $2\nu(H)$. In each nonzero term of (3) the image of $B$ remains a vertex cover. Enumerate its labels. The sum over each remaining vertex label is independent of the others once those labels are fixed, so one may multiply those separate sums and the edge factors internal to the cover. This takes at most $f(H)n^{2\nu(H)+1}$ gates.

Finally, if the unrestricted $f(H)n^{O(\operatorname{tw}(H))}$ bound holds even just for paths, these patterns have treewidth one and unbounded matching number. Statement 1 follows and hence so do 2–4. Conversely 2 gives the proposed bound for all patterns with an edge, and the edgeless case requires only a scalar. Thus the unrestricted question, the same question restricted to paths, and the class equality are equivalent.

## 6. Arbitrary coefficients and cancellations

There is a variant of (1) for fixed linear combinations with arbitrary signs, in the undirected model. It gives a bound on the number of substitutions independent of the number of summands. This result concerns a fixed combination as the host grows. Compare the interpolation for bipartite homomorphism polynomials in [Dwivedi, Pago and Seppelt, Lemma 8.20](https://arxiv.org/pdf/2601.09343#page=49).

Let $p_N$ be a fixed finite linear combination of the $P_{H,N}$ with no isolates and with at most $h$ vertices and $d$ edges per pattern. Expand each by (3). Retain parallel edges in each quotient, discard terms with loops, and collect isomorphic multigraphs, writing

$$
p_N=\sum_F c_F\,\operatorname{hom}_{F,N}.
$$

Here $F$ ranges over the surviving loopless multigraphs with $c_F\ne0$, and $\operatorname{hom}_{F,N}$ sums edge products over all vertex maps to $[N]$, with diagonal weights zero. Write $\bar F$ for its simple underlying graph. Then in each of the three models

$$
\gamma(p)=\max_F \gamma(Z_{\bar F}),
$$

with empty maximum zero. The upper bound follows as in §3 by substituting powers.

For the lower bound fix $F$, let $Q=\bar F$, $q=|V(F)|$, and let $m_e$ be the multiplicity of edge $e$ in $F$. Use the host triples of §2, setting to zero every weight outside pairs of colors forming edges of $Q$. For a pair of colors forming edge $e=(i,j)$ use weight

$$
t\, (u_e+v_e A^e_{a,a'}).
$$

Here $t,u_e,v_e$ are scalar markers independent of the host coordinates. Take the coefficient of

$$
z^q t^{D}\prod_{e\in E(Q)} u_e^{m_e-1}v_e,\qquad D=\sum_e m_e.
$$

In a surviving term for a multigraph $J$, every vertex independently chooses one of $z$ copies once its color and value are given. Equal colors on adjacent vertices already have weight zero. Thus the exponent of $z$ equals $|V(J)|$, forcing $q$ vertices. Every edge color occurs in the selected coefficient, so all $q$ vertex colors occur. The assignment of colors is a bijection, and the total degree in $u_e,v_e$ forces exactly $m_e$ edges of each color. Hence the bijection is a multigraph isomorphism to $F$. The coefficient is precisely

$$
c_F\,|\operatorname{Aut}_V(F)|\,\left(\prod_e m_e\right)Z_{Q,n},
$$

where the automorphisms count vertex permutations preserving multiplicities. For each edge color there are $m_e$ choices of the occurrence contributing the $v_e$ term. This proves nonvanishing.

For the quantitative bound, first interpolate in $z$ and $t$ at $h+1$ and $d+1$ points respectively, using positive integers for $z$. After extracting $t^D$ the remaining polynomial is homogeneous of total degree $D$ in the markers $u_e,v_e$. For each such marker with desired exponent $r$ use its order-$r$ forward difference at zero divided by $r!$, which costs $r+1$ evaluations. This functional kills lower powers and sends the power $r$ to one, since each difference reduces a positive degree by one and multiplies the leading coefficient by the previous degree. Any monomial of the same total degree other than the desired one has a smaller exponent somewhere. Thus taking the product of these functionals extracts just the desired coefficient. The number of affine substitutions is at most

$$
(h+1)(d+1)\prod_e(2m_e)\le (h+1)(d+1)2^D,
$$

using $2m\le 2^m$ for every positive integer $m$. The host orders are at most $(h+1)qn$. One may even pad every call to this common order with vertices incident only to zero weights, since all patterns have no isolates.

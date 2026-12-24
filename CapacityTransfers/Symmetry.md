# Removing symmetry constraints of small index

Let $`G`$ be a nonempty finite simple graph on $`V`$, with $`v=|V|`$. Let $`\Gamma`$ be a group of automorphisms of $`G`$. Two letters are confusable when equal or adjacent. We write $`G^n`$ for a strong power, so words are confusable exactly when every coordinate is confusable. Write $`\alpha`$ for the independence number and $`\Theta(G)=\lim_n\alpha(G^n)^{1/n}`$ for ordinary Shannon capacity. The limit is the supremum by concatenation.

A subgroup $`K\le\Gamma^n`$ acts coordinatewise. For an arbitrary nonempty finite graph $`B`$ let $`M_K(n,B)`$ be the largest independent set size in $`G^n\boxtimes B`$ subject to invariance under $`K`$ acting trivially on $`B`$. The index is $`I=[\Gamma^n:K]`$. We ask when a single fixed graph removes this symmetry constraint from the exponential rate. The subgroups can vary arbitrarily with $`n`$.

## One fixed replacement graph

Call a letter orbit good if it is independent in $`G`$. The vertices of $`Q`$ are the good orbits. Two distinct orbits are adjacent in $`Q`$ when at least one edge of $`G`$ joins them. Build $`H`$ on the union of the good orbits by completely joining adjacent orbits of $`Q`$ and leaving each orbit independent. Assume at least one orbit is good for now.

For every $`K`$,

```math
\alpha(H^n\boxtimes B)= M_{\Gamma^n}(n,B)\le M_K(n,B).
\tag{1}
```

Indeed a whole product orbit can occur in a code only if all its letter orbits are good. Distinct product orbits with side letters can coexist exactly when the orbit strings with side letters are distinguished in $`Q^n\boxtimes B`$. Taking all their representatives then gives a code in $`H^n\boxtimes B`$. Conversely any code in $`H^n\boxtimes B`$ is also a code in $`G^n\boxtimes B`$. To see why its size can be attained with full invariance, a separate argument is needed since a code might distinguish two strings by using different representatives of the same orbit in one coordinate.

For each position and orbit independently choose a uniform representative. For an orbit string $`u=(O_1,\ldots,O_n)`$ write $`z(u)`$ for the resulting word and $`w(u)=\prod_i |O_i|`$. From any code $`C`$ in $`H^n\boxtimes B`$, take all $`(u,b)`$ for which $`(z(u),b)\in C`$. These form a code in $`Q^n\boxtimes B`$ because common orbits use the same representatives. Expanding to whole orbits gives a fully invariant code in $`G^n\boxtimes B`$. Its expected size is

```math
\sum_{u,b} w(u)\Pr[(z(u),b)\in C]=|C|,
```

proving (1).

## Theorem 1. A section removes all small-index restrictions

Suppose one can choose one letter from each good orbit so that every edge of $`Q`$ goes to an edge of $`G`$. For every sequence $`K_n\le\Gamma^n`$ with $`\log I_n=o(n)`$, uniformly over all side graphs $`B`$,

```math
\alpha(H^n\boxtimes B)
\le M_{K_n}(n,B)\le \exp(o(n))\,\alpha(H^n\boxtimes B).
\tag{2}
```

When every orbit is good there is exact equality for **every** subgroup, without any bound on the index.

Indeed on good letters apply the previous averaging argument, now to a code in $`G^n\boxtimes B`$. Instead of independent choices for the orbits in one position, use one uniformly random translate of the given section. Use independent translates in different positions. The selected schedules are still independent by the section property, and each fixed schedule still uses a uniform representative.

To handle other letters take any codeword $`(x,b)`$ of a $`K`$-invariant code. Its $`K`$-orbit has size at least $`1/I`$ times the size of its full product orbit, by taking cosets. In a bad orbit of size $`m`$ a clique partition needs at most $`m-1`$ parts since there is an edge. Partition each good orbit into singletons. The product partition therefore gives

```math
I^{-1}\le (1-1/v)^j
```

if $`j`$ positions use bad orbits and $`v>1`$. Thus $`j\le v\log I`$ with natural logarithm, also true for $`v=1`$. If no orbit is good this excludes any nonempty code eventually at subexponential index, giving rate base zero.

Partition the code by the set of bad positions and their letters. For $`I=\exp(o(n))`$ this costs at most

```math
\sum_{0\le j\le\min(n,v\log I)}\binom nj v^j=\exp(o(n))
```

classes by the binomial estimate. In each class delete the fixed positions, apply the good-letter argument and pad with common good letters to length $`n`$. This proves (2).

In particular the invariant growth base with trivial side graph is $`\Theta(H)`$, even for a sequence of subgroups given without any effectiveness assumption.

## Theorem 2. A prime-power index bound without a section

Fix a prime $`p`$ and any field $`F`$ of characteristic $`p`$. The fractional Haemers bound $`\mathcal H_f(X;F)`$ is the infimum of $`\operatorname{rank}(A)/d`$ over block matrices over $`F`$ indexed by the vertices of $`X`$, with diagonal blocks $`I_d`$ and zero blocks on distinct nonadjacent pairs. See [Bukh and Cox, On a fractional version of Haemers' bound](https://arxiv.org/abs/1802.00476). Write $`\kappa_f(X)`$ for the minimum total weight of a nonnegative clique cover giving weight at least one at each vertex.

With at least one good orbit, if $`I_n=p^{s_n}`$ with $`s_n=o(n)`$, then uniformly over side graphs $`B`$, for $`X=H^n\boxtimes B`$,

```math
\alpha(X)\le M_{K_n}(n,B)
\le \exp(o(n))\min\{\mathcal H_f(X;F),\kappa_f(X)\}.
\tag{3}
```

No normality or commutativity assumption is needed, and $`\Gamma`$ need not be a $`p`$-group. In particular, if for any fixed graph $`D`$ one has

```math
\Theta(H\boxtimes D)
=\min\{\mathcal H_f(H\boxtimes D;F),\kappa_f(H\boxtimes D)\},
```

then $`M_{K_n}(n,D^n)^{1/n}\to\Theta(H\boxtimes D)`$. This follows by taking products of block matrices or clique covers and applying (3). This conclusion also applies with $`D`$ a single vertex.

### Membership in a subgroup of a product of small groups

Let $`P=\prod_{i=1}^m P_i`$, where the $`P_i`$ are finite $`p`$-groups of order at most a constant $`g`$. For every subgroup $`L\le P`$ of index $`p^s`$, its membership indicator over $`\mathbb F_p`$ is a polynomial of degree at most $`C_gs`$ in the variables $`\mathbf 1_{\{x_i=a\}}`$ for $`a\in P_i`$. The constant is independent of $`m,L`$.

Here are details of the degree bound. For a finite $`p`$-group $`U`$ the augmentation ideal $`J`$ in $`\mathbb F_p[U]`$, consisting of sums of coefficients totaling zero, satisfies $`J^{|U|}=0`$. For nontrivial $`U`$ choose a central element $`z`$ of order $`p`$, which exists by the class equation and Cauchy's theorem. The kernel of the group algebra map to the quotient by $`\langle z\rangle`$ is $`(z-1)\mathbb F_p[U]`$ by grouping cosets. Induction gives $`J^{|U|/p}`$ inside this kernel, whose $`p`$th power vanishes by centrality and $`(z-1)^p=0`$. The trivial case starts the induction.

Choose descending series in the factors with each step normal in the preceding group and with successive quotients of order $`p`$ or one. They exist by induction using the same central elements. Pad to a common length at most $`g`$. Their products give $`P=P^0\supseteq\cdots\supseteq P^h=1`$. Write $`\pi_j`$ for the quotient from $`P^j`$ to the vector space $`E_j=P^j/P^{j+1}`$. Let $`W_j=\pi_j(L\cap P^j)`$. By multiplying orders,

```math
\sum_j\operatorname{codim}_{E_j} W_j=s.
```

At step $`j`$ the current group element $`x^{(j)}`$ starts with $`x^{(0)}=x`$. Compute $`y=\pi_j(x^{(j)})`$ and test $`y\in W_j`$ using $`\operatorname{codim} W_j`$ linear equations. For each basis vector of $`W_j`$ fix a lift $`u_k\in L\cap P^j`$, and extend its coefficient function to a linear form $`\lambda_k`$ on all of $`E_j`$. Put

```math
x^{(j+1)}=\left(\prod_k u_k^{\lambda_k(y)}\right)^{-1}x^{(j)}
```

using a fixed order and exponents in $`\{0,\ldots,p-1\}`$. On passing the test this lies in $`P^{j+1}`$, and membership in $`L`$ is unchanged. All tests pass exactly on $`L`$. After any failed test continue the formula using arbitrary coordinatewise extensions of the quotient maps to the original factors. A failed test will already make the final indicator zero.

Suppose the current coordinate indicators have degree at most $`D`$. Then the entries of $`y`$ and all $`\lambda_k(y)`$ have degree at most $`D`$. In the group algebra of any one factor, each inverse power in the update is $`1`$ plus a polynomial in $`\lambda_k(y)`$ of degree at most $`p-1`$ with coefficients in the augmentation ideal. Indeed interpolate the differences from $`1`$ at the $`p`$ possible exponents. In the expanded product only terms with fewer than $`g`$ such differences survive. Multiplying by the current group element, represented by its coordinate indicators in the group basis, bounds the new degrees by $`(1+(g-1)(p-1))D`$. There are boundedly many steps starting at degree one. Each scalar equation $`a=0`$ contributes a factor $`1-a^{p-1}`$. Multiplying the $`s`$ factors proves the claimed degree bound, since $`p\le g`$ unless all factors are trivial.

### From membership to a rank bound

Fix $`K=K_n`$ and $`s=s_n`$. At most $`\log_2 I_n`$ coordinates have a proper projection of $`K`$ to $`\Gamma`$, since $`K`$ lies in the product of its projections. For every remaining coordinate let $`\Gamma_i`$ denote the subgroup supported just there and $`N_i=K\cap\Gamma_i`$. Conjugating by elements of $`K`$ realizes all conjugations at that coordinate, so $`N_i`$ is normal in $`\Gamma_i`$. Also

```math
[\Gamma_i:N_i]=[\Gamma_i K:K]\ \text{divides}\ [\Gamma^n:K]=p^s,
```

since $`\Gamma_i`$ is normal in $`\Gamma^n`$. Thus $`\Gamma_i/N_i`$ is a $`p`$-group.

Take a $`K`$-invariant code. As in Theorem 1 partition by the bad positions and letters and also fix all letters at coordinates with proper projection. There are $`\exp(o(n))`$ classes. For a fixed class let $`U`$ be the remaining positions and $`K^0=K\cap\Gamma^U`$, where omitted coordinates act trivially. The index of $`K^0`$ in $`\Gamma^U`$ divides $`p^s`$ by the same argument. Since $`K^0`$ contains $`\prod_{i\in U}N_i`$, testing membership reduces to the preceding lemma in $`\prod_{i\in U}\Gamma_i/N_i`$.

Delete the fixed coordinates in this class. Index a matrix $`M`$ by the resulting words with side letters. For each ordered pair $`x,y`$ of such words, for every $`i\in U`$ choose a correction $`h_i(x_i,y_i)\in\Gamma`$ sending $`y_i`$ to a letter confusable with $`x_i`$ whenever possible. Make the choices depend only on the two letters at that position, using the identity on equal letters and when no correction exists. Put

```math
M_{xy}=\mathbf 1_{\{(h_i(x_i,y_i))_{i\in U}\in K^0\}}.
```

The diagonal is one. If distinct $`x,y`$ are confusable in $`H^{|U|}\boxtimes B`$, the corrections exist at every position by the definition of $`H`$. Membership in $`K^0`$ would turn $`y`$ into a word of the original code confusable with $`x`$, hence equal to it. This forces equal side letters and equal orbits throughout. In $`H`$ two letters of the same orbit are confusable only when equal, contradicting distinctness. Therefore $`M`$ vanishes on every such pair.

The membership lemma expresses $`M`$ as a polynomial of degree at most $`C_{|\Gamma|}s`$ in indicators depending on individual ordered pairs of coordinate letters. Group terms according to their set of positions. A term group on $`j`$ positions has at most $`v^j`$ different rows, even in the presence of the side letters. Hence over $`F`$,

```math
\operatorname{rank} M\le
\sum_{j\le\min(n,C_{|\Gamma|}s)}\binom nj v^j=\exp(o(n)).
```

Embed the class in $`X`$ by padding with fixed good letters. Any clique of $`X`$ meets the class in at most $`\operatorname{rank}M`$ vertices since $`M`$ restricts to an identity matrix on the intersection. Fractional covering gives the claimed bound using $`\kappa_f(X)`$.

For the other bound take any admissible block matrix $`A`$ for $`X`$ with block size $`d`$. Restrict it to the class and multiply block $`(x,y)`$ by $`M_{xy}`$. The result is the identity, since $`M`$ kills the edges and $`A`$ kills the distinct nonedges. Its rank is at most $`\operatorname{rank}(M)\operatorname{rank}(A)`$, by writing $`M`$ as a sum of rank-one matrices and using row and column scalings. Divide by $`d`$, take the infimum and sum over classes. This proves (3).

## A single parity can change the rate with auxiliary graphs

The ordinary independence number in (2) cannot replace both upper bounds in (3) in general. Take the nondegenerate alternating form

```math
[a,c]=a_1c_2+a_2c_1
```

over $`\mathbb F_2^2`$. The graph $`G`$ has letters $`(a,b)\in\mathbb F_2^2\times\mathbb F_2`$. For $`a\ne c`$, join $`(a,b)`$ to $`(c,d)`$ exactly when $`b+d=[a,c]`$. There are no edges within a fixed first label. Simultaneously flipping the last bit is an automorphism generating $`\Gamma`$ of order two. Thus $`Q`$ is complete on four vertices and $`H`$ is complete multipartite with four parts of size two.

Let $`K_n`$ consist of the even-parity flips. For the side graph $`B_n`$ take all strings $`x\in(\mathbb F_2^2)^n`$, with adjacency given by $`\sum_i[x_i,y_i]=1`$. Its independence number is $`2^n`$, since the span of any independent set is totally isotropic for this nondegenerate form of dimension $`2n`$, and a subspace of dimension $`n`$ is attained by taking second coordinates zero. Partitioning $`H^n`$ by the last bits gives $`2^n`$ cliques. An independent set of that size is also immediate, so

```math
\alpha(H^n\boxtimes B_n)=4^n.
```

In $`G^n\boxtimes B_n`$ use all words $`((x_i,b_i)_i,x)`$ with $`\sum_i b_i=0`$. They form a $`K_n`$-invariant code of size $`4^n2^{n-1}`$. Equal $`x`$ and distinct bit strings give a distinction inside an orbit. For different $`x,y`$ with adjacent side letters, confusability in all primary positions would imply

```math
0=\sum_i(b_i+d_i)=\sum_i[x_i,y_i]=1,
```

which is impossible. Nonadjacent side letters already distinguish.

Thus index two can give exponential improvement over the full-invariance optimum with a varying auxiliary graph. This example requires no claim about a fixed auxiliary factor repeated independently. The transfer theorems identify situations where ordinary Shannon capacity removes a symmetry requirement. They do not produce a graph of noncomputable ordinary capacity.

# Sharp rounding of independent laws at any number of sites

Let $r\ge2$ sites each have an input set containing $n\ge2$ distinguished inputs, one per label. A zero-one table $C$ on the product of the input sets restricts to the all-equal predicate on the distinguished subtable. Assign to each individual input a probability law on the $n$ labels, fixing the distinguished inputs to the corresponding unit laws. On a tuple with assigned laws $p_1,\ldots,p_r$ the probability of unanimous agreement under independence is

$$
A(p_1,\ldots,p_r)=\sum_{i=1}^n\prod_{j=1}^r p_j(i).
$$

Require $A\le\varepsilon$ on every zero of $C$. A deterministic exact solution uses point masses and has no unanimous label on any zero.

Let $s_1,\ldots,s_r$ be positive integers as equal as possible with sum $(r-1)n+1$, and put

$$
\tau(n,r)=\frac1{s_1\cdots s_r}.
$$

**Theorem.** Below $\tau(n,r)$, feasible independent laws always round to a deterministic exact solution by choosing arbitrary maximizing labels. The same existence implication holds at equality with fixed site-dependent rounding rules except for $(n,r)=(2,2),(2,3)$. For every larger error a finite counterexample exists. For the two exceptions a finite counterexample exists at equality as well.

## The common maximum estimate

Decompose each law into a convex combination of uniform laws on its nested nonempty superlevel sets. If there is a shared maximizing label, every tuple of these sets $U_j$ has nonempty intersection. Put $a_j=|U_j|$ and $h=|\bigcap_j U_j|$. Then

$$
\sum_j a_j\le(r-1)n+h,\qquad
A(\mathrm{unif}(U_1),\ldots,\mathrm{unif}(U_r))=h/\prod_j a_j.
$$

For $h=1$ the product is maximized by using the full sum and balancing the sizes. If $h>1$, lower one $a_j$ by one while lowering $h$ by one in the numerical bound. The ratio $\prod_j a_j/h$ does not decrease because $a_j\ge h$. If some $a_j>h$ take that one for a strict increase. If every $a_j=h$, the overlap is $h^{1-r}\ge n^{1-r}$, and equality with $\tau(n,r)$ is impossible for $n>2$. Indeed the balanced product is at least the product of $(1,n,\ldots,n)$, and is strictly larger when $n>2$. When $n=2$ and $h=2$ the all-full tuple does attain equality.

Consequently the common-maximum estimate is $A\ge\tau(n,r)$. For $n\ge3$ equality on uniform supports requires intersection of size one and balanced sizes with full sum. The complements of the supports then partition all labels other than the common one. For general laws each tuple of positive-weight superlevel sets must attain equality to attain equality for the laws. Fixing the other sites determines the required size at one site by the full sum, so all its nested sets coincide. Thus for $n\ge3$ the laws themselves must be uniform on the indicated supports.

## Rounding at equality

For $r=2$ and $n\ge3$ use the cycle selection of [Rounding.md](Rounding.md). Now suppose $r\ge3$ and $n\ge3$. At the first site choose the least maximizing label and at the second choose the greatest. If they agree at an exceptional tuple with common label $i$, the first complement contains all labels less than $i$ and the second contains all labels greater than $i$. Every other complement must therefore be empty. Balance forces each of the first two complements to have size at most one. This is impossible when $n\ge4$. When $n=3$ it forces $i=2$. At the third site choose the least maximizing label. Its support is full and its law uniform in this case, so it chooses one. This prevents unanimity.

For $n=2$ the threshold is $2^{1-r}$. If all sites share a maximizing label, let $a_j$ denote its probabilities, each at least $1/2$. Then

$$
A=\prod_j a_j+\prod_j(1-a_j).
$$

Expanding $a_j=(1+b_j)/2$ with $b_j\ge0$ shows that equality requires at most one $b_j$ to be positive, since every pair product enters with positive coefficient. With $r\ge4$, let two sites break ties toward each label, using any maximizing label on additional sites. At least one tie of each prescribed kind remains, ruling out unanimity.

For $n=2$ and $r=2,3$, add one input carrying the uniform law at each site. Designate as zeros every tuple using exactly one distinguished input and the added inputs elsewhere, in addition to all prescribed off-diagonal distinguished zeros. All those additional zeros have cost $2^{1-r}$. Any choice of labels on the added inputs gives the same label on at least $r-1$ of them. Choosing the matching distinguished input at the remaining site violates a zero. This proves both endpoint exceptions.

## Counterexamples above the threshold

Fix $\tau(n,r)<\varepsilon'<\min(1,\varepsilon)$ and choose $\delta>0$ so that $\varepsilon'-r\delta>\tau(n,r)$. At each site use the vertices of a finite subdivision of the probability simplex of $\ell^\infty$ mesh below $\delta$. Set the table equal to zero exactly on tuples of vertices with $A\le\varepsilon'$. This gives the required distinguished subtable, and using the vertices as the laws is feasible.

Suppose a deterministic exact solution exists. Each vertex must be colored in its support, by testing against the same distinguished label at every other site. On each face $U$ of size $s_j$ at site $j$, Sperner's lemma gives a small simplex displaying every label of $U$, as explained in [Rounding.md](Rounding.md). Choose a representative vertex $p_{j,U}$ there.

Take tuples of sets $U_j$ of sizes $s_j$ whose complements partition all but one label $i$. The vertices of color $i$ in the selected small simplices must give $A>\varepsilon'$. Only coordinate $i$ can contribute to that overlap. Each representative differs from its color-$i$ vertex by less than $\delta$ in that coordinate, hence

$$
\prod_j p_{j,U_j}(i)>\varepsilon'-r\delta>\tau(n,r).
$$

Multiply over all such tuples. For fixed $j,U_j$, every label in $U_j$ occurs equally often as the common label by permutation symmetry, and each occurs at least once since the remaining complement sizes sum to $s_j-1$. The arithmetic-geometric mean inequality on the coordinates of $p_{j,U_j}$ bounds their geometric mean by $1/s_j$. Thus the geometric mean of the displayed products is at most $\prod_j(1/s_j)$, a contradiction. The proof includes size-one faces, whose small simplex is just their sole vertex.

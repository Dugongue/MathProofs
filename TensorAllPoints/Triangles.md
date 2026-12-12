# Pointed recovery at tensor triangles

**Research draft.** This strengthens the [polynomial-space search from small subspaces](Operators.md), using its notation and §§1–5. We remove the loss from triangles in its density bound. The new acceptance guarantee is at least
$$
 \prod_{j=1}^n\big(1-(d/q)^j\big)
 - (b-1)\frac{q}{(q-1)^2}
 - q^{-n/2+O_q(\sqrt n)}.
 \tag{1}
$$
The same time and space bounds apply. With $q=16$ and $r=2$ the guarantee is positive uniformly in large $n$, since $d/q=13/16<1$ and the infinite product is positive. In characteristic two the local result gives simultaneous recovery records at every projective point except on a source event of probability $q^{-n/2+O_q(\sqrt n)}$, even over the binary field. The separate rank test is still needed in the comparison algorithm.

Continue with the singular path procedure of the companion paper, retaining any triangle found in the three early dependence cases. We work outside the errors there other than triangle existence. Call a triangle perfect when the three marked slices have corank one. For any early dependence reaching a perfect triangle the original root must be its first-mode vertex. Indeed in the case closing at $y_2$ the vertex $y_1$ kills both $x_1,x_2$. In the case closing at $z_2$ the vertex $z_1$ kills $y_1,y_2$ on its preceding side. Both give imperfect triangles. The only perfect case closes at $x_2=x_1$ projectively.

## 1. Imperfect triangles

From a vertex of corank at least two, restart with an outgoing edge to a point other than the corresponding triangle vertex. Continue in cyclic order, requiring each new endpoint independent of all triangle vertices and previous fresh vertices in its mode. Try all choices up to the usual kernel cap. At the first fresh $X$ vertex begin a 33-edge segment, using the same two pencils and basis queue if it completes. We require no independence from points on the path preceding discovery of the triangle.

Globally the probability of any such branch ending at a first dependence is $q^{-n+O_q(1)}$. For a triangle and $j$ further edges there are at most $q^{(3+j-1)n+O_q(1)}$ choices when the last endpoint is dependent. All three orientations have independent endpoint tensors. The repeated departure at the chosen triangle vertex has two independent endpoints and every other fresh departing vertex is independent. Testing each orientation on a complement of all marked points in the remaining mode gives rank at least $(3+j)n-O(1)$. For completed branches the sum of configuration probabilities is at most $q^{O_q(1)}$ and the suffix argument of the companion §3 applies. The extra incoming row at the first fresh $X$ label has a fresh preceding $Z$ label, or the initial triangle $Z$ label if the branch starts there. In either case this row differs from the others. Hence except with the stated small error every imperfect triangle yields frames. Record the original marked point in these frames.

## 2. A vector from a perfect triangle

Choose representatives $x,y,z$ of the three labels and try all scalings. Put $V=X/kx$, $m=n-1$. Identify $Y/ky$ with $V^*$ by $A(-,-,z)$ and $Z/kz$ with $V^*$ by $A(-,y,-)$. The pairing $A(x,-,-)$ then gives an invertible $L\in V\otimes V$, viewed as a map $V^*\to V$. Using any sections to the three quotients write the residual trilinear form as $C\in V^*\otimes V\otimes V$. Changes of sections have the shape
$$
 C_i^{jk}\longmapsto C_i^{jk}+\alpha_i L^{jk}
                   +\beta^j\delta_i^k+\gamma^k\delta_i^j .
$$
All terms involving two marked vectors vanish. Indices range from $1$ to $m$.

Set $S=L L^{-\mathsf T}$. For $0\le h\le3$ define $W_h\in V$ by
$$
           (W_h)^k=\sum_{i,j} C_i^{jk}(S^h)^i_j .
$$
These are intrinsic contractions once sections are chosen. Their changes are $S^{-h}a+S^h\beta+\operatorname{tr}(S^h)\gamma$ with $a=L^{\mathsf T}\alpha$, since $L^{\mathsf T} S^{\mathsf T}=S^{-1}L^{\mathsf T}$. For $i=0,1$ put
$$
 R=S+S^{-1},\quad D_i=W_{i+2}-R W_{i+1}+W_i,\quad
 T_i=(\operatorname{tr}(S^{i+2})+\operatorname{tr}(S^i))I
             -\operatorname{tr}(S^{i+1})R .
$$
The changes of $D_i$ are $T_i\gamma$. The operators $T_0,T_1$ commute. If both vanish, use $v=D_0$, and otherwise use $v=T_0D_1-T_1D_0$. This gives a section-independent vector of $V$ which transports with the marked choices.

Conditional on a specified triangle, the three quotient pairings in initially fixed bases are independent uniform matrices, and independently the residual array is uniform. Conditioning further on perfection makes the pairings uniform invertible. The identifications use just two of them. Thus $L$ is uniform invertible and $C$ is still independent uniform in fixed sections.

## 3. The vector rarely vanishes

Except with probability $q^{-\Omega(m^2)}$ all geometric eigenspaces of $S$ have dimension less than $m/4$. To see this, fix a geometric eigenvalue $\lambda$ with eigenspace dimension $u\ge m/4$. Its degree $d'$ over $k$ is at most four. The space of solutions of $L a=\lambda L^{\mathsf T}a$ has the same dimension $u$ and is defined over $\mathbb F_{q^{d'}}$. There are at most $4q^{d'u(m-u)}$ candidate spaces there. Include the $d'$ conjugates, which have direct sum since they are eigenspaces of $L^{-\mathsf T}L$ for distinct eigenvalues. Put $h=d'u$. In a basis adapted to them over the extension transform $L$ by congruence. The equations on their columns cost $h(m-h)$ independent cross-block entries. In the $h$-square block an entry between two eigenvalue labels can be nonzero only if the labels multiply to one, and is then tied to the transposed entry. Thus at most $d'u(u+1)/2$ entries are free in the square. Rank over the extension lower bounds the cost on ground-field draws by choosing independent pivot columns. The surplus over the space choices is at least $d'u(u-1)/2$. Conditioning on invertibility costs a bounded factor. Summing over dimensions and at most $\sum_{i=1}^4 q^i$ possible eigenvalues proves the claim.

Under this eigenspace bound the powers $I,S,S^2,S^3$ are independent. Indeed the nullity of a polynomial of degree $j$ in $S$ is at most the sum of the $j$ corresponding geometric eigenspace dimensions, by factoring over the algebraic closure. The same argument shows that every nonzero $T_i$ has rank at least $m/2$, by multiplying through by $S$ to obtain a polynomial of degree at most two. The four $W_h$ are independent uniform vectors given $L$ because their coefficient matrices are independent for each output index, with disjoint entries of $C$ across those indices. Consequently $D_0,D_1$ are independent uniform by the two new terms $W_2,W_3$. The chance of $v=0$ is at most $q^{-m/2}$. Summing the conditional errors over all specified triangles costs only a constant by the expected triangle count in the companion paper.

## 4. Lifting and returning to ordinary recovery

For nonzero $v$ try each of its $q$ lifts to $X$ as a new root. These are distinct projective points on a line through $[x]$. Except with probability $q^{-n+O_q(1)}$, no three distinct perfect triangles have collinear first labels. Indeed distinct perfect triangles share no vertex, by uniqueness of both neighbors at a corank-one marking. In each orientation the three endpoint tensors are independent. A combination involving two nonzero coefficients on the first two is a rank-two matrix, whereas the third is rank one. There are at most $q^{8n+O_q(1)}$ choices with collinear first labels and the complement test costs $9n-O(1)$ equations. This proves the assertion.

Therefore at most one of the new roots can itself be on a perfect triangle. Fewer than $q-1$ can be exceptional invertible points by the companion §4. At a remaining root apply the companion procedure, allowing imperfect-triangle recovery but no further perfect-triangle recursion. The root either yields frames directly or through an allowed restart. Transport the original pointed marker in those frames. This succeeds for every original point on a perfect triangle outside the indicated exceptional events. All additional enumerations have bounded depth with the same kernel cap and constant extra choices at fixed $q$, proving (1) by the same joins and scans as in the companion §5. $\square$

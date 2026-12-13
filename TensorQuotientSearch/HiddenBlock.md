# Finding a large special linear block without being given its coordinates

Let $k=\mathbb F_q$ and let $T:X\times Y\times Z\to k$ be a trilinear form, with $\dim X=n$. Write $G_T$ for the projection onto $\mathrm{GL}(X)$ of its automorphism group. A special linear block of dimension $m$ means that, for some direct sum $X=W\oplus U$ with $\dim W=m$,
$$
 \{\,g\oplus I_U:g\in\mathrm{SL}(W)\,\}\ \le\ G_T.
$$
The block need not be invariant under $G_T$. No lifts to the other modes are supplied or required to compose coherently.

**Theorem.** Suppose $G_T$ contains a special linear block of dimension $n-d$. There is a deterministic reduction to ordinary three-tensor isomorphism decision over $k$ that recovers the full set of determinant triples of transporters from $T$ to any $S$ of the same format, with one actual transporter for each attainable triple. The work outside the oracle and the number of queries are
$$
                  q^{O(d+1)}\operatorname{poly}(L)
$$
where $L$ is the input bit length including the field data. Each query has length polynomial in $L$. The decomposition, its dimension and any stabilizer generators are unknown. The algorithm is exact on every pair, with the bound applying for any such block in any mode.

In particular this gives polynomial overhead for fixed fields and logarithmic codimension. It includes the case of an entire mode with projected group containing its special linear group. The result concerns [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). It gives no polynomial bound for arbitrary projected groups.

## Ordinary queries

Write $T=S\circ(g_X,g_Y,g_Z)$ for a transporter and take the determinants in the given coordinates. In ordinary decision queries we may prescribe maps on vectors and on vectors modulo matched subspaces. A subspace is specified by an inclusion on an extra space, and a quotient by a surjection with that kernel. Marking vectors then specifies their images. In particular we can test membership of a given matrix in $G_T$ by prescribing every basis image in a source-to-source query.

For completeness, polynomial lists of marks reduce to ordinary decision. Give each occurrence in a linear or bilinear map or tensor a private copy of its space, linked by an identity. Use the direct sum of all spaces and copies, and include the multiplication of a split coordinate algebra with one idempotent per summand, acting by the coordinate projections. A fixed linear shift along the idempotent basis eliminates all their permutations. Thus comparisons preserve all summands individually. Sum the marked tensors over their private occurrences by order and variance pattern, and likewise collect the identity links as one map. Distinct blocks impose the original equations separately. This leaves a constant list of tensors of bounded order on a constant number of spaces. Apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). If equal sides are needed, extending by zero coordinates preserves equivalence since comparisons induce isomorphisms on the quotients by the flattening kernels, which lift using arbitrary isomorphisms of the original kernels.

## Spanning every large subspace

For $0\le r<n$ there is a list of $q^{O(r+1)}\operatorname{poly}(n)$ vectors in $k^n$ whose intersection with every subspace of codimension at most $r$ spans that subspace. Use an extension $E/k$ of smallest degree with $|E|>4n q^{r+1}$ and list
$$
       (\operatorname{Tr}_{E/k}(\alpha\beta^i))_{0\le i<n},
       \qquad \alpha,\beta\in E.
$$
The field can be constructed within the stated bound by exhaustive search for a monic irreducible polynomial and trial division.

Each nontrivial additive character averages to at most $n/|E|$ in absolute value. Indeed by nondegeneracy of the trace pairing it is obtained by applying a fixed nontrivial character of $k$ to a nonzero linear form. Averaging in $\alpha$ gives zero unless $\beta$ is a root of the resulting nonzero polynomial of degree below $n$.

Thus the fraction in any subspace differs from its true density by at most $n/|E|$, by averaging the characters trivial on the subspace. A subspace of codimension at most $r$ has strictly more list entries than any of its hyperplanes, since the density difference is at least $(1-1/q)q^{-r}$. This proves the spanning assertion.

## Two families of transvections

First test ordinary equivalence and stop on failure. We try $d=0,1,\ldots$ in order until successful, trying each of the three modes at every value and calling the selected one $X$. For a trial put $m=n-d$. We need only consider $m\ge3$ and $n-2d-1>0$. Once either fails, perform the unnormalized search below, since $n=O(d+1)$. If a mode has dimension zero the form vanishes and diagonal matrices give all possible determinants on positive-dimensional modes, with determinant one on empty modes.

Take the list for $r=d+1$ in $X$ and its dual analogue in $X^*$. Try every pair $x,f$ with $f(x)\ne0$, scaling $f$ to arrange $f(x)=1$. For each pair compute subspaces of
$$
 \begin{aligned}
 P_f&=\{y\in\ker f:I+t y f\in G_T\ \text{for all }t\in k\},\\
 Q_x&=\{\ell\in X^*:\ell(x)=0,\ I+t x\ell\in G_T\ \text{for all }t\in k\}.
 \end{aligned}
$$
These sets are linear spaces. For example the two operators $yf,y'f$ with $f(y)=f(y')=0$ have product zero, so the transvections add their vectors under multiplication. Scalar closure follows from the quantifier on $t$. Test every list entry in the appropriate space by ordinary queries for all $t$ and span the successful entries. The resulting subspaces always lie inside $P_f,Q_x$ even when the trial promise fails.

Accept the pair if evaluation between the two computed subspaces has rank at least $m-1$. Choose $m-1$ vectors $y_i$ and covectors $\ell_i$ in them with $\ell_i(y_j)=\delta_{ij}$. Adjoining $x,f$ gives dual lists of length $m$.

The span of the vectors and the common kernel of the covectors give an explicit special linear block and its complement. Indeed we have all elementary transvections in the first row and column of this block. For distinct $i,j$ the commutator of $I+t y_i f$ and $I+x\ell_j$ is $I+t y_i\ell_j$. These elementary matrices generate the entire special linear block and fix the complement pointwise.

If the hidden block exists, the lists span $W$ and $U^\perp$ on intersection. Since these pair perfectly, some tested $x,f$ lie in those two spaces with $f(x)\ne0$. Then $P_f,Q_x$ contain $W\cap\ker f$ and $U^\perp\cap x^\perp$, respectively. These subspaces have codimension $d+1$ and pair perfectly, so the lists recover enough vectors to pass the test. Ordinary equivalence ensures existence also at the target. The trial succeeds once it finds blocks at both ends, which may be unrelated.

## A normalization preserving all determinant classes

Each element of either visible special linear block lifts to an automorphism having determinant one on **all three** modes. Indeed the projected block is perfect for $m\ge3$, since its elementary generators are commutators. Express its element as a product of commutators and lift the factors separately before taking their commutators. This is an existence assertion.

Fix $b=n-2d-1$ vectors of a basis of the visible source block and prescribe their images to be the first $b$ vectors of a basis of the visible target block. Denote the blocks by $W_T,W_S$. For every transporter with first matrix $g$, the intersection
$$
                        g W_T\cap W_S
$$
has dimension at least $2m-n=b+1$. Choose $b$ independent vectors in this intersection. Precompose by a source lift sending the prescribed source vectors to the inverse images of that frame. Postcompose by a target lift sending the frame to the prescribed images. Both actions are possible because $\mathrm{SL}_m$ is transitive on ordered independent frames of length below $m$, by adjusting a spare basis image. The determinant triple is unchanged. Thus the single prescribed comparison realizes **every** originally attainable determinant triple.

## Completing the first matrix

In the fallback use $b=0$. Otherwise retain the prescribed frame. In either case use complete flags in the spans of the two frames matched by the prescribed map. Extend the source frame to a basis. For each next basis vector try all images modulo the target frame span, at most $q^{n-b}$ possibilities. Then refine the image one flag step at a time, with $q$ choices per step. Each such test is an ordinary query with the preceding conditions retained. Continue with any feasible choice. This recovers an attained first matrix of a normalized transporter.

Repeat the same procedure on the source compared to itself, fixing the initial frame pointwise. At each step fix every preceding mark to its own value, try every possible next image and complete one feasible first matrix for each accepted choice. The resulting matrices generate the first-mode projection of the frame stabilizer. Indeed the chosen representatives realize all possible images for the next mark under the group fixing the preceding marks. Multiplying by the inverse of the appropriate representative fixes that next mark as well. After the chain the first matrix is the identity. The chain and all its completion tasks have polynomial length and cost $q^{O(n-b+1)}\operatorname{poly}(L)$ in total.

## Lifting fixed first matrices

Here we recall the linear algebra for this step to make the witness assertion explicit. Fix any attained first matrix $g$. Write $A_i$ for the matrices of the slices of $T$ at the source basis and $B_i$ for those of $S$ at the images under $g$. We need invertible $P,Q$ with
$$
                 P A_i=B_i Q  \quad\text{for every }i .
$$
The last two mode matrices are $P^{-\mathsf T},Q$. Regard the slices as a list of maps between two spaces. Endomorphisms of a list are pairs of operators on these spaces intertwining every map. They form an algebra computed by linear equations and represented by block diagonal matrices.

For the direct sum of the two lists compute the endomorphism algebra, its radical and explicit quotient onto a product of matrix algebras over finite extensions, using [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). This is deterministic in time polynomial in the dimensions, $\log q$ and the characteristic. Let $e,f$ be the two complementary projections onto the lists. They are conjugate by a unit since the two lists are isomorphic. In each quotient factor choose a conjugating matrix by mapping their image and kernel bases. Lift the tuple to $u$ in the algebra and replace it by
$$
                  v=fue+(1-f)u(1-e).
$$
Its quotient image is unchanged, so it is a unit by nilpotence of the radical. Now $ve=fv$. Restriction to the first summand gives the desired pair $P,Q$.

The kernel of projection onto the first matrix is the unit group of the endomorphism algebra $A$ of the source list, using the same convention $P^{-\mathsf T},Q$. Compute the radical $J$ and the quotient of $A$ as above. On each of the two representation spaces take the layers of the filtration by powers of $J$. For each quotient factor $\mathrm{Mat}_s(E)$ let $a,b'$ denote the total multiplicities of its natural module across these layers on the two spaces respectively. Compute them by taking dimensions of images of the first diagonal matrix unit on the layers and dividing by $[E:k]$. The determinant contribution of a unit in this factor is
$$
               (1,t^{-a},t^{b'}),\qquad
               t=\operatorname{Norm}_{E/k}(\det_E u).
$$
Indeed on each natural module the ground-field determinant is the norm of the extension-field determinant, and determinants multiply over the layers. The factors vary independently since units lift modulo the radical.

One can obtain actual lifts for generating contributions in time polynomial in $q$ and $[E:k]$. For each prime $\ell\mid q-1$ start with a generator of the $\ell$-part of $k^\times$ by enumeration. Repeatedly take an $\ell$th root in $E$ until its order is the full $\ell$-part of $|E|-1$. At every nonfinal stage such a root exists by cyclicity and has order multiplied by $\ell$. Its final norm generates the $\ell$-part of $k^\times$. Put the final element in one diagonal entry of the quotient factor with identity elsewhere and lift.

For clarity, root extraction here requires no large-field enumeration. The polynomial $X^\ell-u$ splits into distinct linear factors whenever this step is called. In its quotient algebra, split the roots by their trace coordinates over the prime field. For each basis element $c$ of $E$ over $\mathbb F_p$ compute $\operatorname{Tr}_{E/\mathbb F_p}(cX)$ modulo the polynomial by summing successive Frobenius powers. Take gcds with each of its $p$ translates by constants, refining the factors found so far. The trace pairing separates every two roots, so this yields the linear factors.

Finally lift the first-mode representatives from the preceding chain and adjoin the kernel determinant contributions. Their determinant triples generate the full image of the frame stabilizer, since the first matrices generate the projection and any missed factor lies in the kernel. Close the image explicitly in $(k^\times)^3$, retaining products of actual witnesses. Composing these with the single normalized transporter gives one witness per attainable triple. The normalization proves completeness for the original task. Since $n-b=O(d+1)$ and first successful trials can only improve the bound, this proves the theorem. $\square$

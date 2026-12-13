# Squared factorial monomial growth in special linear tensor comparison

Let $k=\mathbf F_q$, $q>2$, $n\ge4$, and $X=(k^n)^{\otimes 3}$. An encoding $F$ assigns to each $A\in X$ a list of tensors on fixed named spaces $E_i$ over $k$. Each output tensor uses at most three factors, possibly repeated or dualized. The target action is by $H=\prod_i\mathrm{GL}(E_i)$. Write $d=\max_i\dim E_i$.

Suppose that

1. $F(A)$ and $F(B)$ are $H$-equivalent exactly when $A,B$ are $\mathrm{SL}_n(k)^3$-equivalent.
2. For every $g\in \mathrm{SL}_n(k)$ acting on the **first** input index, there exists $h\in H$ such that $F(gA)=hF(A)$ for **all** $A$. The lifts need not form a representation.

Work in any fixed bases. Represent the output entries by reduced polynomials in the input entries, of individual degree below $q$. These are unique by interpolation. Let $M$ be the number of distinct monomials across all the output entries.

**Theorem.** Let $b$ be an integer with $0\le b<\lceil n/3\rceil$. Then
$$
 d\ \ge\ \binom n{b+1}
 \qquad\text{or}\qquad
 M\ \ge\ \left(\frac{n!}{(3b+1)!}\right)^2.
$$
For $q>3$ we may replace $(3b+1)!$ by $(3b)!$. In particular polynomially bounded dimensions require $\Omega((n!)^2)$ distinct monomials. No degree bound is assumed. An arithmetic circuit can represent many monomials succinctly. The result leaves general polynomial-time reductions in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) open.

## A family separated by a diagonal change

Consider $A$ with first-mode slices
$$
 E_{11},\ldots,E_{n-1,n-1},\qquad
 E_{nn}+\sum_{i=1}^{n-2}E_{i,i+1},
$$
where the $E_{ij}$ are matrix units. Every automorphism of $A$ has determinant product one.

To see this, the only rank-one lines in the slice span are those of the first $n-1$ slices. Any nonzero last coefficient gives a nonzero bottom-right entry and a nonzero entry in the disjoint upper-left block. Consequently the second and third matrices of any automorphism permute the first $n-1$ coordinate lines with a common permutation. Neither matrix can mix its last column into the first $n-1$ rows. Indeed the image of the last slice under the two matrices belongs to the slice span, so the off-diagonal parts of its last row and column must vanish. Only $E_{nn}$ can contribute there, and each last column has nonzero final coordinate.

Thus both matrices are monomial. Their common permutation preserves the off-diagonal path $1\to 2\to\cdots\to n-1$, so it is the identity. The induced action on the slice space scales each slice separately, forcing the first matrix to be diagonal as well. The coefficients at $(i,i,i)$ give product one for each triple of diagonal entries, as required.

For $q>3$ we may instead take all slices $E_{ii}$. The same rank-one argument forces monomial matrices with a common permutation. The three scalars at each matched position multiply to one, so the determinant product belongs to $\{1,-1\}$.

In either construction apply any two permutations $\sigma,\tau$ independently on the second and third indices to obtain $A_{\sigma,\tau}$. The determinant restriction on automorphisms persists by conjugation. Choose a first-mode diagonal matrix $D$ with determinant different from one in the first construction, or outside $\{1,-1\}$ in the second. For every $B=A_{\sigma,\tau}$, the tensors $B,DB$ are special-linearly inequivalent. Otherwise composing with the inverse of a special linear transporter would give a forbidden automorphism of $B$. By assumption 1 their encodings are inequivalent.

## Weights of the output spaces

Suppose $d<\binom n{b+1}$. Consider the subgroup
$$
 J_0=\{(g,h)\in\mathrm{SL}_n(k)\times H: F(gA)=hF(A)\ \text{for every } A\}.
$$
Apply the torus lifting proof of [The exact dimension of a trilinear determinant marker](../TrilinearDeterminantMarkers/README.md) to $J_0$. This part of that argument is group theoretic. A minimal subgroup surjecting onto the first factor is perfect with kernel in the Frattini subgroup. The kernel acts faithfully on the family of output spaces, so the same dimension bound on each space separately eliminates its prime-to-characteristic part, using central closure as there. Indeed $b+1\le\lceil n/3\rceil$. This gives a lift of the determinant-one diagonal group whose weight multiplicities on each $E_i$ are invariant under coordinate permutations.

By the no-majority argument of that proof, including its small-dimension refinement, each weight has a strict majority value in any representative modulo constant vectors. Subtract that value. The resulting representative has support at most $b$ because a support of size $j$ up to $n/2$ costs at least $\binom nj$ dimensions. On each weight space let the full diagonal group act by this representative. Use its negative on duals.

In weight bases each output coordinate has a specified full diagonal weight $u$ supported on at most $3b$ positions. An invertible change of output bases leaves the union of the monomial supports unchanged. For each input monomial in that coordinate, write $v\in(\mathbf Z/(q-1))^n$ for its exponent sums in the successive first-mode slices, reduced modulo $q-1$. By equivariance under the lifted torus, and independence of reduced monomials, $v=u+\alpha\mathbf1$ for a residue $\alpha$.

## Counting the permutation pairs

Call a monomial exceptional if it occurs in some output coordinate with $\alpha\ne0$. Every exceptional monomial uses at least $n-3b$ first-mode slices because $v_i$ is nonzero wherever $u_i=0$ in that occurrence.

For each pair $\sigma,\tau$, some exceptional monomial is nonzero at $B=A_{\sigma,\tau}$. Otherwise all exceptional terms vanish at both $B$ and $DB$, since a diagonal matrix preserves the zero pattern. Every remaining term transforms by the assigned full diagonal character of its output coordinate. Thus the maps just constructed on the $E_i$ send $F(B)$ to $F(DB)$, contradicting inequivalence.

Now fix an exceptional monomial. If it is nonzero on $B$, each slice $i<n$ used by the monomial determines both $\sigma(i)$ and $\tau(i)$, since the only available entry there is $(i,\sigma(i),\tau(i))$. Hence at least $n-3b-1$ images in each permutation are specified. This monomial accounts for at most $((3b+1)!)^2$ pairs. In the all-diagonal construction every used slice specifies both images, improving the bound to $((3b)!)^2$. Counting all $(n!)^2$ pairs proves the theorem. For polynomially bounded $d$, choose $b$ constant with $b+1$ above the degree of the polynomial. $\square$

The permutations in this count produce separate test inputs. No common lift of a second-mode or third-mode permutation is required. The argument permits arbitrarily many output spaces and tensors. It still requires an output lift working on every input for each first-mode special linear map, and gives no lower bound for general decision algorithms acting jointly on the input pair.

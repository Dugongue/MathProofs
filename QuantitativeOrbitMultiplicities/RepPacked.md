# Full multiplicity comparison at determinant size of order $m^5$

Over $\mathbb C$ let $\Omega_n$ be the affine determinant orbit closure in the space of degree-$n$ forms in $n^2$ variables, and let $Z$ be the orbit closure of any single $L^{n-m}f$ with $L$ linear and $f$ of degree $m$ using at most $r$ variables. The coordinate-ring multiplicity of polynomial weight $\lambda\vdash nd$ in degree $d$ is denoted $M_X(\lambda)$ for a cone $X$, with conventions as in [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md).

**Theorem.** There is an absolute $C$ such that if $m\ge1$, $r\ge m^2$ and $n\ge C r^{5/2}$ then
$$
                 M_Z(\lambda)\le M_{\Omega_n}(\lambda)
$$
in every degree and partition. This includes the permanent at $n\ge C m^5$, with either internal or external padding. The result concerns multiplicity inequalities on the full closures. It does not preclude individual equations or distinguish particular copies inside an isotypic component.

The main construction encodes many independent choices inside a single highest-weight polynomial. Some labels force prescribed rows of the alternating columns. The remaining positions occur in groups where a permutation of labels can contribute only if it is repeated an even number of times. This allows many choices in parallel without sign cancellation.

We can assume $r$ sufficiently large by increasing $C$. Indeed in the bounded range one may use the bound of [the elementary multiplicity proof](../PaddedMultiplicityComparison/RepMultiplicity.md) with enlarged auxiliary dimension and the same fixed forms.

## 1. A cutoff ignoring five transverse directions

Assume $M_Z(\lambda)>0$. By the column argument of [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md), the tail $\mu=(\lambda_2,\lambda_3,\ldots)$ has at most $r$ rows and area $S\le md$. Use variables $t,y_1,\ldots,y_r$. Write $c_h$ for the number of columns of height $h$ in $\mu$ and put
$$
 U=\sum_{i>5}\mu_i=\sum_{h\ge6}(h-5)c_h .
$$
For evaluating highest-weight polynomials on $Z$ it suffices to use padded forms with $L=t$. Indeed a general linear substitution gives $L$ a nonzero $t$ coefficient, the shear $t\mapsto t+\ell(y)$ removes the other terms without changing the evaluation, and one can absorb the scalar into $f$. Variables beyond these $r+1$ do not enter the polynomial by its weight.

We claim the desired comparison if
$$
                     \binom{m+5}{5}+U\le n.                  \tag{1}
$$
Suppose an ambient highest-weight polynomial is nonzero on $Z$. Substitute $t^{n-m}F$ with $F$ a completely general degree-$m$ form in these variables. Some coefficient monomial in the result has nonzero coefficient. Retain all coefficients involving only $t,y_1,\dots,y_5$ and, among the others, just those of the chosen monomial. The result is still nonzero somewhere, and we may take the leading coefficient to be one by homogeneity.

Every such specialization is a size-$n$ determinant. Use a rooted tree with one vertex for every monomial of degree at most $m$ in $y_1,\ldots,y_5$, rooted at $1$, choosing as parent the monomial obtained by removing one factor. Direct the edges away from the root, labeled by that factor. For a retained monomial involving later variables, start at its first-five part and append a private path labeled by its later factors. These appended paths require at most $U$ vertices by the weight of the chosen coefficient monomial. To include any nonconstant transverse monomial in the form, close the path from the root by using its **last factor on the return edge**. More explicitly, use the parent of its final vertex as the tail of an edge to the root, labeled by the last factor times the desired signed coefficient. For paths of length one this is a loop. Sum parallel entries and add $t$ to every diagonal. Every directed cycle other than the diagonal $t$ terms passes through the root, follows the unique tree path and returns by one of the added edges. Thus the determinant gives exactly the desired coefficients, using sign $(-1)^{j-1}$ for length $j$ and padding with $t$ entries up to size $n$. This proves the claim by inclusion of restriction kernels on the ambient highest-weight space.

## 2. Two upper bounds in one estimate

Otherwise assume $U>U_0=C_0 r^{5/2}$ with $C_0$ a sufficiently large fixed constant, taking $C$ in the theorem large enough by (1). We use
$$
          M_Z(\lambda)\le (S+1)^{20r}(U+1)^{4r^2}.          \tag{2}
$$

Indeed on the slice $L=t$, the form $F$ varies by at most $r$ substitutions of linear forms in $r+1$ variables into a single $f$. Remove the common power $\max(0,d-S)$ of the leading coefficient from all coefficient monomials since at most $S$ factors can use transverse variables. The remaining factors involving only $t,y_1,\ldots,y_5$ give polynomials of degree at most $mS$ in at most $6r$ substitution parameters. The other factors number at most $U$, giving degree at most $mU$ in at most $r(r+1)$ parameters. Bounding the span of products by the product of the two dimensions proves (2), since $m\le U\le S$.

### When the first five rows dominate

Suppose $S+1>(U+1)^r$. The upper bound is at most $(S+1)^{24r}$. Since $\sum_{h\ge6}h c_h\le6U$, some $h\le5$ satisfies $c_h\ge S/30$ for large $r$. Use $k=100r$ algebraically independent rectangular-tail functions of height $h$ on a determinant family with leading coefficient one. Their total widths and total degrees are $O(r^2)$. For $h=1$ this follows from the even widths $2,\ldots,2k$ in [the elementary proof](../PaddedMultiplicityComparison/RepMultiplicity.md). For $2\le h\le5$ use [the short basis construction](../PoweringAndDeterminantMultiplicities/RepSharper.md) with $k$ functions and monomial degrees at most $7+k$, using $O(k^2)$ vertices. These estimates fit in size $n$.

Take all products with exponents from zero through $\lfloor\sqrt S\rfloor$. Their total widths and degrees are $O(r^2\sqrt S)$, less than $c_h/2$ and $d/4$ respectively for large $r$ since $S+1>(U+1)^r$. Pigeonholing total width gives more than $(S+1)^{24r}$ products of identical tail. Bring them to one degree by the leading coefficient, preserving independence on the test family. The remaining tail after removing these columns has area at least $S/2$. By the group construction of [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md) realize it in degree at most $3S/r\le d/4$ for large $r$. Multiply by this fixed nonzero highest-weight function, then by a common power of the leading coefficient to reach degree $d$. Irreducibility preserves independence. This finishes the case.

Henceforth $S+1\le(U+1)^r$. It suffices by (2) to construct more than $(U+1)^{24r^2}$ independent functions of the required weight.

## 3. Placing the columns

Set
$$
 K=100000\,r^2,\quad R=\lfloor r^{1/100}\rfloor,\quad
 l=\lfloor U/U_0\rfloor,\quad
 j_0=2\lceil10\log r\rceil,\quad q=2j_0 .
$$
Use natural logarithms. A packet consists of $2j$ columns of equal height $h$ in the tail, in two consecutive groups of $j$ columns. The even integer $j$ will be common to all selected packets. Each packet has $B_h$ choices of position, called blocks, each a disjoint set of row indices within that packet.

* If $\sum_{6\le h<q} h c_h\ge U/2$, use just these heights, take $j=6\lceil r^{9/20}\rceil$, and let $B_h=1$ with block the first six rows.
* Otherwise $\sum_{h\ge q} h c_h\ge U/2$. Use these heights, $j=j_0$, and $B_h=\lfloor h/q\rfloor$, taking the first $B_h$ consecutive blocks of $q$ rows starting with row one.

Select at most $\lfloor c_h/(4jl)\rfloor$ packets per permitted height until the total number $P$ of pairs (packet, block) first reaches $K$. Thus $K\le P<K+r$. Indeed in either case $B_h\ge h/(2q)$, so the capacity is at least
$$
                 \frac{U}{16qjl}-r^2>K
$$
for large $r$. Here $qj=o(\sqrt r)$. The selected columns form a diagram $\nu$. Even $l$ copies of it use at most half the available columns at each height. Its area $W$ obeys
$$
                  2jP\le W\le4jqP=o(r^{5/2}),
                  \qquad W/r^2\longrightarrow\infty.
$$

## 4. Varying entries with fixed row counts

For every pair (packet, block) choose a menu of $R$ pairs $(\alpha,\beta)$ of monomials of degree $j$ in the rows of that block. The product $\alpha\beta$ is fixed throughout the menu. All monomials used in all menus are distinct, and no row occurs more than $j/2$ times in a monomial.

In the six-row case take exponent vectors $\alpha$ summing to $j$ near $(j/6,\ldots,j/6)$, with $\beta_i=j/3-\alpha_i$. There are $\Omega(j^5)$ disjoint complementary pairs by varying the first five coordinates independently within $j/100$ of the center, deleting the fixed point and pairing complements. In the other case take complementary squarefree monomials of degree $j$ in $2j$ rows. There are $\binom{2j}{j}/2$ choices per block. Both counts exceed $PR$ for large $r$, even if every packet uses the same block.

Choose one menu entry at each pair (packet, block). In each of the first $j$ columns of its packet mark one position in that block so the marked rows give the multiset $\alpha$. In the last $j$ columns do the same for $\beta$. Thus every column of height $h$ has $B_h$ marked positions. In each half-packet use $B_h$ fresh labels, each assigned one marked position per column, with each label staying in its block. Each such label has capacity $j$, meaning its number of positions in the tail. The numbers $A_i$ of unmarked positions per row are independent of all choices, and $A_i\ge\nu_i/2$ because no row is marked more than half the time in any packet reaching it.

### Forcing the unmarked positions

Assign anchor labels to all unmarked positions, with distinct capacities greater than $j$, independent of menu choices. A label will either be confined to one row or use two rows, the positions in the earlier row being in columns too short to reach the later row.

For each row with $0<A_i<40r$, give its unmarked positions one label and raise its capacity to a distinct integer in $[41r,42r]$ using unmarked positions from one row still having at least $200r$ available. Such a row exists at every step since $\sum A_i\ge W/2\gg r^2$ with ratio tending to infinity, and these operations use at most $42r^2$ positions. Take the rightmost available positions of the donor. They lie beyond the short row since $\nu_i\le 2A_i<80r$. Each remaining nonempty row has a count $a\ge40r$. Split it into two groups of distinct capacities $b,a-b\ge r$ avoiding all earlier capacities. At most $4r+1$ of the candidate integers are forbidden because there are at most $2r$ anchor labels altogether. These capacities exceed $j$ for large $r$.

Add a top box above each column, using fresh labels in groups of at most $j-1$ boxes each. Thus at most $4P+1$ top labels are needed. The total number $D'$ of labels (including $2P$ marked labels and all anchors) is at most $8K$ for large $r$. Append singleton columns on the right to bring each label to exactly $n$ occurrences, possible since $W<n$. As in [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md), alternate each column on the initial basis segment of its height, and contract according to these labels with $D'$ copies of the same degree-$n$ symmetric tensor. This gives a highest-weight polynomial with tail $\nu$ if nonzero.

## 5. A common family of determinants

For each anchor $a$ of capacity $b_a$ let $M_a$ be the product of the variables of its rows, with one factor per position. This monomial is independent of menu choices. Use
$$
 F=t^n+\sum_a z_a t^{n-b_a} M_a
       +t^{n-j}\sum_\gamma x_\gamma\gamma ,
$$
where $\gamma$ runs over all monomials in the menus, with independent coefficients. The cycle construction in [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md) uses at most
$$
                    1+W+2jPR=o(r^{5/2})
$$
vertices since $j=O(r^{9/20})$ and $R\le r^{1/100}$. Thus this whole family lies in $\Omega_n$.

In each highest-weight polynomial evaluated on this family, order the variables $z_a$ lexicographically by decreasing capacity. The largest possible exponent vector is bounded above lexicographically by the all-ones vector. Indeed singleton columns supply only $t$. Only the largest-capacity anchor can receive the corresponding transverse degree, and once assigned it is full. Continue in decreasing order. For the all-ones coefficient the anchors therefore receive exactly their assigned terms. Each short-row variable of such a term must go into the positions in its short row, since the additional positions lie in columns too short. All remaining anchor positions also receive their assigned row variable. Top labels must take pure $t$, having capacity less than $j$. Each marked label must therefore take a degree-$j$ transverse term.

Each degree-$j$ monomial of the test family is supported in a single block. Within any half-packet the same marked labels occur in all $j$ columns, with exactly one remaining position per block per column. Hence the assignment of labels to blocks is a permutation repeated in every column. Relative to the assigned row order its total sign is the sign of that permutation raised to $j$, which is positive. The assignment within each block is then forced. The identity assignments contribute, so the coefficient of $\prod_a z_a$ is a nonzero scalar times
$$
                     \prod_{\text{packet, block}} x_\alpha x_\beta.
$$
Factors from normalizing symmetric tensors are positive rationals. This proves the asserted leading term without cancellation.

Take products of $l$ of these highest-weight polynomials. For each pair (packet, block) the multiset of $l$ menu selections can be prescribed independently, simply by distributing its selections across the factors. Different such lists give different leading coefficient monomials, by disjointness. All products use the same top exponent in the $z_a$. Taking one per list gives at least
$$
                  \binom{l+R-1}{l}^{P}
$$
linearly independent functions on $\Omega_n$. This is greater than $(U+1)^{24r^2}$ for sufficiently large $r$. Indeed the binomial coefficient is at least both $R$ and $l+1$, so its logarithm is at least $(0.009\log r+\log(l+1))/2$. Also $\log(U+1)\le 3\log r+\log(l+1)$ for large $r$ with $C_0$ fixed.

## 6. Restoring the requested weight

The products have degree
$$
                 lD'\le 8K U/U_0\le d/4
$$
for $C_0$ sufficiently large since $U\le md\le\sqrt r\,d$. Remove the used columns from $\mu$. At least $S/2$ boxes remain, more than $161r^2$ for large $r$. The block construction of [the occurrence proof](../PaddedMultiplicityComparison/RepWeights.md) realizes this remaining tail in degree at most $3S/r\le d/4$. Multiply by the corresponding function and then by the leading coefficient to bring the total degree to $d$. These common multipliers preserve independence in the domain $\mathbb C[\Omega_n]$. The resulting highest weight is $\lambda$ since the degree and tail agree. This proves the theorem.

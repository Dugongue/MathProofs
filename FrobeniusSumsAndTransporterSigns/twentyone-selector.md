# Evaluating the identity selector on the marked orbit

This note studies the **individual denominator** from the Frobenius construction with the identity selector
$$
L(U)=\prod_{i,j}(1-(U_{ij}-I_{ij})^2).
$$
Products over all vertices are understood. The distinction from the weight $1$ on rigid inputs, and from the explicit denominator of [the global formula](twentyone-global.md), is essential.

For an isomorphic ternary pair $x,y$ let $X$ be the set of rational comparisons. For an explicitly chosen translating tuple $g$ over a finite extension write $B=g^{[3]}g^{-1}$. The denominator on $g\tilde y$ is
$$
\mathcal L_B(F L)=\frac{C_1(B)}{C(B)}\,Z(g),
\qquad Z(g)=\sum_{U\in X}L(gU),
$$
where $C=\prod_i(\det B_i)^{n_i}$ and $C_1=\prod_i\det B_i\prod_e\det B_{o(e)}$ as in the interpolation proof. The prefactor is known and nonzero. Only **actual marked orbit points** are used in all requests below.

At a ternary translating tuple, $Z(g)$ is one or zero according as $g^{-1}$ is a comparison or not. In particular at $g=I$ it distinguishes equality of the tables. Both numerator and denominator with this selector vanish at a distinct isomorphic ternary target. Passing to extensions changes the information considerably.

## Rigid comparison

**Theorem.** On rigid isomorphic diagrams, evaluating $Z$ at explicit translates over polynomial-degree extensions and finding the entire unique matrix tuple are equivalent by deterministic polynomial-time Turing reductions. The same holds for the corresponding numerator with any designated determinant product. In particular being able to evaluate the identity-selector denominator suffices for much more than deciding a sign.

If $U$ is the unique comparison, evaluation from it is direct. For the converse let $m$ be the largest vertex dimension. Ignore zero-dimensional vertices. Choose an extension and an element $\alpha$ of degree greater than $m$ with field size greater than $2m+2$. These fields have deterministic constructions in fixed characteristic as in [Shoup](https://www.shoup.net/papers/detirred.pdf).


On each space of dimension $n$ choose the translating matrix
$$
G=I+\mathbf 1 v^t,\qquad v^t=(\alpha,\alpha^2,\ldots,\alpha^n).
$$
The determinant is $1+v^t\mathbf 1\ne0$. Every entry of $Gu$ is outside $k$ for every nonzero ternary vector $u$, by linear independence of $1,\alpha,\ldots,\alpha^n$. Therefore all factors of $L(GU)$ are nonzero.

To read the $(j,i)$ entry of the unknown matrix at one vertex, replace row $i$ of its translating matrix by $t e_j^t$. All nonzero $t$ give invertible matrices. Indeed $(G^{-1})_{ji}$ is nonzero by the rank-one inverse formula. The unaffected rows contribute a fixed nonzero scalar. The variable part is
$$
\big(-t U_{ji}-t^2U_{ji}^2\big)
\prod_{l\ne i}(1-t^2 U_{jl}^2).
$$
Interpolate through degree $2n$ from nonzero parameters. A zero linear coefficient means $U_{ji}=0$. Otherwise the quadratic coefficient divided by the linear coefficient equals $U_{ji}$. For the numerator first remove the known prefactor and $\chi(g)$. The remaining unknown multiplier $\chi(U)$ cancels. This reads all entries with polynomially many queries. It does not apply to the unweighted rigid denominator, which is just the known prefactor.

### One query without changing the pair

In fact one evaluation on the original pair suffices. Choose $\alpha$ as above and $t$ of degree three over $k(\alpha)$. Number the rows globally from one to $b$, where $b$ is the sum of the dimensions. In each block use $v=(\alpha,\alpha^2,\ldots,\alpha^n)$ as a row. For row number $j$ use the row $(t+z^{b+j})v$, then add $z^{2b+1} I$ to each block. Choose $z$ of degree greater than $2(2b+1)\sum n^2$ over $k(\alpha,t)$. The determinant in each block is monic in $z$, so the translating matrix is invertible. The degree of the selector in $z$ is below the extension degree. The field choices can be made as explained at the end of this note.

In a given block put $s_l=v U_l$ for the unknown columns $U_l$. The $s_l$ are distinct and nonzero by independence. At $z=0$ all factors are nonzero since $t s_l$ is outside $k$. After removing known factors, divide the coefficient at $z^{b+j}$ by the constant coefficient. No two perturbations can contribute together in this range. The result $D_j$ is the logarithmic derivative in the scaling of just this row at $t$. Use local column indices $i$ for the diagonal positions and denote these derivatives by $D_i$ within the block. The row factor at scale $t$ is
$$
\left(\prod_l(1-t^2s_l^2)\right)\frac{t s_i}{t s_i-1}.
$$
Hence for distinct rows of the block,
$$
\frac{1}{D_i-D_j}=\frac{(1-t s_i)(1-t s_j)}{s_i-s_j}.
$$
Read the constant and linear coefficients in the power basis of $t$ to obtain $s_i-s_j$ and $s_i+s_j$, and hence both scalars. In dimension one the row factor is $-ts_1(1+ts_1)$ so $D_1=1/t+s_1/(1+ts_1)$ determines $s_1$ directly. Expanding in powers of $\alpha$ recovers every column. The unknown constant $\chi(U)$ in a numerator cancels just as before.

## A single evaluation encoding Boolean counting

**Theorem.** There is a deterministic polynomial construction taking a Boolean circuit to a ternary self-comparison with an elementary abelian three-group of automorphisms, all determinants positive, and an explicit translate over a **fixed finite field**. From one evaluation of $Z$ there one obtains the number of accepting inputs modulo three. Every vertex has dimension at most 27. The same conclusion holds with elementary abelian two-groups and dimensions at most eight if no condition is imposed on the signs of all individual vertices.

Here the comparison set and even its generating matrices are explicit. The difficulty arises from the value of the chosen sum. It cannot be attributed to difficulty recognizing the diagram.


Write $p=3$ or $2$. Use variables in $\mathbb F_p$ for the Boolean inputs and all gate outputs, with the allowed values restricted to $\{0,1\}$. Use a circuit with gates of fan-in at most two. Impose each gate equation as a local truth table and require the final bit to be one. Remove repeated occurrences within a table by identifying its arguments. The number of solutions equals the number of accepting inputs because the gate outputs are determined. All tables are nonempty and use from one to three variables, handling any constant cases directly.

For each variable and each table make a vertex whose space is the coordinate algebra $k^{\mathbb F_p^d}$ for the corresponding number $d$ of arguments. Include pointwise multiplication and name the translation operators for a basis of $\mathbb F_p^d$. Automorphisms permute the primitive idempotents. Commuting with the basis translations leaves exactly all translations of the index set. For each variable in a table include the pullback of functions along the coordinate projection from its index set. These arrows require translation parameters to agree on overlapping arguments. Thus the full group is one independent translation parameter per variable. No truth conditions have been imposed on this group. For $p=3$ all determinants are one since every group element has odd order.

We now choose a matrix on each vertex so that the selector on the translated block is a fixed nonzero constant times the desired local truth indicator. The variable vertices enforce Boolean values. Put $A=\mathbb F_p^d$, $n=|A|$ and let $S\subseteq A$ be any nonempty set of allowed translations. For an invertible matrix $G$ with entries avoiding $1,-1$ let
$$
z_{ij}=\frac{G_{ij}}{G_{ij}-1}.
$$
If $P_s e_j=e_{j+s}$, then
$$
L(GP_s)=
\left(\prod_{i,j}(1-G_{ij}^2)\right)\prod_{i\in A} z_{i,i+s}.
$$
This is the ratio of the diagonal factors to the unshifted square factors in characteristic three. Conversely $G_{ij}=z_{ij}/(z_{ij}-1)$ works for any $z_{ij}$ avoiding $1,-1$, subject to invertibility of the matrix.



Choose $s_0\in S$ and $\alpha\in\mathbb F_{3^7}\setminus k$. Set $z_{i,i+s_0}=\alpha$ for all $i$. For each $s\ne s_0$ set
$$
 z_{i,i+s}=t\quad(i\ne0),\qquad
 z_{0,s}=\begin{cases}
 \alpha^n/t^{n-1}&s\in S,\\
 0&s\notin S.
 \end{cases}
$$
The product along each allowed translation is exactly $\alpha^n$ and all other products vanish. Avoid $0,1,-1$ for $t$ and the roots of $t^{n-1}=\pm\alpha^n$. The matrix $G$ obtained by the inverse substitution is generically invertible. At $t=0$ in the rational expression for $G$, the nonzero-index rows are supported at their distinct pivot columns $i+s_0$ with value $\alpha/(\alpha-1)$. Row zero has the same nonzero value at the unused column $s_0$. Multiplication of the matrix by $(t-1)(\alpha^n-t^{n-1})$ clears all denominators up to constants, with entries of degree at most $n$. Thus at most another $n^2$ values are excluded. Since $n\le27$, the fixed field suffices. All choices can be fixed separately for the bounded-size tables.

The resulting $Z$ is the number of accepting assignments reduced modulo three times the product of known nonzero block constants. This proves the theorem. In the three-group case every determinant-product numerator has the same property after division by $\chi(g)$ and the known prefactor. The signs themselves on the original self-comparison are entirely trivial.

**Complexity consequence.** On explicitly translated self-comparisons, testing this denominator for nonzero value is $\mathrm{Mod}_3\mathrm P$-complete, already with the fixed field and bounded dimensions above. For hardness any polynomial-time verifier on binary witnesses can be unrolled into a Boolean circuit with exactly the same accepting input count. For membership guess ternary matrices with unique encodings, test the comparisons and sum each ternary coordinate of the selector value by its multiplicity. Squaring tests each resulting coordinate for nonzero value. The Boolean disjunction on these bits is one minus the product of their complements, realized by tagged choices for addition and independent witnesses for products. This argument also gives membership over polynomial-degree extensions. The nonzero prefactor does not affect the test.

## Arbitrary entry weights on the original comparison set

For a finite extension field $E$ of $k$ of **degree** polynomial in the input length, give three values $w_{vij}(a)\in E$, $a\in k$, for each matrix position at each vertex. Consider
$$
T(w)=\sum_{U\in X}\prod_{v,i,j} w_{vij}((U_v)_{ij}).
$$

**Theorem.** Given an isomorphic ternary pair, one can evaluate $T(w)$ deterministically with a single identity-selector denominator evaluation at an actual marked translate of an enlarged ternary pair. The extensions used have polynomial degree. The enlargement preserves the entire comparison set by a specified bijection, including each original determinant. Every added copy just repeats an original determinant. Thus rigidity and fixed-sign promises on the corresponding designated products persist.

**Padding.** At a vertex of dimension $n$, pad both spaces to $k\oplus k^n$ with a pin at $(1,0)$ and the projection endomorphism onto that line along $k^n$. Extend the old arrows by zero on the new lines and use the old outputs in the second summands. In these coordinates a comparison is $\operatorname{diag}(1,U)$. On the source use instead the ordered basis $e_0,e_0+e_1,\ldots,e_0+e_n$, with $e_0$ on the new line. This basis change has determinant one. The comparison now has columns $(1,0),(1,Ue_1),\ldots,(1,Ue_n)$. Add any number of copies with named identity identifications to the padded vertex in its chosen coordinates. The copies have the same comparison matrix.

**Singular evaluations by interpolation.** For a tuple of square matrices $g$ that may be singular the formal sum $Z(g)$ still makes sense. Evaluate instead at $g+uI$ on every vertex simultaneously. The degree in $u$ is at most twice the sum of squared padded dimensions including copies. The number of excluded parameters is at most the sum of the dimensions because the determinant pencils are monic. Interpolation gives the value at zero. Use an auxiliary extension large enough for this interpolation after all copies are installed. Its degree can remain polynomial. At every actual query the translating matrices are invertible and the known prefactors can be removed.

**One factor.** Over a field of order $q=3^d$ containing $E$, use in each unneeded row the covector $(\beta_0,0)$ with fixed $\beta_0\notin k$. Its entries after multiplying the comparison are all $\beta_0$, giving a known nonzero selector factor. For each $0\le h<d$ use two fresh copies with one exceptional row each
$$
(\beta^{3^h},\lambda^{3^h} e_i^t).
$$
Put it in row $j$ once for $h=0$, and in row zero in all the other $2d-1$ copies, for $i,j>0$. Its entries after multiplication are the $3^h$ powers of
$$
y_0=\beta,\qquad y_l=\beta+\lambda U_{il}\quad(l>0),
$$
since the comparisons are ternary. Choose parameters so all possible $y_l$ lie outside $k$. After removing the ordinary row constants the exceptional rows together contribute
$$
\left(\prod_{l=0}^n(1-y_l^2)\right)^{q-1}r(y_j)r(y_0)^{q-2}
=\frac{r(y_j)}{r(\beta)},\qquad r(y)=\frac{y}{y-1}.
$$
Indeed $2\sum_{h=0}^{d-1}3^h=q-1$. This identity is used at the singular specialization over the field of order $q$.

**Combining factors.** Interpolate each three-value weight as a polynomial of degree at most two. An identically zero factor finishes the problem. Split all the remaining weights into constants and monic linear factors $a-b$ over a common quadratic extension $E'$ of $E$. For $s$ factors take $t$ of degree greater than $6s+2$ over $E'$, and put $q=|E'(t)|$. For each linear factor use its own block of copies with
$$
\lambda=t,\qquad \beta=-tb+t^2 .
$$
No possible $t(a-b)+t^2$ lies in $k$ by the degree choice. Remove the known factor $1/r(\beta)$ and divide by $-t$. The effective weight at the entry $a$ is then
$$
\frac{a-b+t}{1-t(a-b+t)} .
$$
Multiply the resulting sum by the common denominator formed from all three possible denominators per factor. This gives a polynomial of degree at most $6s$ in $t$, whose constant coefficient is the desired sum up to the exterior constants.

**One query.** Instead of several values for interpolation in $u$, use an element $u$ of degree over $E'(t)$ greater than twice the sum of the squared padded dimensions, including copies. All pencils are invertible there. From one evaluation remove the known prefactor and read the constant coefficient in the power basis of $u$. This gives the singular specialization. Make the indicated corrections, clear the denominators in $t$ and read its constant coefficient in the power basis of $t$. The degrees in this tower remain polynomial, as does the number of copies. The case of no linear factors uses just the unneeded rows.

For explicit field operations one may construct the required fields by their absolute degrees using the fixed-characteristic construction cited above. Compatible embeddings are obtained by splitting the smaller defining polynomial over the larger field. For a split separable polynomial the quotient algebra is a product of fields and its cubing-fixed elements form a product of copies of $k$. Solve the fixed equations by linear algebra and split a nonscalar fixed element according to its three possible values until a linear factor is obtained. This also finds the quadratic roots above, treating repeated roots directly. An element of full absolute degree of a constructed field has full relative degree at every preceding stage. Coordinate conversions are linear algebra.

These results concern a particular coefficient, including its values at nonrational translates. The counting reduction gives no lower bound for the sign problem. In particular the unweighted rigid coefficient, the quotient of two coefficients, and algorithms exploiting special structure of the target are distinct possibilities.

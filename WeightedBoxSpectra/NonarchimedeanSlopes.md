# Matrix-space prices for nonarchimedean weighted box experiments

Let $O$ be an integral domain, $K$ its fraction field and $|\cdot|$ a nonarchimedean absolute value on $K$ with discrete logarithmic value group $\Gamma\subset\mathbb R$. This includes the trivial absolute value. Let $h$ be any ring seminorm on $O$ with $h(1)\le1$. In particular we can use a prime-adic absolute value on $\mathbb Q$ and ordinary archimedean height on $\mathbb Z$ simultaneously.

We give multiplicative functionals for the weighted sample comparisons of the anonymous project *gln*. The parameters are real $\alpha,\beta>0$. The construction uses two integral changes of basis, a weighted expansion inequality over the residue field, and short exact annihilators in the original domain. No completeness or residue finiteness assumption is made.

## 1. Definition and result

Write $\mathcal O=\{t\in K: |t|\le1\}$ and let $\kappa$ be its residue field. A three-site tensor $T$ has entries in $K$. Grouping a larger finite set of sites into three nonempty parts is also allowed. We use the standard coordinate sup norms. Put $G_{\alpha,\beta}(0)=0$. For $T\ne0$ define
$$
 G_{\alpha,\beta}(T)=
 \inf \left(\sum_i e^{u_i/\alpha}\right)^\alpha
      \left(\sum_j e^{v_j/\beta}\right)^\beta ,
 \qquad |T'_{ij\ell}|\le e^{u_i+v_j}\quad\text{for all }i,j,\ell .
 \tag{1}
$$
Here $T'$ is obtained by invertible row and column changes in $\operatorname{GL}(\mathcal O)$, meaning that both the maps and their inverses have integral entries. The weights $u_i,v_j$ are real. Integral invertible changes on the third leg preserve the constraints.

**Theorem.** This function is multiplicative under grouped tensor products and takes the scalar unit to one. On tensors over $O$ it is a functional for the weighted box comparison below for every height $h$. It satisfies
$$
 G_{\alpha,\beta}(T\oplus S)^{1/r}
 =G_{\alpha,\beta}(T)^{1/r}+G_{\alpha,\beta}(S)^{1/r},
 \qquad r=\alpha+\beta .
 \tag{2}
$$
It takes value $d^r$ on a size-$d$ diagonal shared by all three groups and also on the size-$d$ identity between the first two groups. With a scalar third group its value on a matrix with nonzero diagonal factors $t_l$ under integral row and column reduction is
$$
 \left(\sum_l |t_l|^{1/r}\right)^r .
$$
With trivial valuation it agrees with the $r$th power of the [matrix-space slope functional](IntegralBoxSpectra.md) at $\lambda=\alpha/r$.

The finite weighted sample model, terminology and comparison come from [Image](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean), [Hull](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Hull.lean), [AsymptoticRestriction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean) and [Functional](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean). We use only the definitions.

Aggregate outcome weights by their joint tuple of labels. A box experiment may merge sites and asks a list of joint questions. Each group chooses a subset of its labels as a function of its local question, and the answer vector records the total weight on each resulting box. Grouped labels include all coordinates at their sites. For a tensor $T$ and charge $x$, the relation $(T,x)\preceq\mathcal B$ means the following for some fixed finite subcollection of $\mathcal B$.

For every $\epsilon>0$, all sufficiently large integers $N$, each $0\le k\le N$, every experiment and every answer $S$ of $T^{\boxtimes k}$, there are at most $e^{\epsilon N}$ answers $R_j$ from products of $k$ members of the subcollection, in the same experiment. Writing $y_j$ for the sum of their charges, we require, for every $\phi$ over $O$ with $\sum_i h(\phi_i)\le e^N$,
$$
 |\phi\cdot S|\le e^{kx+\epsilon N}
                \max_j e^{-y_j}|\phi\cdot R_j| .
 \tag{3}
$$
The empty maximum is zero. This is the strict threshold test of the source after varying its free real threshold. The functional assertion is
$$
 (T,x)\preceq\mathcal B,\quad
 G_{\alpha,\beta}(Q)\le e^y\ \ ((Q,y)\in\mathcal B)
 \quad\Longrightarrow\quad G_{\alpha,\beta}(T)\le e^x .
 \tag{4}
$$
It implies monotonicity for inclusion of all box readings, hence invariance on mutual simulation classes. Exact simulation persists under products by including the other factor's labels in the questions and summing over them after simulation.

## 2. Minimizers on minimal spaces

A leg can be compressed to its minimal supporting subspace using an integral invertible change followed by omission of zero coordinates. Indeed choose a vector in that subspace, divide by an entry of maximum absolute value, and clear its other entries by integral row operations. Continue in the remaining coordinates. Such compression leaves (1) unchanged.

Here is a useful detailed justification. Embedding a smaller tensor by zero padding cannot increase the infimum since new zero coordinates can have arbitrarily negative weights. For the reverse direction, projecting any feasible representation to a smaller coordinate space gives a sum of row vectors of integral entries and column vectors of integral entries, with coefficients bounded by $e^{u_i+v_j}$. More generally, suppose the tensor is presented as
$$
 T=\sum_{i,j} x_i\otimes y_j\otimes z_{ij},
 \qquad \|x_i\|,\|y_j\|\le1,\qquad \|z_{ij}\|\le e^{u_i+v_j}.
 \tag{5}
$$
The infimum over integral invertible bases is at most the displayed cost. Process the $x_i$ in decreasing $u_i$. In the unprocessed coordinates, a nonzero remaining vector can be made a multiple of the next coordinate vector by choosing a largest pivot and clearing all others. The operations are integral invertible and preserve earlier coordinate spans. Assign the new coordinate the weight of this vector. Thus each $x_i$ has integral coordinates supported at weights at least $u_i$. The assigned weights are a sublist of the original ones. Treat the $y_j$ similarly and use the ultrametric triangle inequality. Unused coordinates can be sent to arbitrarily negative weights. This proves the infimum assertion, and also monotonicity under arbitrary integral linear maps on the legs.

On a nonzero tensor compressed on rows and columns the infimum is attained. Translate all $u_i$ by a common constant and all $v_j$ by the opposite constant to normalize $\max_i u_i=0$. On a fixed cost sublevel every $v_j$ is bounded above. In every allowed basis every row has an entry of absolute value at least a fixed positive constant, and likewise for columns. To see this, the map from row covectors to contracted tensors is injective and has a fixed linear left inverse of finite norm. Each row of an integral invertible basis matrix has norm one, and changes on other legs are isometries. This gives the claimed lower bound. The constraints hence bound all weights below as well. On this compact box only finitely many patterns of entry bounds matter, by discreteness of $\Gamma$ and the uniform upper bound on the entries. Entries below the smallest possible threshold can be ignored. For each realized pattern choose one basis. The resulting finite family of closed minimizations proves attainment.

## 3. Weighted expansion at the tight entries

For any feasible presentation in the minimal coordinate spaces let $C$ be its cost in (1) and put
$$
 p_i=e^{u_i/\alpha}/\sum_a e^{u_a/\alpha},\qquad
 q_j=e^{v_j/\beta}/\sum_b e^{v_b/\beta}.
$$
Thus $e^{u_i+v_j}=C p_i^\alpha q_j^\beta$. An entry is tight if its absolute value equals its upper bound. At a minimizer every row and column occurs in a tight entry, since otherwise its weight could be decreased.

Group rows by $\eta=u_i\bmod\Gamma$ and columns by $\eta=-v_j\bmod\Gamma$. Tight entries occur only within matching groups. Fix a real representative $c_\eta$ and scalars $a_i,b_j\in K^\times$ satisfying
$$
 \log |a_i|=u_i-c_\eta,\qquad \log |b_j|=v_j+c_\eta
$$
in the corresponding groups. Form the residue tensor $D$ over $\kappa$ by reducing $T'_{ij\ell}/(a_i b_j)$ for matching groups, taking zero for other pairs. Its nonzero entries are exactly the tight ones.

For a subspace $U$ of a coordinate space with weights $q$, let $d_q^-(U)$ and $d_q^+(U)$ be the minimum and maximum total weights of a set of $\dim U$ coordinate positions whose projection on $U$ is an isomorphism. These extrema are found by taking independent coordinate functionals greedily in increasing or decreasing weight order, respectively. Indeed the greedy list always spans as many independent functionals as possible within each initial segment. Both quantities are monotone for subspace inclusion. A coordinate basis on the larger subspace contains a basis on the smaller one, and a basis on the smaller extends to one on the larger.

Let $\mathcal D$ be the matrix space spanned by the third-coordinate slices of $D$. The following condition on a feasible presentation will be used throughout:
$$
 d_p^+(\mathcal D U)\ge d_q^-(U)\quad\text{for every column subspace }U.
 \tag{6}
$$
Here $\mathcal D U$ denotes the span of the images.

**Lemma.** Every minimizing presentation satisfies (6).

First consider one matching group. Take a coordinate basis of least weight for $U$ and one of greatest weight for $\mathcal D U$. Call the corresponding sets $J,I$. In the residue field one can put $\mathcal D U$ on the coordinate positions $I$ by adding higher or equal $p$-weight rows to lower or equal ones. Indeed pivot greedily in decreasing order. Each nonpivot coordinate on the subspace is a combination of the earlier pivot coordinates. Subtract the same combinations from the nonpivot rows. Likewise choose as new matrix columns at positions $J$ a basis of $U$ projecting to the standard basis on $J$. Each new column is the old one plus a combination of columns of greater or equal $q$-weight, by the increasing-order greedy rule on $U$. In these matrices, columns in $J$ vanish outside rows $I$.

These operations on the residue tensor lift to admissible changes of basis on $T'$. For example adding row $i'$ to row $i$ with residue coefficient $t$ uses coefficient $\tilde t\, a_i/a_{i'}$, with $\tilde t$ any integral lift. Its absolute value is at most $e^{u_i-u_{i'}}\le1$. The row bounds are preserved also in every other column group. Similarly a column addition uses $\tilde t\, b_j/b_{j'}$ with $v_j\le v_{j'}$. All tight positions in the transformed columns $J$ now belong to rows $I$. Increasing the $u$-weights on $I$ by a small positive amount and decreasing the $v$-weights on $J$ by the same amount is feasible. The derivative of the logarithmic cost is $p(I)-q(J)$, so it cannot be negative. This proves (6) on each group.

For arbitrary $U$, order the groups and eliminate the coordinates of $U$ group by group. At step $\eta$ let $U_\eta$ be the projection to that group of the subspace of $U$ vanishing in all earlier groups. A union of coordinate bases of these projections gives a coordinate basis on $U$, by triangularity. Applying the same rule to $\mathcal D U$ yields row projections containing $\mathcal D_\eta U_\eta$, since the matrices are block diagonal. Thus
$$
 d_q^-(U)\le\sum_\eta d_q^-(U_\eta)
 \le\sum_\eta d_p^+(\mathcal D_\eta U_\eta)
 \le d_p^+(\mathcal D U).
$$
This proves the lemma.

## 4. Tensor products of expanding presentations

Take two feasible presentations satisfying (6), with all rows and columns occurring at tight entries. Use the product bases and add the corresponding weights. Costs multiply, and both probability vectors become product laws. The residue tensor of this presentation can be taken to be the grouped product of the two residue tensors. Indeed a product entry is tight precisely when both factors are tight. When the representatives for the two row groups sum to a different representative of the same total class, adjust the product row scalar by the required element of $K^\times$ and the corresponding column scalar by its inverse. Use the same adjustment for each ordered pair of classes. These adjustments cancel on every tight entry. All other entries vanish on reduction in their total group or are set to zero.

We prove (6) for the product. Use row and column weights $p,q$ for the first space $\mathcal D$ and $s,t$ for the second space $\mathcal E$. Given an input subspace $U$ put
$$
 V=(\mathcal D\otimes 1)U,\qquad W=(1\otimes\mathcal E)V .
$$
The latter is the full image span for the product. On $V$ consider two greedy coordinate bases, with total weights computed by $p_i t_j$.

* In the first basis read columns $j$ in increasing $t_j$ order, and within each column row positions $i$ in decreasing $p_i$ order. Denote its weight by $L$.
* In the second read rows $i$ in decreasing $p_i$ order, and within each row column positions $j$ in increasing $t_j$ order. Denote its weight by $R$.

Use fixed tie orders. Then
$$
 d_{q\otimes t}^-(U)\le L\le R\le d_{p\otimes s}^+(W).
 \tag{7}
$$
For the first inequality, eliminate by columns in the first order on $U,V$, as in the last paragraph of Section 3. At every step the projection for $V$ contains the image under $\mathcal D$ of that for $U$. The within-column greedy choice on $V$ realizes the maximum row weight of that projection. Apply (6) and multiply by $t_j$, using minimum row weight on the corresponding projection of $U$. Summing proves the bound. The last inequality follows by eliminating by rows on $V,W$, now with the greedy choice on $V$ realizing minimum column weight and using (6) for $\mathcal E$.

For the middle inequality change the first order to the second by interchanging adjacent inverted pairs. The coordinate moved earlier has both $p_i$ and $t_j$ at least as large as the one moved later. Thus its product weight is at least as large. Greedy selection changes only if the pair consists of two nonzero proportional functionals modulo the span of preceding ones. In this case the heavier one is now selected and the span after the pair is unchanged. This proves (7) and tensorization.

## 5. A separating test of bounded height

We show a stronger version of (4). For $T$ on its compressed spaces one may use on the left **any** feasible presentation of cost $C$ satisfying (6) and with tight entries in every row and column. We prove $C\le e^x$. This will also certify that such a presentation attains the infimum.

Suppose $\log C>x$. Choose fixed minimizing presentations of the nonzero tensors from the finite subcollection in (3). At power $k$ take the coordinate experiment on the original sites of $T$. Its questions are all tuples of coordinates and the answers $S$ obtained by singleton selections are exactly $T^{\boxtimes k}$. Each competing answer $R_j$ is a zero-one local linear image of its product tensor. After grouping the sites these maps are still integral and norm nonincreasing.

Apply the fixed compression and basis maps at power $k$ to all answers. On $S$ this gives the chosen product presentation. For a row word $I$ write $p_I$ for its product probability, $a_I$ for its product of scalars from Section 3, and similarly $q_J,b_J$ on columns. Write $H(p)=-\sum_i p_i\log p_i$ and similarly for $q$. Fix a small $\delta>0$ and retain initially the typical rows and columns, meaning
$$
 |\log p_I+kH(p)|\le k\delta,\qquad
 |\log q_J+kH(q)|\le k\delta.
$$
The excluded masses are exponentially small by the elementary exponential moment bound on sums of independent bounded variables. Indeed for a centered bounded variable the logarithm of its moment generating function is $O(t^2)$ at zero, so Markov's inequality at small fixed positive and negative $t$ gives the assertion.

Partition the rows into types by the counts of their groups $\eta$ from Section 3, ignoring order. Do the same for columns. The residue product tensor $D^{\boxtimes k}$ has entries only between matching types. By (6) and Section 4 the column mass of each type is at most its row mass, by taking that entire coordinate subspace. Hence they are equal. Choose a type with common mass at least $(k+1)^{-m}$ for $m$ the number of groups. Retain just that type among the typical rows and columns. Divide each retained row by $a_I$ and each retained column by $b_J$. For any retained pair the product of the two divisors has norm
$$
 |a_I b_J|= C^k p_I^\alpha q_J^\beta
 \tag{8}
$$
because the sums of the representatives $c_\eta$ agree. Thus the transformed $S$ has entries of norm at most one and reduction precisely the indicated restriction of $D^{\boxtimes k}$. Indeed any factor with mismatched groups is strictly below its bound, and all tight coefficients reduce as in Section 3.

We will use a row covector and column covector with entries in $\{0,1,-1\}$ on this transformed rectangle and a single third coordinate. Pulling back gives a test on the original coordinates over $K$. There is a fixed positive integer $c$ such that after clearing denominators by a common nonzero factor its total height is at most $e^{ck}$ for all large $k$. Indeed the inverse divisors and all fixed basis maps use finitely many scalars. Clearing their denominators first, each resulting entry is a sum of at most exponentially many products of $O(k)$ fixed elements of $O$. There are only exponentially many entries. Submultiplicativity and the triangle inequality for $h$ prove the bound. A common multiplier scales both sides of (3) by its absolute value.

Take $N=ck$ and choose $\delta,\epsilon>0$ sufficiently small that
$$
 \epsilon c<\delta,\qquad 3r\delta+\epsilon c<\log C-x .
 \tag{9}
$$
The constant $c$ can be chosen independently of $\delta$, since arbitrary selections only discard terms. Take a purported list in (3), omitting zero tensors. Each competing product has a presentation of cost at most $e^{y_j}$ by taking the product of its fixed minimizing presentations. Before the zero-one maps, write its entries in that basis. With corresponding row and column probability vectors $P,Q$ their absolute values are bounded by
$$
 e^{y_j}P_i^\alpha Q_l^\beta.
$$
The tensor in the answer is recovered by maps of norm at most one on each leg, before our final divisions. Call competing rows large if $P_i>e^{-k(H(p)-2\delta)}$ and competing columns large if $Q_l>e^{-k(H(q)-2\delta)}$. In the entire list there are at most
$$
 e^{k(H(p)-2\delta+\epsilon c)},\qquad
 e^{k(H(q)-2\delta+\epsilon c)}
 \tag{10}
$$
such rows and columns, respectively. Transport their basis vectors through the maps on the corresponding leg all the way to the retained and divided coordinates.

**Short annihilators surviving reduction.** Pair every binary covector of the retained row space with the list of transported large row vectors. The number of possible values for each pairing is at most $\exp(\operatorname{poly}(k))$. To see this, clear the denominators in the fixed data once. Each pairing is then an integer combination of formal monomials of degree $O(k)$ in a fixed finite number of elements of $O$, with integer coefficients of size at most $\exp(O(k))$. There are polynomially many monomials of this degree. The estimate follows since the maps are products of fixed maps, zero-one matrices, coordinate selections and the displayed product scalings. The count holds in all characteristics.

If $a$ rows were retained, one fiber of the combined pairing therefore has size at least
$$
 2^a\exp\left(-\operatorname{poly}(k)e^{k(H(p)-2\delta+\epsilon c)}\right).
$$
Subtract one point of this fiber from all others. The resulting covectors annihilate the transported large rows exactly over $K$. Their reductions span a space of codimension at most
$$
 \operatorname{poly}(k)e^{k(H(p)-2\delta+\epsilon c)}
$$
in $\kappa^a$, since any $d$-dimensional affine subspace meets the binary cube in at most $2^d$ points by projection onto independent coordinates. Binary points remain distinct in the residue field. The identical argument applies to columns.

The two spans cannot annihilate the restricted residue tensor together. Otherwise take the span of the reduced column covectors as input to (6) for $D^{\boxtimes k}$, extended by zero elsewhere. Its minimum coordinate weight is at least the mass of the chosen type minus an exponentially small error. Indeed the excluded atypical columns have exponentially small mass, and the codimension estimate times the maximum typical weight $e^{-k(H(q)-\delta)}$ is exponentially small by (9). On the row side the image lies within the matching type. Its projection to typical rows has dimension at most the codimension of the reduced row span. Thus its maximum coordinate weight is exponentially small, using (10) and the atypical mass bound as before. This contradicts the polynomial lower bound for the type mass.

Choose one pair of the short covectors and one third coordinate witnessing a nonzero residue. The absolute value on the transformed $S$ is exactly one. Every competing contribution with a large row or column vanishes. For all remaining contributions (8), typicality and the two large-coordinate thresholds give the bound
$$
 e^{y_j} C^{-k} e^{3r\delta k}.
$$
Indeed compare $P_i/p_I$ and $Q_l/q_J$, each at most $e^{3\delta k}$. All maps before division have norm at most one, and the ultrametric inequality preserves the bound under summation. By (9) this is strictly less than $e^{y_j-kx-\epsilon N}$, contradicting (3) after the common denominator clearing. This proves the stronger assertion.

## 6. Consequences

Minimizers exist on minimal spaces and satisfy (6), so Section 5 proves (4). In particular any feasible presentation with the stated tightness and expansion properties is minimizing. Apply the stronger assertion to the comparison with the tensor itself at charge $\log G_{\alpha,\beta}(T)$. The quantity is positive for a nonzero tensor since it bounds the maximum entry norm from above. For the product of two such presentations, Section 4 proves expansion and tightness at the product cost. One may use the product of the minimal supporting bases since flattening images multiply. Hence $G_{\alpha,\beta}$ is multiplicative.

For a direct sum take minimizing presentations. On each nonzero summand of cost $C_i$, shift the two weight lists by opposite constants to make both partition sums $\sum e^{u/\alpha}$ and $\sum e^{v/\beta}$ equal to $C_i^{1/r}$. Concatenating gives cost $(\sum C_i^{1/r})^r$. The two probability lists on each summand have been multiplied by the same factor $C_i^{1/r}/\sum C_j^{1/r}$. The block diagonal argument of Section 3 therefore gives (6) on the sum. The residue scalings may be chosen compatibly by multiplying the row scalars in a group by a common factor and dividing the corresponding column scalars by it whenever the real representative is shifted within its class. Thus (2) follows. Zero summands use compression.

For a matrix with a scalar third leg, integral row and column reduction by largest pivots gives a diagonal with nonzero entries $t_l$ after compression. On this diagonal choose $u_l=(\alpha/r)\log|t_l|$ and $v_l=(\beta/r)\log|t_l|$. The two probability lists coincide and the residue matrix is invertible diagonal. Hence (6) holds, since an invertible diagonal preserves the coordinate bases of subspaces. This proves the matrix formula, including the identity case. The shared diagonal has the same cost by (2).

For the trivial absolute value the normalization result of [Integral box spectra](IntegralBoxSpectra.md) supplies the interpretation by ordinary tensor spectral points. We give a direct check of the precise slope formula. Use the increasing slope filtration there, with image and domain block sizes $a_i,b_i$ and $Z=\sum_i a_i^{\alpha/r} b_i^{\beta/r}$. Give every row in block $i$ probability
$$
 p_i=\frac{a_i^{\alpha/r} b_i^{\beta/r}}{Z a_i},
$$
and every column in that block probability
$$
 q_i=\frac{a_i^{\alpha/r} b_i^{\beta/r}}{Z b_i}.
$$
Take weights giving $e^{u_i+v_j}=Z^r p_i^\alpha q_j^\beta$. This equals one on the diagonal blocks and is strictly greater than one above the diagonal because $a_i/b_i$ is strictly increasing. Thus the residue tensor consists precisely of the diagonal blocks. On each the expansion inequality is ordinary semistability since probabilities are uniform within each block with matching total mass. The block argument gives (6), proving $G_{\alpha,\beta}=Z^r$.

These are informal proofs. Discreteness of the value group is used for attainment in Section 2. The construction supplies a family of functionals without classifying all functionals at nontrivial absolute values.

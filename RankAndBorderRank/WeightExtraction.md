# Length of the torus weight extraction

Let $P_n^{\otimes k}$ denote the external product with every row slot retained. Work over an algebraically closed field. Let $A$ be the coordinate algebra of a finite apolar scheme in affine row charts, and let $\phi:A\to K$ be a functional evaluating its tensor coefficients. Choose the chart covector $\alpha_{bi}$ in each row such that $\alpha_{bi}(e_1)=1$, and use $e_j^*$ for the other coordinates, indexed by $2\le j\le n$. Write $x_{bij}\in A$ for these normalized coordinate evaluations. Thus the primal basis in each chart is $e_1,e_j-\alpha_{bi}(e_j)e_1$.

Let $D=k(n-1)$ and let $J$ be the set of $D$ pairs $(b,j)$ with $j\ge2$. Define the following tensor $B$ on $D$ factors of dimension $n$, one factor for each non-anchor label in each copy:

$$
B_{\mathbf i}=\phi\!\left(\prod_{(b,j)\in J}x_{b,i_{bj},j}\right).
$$

The map $j\mapsto i_{bj}$ is allowed to use the same row more than once. The coefficient is one whenever these maps are injective in all copies, because in that case the omitted row in each copy uses the anchor.

## The exact cost of retaining the prescribed weight

**Theorem.** Extracting the affine weight of the permutation words gives a torus-invariant punctual apolar scheme of length exactly

$$
\sum_{S\subseteq J}\operatorname{rank}(\operatorname{Flat}_{S\mid J\setminus S} B).
$$

This is the minimum length of an affine evaluation algebra that realizes that entire extracted functional on polynomials. The functional includes repeated-row assignments in $B$ as well as the coefficients of the permanent itself.

**Proof.** In a polynomial ring $R$ with one variable $X_{bij}$ for each non-anchor coordinate, assign degree $e_{bj}$ to $X_{bij}$. This grading is the affine character grading of the simultaneous diagonal torus, since the independent characters in copy $b$ are $e_j-e_1$ for $j\ge2$. Set $\mathbf 1_J=\sum_{(b,j)\in J}e_{bj}$. Define $\psi$ by applying the functional $\phi$ to the evaluations of monomials of degree $\mathbf 1_J$ and giving zero to all other monomials.

The radical

$$
I_\psi=\{f\in R\mid \psi(fg)=0\text{ for all }g\in R\}
$$

is a graded ideal. It contains every monomial whose degree has a coordinate greater than one. In particular its quotient is local at the origin, finite-dimensional and torus-invariant. The image of the anchor vector is $1$ in every row. In the affine chart, the evaluations of the visible row words now give $P_n^{\otimes k}$ after returning the chosen primal bases to the standard ones. Indeed a word with degree $\mathbf 1_J$ uses each non-anchor label once in each copy and necessarily uses each in a different row, because it is a row word. Its coefficient remains one. All other words evaluate to zero under $\psi$.

For each $S\subseteq J$, the quotient in degree $\sum_{s\in S}e_s$ is the image of the multiplication pairing against the complementary degree. In the coordinate monomial bases this pairing is exactly the indicated flattening of $B$. Its rank is the dimension of that quotient piece. Summing these dimensions proves the formula. Finally any evaluation algebra that realizes all of $\psi$ has kernel contained in $I_\psi$, so has length at least $\dim_K R/I_\psi$. $\square$

## An exponential length increase on optimal schemes

The length formula can yield an exponential increase even for an input scheme of minimum length. Work in characteristic zero with $n=3$. Use the four sign vectors $v_{\epsilon,\delta}=(1,\epsilon,\delta)$, one identical projective point in each of the three rows of a summand. Take weights $\epsilon\delta/4$. Their third tensor powers sum to $P_3$, since the signs pick out precisely the terms with both non-anchor labels occurring an odd number of times.

Use the chart covectors

$$
\alpha_1=e_1^*+\tfrac12 e_2^*,\qquad
\alpha_2=e_1^*+\tfrac12 e_3^*,\qquad
\alpha_3=e_1^*.
$$

Each is a unit at every point in its row. After normalization, the contribution to $B_{i,j}$ from a sign point is $\tfrac14\alpha_1(v)\alpha_2(v)\alpha_3(v)/(\alpha_i(v)\alpha_j(v))$. Hence distinct rows give entry one. In row 1 the diagonal entry is the average of $\alpha_2(v)/\alpha_1(v)$, which equals $4/3$. Row 2 gives $4/3$ by the same calculation. The third diagonal entry is the average of $\alpha_1(v)\alpha_2(v)$, which equals one. Thus

$$
B=\begin{pmatrix}4/3&1&1\\1&4/3&1\\1&1&1\end{pmatrix},
\qquad \det B=1/9.
$$

The two end flattenings have rank one and the other two have rank three. The extracted algebra has length eight. On the external product of $k$ such schemes with those charts, the label tensor is $B^{\otimes k}$, and each flattening rank factors over the copies. Thus the extracted length is $8^k$ although the input length is $4^k$. The input is optimal: the three-row Koszul flattening has rank eight on the permanent and simple cap two, giving the lower bound $4^k$ on the external powers. [Recursive Koszul flattenings](https://arxiv.org/abs/2503.12032)

This example concerns the operation that retains all coefficients of the prescribed affine weight, including repeated-row coefficients. In this case selecting the common chart $\alpha_i=e_1^*$ would give the length-$4^k$ scheme. The formula shows why an unrestricted reduction would have to control the choice of charts or replace the repeated-row coefficients.

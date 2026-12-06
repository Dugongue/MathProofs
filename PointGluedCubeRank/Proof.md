# A substitution criterion for two matrix-multiplication cubes

Let $F$ be any field. For a set of triples $S$, let $T_S$ be the sum of $x_{ij}\otimes y_{jk}\otimes z_{ki}$ over $(i,j,k)\in S$, using independent coordinate vectors. Set $A=\{1,2\}^3$ and $S=A\cup\{2,3\}^3$. The rank of $T_S$ is between 12 and 13. The result below gives a sufficient condition for the upper endpoint to be exact.

**Theorem.** If an optimal decomposition of $T_S$ contains a term whose first factor lies in $\operatorname{span}(x_{23},x_{32},x_{33})$ and has nonzero $x_{33}$ coefficient, then $R(T_S)=13$.

The proof is algebraic over any field. It uses the classical rank-seven theorem for $2\times2$ matrix multiplication. [Winograd](https://doi.org/10.1016/0024-3795(71)90009-7).

**Simultaneous substitution.** If $k$ specified slices in one mode are linearly independent, their coefficient rows in any rank decomposition have row rank $k$. Choose a nonsingular $k\times k$ minor in those rows. Replace the $k$ corresponding coordinate vectors by combinations of the other coordinate vectors, choosing the coefficients to kill the $k$ first factors selected by the minor. The rank of the resulting tensor is at most the rank of the original tensor minus $k$. The same statement holds with the modes permuted.

**Proof.** Replace $x_{33}$ by $\ell\in\operatorname{span}(x_{23},x_{32})$ so that the term from the hypothesis vanishes. Let $a=x_{23}$, $b=x_{32}$, $c=x_{22}$, $u=y_{23}$, $v=y_{32}$, $w=y_{33}$, $d=z_{23}$, $e=z_{32}$, $f=z_{33}$, $y=y_{22}$, and $z=z_{22}$. Write a product of three letters for the corresponding simple tensor in the displayed mode order. The residual is

$$
T_A+cue+avz+awe+byd+buf+\ell$vd+wf$.
$$

Suppose first that $\ell\notin Fb$. The $v,w$ slices are independent, as their projections to the $z,e$ coordinates are $az,ae$. Substitute for $v,w$ simultaneously. After substitution, the $d,f$ slices modulo $F\ell$ in the first mode are $by,bu$. These are independent since $b\notin F\ell$ and $y,u$ are independent. Substitute for $d,f$ simultaneously.

If $\ell\in Fb$, substitute for $d,f$ first. Their slices have independent projections $by,bu$ onto the $y,u$ coordinates. The $v,w$ slices modulo $Fb$ in the first mode are then $az,ae$, which are independent. Substitute for $v,w$ simultaneously.

In either order, the $u$ slice modulo $\operatorname{span}(a,b)$ in the first mode is $ce$, which is nonzero. Substitute for $u$. Restricting $a,b,e$ to zero now gives exactly $T_A$. The substitutions left every coordinate of $T_A$ unchanged. Each added term either has first factor in $\operatorname{span}(a,b)$ or retains the factor $e$. Thus the residual before these five substitutions has rank at least $5+R(T_A)=12$. Accounting for the term killed by the $x_{33}$ substitution gives $R(T_S)\ge13$.

For the upper bound, write $T_S=T_A+T_{\{2,3\}^3\setminus\{(2,2,2)\}}$. The second summand has rank at most six. After relabeling the removed corner to $111$, the six terms are the products of the entries in these rows.

| First factor | Second factor | Third factor |
| --- | --- | --- |
| $x_{12}+x_{21}-x_{22}$ | $y_{12}-y_{21}+y_{22}$ | $z_{12}+z_{21}+z_{22}$ |
| $x_{21}-x_{22}$ | $y_{21}-y_{22}$ | $z_{21}+z_{22}$ |
| $x_{12}$ | $y_{21}$ | $z_{11}+z_{12}+z_{21}+z_{22}$ |
| $x_{21}$ | $y_{11}-y_{12}+y_{21}-y_{22}$ | $z_{12}$ |
| $x_{11}-x_{12}-x_{21}+x_{22}$ | $y_{12}$ | $z_{21}$ |
| $x_{22}-x_{12}$ | $y_{12}+y_{22}$ | $z_{12}+z_{22}$ |

Expansion groups these terms by the first factors $x_{11},x_{12},x_{21},x_{22}$ into coefficients $y_{12}z_{21}$, $y_{21}z_{11}+y_{22}z_{21}$, $y_{11}z_{12}+y_{12}z_{22}$, and $y_{21}z_{12}+y_{22}z_{22}$, respectively.

**Scope.** The criterion leaves open the possibility that every term with a nonzero $x_{33}$ coefficient also has a nonzero first-mode component on the first cube. The general 12-versus-13 question remains open in this work. The proof above was independently derived using two substitution orders and is an informal proof.

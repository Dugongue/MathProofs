# One smooth quartic for all the designated selections

The parameter transfer has a version in which point existence carries no information at all. What detects a selected parameter is the existence of a polynomial section in a second variable.

## The statement

There is **one** smooth surjective morphism
$$
 \pi:V\longrightarrow\mathbb A^3_{\mathbb Z}
$$
given by one equation of total degree four, with base variables $(e,t,z)$. Every integral base point has an integral lift computable uniformly from the point. For any nonnegative program index $e$ and positive $t$, the restriction over the line with $(e,t)$ fixed has an integral polynomial section precisely when the program enumerates $t$. A section, if one exists, can be chosen affine-linear in $z$.

Thus in the [simultaneous transfer theorem](Transfer.md) take $e=e_j$ to enumerate $U_j$, uniformly obtained by testing lengths in order. With $e_j$ fixed, the input is a Presburger predicate $Q(t)$, or any of the query languages there. Ask
$$
 \exists t\ge3\quad Q(t)\ \land\
 [\pi_{e_j,t}\ \text{has an integral polynomial section over the }z\text{-line}].
$$
This problem and the original hit problem on $S_j$ are many-one equivalent by the same translations for every $j$. Replacing polynomial by affine-linear leaves all answers unchanged. Replacing the section condition by existence of an integral lift at every integer $z$ leaves just unrestricted satisfiability of an ultimately periodic predicate, which is decidable. The index is held fixed for each problem. Quantifying over programs or allowing arbitrary arithmetic queries in $t$ would be a different problem.

## Proof of the geometric statement

By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www.mathnet.ru/php/archive.phtml?jrnid=im&option_lang=eng&paperid=1910&wshow=paper) choose a fixed integer polynomial $P(E,T,w)$ whose integral projection represents the universal enumeration relation. Use sums of four squares for variables restricted to nonnegative integers, including the two input copies when necessary. The represented relation is false outside its specified natural domain.

First construct a quadratic system over the integers on input copies $E,T,Z$ and auxiliary variables. With a selector $a$ require
$$
 a(a-1)=0,\qquad aP(E,T,w)=0,\qquad
 b^2=1,\qquad Z=aL+(1-a)b\sum_{i=1}^4 r_i^2 .
$$
Convert this display into quadratic equations $f_i(y)=0$ by giving intermediate additions and multiplications their own variables. Here $y$ includes the input copies. Use the displayed order so that $L$ enters only in $aL$ and the last sum, and $Z$ only in the last equality.

Every integer triple admits a computable solution by taking $a=0$, $w=0$, $L=0$, choosing the sign of $Z$ and finding four squares for $|Z|$ by enumeration. For a polynomial solution over $\mathbb Z[z]$ with $(E,T,Z)=(e,t,z)$, $a$ and $b$ are constants by the integral domain property. The choice $a=0$ would make $z$ of one sign at every integer, an impossibility. Thus $a=1$, and evaluation at $z=0$ supplies an integral witness for $P$. Conversely a witness gives a solution with $a=b=1$, $L=z$, $r_i=0$ and all intermediate variables constant or affine-linear.

Put $u=1+2s$ with a new variable $s$, and denote the three input coordinates of $y$ by $y_1,y_2,y_3$. Form the list of polynomials
$$
 H=\left(u^2 f_i(y/u),\ u y_1-e u^2,\ u y_2-t u^2,\ u y_3-z u^2\right).
$$
The first entries denote polynomial homogenizations. **For total degree four** one must avoid squaring a term of degree three in the base and fiber variables together. Accordingly introduce a new variable $c$, replace $u^2$ in the last three entries only by $c$, and append $c-u^2$. Call this final list $H^*$. With two further variables $v_1,v_2$ use the equation
$$
 \frac{(1+2s)^4-1}{8}+\sum_{h\in H^*} h^2+v_1^2+v_2^2=0 .
$$
The fraction expands to $s+3s^2+4s^3+2s^4$. This is an integral quartic. On integral points the first term is nonnegative since $u$ is odd. Every summand vanishes, $u=\pm1$, $c=1$, and $y/u$ solves the original system with the correct input. The same conclusion for polynomial sections follows by evaluation at every integer, since a polynomial vanishing on all integers vanishes identically. Conversely use $s=0,c=1,v_1=v_2=0$ and the given solution. This also preserves the affine-linear degree bound.

In residue characteristic two the derivative in $s$ is one and the all-zero fiber coordinates solve the equation. Elsewhere $s\mapsto u$ is an invertible affine change. After multiplying by eight, the equation is $G=1$ with $G$ weighted homogeneous of weight four in the fiber variables. Give $u,y$ weight one and $c,v_1,v_2$ weight two. The base variables have weight zero. Euler's identity gives a linear combination of relative partial derivatives equal to $4G=4$ on the hypersurface. The relative Jacobian criterion proves smoothness. Every such fiber has the point $u=y=c=0$, $v_1=v_2=1/4$. The morphism is therefore surjective over the full integral base.

## What is preserved

One can include computable intersections, unions and complements relative to $U$ among the designated columns by enumerating all finite Boolean expressions in the original column indices. The quartic and the parameter coding stay fixed. Each expression changes just the program index. Thus Boolean operations on selections and Boolean operations on observations are independently available. This uses ordinary Diophantine representation only. No uniqueness or finiteness of the point witnesses is required.

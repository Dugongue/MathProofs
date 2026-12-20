# The rectangular permanent has full geometric rank at every width outside one congruence class

Let $d\ge3$, $m\ge d$, and let $k$ be a field of characteristic zero or characteristic greater than $d-1$. Consider the rectangular permanent on $d$ row vectors of length $m$,

$$
E_{d,m}(x^1,\ldots,x^d)=
\sum_{i_1,\ldots,i_d\ \mathrm{distinct}}
x^1_{i_1}\cdots x^d_{i_d}.
$$

**Theorem.** Geometric rank, geometric border partition rank and ordinary partition rank over $k$ all equal

$$
\begin{cases}
m &\text{if }m-d+1\ne 0\text{ in }k,\\
m-1 &\text{if }m-d+1=0\text{ in }k.
\end{cases}
$$

In particular there is no width threshold beyond $m\ge d$. The proof starts with Ying Xie's dimension theorem for permanental varieties and propagates codimension through adjoining a column. To make this step work, we keep simultaneous equations on smaller row subsets.

## The contraction equations

Put $q=d-1$ and work over an algebraic closure for the geometric arguments. For a $q\times m$ matrix $X$ and $A\subseteq[q]$, write $E_A(X)$ for the sum of the permanents of all $|A|$-column submatrices on rows $A$, with $E_\varnothing=1$. Write $E_A^{(i)}$ for the same polynomial with column $i$ omitted. In particular the contraction of the first $q$ rows of $E_{d,m}$ is given by the $m$ polynomials $E_{[q]}^{(i)}$. They satisfy

$$
\sum_{i=1}^m E_{[q]}^{(i)}=(m-q)E_{[q]}.
$$

For $0\le j\le q$ let $W_m^j$ be defined by

$$
E_{[q]}^{(i)}=0\quad (1\le i\le m),\qquad
E_A=0\quad(q-j\le |A|\le q).
$$

In particular $W_m^q$ is empty. We claim that

$$
\operatorname{codim} W_m^j\ge m+j
\quad (0\le j<q,\ m\ge q+1).
$$

## The initial width

At $m=q+1$ the omitted-column equations are precisely the maximal permanents. By Theorem 1.1 of Ying Xie, [Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320), the variety $V$ where they vanish has codimension $m$. The same theorem gives codimension $2m$ for the locus where all $(q-1)$-row square permanents vanish. This already suffices there, since $m+j\le2m$.

On the remainder fix a nonzero $(q-1)$-row permanent on columns $I$ with $|I|=q-1$. We may work on each such open set of $V$. Scale the columns in $I$ independently by parameters $t_i\ne0$. This preserves $V$ and the open set. For every fixed matrix there, the extra equations on row sets of sizes $q-j,\ldots,q-1$ cut out a set of parameters of codimension at least $j$.

Indeed, their top homogeneous parts in $t$ are the corresponding rectangular permanents using only the scaled columns. When such a part is identically zero we impose no top equation from it. If a parameter vector in affine space has support $J\subseteq I$ of size $h\ge q-j$, there is some set of $h$ rows with a nonzero permanent on $J$. Otherwise expansion of the fixed nonzero permanent along $J$ would give zero. The top equation on those rows has value that nonzero permanent times $\prod_{i\in J}t_i$, a contradiction. Hence the top system has dimension at most $q-1-j$. The original system has dimension at most that of the top system, by projective closure and intersection with the hyperplane at infinity, or the degree filtration. For $j=0$ the bound is automatic.

To pass from fixed matrices to the open set, the incidence of pairs $(X,t)$ for which the scaled matrix satisfies the extra equations has dimension at most $\dim V+q-1-j$. The change of coordinates $(X,t)\mapsto(t\cdot X,t)$ identifies it with the desired sublocus times the $(q-1)$-dimensional torus, since the top-row equation $E_{[q]}=0$ already follows from the omitted-column equations at this width. This proves the claim on every open set and finishes the initial width.

## Adjoining a column

Assume the claim at width $m$ for all $j$. Write $Y=(X,z)$ for the matrix with an extra column and $z_J=\prod_{\ell\in J} z_\ell$. For any row set $A$,

$$
E_A(X)=\sum_{J\subseteq A}(-1)^{|J|}|J|!\,z_J E_{A\setminus J}(Y).
$$

This follows by iterating
$E_A(X)=E_A(Y)-\sum_{\ell\in A} z_\ell E_{A\setminus\{\ell\}}(X)$.
Each ordering of the removed rows contributes once.

Fix $0\le j<q$. Replace $z$ by $tz$ in the equations of $W_{m+1}^j$, with $t$ a scalar parameter. At $t\ne0$ we have a linearly rescaled copy of that variety. Take the closure of this family in affine space including $t=0$. Its zero fibre has dimension at least $\dim W_{m+1}^j$. Indeed, the product of a maximal-dimensional irreducible component with the punctured parameter line, in the rescaled coordinates, has closure of dimension $\dim W_{m+1}^j+1$. It meets $t=0$ at the matrix origin since the component is a cone. Cutting by $t=0$ lowers dimension by at most one.

On the zero fibre the unscaled equations impose $X\in W_m^j$. There is one more equation. For $t\ne0$, $E_{[q]}(X)=0$ by omitting the new column. Apply the displayed identity with $A=[q]$ and column $tz$. The terms with $|J|\le j$ vanish by the smaller-row equations on $(X,tz)$. Divide the rest by $t^{j+1}$ and specialize at zero. The resulting polynomial identity holds throughout the zero fibre and, since $(j+1)!$ is invertible, gives

$$
\sum_{\substack{J\subseteq[q]\\ |J|=j+1}} z_J E_{[q]\setminus J}(X)=0.
$$

For $X\in W_m^j\setminus W_m^{j+1}$ this is a nonzero equation in $z$, by distinctness of the monomials. Hence this part of the zero fibre has dimension at most
$qm-(m+j)+q-1$. Over $W_m^{j+1}$ even allowing all $z$ gives at most
$qm-(m+j+1)+q$ by induction, or the set is empty. The common bound is $q(m+1)-(m+1+j)$. This proves the claim.

## Ranks and complete intersections

Let $Z$ be the zero locus of the contraction. The geometric rank is $\operatorname{codim} Z$. If $m-q$ is nonzero in the field, the sum identity gives $Z=W_m^0$, of codimension $m$ by the claim and the height theorem. If $m-q=0$, the contraction equations sum to zero, so codimension is at most $m-1$. Adjoining the single equation $E_{[q]}=0$ gives $W_m^0$, of codimension at least $m$. Since each component is a cone through the origin, that equation raises codimension by at most one. This gives equality. In both cases the contraction ideal is a complete intersection, since its generators, dropping one in the exceptional case, number exactly its height in the polynomial ring.

A partition term is a product of multilinear forms on complementary nonempty sets of modes. In a sum of $s$ such terms take from each the factor missing the last mode. Their common zero locus contains the origin and has codimension at most $s$, and the contraction vanishes there. This dimension bound survives Zariski closure by projectivizing the homogeneous contraction equations and applying upper semicontinuity of projective fibre dimension. Here only $s\le m$ is needed, so the lower bound on affine dimension is positive. Thus geometric rank bounds geometric border partition rank from below. For background on these comparisons see [Kopparty, Moshkovitz and Zuiddam](https://discreteanalysisjournal.com/article/73322-geometric-rank-of-tensors-and-subrank-of-matrix-multiplication) and [Ganz](https://hexagonmath.org/2612.04195).

Finally, expansion in the last row gives at most $m$ ordinary partition terms over $k$. In the exceptional case the sum relation allows elimination of one term by replacing the other last-row coordinates with their differences from the eliminated coordinate. This matches the geometric lower bounds. $\square$

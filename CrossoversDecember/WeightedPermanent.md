# Exact geometric rank of weighted rectangular permanents by merging columns

Let $d\ge3$ and $m\ge1$, and let the field $k$ have characteristic zero or characteristic greater than $q=d-1$. For weights $w_1,\ldots,w_m\in k$ define a symmetric tensor $T_w$ on $d$ copies of $k^m$. At indices $(i_1,\ldots,i_d)$ its coefficient is

$$
\prod_{\ell=1}^m(w_\ell)_{\nu_\ell},\qquad
\nu_\ell=\#\{a:i_a=\ell\},\qquad
(u)_r=u(u-1)\cdots(u-r+1),\quad (u)_0=1.
$$

The all-ones weights give the rectangular permanent. Positive integral weights give the rectangular permanent after duplicating each column according to its weight. Weights $-1$ give, up to overall sign, coefficients $\prod_\ell \nu_\ell!$.

**Theorem.** Suppose all weights are nonzero and their sum $S$ avoids $1,\ldots,q$ in the field. Then the geometric rank, geometric border partition rank and ordinary partition rank are all $m$. More precisely the $m$ contraction equations form a complete intersection.

Thus in characteristic zero every rectangular permanent with positive column multiplicities and total multiplicity at least $d$ has full geometric rank in the number of distinct input columns. No upper bound on the repetitions is required. The same proof recovers the maximal-permanent complete-intersection codimension for a $q\times(q+1)$ matrix in these characteristics, a special case of Ying Xie's stronger theorem in [Dimensions of permanental varieties in arbitrary size](https://arxiv.org/abs/2609.27320). The proof below is independent of that result.

## Squarefree coefficients

Work over the algebraic closure for dimensions. Let the first $q$ row inputs have columns $x_i\in k^q$. In the algebra

$$
R=k[t_1,\ldots,t_q]/(t_1^2,\ldots,t_q^2)
$$

write $L_i=\sum_a (x_i)_a t_a$, $P=\prod_i (1+L_i)^{w_i}$, using the binomial expansion truncated after degree $q$. This is defined since $q!$ is invertible. The usual exponent addition rule holds by the binomial polynomial identity through that degree. Write $[A]$ for extraction of the squarefree coefficient on $A\subseteq[q]$.

Put $f_i=[q]^*(P/(1+L_i))$, where $[q]^*$ denotes extraction on the full set $[q]$. The last-mode contraction coordinates are $w_i f_i$, by assigning the last row first and reducing the corresponding weight by one. In particular the zero equations are $f_i=0$ since the original weights are nonzero.

## Keeping track of one distinguished column

During the induction we allow arbitrary weights including zero, but keep the normalized equations $f_i=0$ even at a zero weight. The total $S$ is fixed. Distinguish one column, indexed by $1$. For $0\le j\le q$ define $Z_m^j$ by all $f_i=0$, together with

$$
[A]\frac{P}{(1+L_1)^{s+1}}=0
\quad\text{for }1\le s\le j,\quad |A|=q-s.
$$

In particular $Z_m^q$ is empty. We prove that for $0\le j<q$,

$$
\operatorname{codim} Z_m^j\ge m+j.
$$

For a single column the equations at level $s$, including $s=0$, are

$$
(S-s-1)_{q-s}\prod_{a\in A}(x_1)_a=0,\qquad |A|=q-s.
$$

The scalar is nonzero by the condition on $S$. At level $j$ these equations force at most $q-j-1$ nonzero entries, giving the claim.

## Merging one more column

Suppose the estimate is proved for $m$ columns and consider $m+1$. Substitute $x_{m+1}=x_1+\lambda z$ and write $L_z=\sum z_a t_a$. For $\lambda\ne0$ this is an invertible linear change of coordinates. Take the closure of the family in the variables $x_1,\ldots,x_m,z,\lambda$. Its zero fibre has dimension at least $\dim Z_{m+1}^j$. Indeed a maximal-dimensional irreducible component, times the punctured parameter line in the changed coordinates, has closure of dimension $\dim Z_{m+1}^j+1$. It contains the origin in the zero fibre since the equations are homogeneous in the matrix entries and each component is a cone. The single equation $\lambda=0$ lowers dimension by at most one.

At zero the columns merge, giving the $m$-column equations with first weight $w_1+w_{m+1}$ and the other weights unchanged. The total remains $S$. Write $P_\lambda$ for the substituted product. The additional information comes from expanding the last equation,

$$
0=[q]^*\frac{P_\lambda}{1+L_1+\lambda L_z}
=\sum_{s=0}^q(-\lambda)^s[q]^*
\frac{L_z^s P_\lambda}{(1+L_1)^{s+1}}.
$$

On the family the terms through $s=j$ vanish individually by the equations at the distinguished column. Divide the remaining sum by $\lambda^{j+1}$ before specializing to zero. This polynomial identity holds on the closure, and in the zero fibre becomes

$$
\sum_{|J|=j+1}\left(\prod_{a\in J}z_a\right)
\left[[q]\setminus J\right]\frac{P_0}{(1+L_1)^{j+2}}=0
$$

after cancelling the nonzero signed factorial $(j+1)!$.

For a merged matrix in $Z_m^j\setminus Z_m^{j+1}$ this is a nonzero polynomial in $z$, leaving dimension at most $q-1$ there. Over $Z_m^{j+1}$ allow all $q$ dimensions. By induction both parts have dimension at most

$$
qm-(m+j)+q-1=q(m+1)-(m+1+j).
$$

This proves the claim, with no requirement on the intermediate merged weights.

## Consequences for rank

With the original weights nonzero, $Z_m^0$ is the contraction zero locus. Its codimension is at least $m$ and at most $m$ by the height theorem. This codimension is geometric rank. The ideal generated by the $m$ contractions is therefore a complete intersection in the polynomial ring.

A product of two multilinear forms on complementary nonempty sets of modes has a factor missing the last mode. For a sum of $r<m$ such terms, the simultaneous zero set of those factors lies in the contraction zero locus and has codimension at most $r$ by the height theorem. The same bound persists under Zariski limits by projectivizing the positive-degree homogeneous contraction equations and using upper semicontinuity of projective fibre dimension. Thus the geometric border partition rank is at least $m$. Expansion in the last row gives at most $m$ ordinary partition terms over the original field. This proves both equalities. $\square$

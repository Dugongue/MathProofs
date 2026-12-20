# Uniform rarity of extra periods in random bounded lattice solutions

Fix an integer Laurent matrix $F$ on $\mathbb Z^d$. On any finite quotient $G$ let $V$ be the rational kernel of the shift system $Fh=0$, let $r=\dim V$, and write $K\le G$ for the group of translations fixing every element of $V$.

**Theorem.** For every basis of $V$ and every integer $L\ge1$, form a random field by giving the basis elements independent uniform coefficients in $\{-L,\ldots,L\}$. Then
$$
\Pr(\operatorname{Per}(h)\ne K)\le A_F/(2L+1)
$$
with an effective constant independent of the quotient, its shape, the dimension of the kernel and the basis. More generally the right side can be replaced by $A_F p$ for independent rational coefficients with largest atom at most $p\le1/2$.

A basis can be chosen integral so **every** sample in the uniform model has height at most $C_F L$. Thus for $L\ge A_F$ at least half of a grid of $(2L+1)^r$ distinct fields within this bound realize the smallest period group. The probability statement concerns sampling in basis coordinates.

## Counting translations by codimension

In the complex character group $\widehat G$ take the set $S$ of characters $z$ where $F(z)$ has nonzero kernel. Fourier decomposition writes the complexified space as the direct sum of these kernels with translation acting by $z$. Consequently $K$ is the common kernel of $S$. For $v\in G/K$ the codimension $k(v)$ in $V$ of its fixed space is
$$
\sum_{z\in S,\ z(v)\ne1}\dim_{\mathbb C}\ker F(z).
$$
Indeed the fixed equations are rational, and the characters here descend to the quotient.

The torsion coset description in the [lattice shattering proof](LatticeShattering.md) applied to the maximal minors gives a fixed number $b$ of torsion cosets covering the deficient torsion points and lying in the deficient locus. Intersect with $\widehat G$. Thus $S$ is the union of at most $b$ cosets of finite subgroups, allowing overlaps. If $v$ acts nontrivially on even one character of such a coset, at least half that coset is moved. The characters taking value one on $v$ there form either the empty set or a translate of a proper subgroup.

Hence all $v$ with $k(v)\le k$ act trivially on every coset of size greater than $2k$. On a smaller coset $zD$ the possible evaluation functions are determined by the value on $z$ and a character of $D$. If $zD$ comes from a torsion translate of order dividing $M$ modulo its connected subtorus, $z^M$ belongs to $D$. Take a common $M$ for the original list. There are at most $M|D|$ possibilities, since the character on $D$ determines the $M$th power of the remaining scalar. Evaluation on the whole union distinguishes elements of $G/K$. Therefore
$$
\#\{v:k(v)\le k\}\le(2Mk)^b\qquad(k\ge1).
$$

## Sampling

A codimension-$k$ subspace has probability at most $p^k$ by conditioning on all but $k$ pivot coordinates. The union bound over nonidentity translations now gives the assertion with
$$
A_F=\sum_{k\ge1}(2Mk)^b2^{1-k}.
$$
This convergent constant is computable, for example by repeated application of $x\,d/dx$ to the geometric series.

Finally use the [uniform alphabet construction](UniformAlphabet.md) for the kernel of the quotient map. The fields from all unit assignments span $V$. Select a basis from them. At any site-coordinate pair the sum of absolute values over this basis is at most the uniform column bound $C_F$ there, since the entries are a subset of the additive basis coefficients of the same column. This proves the height and counting conclusions. $\square$

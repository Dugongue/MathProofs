# One reduced hypersurface minimizes every Frobenius level in all odd characteristics

Let $p$ be any odd prime and let $k$ be algebraically closed of characteristic $p$. In $n\ge1$ variables put
$$
 E_n=\left(\prod_i x_i\right)\sum_i\prod_{h\ne i}x_h.
$$

**Theorem.** Let $I\ne0$ have generators of individual degrees at most two with no common nonconstant square divisor. For every $q=p^l$ and integer $0\le m<q$,
$$
 E_n^m\notin (x_i^q:i)
 \quad\Longrightarrow\quad
 (I^m)^{[1/q]}=(1).
$$
Consequently the smallest global $F$-pure threshold strictly above $1/2$ for this degree box is exactly $\operatorname{fpt}(E_n)$ in every odd characteristic. The same lower bound holds with $n$ replaced by the number of colors in any proper coloring of the factor graph of the generic combination, even in unbounded dimension.

Here the graph has the occurring variables as vertices and joins two when an irreducible factor uses both, over the rational function field in the parameters. The hypersurface $E_n$ is reduced since the sum is multiaffine without a coordinate divisor. The [endpoint theorem](../MixedDegreeTestIdeals/README.md) identifies exactly the excluded ideals at threshold $1/2$. The finite-level statement strengthens the [sharp gap in certain dimension ranges](../SharpQuadraticGap/README.md) and gives the following exact digit formula in the remaining dimensions too.

Write $A=2m-q+1$. The hypothesis on $E_n$ says precisely that there are $n$ nonnegative integers summing to $m$ **without base-$p$ carries**, all at least $A$. Indeed term counts $a_i$ give distinct exponent vectors $2m-a_i$, and the coefficient criterion follows by factoring the power according to the digits using Frobenius. The extremal threshold is the supremum of $m/q$ satisfying this rule. This follows from the [Frobenius-root formula](https://arxiv.org/abs/math/0607660) since a surviving monomial of a homogeneous power yields a nonzero constant root coefficient and failure forces containment in the origin's Frobenius power.

## A digit lifting lemma

Let $F$ be squarefree of individual degrees one or two in its occurring variables over any field of characteristic $p$. Color its factor graph with $n$ colors. If the count rule above holds then $F^m$ has a monomial with every exponent having residue modulo $q$ at least $A$. In fact this puts every exponent in $[A,q-1]$ since all are at most $q+A-1$.

We prove this by induction on $l$. For $A\le0$ there is nothing to prove, including the base $q=1$. Write
$$
 q=pQ,\quad m=d Q+v,\quad 0\le v<Q,\qquad
 A=hQ+a,\quad 0\le a<Q .
$$
Write the count for color $i$ as $d_i Q+v_i$. Thus $\sum d_i=d$, $\sum v_i=v$, and the latter sum is carry-free. Call a color tight if $d_i=h$. All others have $d_i\ge h+1$. Tight colors require $v_i\ge a$.

Split $F^v$ by exponent residues modulo $Q$. After extending constants to a perfect closure we may write
$$
 F^v=\sum_\alpha x^\alpha N_\alpha^Q,\qquad 0\le\alpha_i<Q .
$$
We can choose a nonzero component such that for every tight variable its residue is at least $a$, and for every variable of color $i$ the selected $N=N_\alpha$ has individual degree at most $D_i$ with
$$
 D_i= p-1-2d+j_i,\qquad
 j_i=\begin{cases}h&\text{tight},\\ h+1&\text{otherwise}.\end{cases}
$$

To see this, if $2v<Q$ and $2v+1<Q$, we have $a=2v+1>v$ and no tight colors. All $N_\alpha$ are constant and $h=2d-p$, as required. Otherwise $2v+1\ge Q$, so $h=2d-p+1$, $a=2v-Q+1$. All $N_\alpha$ have individual degrees at most one. In case $a=0$ they are constant. In case $a>0$ with tight colors, regard the remaining variables as coefficients. Squarefreeness persists under localization, and the induced coloring still works. Give all unused low counts to any one tight color, preserving carry-free addition. Induction in the tight variables yields a monomial of $F^v$ with exponents there in $[a,Q-1]$. Its residue component works since increasing any such exponent by $Q$ exceeds $2v$. Thus $N$ is independent of tight variables. If no color is tight any nonzero component works.

## Why the high digit survives

In $F^m$ the chosen component is $x^\alpha(N F^d)^Q$. We need a monomial of $NF^d$ whose exponents modulo $p$ in color $i$ are at least $j_i$. Indeed this gives the required residues modulo $q$ by the low-digit choice, and other components cannot cancel it.

Take the mixed Hasse derivative with order $j_i$ in each variable of color $i$. Nonvanishing suffices because the coefficient of $T^j$ in $(1+T)^M$ for $0\le j<p$ is zero if $M\bmod p<j$. We prove nonvanishing one variable at a time in color order. Write $F$ as a product of distinct irreducibles $B$ over the original field up to a scalar. After each step we have
$$
 P\prod_B B^{d-s_B},\qquad
 \deg_x P\le D_i+\sum_B s_B\deg_x B
$$
for $x$ of color $i$, initially with $P$ a scalar multiple of $N$. Here $s_B$ sums derivative orders already used in the support of $B$. No color occurs twice there, so $s_B\le\sum_i j_i\le d$. The invariant follows by the product rule since taking order $j$ removes at most $j$ copies of each involved factor and never raises individual degrees.

For the current variable $x$ of color $i$, let $S$ sum the orders of strictly earlier colors, so $S\le d-j_i$. Each involved $B$ has $s_B\le S$. Choose a root of any such $B$ over an algebraic closure of the field of the other variables. It is simple and shared with no other factor by primitivity and separability in degrees one and two. This remains true on extending constants. If the current expression is nonzero, its multiplicity $M$ at that root satisfies
$$
 d-S\le M\le d-s_B+\deg_x P\le d+D_i+S.
$$
Indeed one of the at most two degrees belongs to $B$ and the other costs at most $S$. Thus
$$
 j_i\le M\le 2d+D_i-j_i=p-1 .
$$
The leading term at the root survives the Hasse derivative of order $j_i$ since $\binom{M}{j_i}\ne0$. This proves the induction.

## Passing to ideals

At any point translate the generic linear combination $H$ of the generators to center that point at zero. It is squarefree over the parameter field. Its fixed gcd is squarefree and the remaining primitive linear polynomial in the parameters is irreducible by Gauss's lemma, becoming either a unit or a distinct irreducible after localization. Translation preserves the graph. Reverse all occurring variables at cap two to get $F$. Noncoordinate factors retain multiplicities and supports by Laurent inversion, and each new coordinate multiplicity is two minus the previous degree, at most one. Every occurring variable still occurs since none divided $H$ twice.

The lemma gives a monomial of $H^m$ with all exponents at most $2m-A=q-1$. Its coefficient stays nonzero for some constant specialization of the parameters by infinitude. Hence $I^m$ is contained in no maximal ideal's $q$th Frobenius power. This proves the unit root assertion and therefore the threshold comparison. $\square$

# Extending nonvanishing products in the square-zero algebra

Let $K$ be any field and put
$$
 A=K[x_1,\ldots,x_n]/(x_1^2,\ldots,x_n^2).
$$
Write $x_B=\prod_{b\in B}x_b$ for the squarefree basis. Take an indexed list of linear forms $v_i$, allowing repetitions, and write $V_H=\prod_{i\in H}v_i$.

## 1. Extension with a support bound

**Theorem.** Suppose $F\in A_s$ and $V_H\ne0$, with $h=|H|$. Choose nonzero coefficients $[x_B]F$ and $[x_C]V_H$, and set $u=|B\cap C|$. Then there exists $I\subseteq H$ with
$$
 |I|\ge h-s-u,\qquad F V_I\ne0 .
$$
In particular $h-2s$ is always a valid lower bound, with no sign assumptions.

**Proof.** On the quotient use the derivations $D_b=x_b\partial/\partial x_b$. They preserve the defining ideal even in characteristic two. Suppose that $G V_I=0$ for every $a$-element subset of $H$. Then
$$
                  (D_b G)V_J=0
                  \quad\text{for every }J\subseteq H,\quad |J|=a+1.
$$
Indeed differentiate $G V_J=0$. Every term hitting a linear factor contains $G V_{J\setminus\{i\}}$, hence vanishes.

If $h-s-u\le0$ the empty set suffices. Otherwise suppose all products at size $h-s-u$ vanish. Applying the preceding implication once for every $b\in B$ gives
$$
                 x_B V_J=0 \qquad (|J|=h-u),
$$
since $\prod_{b\in B}D_b$ acting on $F$ isolates its nonzero $x_B$ term. In the expansion of $[x_C] V_H$, group assignments by the $u$ indices $L$ supplying exactly the variables $B\cap C$. This gives
$$
 [x_C] V_H =
 \sum_{\substack{L\subseteq H\\|L|=u}}
 [x_{B\cap C}]V_L\;\cdot\;[x_{C\setminus B}] V_{H\setminus L}.
$$
At least one summand is nonzero. For that summand $x_B V_{H\setminus L}$ contains $x_{B\cup C}$ with nonzero coefficient, a contradiction. $\square$

## 2. Consequences for the extension conjectures

Use [Yang Yu, *The Permanent Rank of a Matrix (Part Two)*, Conjectures A7.1 and A7.2](https://www.preprints.org/manuscript/202603.0035). A product of linear forms is nonzero in $A$ exactly when their coefficient matrix has a nonzero maximal permanent using all these forms, by the coefficient formula. Any surviving product also survives after deleting factors.

* **A7.2 with $j=0$.** For every $i,k\ge1$, $0\ne f\in A_k$ and $|H|=i+2k$ with $V_H\ne0$, some $i$-element subset $I$ has $fV_I\ne0$. Apply the theorem with $F=f$.
* **A7.1 for disjoint sets.** If $V_S,V_T\ne0$, $S\cap T=\varnothing$ and $|T|>2|S|$, one can add exactly $|T|-2|S|$ factors from $T$ to $S$ while retaining nonvanishing. Use $F=V_S$, $H=T$.
* **A7.2 with shared factors.** Let $|J|=j$, $|H|=i+j+2k$, $f\in A_k$ and $fV_J\ne0\ne V_JV_H$. It suffices that a supported monomial $x_U$ of $V_J$ extend to one of $fV_J$ and be disjoint from a supported monomial $x_C$ of $V_H$. Indeed the extension $x_B$ has degree $s=j+k$, so $|B\cap C|\le k$. The theorem gives at least $i$ factors. This applies in particular if $V_J$ has only one monomial, or if every monomial in its support extends to a monomial of $fV_J$. The existence of some disjoint supported pair for $V_J,V_H$ follows by expanding a nonzero coefficient of their product.

**A7.1 with overlap and unrestricted incoming signs.** Call a list indexed by $S$ cancellation-free on transversals if every set of $|S|$ variables admitting a bijective assignment of the forms in $S$ to variables with nonzero corresponding coefficients has a nonzero coefficient in $V_S$. This is automatic over an ordered field for forms with nonnegative coefficients. More generally one may rescale variables and individual forms by nonzero scalars to reach that case.

Suppose $V_S,V_T\ne0$ and $|T|>2|S|$. Then A7.1 holds if the list on $S$ is cancellation-free on transversals. There is no such restriction on the new forms in $T\setminus S$.

Indeed put $J=S\cap T$ and $H=T\setminus S$. Pick disjoint supported monomials $x_U,x_C$ of $V_J,V_H$. A nonzero coefficient of $V_J$ yields a matching of the forms of $J$ onto $U$ in the bipartite support graph. This matching can be augmented to cover all of $S$ while retaining every variable of $U$ among the matched vertices. To see this, compare with any matching saturating $S$, which exists by $V_S\ne0$. If the current matching is smaller, the symmetric difference has an alternating path with one more edge of the larger matching. Flipping that path increases the size and leaves every previously matched vertex matched. Iterate.

By the assumption on $S$ the final variable set $B$ supports a monomial of $V_S$. We have $|B\cap C|\le |S|-|J|$. The theorem with $F=V_S$ gives a subset of $H$ of size at least
$$
 |H|-|S|-(|S|-|J|)=|T|-2|S|.
$$
This proves the claim. For arbitrary signs the same proof works if all supported monomials of $V_J$ extend to supported monomials of $V_S$. Without any extra assumption, using just $u\le|S|$ yields the weaker guarantee $|T|-2|S|-|S\cap T|$.

## 3. Sharpness and characteristic two

In characteristic other than two, take $s$ disjoint variable pairs $x_l,y_l$, together with $i\ge1$ extra variables $z_1,\ldots,z_i$. Let $S$ contain the $s$ forms $x_l-y_l$, and $H$ contain two separately indexed copies of each $x_l+y_l$ and all the $z_j$. The products on $S$ and $H$ are nonzero, since $(x_l+y_l)^2=2x_ly_l$. Yet $V_S$ annihilates every $x_l+y_l$, so at most $i=|H|-2s$ factors can be added. Taking $F=V_S$ also proves sharpness for the $j=0$ case of A7.2.

In characteristic two $A$ is the exterior algebra. Thus A7.1 holds for arbitrary overlaps with the stronger bound $|T|-|S|$, by extending the independent list $S$ using $T$. More generally for A7.2 choose linear coordinates in which the list of factors of $V_JV_H$ consists of coordinate variables, possible by its nonvanishing and the invariance of the square-zero relations under linear changes in this characteristic. A monomial in $fV_J$ uses at most $k$ variables from $H$, so at least $|H|-k$ factors can be added by using the other variables of $H$. No cancellation arises from multiplication by a fixed monomial among terms that survive.

The unrestricted shared-factor cases in other characteristics are left open by these arguments.

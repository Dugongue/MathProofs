# Recovering a diagonal completion from every shortest spanning scheme

Work over the complex numbers. For a symmetric zero-diagonal $m$ by $m$ matrix $Q$ use the symmetric cubic
$$
 G_Q=\sum_i x_i^3+3z x^\top Qx+3z^2 w.
$$
Write $b$ for the minimum of $m-|S|+\operatorname{rank}(Q_{SS}-D)$ over subsets and diagonal matrices on them. Assume **every** minimum uses all coordinates. Put $s=m+2+b$ and let $C_Q$ be the scheme in diagonal coordinates $d$ defined by the size-$(b+1)$ minors of $Q-D$, where $D=\operatorname{diag}(d)$. By [the exact rank formula](../CubicBorderGap/CubicExact.md) the ordinary and symmetric border ranks are $s$.

Consider the functor of length-$s$ spanning schemes in either the Segre or Veronese model. This means embedded finite locally free schemes such that locally on the base the tensor as functional on sections factors through restriction, with the diagonal understood in the symmetric case. Use $X_i,Z,W$ for the corresponding coordinate sections in each slot. Write $X_y=\sum y_i X_i$.

## 1. A scheme retraction

**Theorem 1.** For each $u$ with every entry nonzero and each ordering of the three slots, $C_Q$ is a retract of either spanning functor augmented by a plane as specified below. Every spanning scheme over an algebraically closed field admits such an augmentation. The section common to these retractions consists of smoothable schemes on geometric fibres.

**Proof.** Use unprimed letters for slot one and primes for slot two. Set $q_i=(Qu)_i/u_i$ and $R'=Z'-X'_q$. In the pushforward of the restricted line bundle of the first two slots the $m$ sections $X_u X'_i$ span a split free summand. Indeed multiplying by the third-slot coordinates $X_j$ and applying the spanning functional gives the invertible diagonal matrix of $u$. In the quotient by this summand take the kernel of
$$
 (y,t,h)\longmapsto (X_y+tZ+hW) R'.
$$
First work over a residue field. The quotient has dimension $b+2$, so the kernel has dimension at least $m-b$. For a kernel element write $Y=X_y+tZ+hW$ and $Y R'=X_u X'_\rho$. Pairing with the third-slot coordinates $W,Z,X_i$ gives
$$
 t=0,\qquad h=q^\top Q y+\rho^\top Q u,\qquad
 u_i\rho_i=(Qy)_i-q_i y_i .
$$

On a suitable plane of dimension $m-b$ in this kernel one also has
$$
 \rho_i y_i^*=\rho_i^* y_i
$$
for any two kernel vectors, the second indicated by stars. We justify this carefully because $X_u$ may vanish on the scheme. Temporarily replace $X_u$ by a general first-slot section $H$, leaving $R'$ fixed. The $m$ products still form a split summand wherever the pairing matrix above is invertible. For $H$ nonvanishing on the finite support one can divide by $H$. For $Y R'=H X'_\rho$ and $Y^* R'=H X'_{\rho^*}$ this gives
$$
 Y^* X'_\rho=Y X'_{\rho^*}.
$$
Choose a subspace of dimension $m-b$ in the perturbed kernel. Specialize it back to $X_u$ by Grassmannian properness, for example along a general line. The product identity survives on this subspace since the coefficients $\rho$ are determined by the invertible pairing matrix. Pairing the identity with each third-slot $X_i$ at the limit gives the asserted coordinate relations there.

Projection to $y$ is injective by the displayed formulas for $t,h,\rho$. On the projected plane let $S$ be its coordinate support. For each $i\in S$, the relation implies $(Qy)_i=d_i y_i$ for a unique scalar $d_i$. Thus $Q_{SS}-D$ has nullity at least $m-b$ and the no-deletion hypothesis forces full support.



By an augmentation we mean a rank-$(m-b)$ subbundle of the contraction space in that kernel satisfying $Y^* X'_\rho=Y X'_{\rho^*}$ on every pair. We have proved field existence. In any family the same pairings give the coordinate relations over the base ring. Locally one may choose a plane vector with $y_i$ a unit for each individual $i$, by full support on fibres. Thus $d_i$ is regular and independent of that choice. The projected plane is a subbundle by fibrewise injectivity. Its annihilation by $Q-D$ implies the required minor equations. As some size-$b$ minor is locally invertible, the plane equals the entire kernel of $Q-D$ in $y$ coordinates. In particular the plane is recovered from $d$ by
$$
 t=0,\qquad h=\sum_i(2d_i q_i-q_i^2)y_i,\qquad
 \rho_i=(d_i-q_i)y_i/u_i .
$$

Conversely take the $m$ points $x_i+d_i z$ and adjoin the local scheme at $z$ with algebra having unit, vector part $E=\mathbb C^m/\ker(Q-D)$ interpreted relatively, and socle generator $f$. Products of vector classes are their $Q-D$ pairings times $f$, and $f$ kills the radical. In the unit chart take $Z=1$, $X_i$ the coordinate classes in $E$ and $W=f$. To recover the residual cubic after removing the $m$ cubes we must **translate the coordinate sections** there by setting $X_i=\bar e_i-d_i^2 f$ instead. Use the functional taking $f$ to one, the unit to $-\sum_i d_i^3$, and $E$ to zero. Expansion gives exactly the residual tensor. The sections generate the algebra, and this finite family is disjoint from the first points since on each local fibre every $X_i$ vanishes at its reduced point. Smoothability on fibres follows from the explicit deformation of [the socle algebra](../CubicSectionsAndQuadraticFlows/Sections.md).

Take the plane just displayed. On the isolated points both product equations hold by substitution. On the local scheme $Y=-\sum_i(d_i-q_i)^2 y_i f$. Hence the paired equation is zero on both sides and $Y R'=X_u X'_\rho$ since
$$
 u^\top(Q-D)\rho=-\sum_i(d_i-q_i)^2 y_i.
$$
The construction works after arbitrary base change and recovers the input diagonal, proving Theorem 1. $\square$

## 2. Identities without any augmentation

**Theorem 2.** Suppose additionally $C_Q$ is finite reduced and every row of $Q$ is nonzero. For every length-$s$ spanning scheme over an algebraically closed field extending $\mathbb C$ and every ordered pair of slots, there is one complex completion $D$ such that
$$
 W X'_i=0,\qquad X_j X'_i=Q_{ij}W Z'\quad(i\ne j),
 \qquad X_y Z'=\sum_i d_i y_i X_i X'_i\quad(y\in\ker(Q-D)).
$$
The completion here may initially depend on the ordered pair. The same assertions hold over a local complex base ring if the geometric residue fibre is the canonical scheme of Theorem 1 for a completion. In that relative case the completion is the one on the residue fibre.

**Proof.** First work over a field. For each $u$ in the torus a completion satisfies
$$
 (X_y+hW)(Z'-X'_q)=X_u X'_\rho\qquad(y\in\ker(Q-D))
$$
with $h,\rho$ given by Theorem 1. For a fixed completion this is closed on the torus by testing a basis of its kernel. Finitely many such closed sets cover the torus. By irreducibility one completion works for all $u$.

Now work over the specified local base. For each fixed numerical $u$ the kernel in Theorem 1 has dimension exactly $m-b$ on the geometric residue fibre. Indeed on the canonical local component $R'$ is a unit and $X_u X'_\rho$ belongs to the square of its maximal ideal. Since $t=0$, restricting $Y$ modulo that square and then taking its vector part forces $y\in\ker(Q-D)$. Thus the map to the quotient has a unit maximal minor. Its kernel is split, also for the perturbation $H=X_u+\epsilon H_0$ over the polynomial ring localized at the ideal generated by the maximal ideal and $\epsilon$, with $H_0$ nonvanishing on the first-slot residue support. The paired identity follows for this kernel as well. In a local trivialization multiply the identity by $H$ to obtain an equality as in Theorem 1. Multiplication by $H$ is injective since its determinant on the finite algebra is a polynomial in $\epsilon$ with leading coefficient a unit. More precisely use the polynomial ring localized at the ideal generated by the maximal ideal and $\epsilon$, where the same maximal minor is invertible and such a polynomial is a nonzerodivisor. This proves the paired identity there and hence at zero. The resulting map to the finite reduced scheme $C_Q$ is constant on a local base and determined by its residue. Therefore the same displayed equation holds over the base for every numerical $u$ with a single fixed $D$.

For each $i$ choose $y$ with $y_i\ne0$ by full support. Compare Laurent coefficients at $u_i=0$, using that $Q_{ii}=0$. At order three the left side has coefficient $y_i (Qu)_i^3 W X'_i$ and the right side has none, so $W X'_i=0$. Having established these vanishings for all indices, at order two we get
$$
 y_i (Qu)_i^2 W Z'=y_i (Qu)_i\sum_{j\ne i}u_j X_j X'_i .
$$
The row is nonzero, so cancellation gives all the mixed identities. Coefficient comparison over the base is valid by interpolation in numerical $u$.

Finally the cross terms in $X_y X'_q$ give $\sum_i q_i d_i y_i W Z'$, and those in $X_u X'_\rho$ give $\sum_i q_i(d_i-q_i)y_i W Z'$. The formula for $h$ cancels these terms in the displayed equation, leaving the last identity as claimed. $\square$

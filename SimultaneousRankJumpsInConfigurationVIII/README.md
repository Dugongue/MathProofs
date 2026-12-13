# Simultaneous rank jumps and nonthin approximation for configuration VIII

Consider the surface
$$
w^2=t(t-1)k(k-1)(t+k).
\tag{1}
$$
Each projection to a parameter line is an elliptic fibration after passing to smooth complete generic fibres, with the point at infinity as origin. This is a model of the K3 surface for the ten-point configuration $\mathcal L_{VIII}$. In the Weierstrass model from [E. Sink, *Line configurations and K3 surfaces*, version 2, proof of Theorem 1.1, p. 6](https://arxiv.org/pdf/2312.07542v2), put
$$
 x=4t(t-1)k,\qquad y=8t(t-1)w .
$$
The cubic on the right is $x(x-4t(t-1))(x+4t^2(t-1))$. The generic rank is one by Table 1 there and the symmetry in $t,k$.

**Theorem.** In every nonempty real open of the smooth surface, rational points lying on two smooth fibres **each of rank at least two** form a nonthin set. Consequently the same holds on the normalized realization space of $\mathcal L_{VIII}$, using the two rational fibrations on their common domain. Indeed the realization space is smooth by Sink's Theorem 1.2, and the common birational open is dense in every real patch. Rank at least two is proved below independently of the generic rank calculation.

A thin set is contained in finitely many proper closed subsets and images of rational points under generically finite dominant maps of degree greater than one from integral varieties. The goal is to avoid any prescribed such collection. This is a simultaneous, real-local version of a rank-jump problem. For background see [H. Pasten and C. Salgado on nonthin rank jumps](https://doi.org/10.1007/s00229-024-01554-2) and [J. L. Demeio on switching elliptic fibrations](https://arxiv.org/abs/1808.09808).

## Square classes on a fibre

For the moment let $s$ denote one parameter and $u$ the other. Write $D=s(s-1)$ and $X=Du$, $Y=Dw$. The fibre $E_s$ has model
$$
Y^2=X(X-D)(X+sD).
$$
We exclude $s=0,1,-1,\infty$. The two descent homomorphisms to rational square classes are given by $X$ and $X-D$, taking value one at infinity and the derivative of the cubic at the respective zero when the abscissa equals that root. For either map the chord rule follows by translating its root to zero. The product of the three abscissas on a nonvertical line is then the squared intercept. On a line through the zero root the other two have product equal to the derivative there. Opposite points have the same class.

Let $C$ be any finite-dimensional subgroup of $\mathbb Q^\times/\mathbb Q^{\times2}$ containing the sign class. Use additive notation modulo $C$. If $a=[s], b=[s-1], c=[s+1]$ are independent there, the three rational points in coordinates $(u,w)$
$$
 T_0=(0,0),\qquad T_1=(1,0),\qquad P=(1-s,D)
$$
have respective descent pairs
$$
(a,a+b),\qquad (a+b,c),\qquad (a,b).
$$
They are independent. The full rational two-torsion has dimension two, so the torsion subgroup contributes exactly two dimensions to the group modulo doubling by finite generation. In particular $P$ has infinite order. If additionally $[u]$ is independent of $a,b,c$, a point at $u$ contributes a fourth independent pair since its first coordinate is $a+b+[u]$. Thus the rank is at least two.

We will use two consequences. From a point with $[s],[s-1],[s+1],[u],[u-1]$ independent modulo $C$, translation by rational two-torsion followed by any even multiple of $P$ preserves this independence whenever the coordinates are nonzero. Indeed the two classes of $u,u-1$ change only by combinations of the first three. Also, these moves are dense on either chosen real component. The cubic has three real roots, and its rational two-torsion meets both real components. After choosing a component by translation, the even multiples of $P$ are dense in the identity circle. Avoiding finitely many points does not affect this assertion.

## An initial rational curve

Let $r$ be a parameter and set
$$
\begin{aligned}
 A&=r^2-r+1,& B&=r^2-r-1,& F&=r^2+r-1,\\
 L&=r^4-2r^3-5r^2-2r+1,& M&=r^4-2r^3+3r^2+6r+1,\\
 J&=r^5-r^3-4r^2-3r+2 .
\end{aligned}
$$
Take
$$
 t_0=\frac{(r+1)A^2}{L},\qquad
 k_0=\frac{-4r(r+1)^2 A^2}{B^2L},\qquad
 w_0=\frac{2r(r+1)^2 A^3 F M}{B^3L^2}.
$$
The identities
$$
 t_0-1=rM/L,\quad k_0-1=-F^2M/(B^2L),\quad
 t_0+1=J/L,\quad t_0+k_0=(r+1)A^2/B^2
$$
verify (1). The five functions $t_0,t_0-1,t_0+1,k_0,k_0-1$ are independent modulo constant square classes. Indeed $r(r+1)LMJ$ is squarefree by the Euclidean algorithm. Looking at factors of $r+1$ and $J$ first eliminates $t_0,t_0+1$. The remaining three classes are $rM/L,r/L,M/L$, independent by parity at factors of $r,M,L$.

Consequently for any specified $C$ as above we can specialize $r$ rationally in any real interval to preserve independence modulo $C$. For every nonempty product and each of the finitely many classes in $C$, avoid the corresponding quadratic cover of the parameter line by Hilbert irreducibility. Real interval conditions follow by substituting $r=r_0+1/m$ for a rational interior point $r_0$ and using arbitrarily large integer specializations. Finitely many further values of $t_0$ can be avoided at the same time.

## Thin sets on a parameter line

We record how to avoid any fixed thin subset of the $u$-line when moving along $E_s$. There are a finite exceptional set of $s$ and a finite list of constant square classes, both depending only on the thin subset, with the following property. Outside that exceptional set, if $[u],[u-1]$ are independent modulo the listed constants, only finitely many additional points of $E_s(\mathbb Q)$ need be discarded to avoid the thin subset.

To prove this, normalize a defining cover of the $u$-line and complete it to a smooth projective curve. Non-geometrically-integral sources contribute at most finitely many rational images. For a geometrically integral cover of degree greater than one, require $-s$ not to be a branch point. Its pullback to $E_s$ is geometrically integral, because the quadratic extension for $E_s$ ramifies at $-s$ and cannot be contained in the original cover field. If the normalized pullback ramifies over $E_s$, Riemann–Hurwitz and [Faltings' theorem](https://doi.org/10.1007/BF01388572) leave only finitely many rational lifts.

Otherwise all original ramification indices divide two and all branch points belong to $0,1,\infty$. Indeed base change only removes ramification of index dividing the base-change ramification index. The geometric monodromy is generated by three elements of order dividing two whose product is one, so is abelian of exponent two. The geometric cover therefore contains a quadratic subcover branched among these three points. Over $\overline{\mathbb Q}$ this adjoins a square root of $u$, $u-1$ or $u(u-1)$, since every other valuation must be even. The root in the source field over $\overline{\mathbb Q}$ changes at most by sign under arithmetic Galois action. Multiplying by a suitable square root of a rational constant makes it rational over $\mathbb Q$. Hence one of the three functions on the rational image has a fixed constant square class, as required.

We will also impose that $[u+1]$ avoid any fixed finite group of classes on a given fibre. Each quadratic cover so excluded is ramified at $-1$, away from the branch values $0,1,-s,\infty$ of the fibre. The same argument using Faltings discards just finitely many points.

## Covers unramified in both directions

Here is the geometric ingredient. Suppose a geometrically integral cover of (1) of degree greater than one is étale on general complete fibres of both projections. Then its rational image, up to a proper closed set, forces some nonempty product of
$$
 t,\quad t-1,\quad k,\quad k-1
\tag{2}
$$
to have fixed rational square class.

Use the normal double cover $Z$ of $\mathbb P^1_t\times\mathbb P^1_k$ defined by (1), with the equation homogenized to bidegree $(4,4)$. Its reduced branch divisor is the union of $t=0,1,\infty$, $k=0,1,\infty$ and $t+k=0$ with its projective closure. The double cover is smooth away from isolated points and normal by the hypersurface criterion. A branch curve of a further finite cover would dominate at least one of the parameter lines, since $Z$ is finite over their product. Our assumption and [purity of the branch locus](https://stacks.math.columbia.edu/tag/0BJE) imply that the normalization is étale over the smooth locus $U$ of $Z$.

We show that the topological fundamental group $G$ of $U(\mathbb C)$ is a finite 2-group. Consider the first pencil, deleting $0,1,-1,\infty$ from the $t$-line. The homotopy sequence of the smooth proper family, followed by the surjection on fundamental groups when the deleted loci are restored, gives a normal abelian subgroup $N$ of $G$ which is the image of the fundamental group $\mathbb Z^2$ of a smooth fibre. The surjection follows by moving loops off complex curves and points. Modulo $N$ the group is generated by base meridians with product one. The meridian at $-1$ vanishes in this quotient since there is a local section at a general unbranched point of that fibre. At each of the other three values its square vanishes since a general point of the fibre has the local form $t_{\rm loc}=z^2$ for a local base parameter. A small disk transverse to the fibre kills the doubled meridian. Consequently $G/N$ is a quotient of the group of three involutions with product one and has order dividing four.

To bound $N$, the general fibre is a quadratic twist by $t(t-1)$ of the Legendre curve with parameter $-t$. In a suitable integral basis $a,b$ of the fibre homology, the monodromies around $-1$ and $0$ act, respectively, by
$$
 a\mapsto a,\quad b\mapsto b\pm2a,
 \qquad
 b\mapsto-b,\quad a\mapsto -a\pm2b .
$$
These are the two classical Legendre transvections, with the extra minus sign at zero from the twist. See [Corvaja, Tsimerman and Zannier, §2.1](https://doi.org/10.5802/aif.3783). Equivalently, at a real basepoint $-1<t<0$ the lifts of arcs from $-t$ to $1$ and to $0$ have intersection number one. Each collision makes a full twist of two branch points, giving the square of a Dehn twist upstairs.

Monodromy acts on $N$ by conjugation. The lift of the meridian at $-1$ lies in $N$, hence acts trivially on $N$. Thus $2a=0$ there. Conjugating this relation by the lift at zero gives $4b=0$. The order of $N$ divides eight, proving the claim about $G$.

A nontrivial connected cover of $U$ consequently has a quadratic intermediate cover over $\overline{\mathbb Q}$. Indeed in a transitive finite 2-group action the point stabilizer is contained in a maximal subgroup of index two. Here one uses the usual equivalence of complex finite étale covers with finite topological covers and invariance of geometric finite étale covers under algebraically closed extension in characteristic zero.

Write the quadratic extension as adjoining $\sqrt f$. On the generic $t$-fibre the divisor of $f$ is even. Its half gives a rational two-torsion class on that elliptic curve, possibly zero. The full two-torsion is generated by the branch points at $k=0,1$ relative to infinity, given by the half-divisors of $k,k-1$. Therefore modulo squares
$$
 f=k^i(k-1)^j h(t),\qquad i,j\in\{0,1\},\quad h\in\overline{\mathbb Q}(t)^\times .
$$
This follows by subtracting the matching half-divisors in the degree-zero Picard group of the generic fibre and taking a function for the principal difference. Away from $0,1,\infty$, each $t$-fibre has a multiplicity-one component at a general unbranched point where $k,k-1$ are units. Hence étaleness forces $h$ to have even valuations away from those three values. The quadratic extension is thus given by a nonempty product in (2). As in the parameter-line argument, a square root on the geometric source is defined over $\mathbb Q$ after multiplying by a constant square root. This proves the geometric ingredient.

## Three successive choices

Fix a nonempty real open and finitely many covers and proper closed sets to avoid. Work inside the common smooth affine chart. Replace the covers by normalizations and add to the closed exclusions the exceptional images needed for the replacements. We may assume geometric integrality of each source, since otherwise rational points lie in the intersections of geometric conjugates. For each pencil, sort the covers by the behaviour of their generic fibres.

* A disconnected geometric generic fibre gives a nontrivial cover of the parameter line by taking the relative algebraic closure of the parameter field. Exclude its rational image as a thin subset of that line.
* For a geometrically connected generic fibre, the cover of complete curves is either ramified or étale. Outside finitely many parameters the same holds on smooth geometrically connected fibres by spreading out and constancy of genus. In the ramified case the covering curve has genus at least two and therefore finitely many rational points.

Include exceptional parameters in the corresponding thin sets. Enlarge $C$ to include all the constants from the parameter-line argument for these fixed sets and the constants from covers étale along both pencils.

Choose a target $(t_*,k_*,w_*)$ in the open away from all proper algebraic exceptions, in particular with $w_*\ne0$. The three choices below preserve the needed square-class independence.

1. Use the rational curve to choose $t_0,k_0,w_0$ with the five initial classes independent modulo $C$. We also require
$$
t_0(t_0-1)k_*(k_*-1)(t_0+k_*)>0 .
$$
For $k_*<0$ use $t_0$ large positive, for $0<k_*<1$ large negative, and for $k_*>1$ negative close to zero. These possibilities follow from $t_0\sim r$ at infinity and the simple zero at $r=-1$. Avoid the finite exceptional $t_0$ for the thin sets on the $k$-line. On this $t_0$-fibre move $k$ close to $k_*$ by rational two-torsion translation and even multiples of $P$. This preserves independence of the five classes. The parameter-line argument allows avoidance of the fixed thin subset of the $k$-line. We can also ensure $[k+1]$ independent of the five classes modulo $C$ by the extra finite exclusion above. Indeed the five classes throughout the move are in the fixed span of the original five and $C$. Denote the resulting value by $k_1$. There are now six independent classes $[s],[s-1],[s+1]$ for $s=t_0,k_1$.
2. Keep $k_1$ fixed and move $t$ close to $t_*$ on the desired real sheet. Such a real point exists by continuity at $w_*\ne0$. Use the same moves, now on the $k_1$-fibre. The five classes for $k_1,k_1\pm1,t,t-1$ stay independent. Impose independence also for $t+1$, and avoid the thin subset of the $t$-line as before. Remove the finitely many rational images on this fibre from covers ramified along the $k$-pencil, and intersections with closed exclusions, choosing $k_1$ general enough that the latter intersections are finite. Call the selected point $B$ and its parameter $t_2$. It lies in the real open. Covers étale along both pencils are excluded by independence of (2). Hence $B$ avoids every cover étale along the $t$-pencil, since it also avoids disconnected types along $k$.
3. On the $t_2$-fibre every connected étale cover of degree $d$ has rational image either empty or a coset of a subgroup containing $dE_{t_2}(\mathbb Q)$. Choosing a rational point of the source makes the map an isogeny up to translation, and its dual gives the inclusion. Let $N$ be an even common multiple of these degrees. The points $B+jNP$ for integers $j$ still avoid these images and are dense on the real component of $B$. They preserve the five classes for $t_2,t_2\pm1,k,k-1$. Restore independence of $k+1$ by avoiding finitely many points as before. Disconnected types along $t$ have already been excluded by the choice of $t_2$. Each ramified cover along $t$ has only finitely many rational lifts on this fibre. Removing those points and intersections with closed exclusions still leaves a point in the specified real open.

At the final point all six classes are independent modulo $C$. The rank computation applies in both directions. The finite collection of covers was arbitrary, proving nonthinness.

## Verification

This is a written proof. The accompanying checks verify the displayed rational curve, square classes and a simultaneous example. They do not verify the topological or arithmetic arguments.

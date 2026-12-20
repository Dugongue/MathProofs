# Full exchange on smooth families

Let $B:U\times V\to W$ be **any** nonzero integral bilinear map on finite free lattices. Alice supplies all left variables, Bob all right variables. Fix a computably enumerable set $S$. There is a fixed conjunction
$$
 \sum_{ij} c_{\ell ij}B(X_i,Y_j)=w_\ell+e w'_\ell+x w''_\ell+y w'''_\ell
$$
with public natural $e$ and private integers $x,y$, satisfying all the following.

* Every integer input is soluble. After any prime inversion there are simultaneous solutions with Alice's variables affine in $x$ alone and Bob's affine in $y$ alone for fixed $e$.
* The schematic closure from characteristic zero is smooth over the input space, with nonempty geometrically integral rational fibers.
* If $e\in S$, separated affine solutions exist over the integers. Otherwise Alice can read $y$ from her own part of **any** solution and Bob can read $x$ from his. On $[N]^2$ exact communication is at least $2\log_2 N$ bits and average success with $c$ bits is at most $2^{c/2}/N$.

The last assertion follows because a successful pair in a fixed transcript rectangle must be a matching edge. An entirely successful rectangle is a singleton. Sum the matching bounds as in [Exchange](Exchange.md), with no pivot index. Exchanging both labels and using a common exhaustive search suffices.

## A smooth arithmetic model

First work over a number field $K$ of degree $d$ and an order $O$. Use [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768) to impose integer membership in the ring of integers by polynomial equations. Over that ring use the equations
$$
 s(s-1)=0,\quad sF(e,w)=0,\quad u=(1-s)x,\quad v=(1-s)y ,
$$
where $F$ is the integer DPRM certificate of membership. Include integer tests for $s,w,u,v$. Take four further integer variables $q_i$ with their integer tests and set $h=(2+\sum q_i^2)t-1$. Multiply the four equations and the first set of integer tests by $h$, leaving the tests for $q_i$ unguarded. At integral solutions $h$ cannot vanish since the inverse of a rational integer at least two is not an algebraic integer. Over a prime inversion take $\sum q_i^2=p-2$ with integral witnesses, $t=1/p$ and all other internal data zero.

To work over $O$, express every internal algebraic integer variable as a combination of an integral basis of the full number ring with coefficients in $O$. This covers the entire number ring. Clear fixed denominators in every residual into $O$. For each cleared residual $G$ require all $1+3jG$, $1\le j\le d$, to be units in $O$. This forces $G=0$ at integral points. The norm of $1+3TG$ is a polynomial of degree at most $d$, taking value 1 at zero and at those $d$ integers because the norms are units congruent to 1 modulo 3. Its leading degree-$d$ coefficient forces $G=0$. Conversely zero residuals always lift.

In additive coordinates this is a principal open in relative affine space, since invertibility is detected by the determinant of multiplication. Inverses can equivalently be retained as unique variables with product one. For private inputs compute the two residuals in the form
$$
 c h u-Cx,\qquad c h v-Cy,\qquad C=c h(1-s),
$$
where a fixed $c>0$ clears all relevant coefficients. Compute the internal expressions first. On the positive integral section take $s=1,u=v=0$ and fixed witnesses, and on the prime-inverted sections use $h=0$. In both cases $C=0$ exactly. In the negative integral case both $u=x$ and $v=y$ are forced. All integer inputs admit solutions by $s=0$.

## Realization and private normalization

Remove the saturated radicals of $B$ and choose splittings. All removed coordinates contribute free factors. In the remaining lattices fix bases $p_i,q_j'$ and require reference columns $P_i=A p_i,Q_j=L q_j'$ satisfying $B(P_i,Q_j)=B(p_i,q_j')$. Both matrices are integrally invertible at integer solutions. Indeed they are rationally invertible by zero radicals. Every $A^{-k}$ maps the lattice into the fixed finite enlargement of rational vectors pairing integrally against the opposite lattice, by moving $L^k$ to the other side of the pairing. The enlargement has finite index by a rational left inverse. Thus $|\det A|^k$ is bounded, and likewise for $L$. Each party therefore normalizes its own columns independently.

Let $J$ be the finite free algebra of adjoints $(P,Q)$ satisfying $B(Pu,v)=B(u,Qv)$, with opposite composition on the right. Both actions are faithful. Tuples $X_i,Y_j$ with $B(X_i,Q_j)=B(P_i,Y_j)$ give exactly the adjoints in normalized coordinates, where the subscripted $P_i,Q_j$ denote the reference columns. Test equality by pairing left columns against all right reference columns. Add by summing outputs and impose a product $D=EF$ via
$$
 B(X_i^D,Q_j)=B(X_i^F,Y_j^E).
$$
Fix named adjoints by their reference pairings. Commuting with an additive basis defines the center $R$.

Choose a simple submodule of $U_{\mathbb Q}$ under $R_{\mathbb Q}$. The quotient by its annihilator is a field $K$, and the image $O$ of $R$ is an order by integrality of matrices. Choose the first input basis element primitive in this submodule's intersection with the lattice. Two lifts in $R$ have the same image precisely when their first left columns agree after normalization. This test uses just bilinear equations. Use this $K,O$ in the preceding construction. Compute gates by actual ring operations with fixed lifts of constants, testing required quotient equalities by first columns. The public input has a common scalar lift. Both parties can read each represented order element from their respective normalized action, since either action determines the adjoint uniquely. Thus both can reconstruct $u,v$ by the fixed integral basis combination.

The crucial adjustment is to **avoid** a two-sided register for either private input. Introduce only left columns $X_i^x$ pinned by $B(X_i^x,Q_j)=xB(p_i,q_j')$, and only right columns $Y_j^y$ pinned analogously. These normalize to $x p_i,y q_j'$. Give $C$ a fresh lift in $R$ required to agree with its computed value only in $O$. Compute full product lifts $D_x,D_y$ by
$$
 B(X_i^{D_x},Q_j)=B(X_i^x,Y_j^C),\qquad
 B(X_i^{D_y},Q_j)=B(X_i^C,Y_j^y).
$$
These have quotient values $Cx,Cy$. Whenever $C=0$ in the order choose its fresh lift literally zero, so both products vanish in the entire adjoint algebra. All other lifts can be constant in $x,y$. This proves separated realizability and avoids a possible dependence through the kernel of the order map.

## Why the closure is smooth

For precision, over rational algebras the frame is the unit scheme of $J$ by $(A,L)\mapsto(A,L^{-1})$. The inverse determinants are regular integral polynomials on the frame closure. To see this, saturate the image of $U$ in $\operatorname{Hom}(V,W)$ and choose an integral retraction onto it. The determinant of precomposition by $L$ on that summand followed by retraction equals $(\det A)^{-1}$ on the rational frame. The identity extends to the closure, and likewise on the right. Thus the frame closure maps to $J^\times$ since the saturated linear equations and their inverse counterparts hold rationally. Conversely $J^\times$ is a flat determinant open mapping into the frame and hence into its closure by density. These maps are inverse.

Normalize regularly over that frame. The adjoint and center lattices are saturated linear subspaces, the projection $R\to O$ splits additively, and all operation graphs are polynomial. Quotient equalities for fresh lifts therefore add free kernel coordinates, including for $C$. Private pinning fixes normalized columns linearly. The inverse variables describe precisely the determinant open above. These conditions define a closed model in the ambient column space over the frame closure by retaining all inverse equations and graph variables. It is a product of the unit scheme, the arithmetic principal open and free affine factors, flat over $\mathbb Z$ and equal to the original system rationally. Hence it is the schematic closure. The localized sections guarantee nonempty geometric fibers everywhere. The raw equations at bad primes need not themselves be smooth.
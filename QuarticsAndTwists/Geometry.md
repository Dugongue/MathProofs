# Smooth quartics, approximation and symmetric matrix slices

Let $K$ be a totally real number field with integer ring $R$. We take as input the finite-fold theorem of Truth Mines, contribution 404, *Prove finite-fold Diophantine representation over all totally real integer rings*. Every computably enumerable relation in integral basis coordinates is a polynomial projection over $R$ with finite witness sets. See also [Ganz, Remark 11.11](https://hexagonmath.org/pdf/2612.00860v1#page=161) and [Ganz on tensor parameters](https://hexagonmath.org/2612.03148v1).

## Theorem 1. A smooth quartic with a prescribed integral image

For any computably enumerable $E\subseteq R^a$ there is a single equation of total degree at most four defining a smooth surjection $X\to\mathbb A^a_R$ whose integral image is $E$, with finite sets of integral points above every integral parameter. Each geometric fiber is integral and factorial with only constant units. Each fiber over an integral parameter has points over all completed integer rings and all real completions. Its generic fiber has a rational point and Brauer group $\operatorname{Br} K$.

**Proof.** Replace the witnessing polynomial by a system $f_j(y,w)=0$ of degree at most two by retaining intermediate values of sums and products. Here $y$ is a copy of the parameter $x$, and $w$ includes the original witnesses. Use a homogenizing variable $u=1+2t$ and one extra variable $b$. Form a list $H$ of quadratics

$$
u^2 f_j(y/u,w/u),\qquad b-u^2,\qquad u y_i-x_i b .
$$

All are polynomials, of weight two in the fiber variables when $u,y,w$ have weight one and $b$ has weight two. In particular the parameter terms are only bilinear in ordinary degree. Introduce six variables $v_i$ and set

$$
\frac{(1+2t)^4-1}{8}+\sum_{h\in H} h^2+\sum_{i=1}^6 v_i^2=0. \tag{1}
$$

The first term is the integral polynomial $t+3t^2+4t^3+2t^4$. For integral $t$ we have $u\ne0$, so the mean of the fourth powers of its conjugates is at least one by the norm inequality. Equality requires $u=\pm1$. Taking traces in (1) therefore forces $u=\pm1$, $b=1$, $v=0$ and all $h=0$. Division of $y,w$ by $u$ recovers the parameter and a witnessing tuple. Every tuple before homogenization gives exactly two points.

In characteristic two the equation has the form $t+t^2+v_1^2+G=0$ with $G$ independent of $t,v_1$. Replace $v_1$ by $v_1+t$ to obtain affine space. Otherwise after multiplying by eight the equation says that a weighted homogeneous polynomial of weight four equals one, with $v_i$ assigned weight two. The weighted Euler identity proves smoothness. Over an algebraically closed field of characteristic different from two the six squares can be written as three hyperbolic pairs. Thus the equation becomes

$$
AB+CD+EF=G(u,y,w,b).
$$

Primitivity as a linear polynomial in $B$ proves irreducibility. Setting $A=0$ leaves an irreducible equation by the same argument in $D$. Inverting the prime element $A$ gives a polynomial ring with one variable inverted, proving factoriality by Nagata's criterion and the units assertion by taking orders along $A=0$.

Over $K$ set $u=y=w=b=0$ and $v_1=v_2=1/4$ with the other four coordinates zero. For residues at odd primes choose arbitrary integral base variables $t,y,w,b$. Take $v_3=1$ and use the first two squares to represent the required remaining residue, possible because the set of squares and any translated negative of it both have cardinality greater than half the field size. The derivative in $v_3$ gives a lift. In characteristic two lift from the affine space by smoothness. Finally the geometric Brauer group in characteristic zero injects by regularity into that of the open set $A\ne0$, zero by homotopy invariance and Tsen's theorem. The geometric Picard group vanishes by factoriality. Hochschild–Serre and the rational section give the Brauer assertion. ∎

## Theorem 2. Strong approximation away from any one finite place

For every integral parameter and every finite place $p$, rational points of the fiber are dense in its adeles away from $p$. In particular even an empty integral fiber becomes dense in the product of real and remaining local integral points on allowing denominators at $p$ alone.

**Proof.** Fix a basic open adelic condition away from $p$. Include every real and every remaining dyadic place in the finite set of prescribed neighborhoods, retaining integrality elsewhere. Write (1) as $q(v)=c(t,y,w,b)$ with $q$ the sum of six squares. At prescribed places first perturb the point so $c\ne0$. This is possible since smooth local points have analytic charts and a proper closed subset of a smooth geometrically integral variety has empty interior there. Near these points the projection to $t,y,w,b$ is a submersion by a nonzero derivative in $v$.

By additive strong approximation away from $p$ choose those base coordinates globally, close enough at prescribed places and integral elsewhere outside $p$. Now $c$ is totally positive, the prescribed neighborhoods on the quadric are nonempty, and local integral points exist at all other places except possibly $p$ by the odd-prime argument above.

For completeness, the quadric has a rational point $v_0$ by Hasse–Minkowski. At $p$ the six-dimensional form is isotropic by the local dimension theorem and represents every scalar. The group $\operatorname{Spin}(q)$ acts transitively on local points at each place. Indeed a special orthogonal transformation between two vectors exists by Witt extension and a reflection in the orthogonal complement if necessary. Its spinor norm can be canceled in the stabilizer, since the five-dimensional complement over a finite completion contains a hyperbolic plane and products of two reflections there give every square class. At a real place the spinor norm is already positive. The kernel of the spinor norm is the spin image.

The strong approximation theorem for simply connected almost simple groups applies to $\operatorname{Spin}(q)$ away from $p$ because it is isotropic there. At the prescribed places and the finitely many further places where $v_0$ is nonintegral, choose local group elements sending $v_0$ into the desired open sets. Outside these places and $p$ impose preservation of the standard lattice, enlarging the finite set at bad places of a group model if necessary. These are valid adelic conditions since the vector representation extends over the integers outside finitely many primes. A rational approximant applied to $v_0$ gives the desired point. ∎

## Theorem 3. Arbitrary class schemes with symmetric slices

Let $Z$ be any affine scheme of finite presentation over $R[x_1,\ldots,x_a]$. There exist a source tensor $S_x$ and fixed target tensor $T$ with symmetric matrix slices such that each parameter occurs only once, at a separate diagonal position in a single source slice, and every flattening has full row rank over every residue field. For every commutative test algebra the classes of unrestricted restrictions identify naturally with its points of $Z$ over the chosen parameters.

A restriction means $P S_x(Hv) Q=T(v)$ for all target slice coordinates $v$, where $P,Q$ are arbitrary square matrices and $H$ is linear. We identify triples under postcomposition $(P,Q,H)\mapsto(UP,QV,HL)$ for invertible triples with $U T(Lv)V=T(v)$.

**Proof.** Use gate variables $z_i$ for a polynomial presentation, giving ordered affine assignments and products $z_i z_j=z_k$. Copy operands to fresh variables by affine assignments, so all product pairs are distinct unordered pairs with different indices. For each final zero test multiply a fresh copy by a fresh constant one and prescribe zero. Represent each external parameter by a free input $z_p$ with an extra product $z_p z_h=x_l$ using a dedicated $z_h=1$. The pairs for external parameters are mutually disjoint. All added variables are unique given a solution.

On the data indices $0,1,\ldots,d$ use a symmetric matrix $A$ with $A_{00}=c$ and $A_{0i}=z_i$. Impose affine assignments with constants multiplied by $c$. At product entries $A_{ij}$ prescribe $z_k$, zero, or $x_l c$ as appropriate. These are split linear conditions, with multiplication outputs initially free. With $c=1$ the outer product $(1,z)(1,z)^{\mathsf T}$ meets them precisely for solutions.

Adjoin a dummy coordinate $r$ on which $A$ is zero in row and column. Append coordinates $f,g$ and write $B$ for the span of everything except $g$. Use basis vectors denoted by their indices. Let $J$ consist of the symmetric matrices supported in the row and column of $f$ within $B$, allowing an arbitrary diagonal entry there. Use source and target slice spaces respectively

$$
A+J+cgg^{\mathsf T},\qquad W=J+R(e_0e_0^{\mathsf T}+gg^{\mathsf T}).
$$

Use bases from the free coordinates. In the source basis vector for $c$ choose both free diagonal entries of each external pair $p,h$ to equal $x_l$. The varying term is then $x_l(e_p+e_h)(e_p+e_h)^{\mathsf T}$. A fixed unimodular congruence sends these disjoint sums to separate coordinate vectors. This gives exactly the promised single occurrences and preserves restriction classes, so work before congruence. Slice independence is split, and column and row supports are full by $J$ and the marker $g$.

The supports force $P,Q$ invertible by one-sided inversion. Put $X=P^{-1},Y=Q^{-\mathsf T}$. The restriction amounts to inclusion of $XWY^{\mathsf T}$ in the source space, with $H$ uniquely determined. That submodule completely determines the class. Indeed equality for two triples gives $U=P'P^{-1}, V=Q^{-1}Q'$ preserving $W$ by left and right action. Undo this action on the slice coordinates by $L$. Uniqueness gives $H'=HL$.

First work over fields. The transformed $ff^{\mathsf T}$ has zero marker because a nonzero marker would give a nonzero minor $c^2$ on $0,g$. Thus $Xf,Yf$ lie in $B$. The mixed entries involving $g$ of the transformed $fb^{\mathsf T}+bf^{\mathsf T}$ now give $Xb,Yb\in B$ for all $b\in B$. Over any test ring reduction modulo every maximal ideal consequently shows that the $B$ blocks are invertible. The zero mixed entries of the transformed $ff^{\mathsf T}$ give $Xf,Yf\in B$ exactly, since their projections to $B$ are unimodular. Repeating the mixed-entry argument gives $XB=YB=B$.

The dummy row of a source matrix vanishes outside column $f$. Let $\pi$ delete coordinate $f$ from $B$. For every $b\in B$ the transformed mixed slice therefore satisfies

$$
(Xf)_r\,\pi Yb+(Xb)_r\,\pi Yf=0 .
$$

This also holds for $b=f$ by the diagonal slice. The map $\pi Y$ has a right inverse. Composing with it gives an identity $aI+v\lambda=0$ with $a=(Xf)_r$, a column $v$ and a row $\lambda$. To rule out nilpotent errors, localize at a maximal ideal. The functional $b\mapsto (Xb)_r$ is unimodular, so its kernel is a direct summand of codimension one. Modulo the maximal ideal its image under $\pi Y$ is nonzero by dimension since $\operatorname{rank}B\ge3$. Taking a kernel vector with a unit image coordinate gives $a=0$. This holds at every localization. The displayed identity now gives $\pi Yf=0$, and transposition gives $\pi Xf=0$. Thus both vectors are unit multiples of $f$. Transformed mixed slices and the diagonal slice span $J$, since their off-diagonal entries in column $f$ range over every tuple by invertibility of $X$, and all transformed matrices are symmetric.

Finally the transformed last target slice has no mixed entries involving $g$, so $Xg,Yg$ are unit multiples of $g$ by invertibility on the quotient. Divide by its unit marker and subtract the $J$ part. Its data block is an outer product with upper left entry one, hence is $(1,z)(1,z)^{\mathsf T}$ by symmetry. This normalized slice is unique and reads off the solution. Conversely choose $X=Y$ the shear taking $e_0$ to $(1,z)$ and fixing every other basis vector. This gives precisely the corresponding submodule. All constructions commute with base change. ∎

Applying Theorem 3 to (1) yields symmetric-slice restriction families with arbitrary enumerable integral spectra, finite integral class sets and strong approximation on the class schemes off every finite place. The approximation concerns classes and does not impose any approximation requirement on the stabilizer of the target.

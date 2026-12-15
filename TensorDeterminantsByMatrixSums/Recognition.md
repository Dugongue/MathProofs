# Certifying hidden classical blocks by ordinary tensor isomorphism

The first four alternatives of the [flag theorem](Flags.md) can be **recognized** in deterministic polynomial time with ordinary TI queries, over a fixed field. This concerns the actual projected group on each quotient, with earlier quotient actions fixed. It gives a check on the applicability of the determinant algorithm even when one has no generators, no forms and no prior assurance of a classical action.

Here and below assume the flags are imposed as part of the comparison or are known to be transported by every comparison. For the one-block flag this is automatic. A failed test on a prescribed flag does not exclude a better flag. When $q=2$ determinant constraints disappear. For recognition below take $q>2$, and include all dimensions below six in the small branch. Choose a specific constant in the logarithmic dimension threshold.

The group $H$ of interest acts on the block $U$. A whole-map pin tests membership, and one or more vector pins test orbit membership on ordered tuples. These are ordinary TI tests by Section 1 of the flag theorem. Test containment of $\mathrm{SL}(U)$ on elementary additions. For the classical alternatives run the form extraction in Sections 2 and 3 there, discarding inconsistent trials. If the required group inclusions hold, the list contains a correct form. We show how to test **both** inclusions on each candidate. A list computed on an incorrect promise must pass these additional tests before it is trusted.

## 1. Symplectic case

Given a nonsingular alternating form $b$, use a symplectic basis. Test membership of the transvections supported on any one or two hyperbolic planes, for all centers in that sum and all scalar parameters. These generate $\mathrm{Sp}(b)$. Indeed on two planes they act transitively on nonzero vectors by the transvection argument of the flag theorem. Thus a vector can have its nonzero components combined into one plane one pair at a time. Conjugation then gives all transvections. The generation proof in the flag theorem applies for every $q>2$.

Once this lower inclusion passes, fix one independent pair with pairing zero. Ask whether it can be sent to one prescribed pair of each nonzero pairing. The symplectic group is transitive on independent ordered pairs of each given pairing. This follows by extending a hyperbolic pair or completing two isotropic orthogonal vectors to hyperbolic pairs. So a positive answer for any such destination refutes the upper inclusion. If all answers are negative, every member preserves orthogonality. For $g\in H$, each functional $b(gv,g\,\cdot)$ has the same kernel as $b(v,\cdot)$ when $v\ne0$. The proportionality factors are common by applying the relation also to sums of two basis vectors and using independence of rows. Hence $g$ is a similitude.

In fact for this branch **containment of the symplectic group alone** suffices for the recovery theorem. To see why, suppose $g$ fails the upper inclusion. Conjugation puts the symplectic group of a second, nonproportional alternating form $b'$ in $H$. Some vector $u$ has the two associated functionals independent, by the row argument. For a fixed center $u$ consider the space of covectors $\alpha$ such that $\alpha(u)=0$ and all maps $x\mapsto x+c\alpha(x)u$ belong to $H$ for $c\in k$. This is a linear space by multiplication. It contains both functionals and is invariant under the symplectic stabilizer of $u$. Via $b$ it corresponds to a subspace of $u^\perp$ containing $ku$ and a vector outside it. The stabilizer induces the full symplectic group on $u^\perp/ku$ by acting on a hyperbolic complement. By transitivity the subspace is all of $u^\perp$. Conjugating to every center now gives all elementary additions. Thus the special-linear alternative already applies in this case, even if the form cannot be extracted.

## 2. Orthogonal case in odd characteristic

Let $Q$ be a nonsingular candidate, put $O=\mathrm O(Q)$ and $\Omega=[O,O]$. Diagonalize $Q$. Reflections whose defining vectors have support at most four generate $O$. Indeed any anisotropic vector with at least four nonzero coordinates can be shortened inside four such coordinates. Match the norm of this four-vector by a nonzero vector on the first three of them. A nonzero norm is represented by the first two, and norm zero is obtained by choosing the third entry one and cancelling its norm with the first two. An isometry on the four coordinates carries one to the other by the equal-norm argument in the flag theorem. This isometry is a product of reflections in that space. Iterating reduces to support at most three, so conjugation gives every anisotropic reflection. There are polynomially many of the specified generators.

To test $\Omega\le H$ take the free group on these generators with the map to $(\mathbb Z/2)^2$ recording the parities of the two norm square classes. Both classes occur already in two coordinates. The image of its kernel in $O$ is precisely $\Omega$. It contains the commutator group by surjectivity onto $O$, and modulo $\Omega$ each class has a single image of order at most two by conjugacy. Use the empty word, one reflection of each class and their product as representatives $r_a$ of the four parities. For each generator $s$ of parity $b$ test
$$
r_a s r_{a+b}^{-1}\in H
$$
for every $a$. These words generate the kernel image by telescoping along a word, since reflections are involutions in the image. No spinor norm calculation is required.

Now test whether a fixed nonzero isotropic vector can be sent to a prescribed vector of any nonzero norm, one test per value. Both the vectors and the isotropic source can be found on three diagonal coordinates. The group $\Omega$ is transitive on nonzero vectors of each norm. Take a matching isometry and correct its coset by reflections of each square class perpendicular to the destination, as in the flag theorem. Thus the tests detect every violation of cone preservation.

For completeness suppose $Q'(x)=Q(gx)$ vanishes wherever $Q(x)=0$. Split off two orthogonal hyperbolic planes. This is possible by the ternary argument above twice in dimension at least six, completing an isotropic vector to a pair by adjusting its partner. Write
$$
 Q=x_1y_1+x_2y_2+R(z).
$$
Each of the four coordinate vectors and the sum of any two from different planes is isotropic. Consequently the restriction of $Q'$ to the planes has only the two paired terms. Their coefficients are equal by testing $(1,1,1,-1)$. For fixed $z$ take $(x_1,y_1)=(1,-R(z))$ and vary the second plane along either coordinate axis. This kills the cross terms of the second plane with $z$. Interchanging planes kills the other cross terms. Substitution now gives $Q'=cQ$, with $c\ne0$ by nonsingularity. Thus rejection of every proposed nonzero destination certifies $H\le\mathrm{GO}(Q)$.

The procedures prove the recognition claim. They use only polynomially many queries on a single block and can be run successively with earlier quotient maps fixed to the identity on the source. The determinant calculation in the flag theorem then treats all three modes jointly.


## 3. Removing the upper bound for the orthogonal case

As with the symplectic case, **containment of $\Omega$ alone** suffices for determinant recovery in odd characteristic and dimension at least six. We prove the overgroup fact needed here directly. This also explains why hidden forms lost by enlarging the group do not invalidate the algorithm.

Suppose $H\ge\Omega$ contains an element $g$ outside $\mathrm{GO}(Q)$. By Section 2 it takes an isotropic $u\ne0$ to an anisotropic $v$. Let $b$ be the symmetric form with $Q(x)=b(x,x)$ and put $\alpha=b(u,\cdot)$. The subgroup
$$
K=g^{-1}\Omega_v g
$$
fixes $u$ and acts irreducibly on the quotient by $ku$ and therefore also on its dual. Here $\Omega_v$ is the stabilizer of $v$ in $\Omega$. Indeed the quotient identifies via $g$ with $v^\perp$. On that space $\Omega_v$ is transitive on nonzero vectors of each norm by the reflection correction in Section 2 of the flag theorem. Each such set spans. To see this, split off a hyperbolic plane and use coordinates $xy+R(z)$ on $v^\perp$. For norm zero the two axes and the vectors $(1,-R(z),z)$ suffice. For norm $a\ne0$ the differences of $(1,a-R(z),z)$ and $(1,a-R(z),-z)$ span the complement. Taking $R(z)=a$ and exchanging the two plane coordinates then supplies both axes modulo that complement.

Some $h\in K$ moves the hyperplane $\ker\alpha$ by irreducibility. Put $c(x,y)=b(hx,hy)$ and $\beta=c(u,\cdot)$. Then $\alpha,\beta$ are independent, $u$ is isotropic for both forms, and $H$ contains both orthogonal commutator groups by conjugation. Take $w\in\ker\alpha\cap\ker\beta$ with $b(w,w)\ne0$. Such a vector exists by the codimension-two rank bound.

For $s\in k$ the map
$$
E_s=1+s\,w\alpha-s\,u b(w,\cdot)-\tfrac12 s^2 b(w,w)u\alpha
$$
preserves $b$ by expansion. It satisfies $E_s E_t=E_{s+t}$, and reflection in $w$ sends it to $E_{-s}$ by conjugation. Thus all $E_s$ lie in $\Omega$ since two is invertible. Define $F_t$ by replacing $b,\alpha,s$ by $c,\beta,t$. The same reasoning puts $F_t$ in $H$.

All products of three factors chosen from $E_s-1,F_t-1$ vanish, since each takes the whole space into $\langle u,w\rangle$, that plane into $ku$, and $u$ to zero. Hence
$$
E_sF_tE_s^{-1}F_t^{-1}
=1+st\,u\big(c(w,w)\alpha-b(w,w)\beta\big).
$$
The covector in parentheses is nonzero and kills $u$. Conjugating by $K$ and multiplying adds arbitrary multiples of its translates. Irreducibility on the dual quotient therefore gives every $1+u\varphi$ with $\varphi(u)=0$. Conjugation by $\Omega$ gives the same statement at every nonzero isotropic center. These span the space by the same hyperbolic-plane argument. Choose a basis of such centers to obtain every elementary addition. Thus $H\ge\mathrm{SL}(U)$.

Consequently, on a matched flag it suffices that each successive projected group on a large block contain a full special-linear group, a symplectic group, or an orthogonal commutator group in odd characteristic, in the natural action over the base field. One may test the special-linear alternative first, then use the two-sided recognition above. The argument makes no assertion that an arbitrary large irreducible group has such a subgroup.


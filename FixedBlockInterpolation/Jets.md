# A sharp local-global gap for symmetric interpolation with jets

For a class of jet data containing all ordinary point data over number fields, the minimum rank globally is at most **five quarters** of the largest local minimum. Equality occurs with unbounded additive gap, already for one first-order jet and one ordinary value.

## Coordinates

Over a field $F$ prescribe symmetric matrices modulo a monic polynomial $f=\prod_i\pi_i^{a_i}$ of degree $m>0$, where the $\pi_i$ are distinct monic irreducibles. Write $R_i=F[t]/(\pi_i^{a_i})$. Seek a symmetric polynomial lift with a specified constant principal block $A$, minimizing rank over $F(t)$. Split $A$ into a nonsingular block $D$ of order $s$ and a zero block of order $u$ by constant congruence. With $e$ free sites write the full matrix and its Schur complement as

$$
\begin{pmatrix}D&0&X\\0&0&Y\\X^T&Y^T&Z+X^TD^{-1}X\end{pmatrix},
\qquad H=\begin{pmatrix}0&Y\\Y^T&Z\end{pmatrix}.
$$

Empty blocks are allowed. Elimination gives full rank $s+\operatorname{rank}H$. Lift $X$ separately. Subscripts indicate the data over $R_i$.

## Theorem 1. Arbitrary jets over any field

Write $\mu$ for the number of nonzero Smith factors over a local ring $R_i$, counting nonzero nonunits. Equivalently this is the minimal number of generators of the image. Put $K=\max_i\mu(Y_i)$. The minimum rank is

$$
s+2K+\max_i\min_W\mu(Z_i|_W).
$$

Here $W$ ranges over direct summands of $R_i^e$ of rank $e-K$ contained in $\ker Y_i$. Restriction is in both arguments. This finite-dimensional minimization requires no polynomial degree parameter. The optimum is attained in degree at most $3(m-1)$.

**Proof.** Over a field the rank of $H$ is twice the rank of $Y$ plus the rank of $Z$ restricted to $\ker Y$. Indeed choose dual bases for the cross pairing on complements of its kernels. The paired block has matrix $\left(\begin{smallmatrix}0&I\\I&B\end{smallmatrix}\right)$ with inverse $\left(\begin{smallmatrix}-B&I\\I&0\end{smallmatrix}\right)$. Eliminating it leaves the restriction unchanged.

For any lift let $k$ be the generic rank of $Y$. Smith reduction over $F[t]$ shows that reduction to $R_i$ cannot increase the nonzero factor count, so $k\ge K$. The polynomial kernel is a direct summand of rank $e-k$ since its quotient is free. Its reduced basis extends inside $\ker Y_i$ to a split family of size $e-K$. Indeed in Smith coordinates the reductions modulo $\pi_i$ of kernel vectors lie in the zero-column slots since every other coordinate is divisible by $\pi_i$. Complete the independent reductions using those slots. A unit minor ensures splitting. Enlarging a restriction by one row and column increases $\mu$ by at most two. This follows by subadditivity, since a submodule of a module with $b$ generators over a principal ideal ring has at most $b$ generators by pulling back to a free module. Apply the field identity and the reduction bound to the restriction on the polynomial kernel to obtain the lower bound.

Conversely put $\delta=\max_i\min_W\mu(Z_i|_W)$. Choose local bases placing minimizing summands last. Then $Y_i=[T_i\ 0]$ and the last square of $Z_i$ factors as $P_i^TB_iP_i$ through $\delta$ coordinates with $B_i$ symmetric. Indeed Smith column operations give a basis with all but at most $\delta$ columns in the radical, so the corresponding rows vanish too. Pad by zeros. Lift all factors, the other blocks and the coordinate maps from original to adapted coordinates by Chinese remainders. Form the products and pull back. The first $K$ free rows and columns contribute at most $2K$ to rank and the remaining square at most $\delta$. Pullback cannot increase rank.

To control degree, take any residual lift of rank $q$. Over $F(t)$ take its radical and the sum of that radical with the fixed $u$-space. The latter is totally isotropic, meaning its entire pairing vanishes. Intersect this flag with the polynomial lattice. Both intersections are saturated, so successive quotients are free and one polynomial basis adapts to both. Projection away from the radical gives $H=P^TBP$ through $q$ coordinates, with the fixed space mapping into the first $j$ slots and the corresponding $j$-square of $B$ zero for some $j$. Replace entries of $P,B,X$ by remainders modulo $f$. These linear zero constraints persist identically. The products restore the data in degree at most $3(m-1)$ without increasing rank.

**Sharpness for every $m$.** With empty fixed block, prescribe $(-1)^i e_i e_i^T$ at increasing rational nodes indexed by $1\le i\le m$, using the standard basis of order $m$. The optimal rank is one. Every rank-one solution is $c vv^T$ for a primitive polynomial column $v$ and polynomial $c$. Clear denominators and divide by the gcd in a generator of the generic column line. Symmetry gives this factorization over the fraction field and a polynomial left inverse of $v$ makes $c$ polynomial. The signs of $c$ alternate, forcing degree at least $m-1$. Each $v_i$ vanishes at every other node but not its own. Thus each diagonal entry has degree at least $3(m-1)$.

## Theorem 2. A formula in residue forms

Assume characteristic different from two and suppose every $Y_i$ has only units and zeros as Smith factors. Set $l_i=\mu(Y_i)$. Diagonalize $Z_i$ on the free kernel of $Y_i$, omitting zeros. This is possible by picking an entry of least valuation, using a sum of basis vectors if needed to realize this valuation on the diagonal, and clearing the row and column. Write the $h_i$ remaining entries as $\pi_i^b c$ with $c$ a unit and $0\le b<a_i$. Split the reduced units into two diagonal forms $E_i,O_i$ over the residue field according as $b$ is even or odd. Let $w_i$ be the sum of their Witt indices, the maximal totally isotropic dimensions. Then the minimum rank is

$$
s+\max_i\big(2l_i+h_i+\max(0,K-l_i-w_i)\big).
$$

**Proof.** The active diagonal of order $h_i$ has maximal split totally isotropic rank $w_i$. To see this, work over the complete discrete valuation ring at $\pi_i$ and lift the diagonal. All symmetric lifts are congruent. Indeed for the diagonal lift $D_0$ and any change $\Delta$ divisible by $\pi_i^{a_i}$, the entries of $D_0^{-1}\Delta$ are divisible by $\pi_i$. The self-adjoint matrix $T=I+D_0^{-1}\Delta$ has a self-adjoint square root for the pairing $D_0$. Starting at the identity iterate $S\mapsto(S+S^{-1}T)/2$. The iterates commute with $T$, remain invertible and the error valuation doubles. The limit gives the congruence. A split isotropic summand over $R_i$ lifts for some lift of the form by lifting an adapted basis and setting its indicated square exactly to zero. Conversely a generic isotropic plane reduces to a split one by intersecting with the lattice.

Over the fraction field rescaling leaves a unimodular even part and a uniformizer times a unimodular odd part. Hyperbolic planes in each residue form lift by the same congruence argument at precision one in a lifted residue basis. The remaining anisotropic parts together are anisotropic. Nonzero values from the two parts have opposite valuation parity since primitive vectors have unit norm before scaling. This proves the assertion by Witt decomposition.

Write $l,h,w$ for the local invariants. The rank bound $2l+h$ follows by reduction and elimination of the paired block. For a generic residual lift of rank $q$ and cross rank $k$, the radical plus the fixed space is totally isotropic of dimension $u+e-q+k$. Saturate and reduce as above. Modulo the fixed space this gives a split isotropic summand of dimension $e-q+k$ inside $\ker Y_i$ for the restricted form. Projecting away its $e-l-h$ zero slots leaves at least $h+l-q+k$ independent residue vectors. Their chosen lifts in the projection span a split isotropic submodule. Thus $q\ge h+l+K-w$.

Conversely take $q$ to be the stated maximum after removing $s$. The local form is a pullback of the paired block of order $2l$ and the active diagonal of order $h$, padded to $q$ by zeros. The fixed space maps into the isotropic $l$-plane of the paired block. Extend it to a split isotropic $K$-plane using the $w$ available directions and padding, since $l+w+q-2l-h\ge K$. Choose bases putting that plane first in each padded space. Chinese remainders on the pullback maps and forms preserve the common zero constraints exactly as in the degree argument.

## Theorem 3. Sharp arithmetic bound

Let $F$ be a number field with all nodes rational, so $\pi_i=t-t_i$. Keep the Smith hypothesis of Theorem 2. Let $R$ be the minimum full rank globally and $L$ the largest minimum over the completions, including infinite places. Then

$$
R-s\le \tfrac54(L-s).
$$

For ordinary values $R=L$.

**Proof.** The global Witt index equals the minimum of the local indices. Indeed repeatedly split off a hyperbolic plane by [Hasse–Minkowski](https://www.bprim.org/sites/default/files/sri.pdf) whenever all local indices are positive. Each index decreases by one by Witt decomposition. At each node take a place minimizing the even index. The excess of the local sum over the global sum there is at most half the odd dimension. Interchange even and odd and choose the better place. The excess is at most $h_i/4$. The positive-part function is 1-Lipschitz and $L-s\ge 2l_i+h_i$. Apply Theorem 2 at a node maximizing the global expression. For ordinary values the odd part is empty, giving zero excess.

**Equality with unbounded gap.** Take $F=\mathbb Q(\sqrt 2)$, $a\ge1$, $u=4a$, $e=16a$ and fixed zero block. At zero prescribe modulo $t^2$ the data $Y=0$ and $Z=E\oplus tO$, where $E$ and $O$ are each $a$ copies of the following respective forms, with $I_4$ the identity,

$$
I_4\oplus\sqrt2 I_4,\qquad I_4\oplus(-\sqrt2) I_4.
$$

At one prescribe $Y=[I_u\ 0]$ and $Z=0$. Each residue form is definite at one real embedding, hence anisotropic globally. At each real embedding the other is hyperbolic. At every finite place both are hyperbolic. Indeed at odd residue characteristic $-1$ is a sum of two squares in the prime residue field by intersecting the squares with their translates under $x\mapsto-1-x$. Lift by Hensel's lemma at a nonzero coordinate. From $x^2+y^2=-1$ the vectors $(x,y,1,0)$ and $(-y,x,0,1)$ exhibit a totally isotropic plane in $I_4$. At the dyadic place use $-1=(\sqrt2)^2+2^2+(\sqrt{-7})^2$. The square root of $-7$ exists over $\mathbb Q_2$ since it is 1 modulo 8, and an odd square root lifts one bit at a time by adding $2^{j-1}$ to toggle the bit of order $2^j$ for $j\ge3$. This identity gives an isotropic vector in $I_4$. After splitting one hyperbolic plane the remaining binary form has determinant minus a square and hence also splits.

Consequently $K=4a$, the active order at zero is $16a$, and the global index sum there is zero while every local sum is at least $4a$. Theorem 2 gives $R=20a$ and $L=16a$. Higher polynomial degrees cannot remove this discrepancy.

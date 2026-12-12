# How many tensor letters does a determinant sign cost?

A scalar determinant can be cheap to compute and still require a long tensor word to certify by pairings. We give an exact threshold for a family of concise three-tensors. Below the threshold, even using **every** line-valued pairing on the available subquotients can underestimate the minimum reserve by a factor of two. One alternating form at the threshold restores the missing sign.

These are informal proofs. The context is special-linear tensor isomorphism as studied by [Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135). For background on bounded constructions see [Derksen on approximate categories](https://sites.lsa.umich.edu/hderksen/wp-content/uploads/sites/614/2018/05/A.I.a.38.pdf). Our bound concerns the determinant identities specified below. It gives no lower bound on general algorithms, on ordinary isomorphism queries or on the polynomial degree of arbitrary identities.

## A reserve for comparisons

Use bilinear coordinates $hA(x,y)=B(fx,gy)$ over a finite field $k$. In the abelian group $K=(k^\times)^3$ record the three determinants of **one** comparison. For isomorphic inputs the possible triples form a coset $aH$, where $H$ is the image for self comparisons of the source. This follows by composing any one comparison with all self comparisons.

Suppose that in each round a target $b$ from a nonempty list is announced. A balance $s$ must be updated to $s'$ by choosing $c\in aH$ with $cs'=bs$. The minimum size of a nonempty finite set of balances closed under response is

$$
\left|\left\langle ba^{-1}H : b \text{ on the list}\right\rangle\right|
\quad\text{in } K/H.
$$

Indeed in the quotient every update is forced and translations generate a subgroup since the quotient is finite. Conversely take one lift of each point in that subgroup. The next lift $s'$ makes $bs/s'$ attainable by construction.

For example take componentwise multiplication on $k^2$ over $k=\mathbb F_{11}$. Its self triples are exactly $(x,y,xy\sigma)$ with $x,y\in k^\times$ and $\sigma=\pm1$. To see this, the two multiplications by units have arbitrary determinants and the algebra automorphism may permute the two primitive idempotents. The general factorization proving exhaustiveness is given below. For $b=(1,1,2)$ every coordinate and even every pair is feasible separately. The reserve is **five** because the quotient is $k^\times/\{\pm1\}$ via the last coordinate divided by the first two, and $2^5=-1$ in $k$.

## The family and the inference rules

Fix $k=\mathbb F_{11}$, integers $r\ge 11$ with $r\equiv1\bmod 10$ and $n\ge 9$ with $n\equiv9\bmod 10$. Let $S$ be symplectic of dimension $2n$ with form $\omega$, and let $U=k^r$. Set

$$
V=S\otimes U,\qquad Z=U\otimes U,\qquad D=k1\oplus V\oplus Z .
$$

Make $D$ a unital algebra with radical $J=V\oplus Z$ by setting

$$
(s\otimes u)(t\otimes v)=\omega(s,t)\,u\otimes v,\qquad ZJ=JZ=0 .
$$

Products of three radical elements vanish, so multiplication is associative. The unit makes the multiplication tensor concise. Write $G$ for its full self-comparison group. All modules below are over $k$.

A word has one letter for each occurrence of an input or output space or its dual. At integer length bound $d\ge1$ allow subquotients of finite direct sums of words of length at most $d$, including the empty word. Assign scalar determinants to these modules, respecting isomorphisms, exact sequences, duals, the unit and the tensor product law
$\delta(X\otimes Y)=\delta(X)^{\dim Y}\delta(Y)^{\dim X}$
whenever the modules are available. Include the following additional information.

* Allow the actual joint actions on all available modules of dimension less than $2n$ over any commuting extension field. Call these small modules. We will use the identity profile.
* On every module $X$ with a nonsingular equivariant bilinear form into a character line $L$, impose $\delta(X)^2=\delta(L)^{\dim X}$. For an alternating form also impose $\delta(X)=\delta(L)^{\dim X/2}$. Allow arbitrary character lines with their genuine values on the chosen profile, even if outside the length bound. The latter identity follows from the Pfaffian congruence law, the integral polynomial identity $\operatorname{Pf}(P^{\mathsf T}BP)=\det(P)\operatorname{Pf}(B)$ obtained by exterior multiplication in characteristic zero and reduction modulo the characteristic.

These rules specify a scalar inference problem on actual $G$-modules. They allow all stable flags and all multiplicity identities from composition series. They do not require the assigned scalars to come from a group element. That is the property being tested.

**Theorem.** Every self triple is $(1,1,1)$. With the small actions set to the identity, the assignment $(-1,-1,-1)$ on the three modes satisfies the indicated rules for every $d<(r+1)/2$. At $d=(r+1)/2$ the rules force the correct triple for every genuine small profile provided $r^2<2n$. The unrestricted true answer for the family can also be computed from raw tensors in deterministic polynomial time for every indicated $r,n$.

In particular take a target obtained by changes of basis of determinant $-1$ on all three modes, and request $b=(1,1,1)$ every round. The true reserve is two. Translating the short-word predictions along the given comparison admits the identity and predicts one. The gap in required length grows without bound as $r$ increases with $r^2<2n$.

## Genuine comparisons

For multiplication in any finite-dimensional unital associative algebra, write $a=f(1)$ and $b=g(1)$. The identities $h(x)=f(x)b=ag(x)$ show both elements are units, since the corresponding multiplication operators are invertible. Then $\phi(x)=a^{-1}h(x)b^{-1}$ preserves multiplication and the unit, and

$$
 f=L_a\phi,\quad g=R_b\phi,\quad h=L_a R_b\phi .
$$

Conversely these formulas always give comparisons. In our algebra the nonunits are precisely $J$ and $J^2=Z$. Unit multiplication acts on the successive layers $k,V,Z$ by its scalar part $c$.

An automorphism acts on $V=J/J^2$ by $T\otimes P$ with $P\in\mathrm{GL}(U)$ and $T$ a symplectic similitude of multiplier $\mu$, and acts on $Z$ by $\mu(P\otimes P)$. Here is a proof. A nonzero scalar slice of the radical product has matrix $\omega\otimes M$ with $M$ arbitrary nonzero. Its least possible rank is $2n$. The column spaces of the least-rank slices are exactly the spaces $S^*\otimes\ell$ for lines $\ell\subset U^*$. The dual action permutes this family. Any such linear map splits as a tensor product. Indeed the images of the coordinate lines are independent in the second factor by directness. In these new coordinates the map is block diagonal. The image of each sum line $k(e_1+e_i)$ forces block $i$ to be proportional to block one. Dualizing gives $T\otimes P$. Substituting into the radical product with fixed nonzero $u,v$ proves the multiplier assertion and determines the entire action on $Z$.

Put $\lambda=\mu^r(\det P)^2$. The Pfaffian of $\omega$ gives $\det T=\mu^n$, hence $\det\phi_V=\lambda^n$ and $\det\phi_Z=\lambda^r$. Thus $\det\phi=\lambda^{n+r}=1$. Also $\dim D=1+2nr+r^2$ is divisible by ten, so all unit multiplications have determinant one.

## Why short pairings lose the sign

Inside $G$ take simultaneous algebra automorphisms from $\mathrm{Sp}(S)\times\mathrm{GL}(U)$. On each of $n$ mutually orthogonal symplectic planes put the two matrices

$$
 i=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\qquad
 j=\begin{pmatrix}1&3\\3&-1\end{pmatrix}.
$$

They square to $-I$ and anticommute. Extend by the identity elsewhere. Their commutator $c_i$ on plane number $i$ is minus the identity there. The plane permutations also act. On a module $X$ let $m(X)$ be the dimension of the negative eigenspace of $c_1$. It is even since the commutator has determinant one on that eigenspace. Define

$$
 \eta(X)=(-1)^{m(X)/2}.
$$

This is multiplicative along exact sequences by projection with $(1-c_1)/2$, unchanged under duality, and satisfies the determinant tensor law because
$m(X\otimes Y)=m(X)\dim Y+m(Y)\dim X-2m(X)m(Y)$.
Each original mode has $m=2r$, so $\eta=-1$ there.

Over a splitting field a joint eigenspace of the $c_i$ with $j_0$ negative positions has dimension divisible by $2^{j_0}$. Diagonalize the first quaternion generator in each negative position. The second interchanges its two eigenvalues independently, giving equal multiplicities on each orbit of size $2^{j_0}$. For $j_0>0$, permuting the planes gives a total dimension of at least $\binom n{j_0}2^{j_0}\ge 2n$. This works over a commuting extension field by extending that field further. Thus $\eta$ respects all the small actions at the identity.

Now consider an arbitrary nonsingular pairing on $X$ with multiplier $\chi$. In $\mathrm{GL}(U)$ take multiplication by a generator $\zeta$ of $\mathbb F_{11^r}^{\times}$ on the underlying $k$-space. Write $M=11^r-1$ and $B=M/10$. Over the algebraic closure the eigenvalues on $U$ are $\zeta^{11^i}$ for $0\le i<r$. On any permitted $X$ every eigenvalue is $\zeta^a$ with

$$
 a\equiv \sum_{i=0}^{r-1} a_i11^i\pmod M,\qquad
 \sum_i |a_i|\le 2d .
$$

Indeed each original letter contributes at most two signed powers, and subquotients cannot introduce eigenvalues. The multiplier takes a value in $k^\times$, hence is $\zeta^{lB}$ for an integer $l$. The pairing matches exponent $a$ with $lB-a$. It preserves the joint $c_i$ signs across this match since each $c_i$ is a commutator.

A fixed exponent satisfies $2a=lB\bmod M$. Since $B$ is odd, $l$ is even and $a$ is a multiple of $B$. Every nonzero such residue requires $\sum |a_i|\ge r$. Indeed cyclically rotate the digits in the displayed signed expansion. Each of the $r$ represented integers is still congruent to $a$ since $11a=a\bmod M$. Each has absolute value at least $B$ and the sum of absolute values is at most $B\sum|a_i|$. For $d<(r+1)/2$ only zero can be fixed.

On nonfixed pairs of exponents, the negative $c_1$ eigenspaces have equal even dimensions by the pairing and the quaternion action, which commutes with the field multiplication. On the zero exponent the element $-I_U$ acts trivially. Its action coincides on every letter with that of $\prod_i c_i$, so any negative $c_1$ here occurs with at least two negative positions. Its joint space has dimension divisible by four, also after restricting to this exponent. Thus $4\mid m(X)$ for every paired module, proving that the assignment survives even the alternating identities.

## The matching upper bound

Write $e=(r-1)/2$. For a mode action $p\in\{f,g,h\}$ denote its scalar on the top layer by $c$. Then

$$
 p_V=c(T\otimes P),\qquad p_Z=c\mu(P\otimes P).
$$

Take $W=\bigwedge^{r-1}U$ as the quotient of $Z^{\otimes e}$ by exterior multiplication on its $2e$ factors. This quotient needs no division by a factorial. It has dimension $r$, with action $(c\mu)^e\bigwedge^{r-1}P$. The module $X=V\otimes W$ has length $1+e$. Identify it with

$$
 S\otimes\operatorname{End}(U)\otimes\det U
$$

using the wedge pairing. In these coordinates the middle action is conjugation by $P$, the first is $T$ and the remaining scalar is $c(c\mu)^e\det P$. Therefore $\omega$ times the trace pairing $(A,B)\mapsto\mathrm{tr}(AB)$ gives a nonsingular alternating form with multiplier

$$
 \chi=c^{r+1}\lambda .
$$

The multiplier is available from small data alone. On $Z$ take the ratio of the determinants on the symmetric and alternating parts. This gives $(c\mu)^r(\det P)^2$ by triangularizing $P$ over the algebraic closure and multiplying the diagonal weights. Multiply this ratio by $c$.

The Pfaffian equation now reads
$$
 \delta(V)^r\delta(W)^{2nr}=\chi^{nr^2}.
$$
Both $W$ and $Z$ are small under the stated size hypothesis. Since $r\equiv1\bmod 10$, raising a scalar to $r$ is invertible. This forces the true determinant on $V$ and then on the entire mode. The calculation holds separately for each mode on the same profile. This establishes the claimed exact threshold.

## Recovering the answer from entries

On a raw isotope $A:X\times Y\to H$ choose basis vectors $a,b$ giving invertible slices $A(a,-)$ and $A(-,b)$. Each failure set is a hyperplane in this family. On $H$ normalize the product to
$$
 x*y=A\big(A(-,b)^{-1}x,A(a,-)^{-1}y\big).
$$
In multiplication coordinates this is $x(ab)^{-1}y$, isomorphic to the original product by right multiplication by $(ab)^{-1}$. The normalization itself gives the three changes of coordinates.

Recover $J$ as the common two-sided annihilator of the commutator span. That span is nonzero and contained in $Z$, and no unit annihilates it. Compute $Z=J^2$, hence $r$ and $n$ from dimensions. Write $\beta$ for the product on $V=J/J^2$. Compute by linear equations

$$
 \mathcal L=\{X\in\operatorname{End}(V):\exists Y\in\operatorname{End}(Z),\quad
 \beta(Xv,w)=Y\beta(v,w)\ \text{for all } v,w\}.
$$

In model coordinates this is $I_S\otimes\operatorname{End}(U)$. Indeed, use the block from copy $i$ of $S$ to copy $j$ in $X$, put $w$ in a fixed copy $l$, and compare the $(j,l)$ coefficient. This gives $\omega(X_{ji}s,t)=b\omega(s,t)$ with $b$ the $(j,l),(i,l)$ entry of $Y$, forcing a scalar block. Conversely $I_S\otimes P$ induces $P\otimes I_U$ on $Z$.

Use the construction below to obtain a primitive idempotent $e$ of $\mathcal L$. Its image on $V$ is a copy of $S$. A basis of $\mathcal L e$ gives $r$ maps from this copy to $V$ identifying $V$ with $r$ copies of the same symplectic space. Indeed on the $U$ factor these maps send a generator of the image line to a basis. The product on $eV$ takes values on one line and gives the symplectic form upon choosing a generator. Use a symplectic basis on every copy via the identifications. Products of the first symplectic pair across all ordered pairs of copies give a basis of $Z$. Choose arbitrary lifts from $J/J^2$ since $Z$ annihilates $J$. Together with the unit this constructs the model table, which can be checked in full.

Thus a comparison of two such raw tensors is obtained through common coordinates. Its determinant triple is the unique possible one by the self-comparison computation. The length bound concerns certification by scalar identities, while recovery uses the multiplication table directly.

### Finding the idempotent

For completeness here is a deterministic polynomial construction in a split matrix algebra $A\simeq\operatorname{Mat}_s(k)$ given by structure constants, initially $s=r$. Rank in this paragraph refers to the abstract $s$-dimensional module. A nonzero singular $x$ permits descent. Solve $xyx=x$ linearly for $y$, possible by choosing a partial inverse, and replace $A$ by the corner with identity $xy$. Its size is strictly smaller and a primitive idempotent there stays primitive in $A$. Stop at size one.

Within a given size start with the scalar field $E$. If its centralizer is larger than $E$, take an element $z$ of the centralizer outside $E$ by linear equations. In the commutative algebra $B=E[z]$ compute the kernel of $b\mapsto b^{11^{\dim_k B}}$ by iterating the Frobenius linear map. A nonzero kernel element is singular. Otherwise $B$ is reduced since Frobenius is injective. It is a product of finite fields by the elementary Artinian ring decomposition. If its Frobenius fixed space has dimension greater than one, take a nonscalar fixed element and subtract one of the eleven scalars to get a nonzero singular element, testing invertibility in $A$. Otherwise $B$ is a field. Replace $E$ by $B$ and continue.

If the centralizer equals $E$, the abstract module is one-dimensional over $E$ since all $E$-linear operators centralize $E$. Thus $|E|=11^s$. For $s>1$ find nonzero $z\in A$ satisfying $zb=b^{11}z$ for $b$ in a basis of $E$. Such maps are precisely $t\mapsto u t^{11}$ in field coordinates, so $z^s=N(u)=a\in k^\times$. Find $w\in E$ of norm $a^{-1}$ as below. Then $wz-1$ is nonzero singular. Indeed the norm-one element $wu$ is a tenth power by cyclicity, giving a nonzero solution of $wu\,t^{11}=t$. Frobenius is nontrivial for $s>1$.

To compute $w$, let $m$ be the part of $11^s-1$ supported on $2,5$. It is at most $20s$. For odd $s$ the two-adic valuation is one, and for even $s$ it is $2+v_2(s)$ by successive squaring starting with $11^2-1=120$. The five-adic valuation is $1+v_5(s)$ by binomial expansion. All roots of $X^m-1$ lie in $E$ and their norms cover $k^\times$ since the full norm is surjective and the complementary subgroup has order prime to ten. To list them compute the Frobenius fixed space of $E[X]/(X^m-1)$ over $k$. By evaluation it is the algebra of all $k$-valued functions on the roots. Split the polynomial successively by gcds with each basis function minus each scalar of $k$. The basis separates the roots, so this gives linear factors. All algebra dimensions and the numbers of field enlargements and corner descents are polynomial in $r$, as required.

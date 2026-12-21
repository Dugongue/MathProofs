# Smoothable Gorenstein targets recover arbitrary local algebras with radical cube zero

All algebras are commutative, associative, finite dimensional and unital over a field $k$. Local algebras considered below have residue field $k$. Write $\mathfrak m_A$ for the maximal ideal of $A$. A local algebra is Gorenstein when the annihilator of its maximal ideal has dimension one. Smoothability here means that over an algebraic closure the multiplication table belongs to the Zariski closure of the orbit of a product of copies of the field. For background see [Buczyński and Jelisiejew, *Finite schemes and secant varieties over arbitrary characteristic*](https://www.sciencedirect.com/science/article/pii/S0926224517301109).

**Theorem.** For each $A$ with $\mathfrak m_A^3=0$ there are smoothable local Gorenstein algebras $E_t(A)$ for $t\ge0$, with $\mathfrak m_{E_t}^5=0$, having both of the following properties.

1. For any $B$ with $\mathfrak m_B^3=0$, the reduced space of algebra maps from $B$ to $A$ is a retract of the reduced space of algebra maps from $B$ to $E_t(A)$. The retraction and its section commute with extension of fields.
2. Over $k=\mathbb F_q$, put $N_B(C)=|\operatorname{Hom}_{k\text{-alg}}(B,C)|$ and $m=\dim\mathfrak m_B/\mathfrak m_B^2$. Then $N_B(A)$ is recovered by interpolation from $N_B(E_t(A))$ for $0\le t\le m$, given $m$ and $\dim B$. Alternatively one ordinary count with sufficiently large $t$ determines $N_B(A)$ by rounding. No constraint is imposed on any of the maps counted.

Writing $v=\dim\mathfrak m_A/\mathfrak m_A^2$, $w=\dim\mathfrak m_A^2$, $D=\binom{v+1}{2}+w$, one has
$$
 \dim E_t=2D+2+3(D-v)+1+2t.
$$
In particular there is no smoothability hypothesis on $A$. The conclusions hold in every characteristic.

**Corollary.** Over a finite field, among sources $B$ of dimension at most $n$ with $\mathfrak m_B^3=0$, counts into smoothable local Gorenstein algebras of dimension at most $5\binom n2+7n+3$ and with fifth power of the maximal ideal zero determine $B$ up to isomorphism.

The main construction places the desired multiplication inside one admitting a very simple smoothing. Extra generators are made recognizable by their nonzero cubes. The modifications creating these cubes admit a deformation splitting off reduced points while returning exactly the original multiplication in the residual factor.

## 1. A smoothable algebra containing the prescribed multiplication

Write $A=k\oplus V\oplus W$, where $W=\mathfrak m_A^2$ and $V$ is a complement in $\mathfrak m_A$. Its multiplication on the maximal ideal is specified by a symmetric bilinear map $\beta:V\times V\to W$ which is zero on further multiplication by $\mathfrak m_A$.

In coordinates on $V$ take the list $\ell_i$ of the $v$ coordinate functionals and all sums of two distinct coordinate functionals. With $N=\binom{v+1}{2}$ we have an inclusion $V\hookrightarrow P=k^N$ by these functionals, and
$$
 \beta(x,x')=\sum_{i=1}^N\ell_i(x)\ell_i(x')\,a_i,\qquad a_i\in W.
$$
Indeed subtracting the two diagonal terms from the square tensor of the sum gives the two symmetric off-diagonal entries, also in characteristic two. Let $A^+=k\oplus P\oplus W$ have products of coordinate vectors $p_i p_j=\delta_{ij}a_i$ and $W(P+W)=0$. It contains $A$.

To see that $A^+$ is smoothable, change $p_i^2$ to $a_i+\tau p_i$. For $\tau\ne0$ the elements $p_i/\tau+a_i/\tau^2$ are orthogonal idempotents spanning separate one-dimensional factors. The remaining algebra is the unit with square-zero space $W$, itself smoothable by changing the squares of basis vectors $w$ to $\tau w$ with mixed products zero. These are associative tables, as is checked on basis triples. Specialization proves smoothability.

Use the trivial extension $C=A^+\oplus (A^+)^*$ with multiplication $(a,f)(b,g)=(ab,ag+bf)$ and $(ag)(c)=g(ac)$. This operation depends polynomially on the table. The trivial extension of a product of fields is a product of dual number algebras, each smoothable by changing $\epsilon^2=0$ to $\epsilon^2=\tau\epsilon$. Hence $C$ is smoothable as well. Here and below we use that a product of smoothable algebras is smoothable, by taking products of multiplication tables, and that the smoothable locus of fixed dimension is closed by its definition.

It is useful to write $C$ as
$$
 k\oplus H\oplus H^*\oplus ks,\qquad H=P\oplus W^*,
$$
where $H^*=P^*\oplus W$ and $s$ is the residue functional. Products $hh'$ for $h,h'\in H$ lie in $H^*$, and the corresponding trilinear form $(hh')(h'')$ is symmetric. Write $T(h,h')$ for this original product. For $\lambda\in H^*$ one has $h\lambda=\lambda(h)s$. All other radical products vanish. In particular $T(V,V)\subseteq W$ gives precisely $\beta$.

## 2. Excluding extra directions by the cube equations

Let $\rho_1,\ldots,\rho_c$ be a basis of the annihilator of $V$ in $H^*$, with $c=D-v$. Take a three-dimensional space $U$ with basis $e_1,e_2,e_3$, a nondegenerate symmetric bilinear form $b$ and an element $a\in U$ with $b(a,a)=1$. In the next section we specify a choice working in every characteristic. For each $i$ add a copy $U_i$ with distinguished vector $a^{(i)}$. Use
$$
 \begin{aligned}
 hh'&=T(h,h')+\sum_i\rho_i(h)\rho_i(h')a^{(i)},\\
 hu&=\rho_i(h)b(a,u)\rho_i &&(u\in U_i),\\
 uu'&=b(u,u')s &&(u,u'\in U_i).
 \end{aligned}
$$
All unlisted new radical products vanish. Add also one vector $z$ with $z^2=s$ and $t$ pairs $f_j,g_j$ with $f_jg_j=s$, all other products involving these added vectors and radical vectors zero.

Associativity on three elements of $H$ follows from symmetry of the original trilinear form and the additional terms $\rho_i(h)\rho_i(h')\rho_i(h'')\rho_i$. On two elements of $H$ and one $u\in U_i$ both associations give $\rho_i(h)\rho_i(h')b(a,u)s$. The other triples follow from the perfect pairing $H\times H^*$ and the zero products. The second, third and fourth powers of the radical lie respectively in $H^*+\sum_i U_i+ks$, $H^*+ks$ and $ks$, and the fifth vanishes. The coefficient of $s$ in the product is a perfect pairing, pairing the unit with $s$, $H$ with $H^*$, and the other spaces by their specified nondegenerate forms. Thus the socle is $ks$.

For a radical element with $H$-component $h$ the $H^*$-component of its cube is
$$
 \sum_i\rho_i(h)^3\rho_i.
$$
The linear independence of the $\rho_i$ forces any cube-zero element to have $h\in V$. Conversely, the space
$$
 I_t=V\oplus H^*\oplus ks\oplus\bigoplus_i U_i
             \oplus kz\oplus\bigoplus_{j=1}^t(kf_j\oplus kg_j)
$$
has $I_t^2\subseteq W\oplus ks$ and $I_t^3=0$. In particular $k\oplus I_t$ contains $A$ and projects to $A$ by retaining $k,V,W$. This projection is multiplicative. Every map from $B$ to $E_t$ takes the radical into $I_t$. The argument still works over every reduced $k$-algebra, since zero cube implies zero there. Applying the projection to the universal map over the reduced coordinate ring and using the inclusion as section proves the retraction assertion.

## 3. Splitting the extra directions

Specify $b$ by the diagonal matrix $\operatorname{diag}(1,1,-1)$ and take $a=e_1+e_2+e_3$. Thus $b(a,a)=1$. Write $b_j$ for the diagonal entries. We may extend scalars to the algebraic closure for this section.

For a fixed $i$, abbreviate $\rho=\rho_i$, $u_j=e_j^{(i)}$. We first explain how to split any summand with
$$
 b_j\ne0,\qquad hh'\text{ containing }\rho(h)\rho(h')u_j,\qquad
 hu_j=b_j\rho(h)\rho,\qquad u_j^2=b_j s.
$$
For a nonzero parameter $\alpha_j$, replace the last two products by
$$
 hu_j=\rho(h)(b_j\rho+\alpha_j u_j),\qquad
 u_j^2=b_j s+\alpha_j b_j\rho+\alpha_j^2 u_j.
$$
No other product is changed. Associativity follows directly on the triples $h,h',u_j$ and $h,u_j,u_j$, and for three elements of $H$ the added term is symmetric. Distinct new summands have zero mutual products and annihilate $H^*$. The element
$$
 e_j'=u_j/\alpha_j^2+b_j\rho/\alpha_j^3+b_j s/\alpha_j^4
$$
is an idempotent spanning a field factor, with $he_j'=\alpha_j\rho(h)e_j'$. The idempotents are orthogonal. In the complementary factor replace $h$ by $h-\sum_j\alpha_j\rho(h)e_j'$. The contribution of these three summands to the new $hh'$ is
$$
 -\rho(h)\rho(h')\left(
        \sum_j b_j\alpha_j^{-1}\rho+
        \sum_j b_j\alpha_j^{-2}s\right).
$$

In characteristic two all three coefficients equal one. Choose $\alpha_j=\tau\zeta^j$ with $\zeta$ a primitive cube root of unity. Both sums vanish.

In odd characteristic the coefficients are $(1,1,-1)$. Choose $\alpha_1^{-1}=\alpha_2^{-1}=\tau^{-1}$ and $\alpha_3^{-1}=2\tau^{-1}$. The first sum vanishes. The second need not vanish, but its residual scalar term is removed by replacing each corrected $h$ by that element plus
$$
 \tfrac12\left(\sum_j b_j\alpha_j^{-2}\right)\rho(h)\rho .
$$
Indeed cross multiplication adds the opposite scalar term. These changes can be made for every $i$ at once, adding the corrections. Thus the factor left after splitting the $U_i$ is the original $C$ with only $z$ and the hyperbolic pairs adjoined.

The form on this last added space is diagonalizable. In characteristic different from two this is the usual orthogonalization. In characteristic two the three vectors $z+f_j,z+g_j,z+f_j+g_j$ are mutually orthogonal of norm one, so one can reuse one of them as $z$ for the next pair. For each resulting orthogonal basis vector $u$ with $u^2=\gamma s$ change its square to $\gamma s+\tau u$. The idempotent $u/\tau+\gamma s/\tau^2$ splits off a field factor and the original algebra $C$ remains. Therefore all the required specializations are smoothable. This proves the geometric claim.

## 4. Recovering ordinary counts

Let $k=\mathbb F_q$. A presentation of $B$ on $m$ generators lifting a basis of $\mathfrak m_B/\mathfrak m_B^2$ has all cubic monomials as relations together with a subspace $R$ of homogeneous quadratic polynomials of dimension
$$
 b_0=\binom{m+1}{2}-(\dim B-1-m).
$$
Indeed products of the lifts span the square and relations in degrees at most two cannot have constant or linear parts.

Write $L$ for the number of tuples in $V^m$ satisfying $R$ under the multiplication $\beta$. Then $N_B(A)=q^{wm}L$. For any one of these $L$ tuples the only constraints on the extra coordinates in $I_t^m$ are the $s$-components of the same relations. These form a linear functional $\eta:R\to k$. Put $c_t=\dim I_t-v$. Using a nontrivial additive character $\psi$ of $k$, the normalized count
$$
 q^{b_0-c_t m} N_B(E_t)
$$
equals the sum over the $L$ tuples and $Q\in R$ of the average of $\psi(\eta(Q))$ over the extra coordinates. This is the character identity $\sum_{Q\in R}\psi(\eta(Q))=q^{b_0}\mathbf 1_{\eta=0}$.

Each hyperbolic pair contributes independently the average over $x,y\in k^m$ of $\psi(B_Q(x,y))$, where $B_Q(x,y)=Q(x+y)-Q(x)-Q(y)$. Summing first over $y$ gives $q^{-\operatorname{rank} B_Q}$. All other factors are independent of $t$. Hence the normalized count is the value at $q^{-t}$ of a polynomial of degree at most $m$. Its constant term is $L$. Indeed zero polarization forces $Q=0$ in odd characteristic, and in characteristic two every other such $Q$ is a nonzero combination of squares, giving average zero in the $z$-coordinates since squaring permutes the field.

This proves interpolation. For the single-count version the error from terms of positive rank is at most $q^{vm+b_0-t}$. Taking $t=vm+b_0+2$ makes this at most $1/4$, so rounding recovers $L$ exactly.

## 5. Detecting isomorphism

The dual numbers are smoothable Gorenstein and give $q^m$. With $A=k$ the preceding interpolation has $L=1$, so interpolating the values $q^{-c_t m}N_B(E_t)$ gives constant term $q^{-b_0}$, determining $b_0$ and $\dim B$. For each $A$ of dimension at most $n$ and with radical cube zero, the stated dimension bound follows from $D\le\binom n2+n-1$ and $t\le n-1$. Thus equality of the specified counts gives equality of counts into every such $A$.

Every unital $k$-subalgebra of $A$ belongs to the same class. Successively subtract the numbers of maps onto all proper subalgebras from the total number of maps into $A$, in increasing order of dimension. This recovers the surjection count for every $A$. Taking $A$ to be the first of the two sources, the identity gives a surjection and hence the second source also surjects onto it. Equal dimensions force an isomorphism. $\square$

The retraction concerns reduced spaces of maps. The proof does not remove nilpotent directions from the scheme of all maps, nor does it infer smoothability of a subalgebra from smoothability of its ambient algebra.

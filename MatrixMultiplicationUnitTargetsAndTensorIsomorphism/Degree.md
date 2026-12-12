# Linear Polynomial Calculus degree under the Lovitz–Petrov condition

## 1. Statement

Suppose $T,S$ are three-tensors of the same format over a field $k$ and are nonisomorphic over its algebraic closure $K$. Use the equations
$$
 (g_A\otimes g_B\otimes g_C)T=S,\qquad
 g_X g'_X=g'_X g_X=I \quad(X=A,B,C).
$$
Each matrix has its own variables. There are no field axioms.

**Theorem.** Suppose over $K$ the source has a decomposition $T=\sum_{i=1}^r T_i$ with $T_i=a_i\otimes b_i\otimes c_i$ nonzero and
$$
 \dim\langle a_i:i\in I\rangle+
 \dim\langle b_i:i\in I\rangle+
 \dim\langle c_i:i\in I\rangle\ \ge\ 2|I|+2
 \quad (I\subseteq [r],\ |I|\ge2).
 \tag{1}
$$
The literal system has a Nullstellensatz refutation, hence an ordinary Polynomial Calculus (PC) refutation, of degree $O(r+1)$ in every characteristic and against **arbitrary** $S$. The ordinary rank over $K$ and geometric border rank of $T$ are both exactly $r$. On concise inputs sparse size $2^{O(r\log(r+1))}$ suffices.

This gives a linear upper bound for the [Lovitz–Petrov](https://doi.org/10.1017/fms.2023.20) class in [Galesi, Grochow, Pitassi and She, Questions 7.1 and 7.4](https://arxiv.org/pdf/2305.19320#page=31). This includes the classical Kruskal class. Indeed if the three Kruskal ranks sum to at least $2r+2$, truncating them individually at $s$ gives a sum at least $2s+2$ for $2\le s\le r$, by inspecting how many are truncated. We build on [Sivan's alternating contractions](https://arxiv.org/abs/2609.13693). The challenge in the degree bound is that a spectral discriminant and products of interpolation selectors could be expensive. The argument below uses selectors of degree three. An idempotent descent lemma permits the probing covector to vary while keeping each selector fixed modulo derivable equations.

### Degree conventions

PC allows linear combinations and multiplication by one variable at a time. A derived equation may be reused at its own polynomial degree irrespective of the degree used to derive it. In particular, deriving products of a known equation with any polynomial costs at most the maximum of the earlier proof degree and the sum of the two polynomial degrees. Substitution of previously derived equalities into a polynomial uses telescoping on monomials.

Write $D_d$ for the vector space of all polynomials derivable as zero in degree at most $d$. All equations below described as derived or holding modulo the equations use $d=C(r+1)$ for some sufficiently large absolute constant $C$. We account separately for intermediate multiplications. Crucially, $D_d$ need not be an ideal. It is closed under multiplying a line by any polynomial provided the resulting total degree is at most $d$.

We may extend coefficients arbitrarily. The space $D_d$ extends by scalars. For the reverse inclusion, project any finite proof over the extension onto coefficient coordinates in a base-field vector space basis containing one. A linear combination step gives linear combinations of coordinates, and variable multiplication commutes with projection. Only finitely many basis elements occur. Consequently we can work over $K$ and use even transcendental probe constants.

**Idempotent descent lemma.** Let $K$ be algebraically closed and $3b\le d$. Over any extension of $K$, suppose $f$ has degree at most $b$ in the PC variables and $f^2-f\in D_d$ after scalar extension. Then $f$ is congruent modulo that space to a polynomial with coefficients in $K$ of degree at most $b$.

**Proof.** Write $V_j$ for polynomials of degree at most $j$, and put $W=V_b/(D_d\cap V_b)$. The equation
$$
 x^2-x=0\quad\text{in }V_d/D_d,\qquad x\in W
$$
defines an affine scheme of finite type. The equation is well defined by the degree rule. At any geometric point, a tangent vector $v\in W$ satisfies $(2x-1)v=0$ in the displayed quotient. Multiplication by $2x-1$ gives $v=0$ using $x^2-x=0$, all with representatives of degree at most $3b$. Thus the scheme has dimension zero and its geometric points are defined over $K$. This works also in characteristic two. $\square$

## 2. The alternating contraction

We may assume the three sides have dimension at most $r$. Indeed the source is supported on the spans of its three lists and hence has flattening ranks at most $r$. The reverse action equation follows by applying the named inverses in degree six. Unequal flattening ranks are refuted by a minor of size one more than the smaller rank on the applicable forward or reverse equation. Cauchy–Binet and telescoping cost degree $O(r+1)$. For equal ranks use bases adapted to the supports. On a given mode cancel the other two actions with their named inverses. Projecting away from the target support and right multiplying by a constant right inverse to the supported source flattening gives the forbidden block of this mode equal to zero in constant degree. The reverse gives the inverse block condition. The supported maps therefore satisfy all comparison and inverse equations in constant degree. They extend on complements in any actual isomorphism. All factors in each decomposition list lie in the corresponding support because the alternating contraction below has rank $2r$ with independent individual planes, each projecting nontrivially on every leg. Thus the supported decomposition retains (1). The zero source case is immediate.

Put $V=A\oplus B\oplus C$ and view each tensor as an alternating trivector via $a\otimes b\otimes c\mapsto a\wedge b\wedge c$. For a row covector $p$ write $\Omega_p$ for contraction, represented by a skew matrix with zero diagonal even in characteristic two. With $g$ the block sum of the forward variables and $g'$ its named inverse,
$$
 \Omega_p(S)=g\Omega_{pg}(T)g^t
             =\sum_i \Omega_p(gT_i).
 \tag{2}
$$
Here $gT_i$ uses the three actions. Each summand has rank at most two, so the bound $2r$ holds also on the geometric border-rank-$r$ locus by minors.

For the source there exists a covector $p_0$ giving rank $2r$ and such that modulo $L=\operatorname{im}\Omega_{p_0}(T)$ every two distinct spaces $F_i=\langle a_i,b_i,c_i\rangle$ have independent one-dimensional images. To see this, select two generic vectors from each $F_i$. They form an independent family by the linear Hall criterion. For each particular pair of indices one can also select one more vector from each of those two spaces independently by (1). After quotienting by any one individual factor line the original two-per-space selection remains possible by the same criterion. The criterion here says that subspaces admit independent representatives if every subcollection spans at least its cardinality. Induct by first solving a proper nonempty tight subcollection and passing to its quotient, or if all such inequalities are strict choose any nonzero representative for one space and quotient by it. The requirements on the original selection are simultaneous nonempty open conditions on an irreducible parameter space.

Choose $p_0$ annihilating the chosen $2r$-space but nonzero on every individual factor. Each contraction plane is exactly the chosen plane in its own $F_i$, so the sum has rank $2r$ and its image is the chosen space. This proves both the assertion and the rank and border rank claims. The projection of each plane onto every factor line is nonzero and the entire image lies in the sum of the three tensor supports, as used above.

We can now assume $\Omega_p(S)$ has generic rank $2r$. A larger rank contradicts (2) by a minor. If it is smaller, apply the reverse argument using $p_0$. In both cases a symbolic polynomial minor identically zero remains zero after substitution, and transporting the nonzero minor costs degree $O(r+1)$.

## 3. A generic target and its spectral subspaces

Use the extension field $\overline{K(p)}$ with $p$ an indeterminate row. All degrees below count only witness variables. Fix a matrix $B_0$ of $2r$ columns such that
$$
 H=B_0^t\Omega_p(S)B_0
$$
is invertible. The matrices $H$ and $R=\Omega_p(S)B_0H^{-1}$ are constants over this field. Put
$$
 D_i=\Omega_p(gT_i),\qquad H_i=B_0^tD_i B_0,\qquad K_i=H_i H^{-1}.
$$
For a basis $q_h$ of the left kernel of $\Omega_p(S)$ put $W_h=B_0^t\Omega_{q_h}(S)B_0 H^{-1}$. We claim the following derived relations:
$$
 \sum_i K_i=I,\quad K_i K_j=\delta_{ij}K_i,\quad
 D_i=R H_i R^t,\quad
 q_h g|_{F_i}=\rho_{hi} p g|_{F_i},\quad W_h=\sum_i \rho_{hi} K_i .
 \tag{3}
$$
The $\rho_{hi}$ have degree $O(r+1)$. The $K_i$ have degree three.

Here are details over the polynomial ring. Let $F$ be the matrix of all $3r$ transformed factors grouped in triples, $Q=B_0^t F$, and $\Pi$ the $r$-row matrix whose $i$-th row equals $pF$ on triple $i$ and zero elsewhere. Write $\Theta$ for the block diagonal alternating matrix of the contractions by these three-coordinate rows on their coordinate triples. Thus $\Pi\Theta=0$ and $H=Q\Theta Q^t$ by (2). We use the polynomial identity
$$
 \det\binom Q\Pi=\pm\operatorname{Pf}(Q\Theta Q^t).
$$
Indeed expanding the determinant along the last $r$ rows selects one column per triple and takes the complementary minor. In the top exterior product for the Pfaffian each block contributes its complementary pair of columns with that same coefficient and sign up to a global sign. This identity over the rationals has integral coefficients, so holds in all characteristics.

Consequently the stacked matrix has a certified inverse $[U\ V_0]$ obtained by dividing the adjugate by the nonzero constant $\pm\operatorname{Pf}(H)$. All these entries and the derivations so far cost linear degree. We have $QU=I,\Pi U=0,UQ+V_0\Pi=I$, hence $UQ\Theta=\Theta,\ \Theta=UHU^t$ and $FU=R$ using (2). For the coordinate projector $E_i$ onto triple $i$, we have $UQ E_i U=E_i U$ and $K_i=Q E_i U$ using the block form of $\Theta$. These give the projector and lifting identities in (3). Also $q_h F U=q_h R=0$, so $q_h F=q_h F V_0\Pi$. Set $\rho_{hi}=(q_h F V_0)_i$. This gives the remaining formulas by applying (2) with $q_h$. Only boundedly many factors of linear degree are multiplied at once.

We need a linear functional $\ell$ on matrices with $\ell(K_i)=1$ for every $i$, including in characteristic two. Take the coefficient of $t$ in
$$
 \operatorname{Pf}(H+t XH)/\operatorname{Pf}(H)
$$
as a functional of $X$ using upper triangular entries in the Pfaffian formula. For $X=K_i$ this equals one. Indeed the Pfaffian of $\sum_j z_j H_j$ equals $(\prod_j z_j)\operatorname{Pf}(\sum_j H_j)$ by the same block expansion. Set $z_i=1+t$ and the others to one, and use $\sum_jH_j=H$. The derivation has linear degree.

If the constant $W_h$ do not commute, (3) immediately refutes. Each $W_h$ must also be diagonalizable or there is a linear-degree refutation. Suppose a generalized eigenspace for $\lambda$ has largest block length $s\ge2$, with constant projector $P$. Write $M=(W_h-\lambda I)^{s-1}P\ne0$. From (3),
$$
 M K_i=(\rho_{hi}-\lambda)(W_h-\lambda I)^{s-2}P K_i,\qquad
 (\rho_{hi}-\lambda) M K_i=0 .
$$
Choose a nonzero entry of $M$ and let $z_i$ be the corresponding entry of $M K_i$. It follows that $z_i^2=0$ in degree $O(r+1)$. But $\sum z_i$ equals a nonzero constant. Raising this sum to $r+1$ contradicts the squares by pigeonhole, still in linear degree because the $z_i$ are cubic.

Thus take simultaneous eigenspace projectors $P_\lambda$ indexed by the distinct eigenvalue tuples. Define
$$
 e_{i\lambda}=\ell(P_\lambda K_i).
$$
Their sum over $\lambda$ is one. Products of entries of $P_\lambda K_i$ and $P_\mu K_i$ for different tuples vanish, since each factor is killed by $\rho_{hi}-\lambda_h$ or $\rho_{hi}-\mu_h$ and some $h$ distinguishes them. Hence the selectors are orthogonal idempotents and
$$
 e_{i\lambda}K_i=P_\lambda K_i,\qquad
 e_{i\lambda}(\rho_{hi}-\lambda_h)=0 .
 \tag{4}
$$
By the lemma in §1 each selector can be replaced by a degree-at-most-three polynomial over $K$, modulo $D_d$. Use these representatives from now on.

## 4. Why two summands cannot share a label

Fix distinct $i,j$ and one tuple $\lambda$. Set $e=e_{i\lambda}e_{j\lambda}$. Let $F_{ij}^0$ be the six original, untransformed columns of the two triples. By (3) and (4),
$$
 e\, q_h gF_{ij}^0=e\,\lambda_h p gF_{ij}^0
$$
for every $h$. In particular modulo the image of $\Omega_p(S)$ the six columns have joint rank at most one after weighting by $e$. More precisely every minor of order $2r+2$ of
$$
 [\,\Omega_p(S)\mid gF_{ij}^0\,]
$$
vanishes after multiplication by $e$. To see this, choose constant rows completing the $q_h$ to a basis, with the $2r$ new rows first. Every term of a minor expansion along the bottom rows contains at least a two-row minor on the last six columns, killed by $e$ by telescoping the displayed equations on those rows. Undo the basis by Cauchy–Binet.

Left multiply the matrix by $g'$ and right multiply the first block by $(g')^t$. By (2) we obtain the same weighted vanishing for
$$
 [\,\Omega_{p g}(T)\mid F_{ij}^0\,].
 \tag{5}
$$
All determinants used have linear size and entries of bounded degree. The auxiliary $\rho_{hi}$ were eliminated before taking minors.

**Removing the probe.** The weighted minors of (5) are polynomials in $p$ whose coefficients belong to $K$ adjoined the witness variables. Since $e$ was descended, the coefficients separately belong to $D_d$ by scalar extension and independence of probe monomials over $K$. Recombine those coefficient lines substituting $p=p_0g'$. Each coefficient has degree $O(r+1)$ and the substituting monomials have degree at most $2r+2$, so the PC degree remains linear. Cancel $g'g$ by the named inverse equations. The fixed matrix at $p_0$ has rank at least $2r+2$ by §2, so a nonzero minor proves $e=0$. Thus
$$
 e_{i\lambda} e_{j\lambda}=0\qquad(i\ne j).
$$

Now $\sum_j e_{j\lambda}K_j=P_\lambda$ by (4), so $e_{i\lambda}K_i=e_{i\lambda}P_\lambda$. The lifting identity gives
$$
 e_{i\lambda}\,\Omega_p(gT_i)=e_{i\lambda}\,R P_\lambda H R^t .
 \tag{6}
$$
If $e_{i\lambda}$ is zero modulo $D_d$ discard it. Otherwise its class in $V_d/D_d$ admits a $K$-linear functional taking it to one. Apply this functional, extended by scalars, to (6). The left side becomes $\Omega_p(\tau_{i\lambda})$ for the constant tensor $\tau_{i\lambda}$ obtained by applying the functional to the coefficients of $e_{i\lambda}gT_i$. This identifies the right-side matrix $R P_\lambda H R^t$ with that contraction. Substitute back into (6) and extract the coefficients of $p$. Since the contraction map with all covectors detects every trivector coefficient, this gives
$$
 e_{i\lambda}(gT_i-\tau_{i\lambda})=0
 \tag{7}
$$
over $K$. There is no need to guess a decomposition of the target or to test a discriminant.

## 5. Resolving the remaining scalar equations

Expand the product of the $r$ selector sums. Its value is one in degree $O(r+1)$. Each product $f$ of chosen selectors has degree at most $3r$. A product involving any discarded selector is already zero. For every remaining product we can assume the equations $gT_i=\tau_i$ for its selected constant tensors. A refutation under these assumptions gives $f=0$ by replaying each line multiplied by $f$, because the new axioms multiplied by $f$ follow from (7). The extra degree is at most $3r$. The derivations of (7) themselves need not be replayed with the multiplier.

Under the assumptions each $\tau_i$ must be nonzero and simple, or we refute immediately using the inverse action or a nonvanishing two-row flattening minor. Factor $\tau_i=a_i'\otimes b_i'\otimes c_i'$. Applying the inverse maps on the two other legs to the individual equation, then contracting against fixed dual vectors, shows $g_Aa_i$ lies on $K a_i'$, and likewise in the other modes. Also $S=\sum_i\tau_i$ must hold by addition.

For one mode let $\mathcal L$ be the constant linear space of matrices satisfying all these line constraints. If it has no invertible element, the determinant vanishes identically on it since $K$ is infinite. Project the witness onto $\mathcal L$ by a constant linear projection. Its difference from the original is zero by the line constraints, so telescoping the determinant contradicts the inverse laws in degree $O(r+1)$. Otherwise choose an invertible $G_A\in\mathcal L$ and similarly in the other modes. In a basis chosen from the source list, $G_A^{-1}g_A$ is diagonal, because that basis spans by support compression. Each further factor line forces equality among diagonal entries in its support. Collapse these equality classes. Each remaining scalar is linear in the witness, with named linear inverse on the diagonal of $g'_A G_A$. Use the same description on the other legs.

It remains to solve equations $x^{v_i}=k_i$ with $k_i\ne0$ and $\|v_i\|_1\le3$ on at most $3r$ multiplicative scalars with named inverses. The equations follow by comparing a nonzero entry in each individual tensor equation. They are inconsistent since a scalar solution would give an actual isomorphism. Hence some integer relation among the $v_i$ has nontrivial product of the corresponding constants to the same powers. Otherwise the constants define a multiplicative character on the generated lattice which extends to the full lattice by Smith reduction and existence of roots over $K$.

Expand the relation into signed copies of vectors summing to zero. By the [Steinitz rearrangement lemma](https://doi.org/10.1007/BF01086559) in the $\ell_1$ norm they can be ordered with all partial sums of norm at most $9r$. Represent each partial sum by its monomial using the named inverses. Multiply each step's equation by the preceding monomial, cancel opposite factors, and telescope the resulting comparisons. A negative step follows first by multiplying by the inverse monomial and using the inverse axioms. This yields the nonzero constant discrepancy in degree $O(r+1)$ irrespective of the relation length. Substituting the actual linear scalar formulas respects that degree.

Thus each product $f$ is zero. Summing proves the refutation, which descends to $k$. For concise inputs there are $O(r^2)$ variables, hence $M=2^{O(r\log(r+1))}$ monomials through the degree bound for $r\ge1$. One may retain only a vector space basis of lines obtained so far. Each independent new variable multiplication can be replayed by first reconstructing its premise as a linear combination of retained lines. There are at most $M$ independent lines, so polynomially many in $M$ monomial occurrences suffice. This proves the theorem. $\square$

Sections 1–5 prove the ordinary PC assertion. We next justify the stronger static version, for which reuse of a line can raise the certified degree.

## 6. Static degree via algebraic selectors

Write $N_d$ for the span of multiples of the original axioms with each product of degree at most $d$. A static degree-$d$ certificate of a polynomial is its membership in $N_d$. These spaces commute with extension of scalars. Multiplication of a certified identity by a polynomial of degree $b$ costs at most $b$ **additional** degree. We will replace the idempotent descent argument by a quantitative version for selectors of bounded algebraic complexity.

**Lemma.** Let $p$ be an indeterminate tuple over an algebraically closed field $K$. Suppose that $\theta$ is a root of a primitive irreducible polynomial $F(p,z)$ of positive $z$-degree, and
$$
 E=\frac{A(p,\theta)}{B(p,\theta)}
$$
is a polynomial of degree at most $b$ in witness variables. Here $B$ is scalar, nonzero at the generic root, and $A$ is a polynomial in the witnesses with polynomial coefficients in $p,z$. All coefficients, $B$ and $F$ have total degree at most $L\ge2$ in $p,z$. If $E^2-E$ belongs to $N_d$ over $K(p,\theta)$, then $E$ agrees with some polynomial over $K$ of degree at most $b$ modulo $N_{d+O(b\log L)}$ over that field.

**Proof.** Write $F(p,z)=G(p,z^q)$ with $G$ separable over $K(p)$ in its last variable, where $q$ is one in characteristic zero and a power of the characteristic otherwise. Choose $p_*$ in $K$ where the leading coefficient, separability discriminant for $G$ and resultant of $F,B$ are nonzero. Choose a root $\theta_*$ of $F(p_*,z)$. With $v$ a tuple of algebraically independent directions set $p(t)=p_*+t^q v$. Over an algebraic closure of $K(v)$ there is a formal series $\theta(t)$ with constant term $\theta_*$ solving $F(p(t),\theta(t))=0$. Indeed first lift the simple root $\theta_*^q$ of $G$ as a series in $t^q$ by recursive coefficient comparison. Then take coefficientwise $q$-th roots and divide exponents by $q$. This substitution embeds $K(p,\theta)$ into the Laurent series field by independence of the coordinates of $p(t)$ and irreducibility. The denominator of $E$ becomes a unit series.

Abbreviate the resulting series by $E(t)$ and its constant term by $E_*$. The identity $E(t)^2-E(t)$ has coefficients in $N_d$ after base extension, by applying the quotient map coefficientwise. In particular $E_*^2-E_*\in N_d$. Both series
$$
 Z=E(t)(1-E_*),\qquad Z'=E_*(1-E(t))
$$
have constant coefficient in $N_d$, and the coefficients of their idempotency equations lie in $N_{d+2b}$ by expanding the product. Their coefficients have witness degree at most $2b$. If coefficients of orders below $m$ of either series lie in $N_D$ for $D\ge d+2b$, then coefficients of orders below $2m$ lie in $N_{D+2b}$. In each term of the square at least one factor has order below $m$. Doubling gives the first $2L^3+1$ coefficients of $Z-Z'=E(t)-E_*$ in $N_{d+O(b\log L)}$.

These coefficients suffice. Otherwise a $K$-linear functional annihilating the latter space would take $E-E_*$ to a nonzero rational expression $C(p,\theta)/B(p,\theta)$ with numerator degree at most $L$. Such a functional exists by taking coordinates in a basis of the quotient before extending scalars. The nonzero resultant of $F$ and $C$ in $z$ has degree at most $2L^2$ in $p$ by the Sylvester determinant. It belongs to the polynomial ideal $(F,C)$ by the adjugate identity. Along the indicated line it has order at most $2qL^2\le2L^3$. Yet its order is at least that of $C(p(t),\theta(t))$, which exceeds this bound. This contradiction proves the lemma. $\square$

### Application to the projectors

Choose $B_0$ constant over $K$ using a nonsingular principal submatrix at the generic probe. One can take the $q_h$ as the rows obtained by solving the kernel equations with the other coordinates free, clearing the common determinant denominator. Their entries have degree $O(r+1)$ in $p$. Thus every $W_h$ has a common denominator $\det H$ and numerator degree $O(r+1)$ in $p$.

After the commutation and diagonalizability tests of §3, choose a $K$-linear combination $W$ of the $W_h$ separating the finitely many distinct eigenvalue tuples. The excluded choices are a finite union of proper linear conditions over the extension, which cannot cover the $K$-points. Its characteristic polynomial $\chi(z)$ after denominator clearing has total degree $O((r+1)^2)$. For a label $\lambda$ let $\theta$ be the corresponding eigenvalue of $W$ and $m$ its multiplicity in $\chi$. Then
$$
 P_\lambda=\frac{Q_\theta(W)}{Q_\theta(\theta)},\qquad
 Q_\theta(z)=\frac{\chi(z)}{(z-\theta)^m}.
$$
Indeed $W$ is diagonalizable. Synthetic division shows that coefficients of $Q_\theta$ are polynomial expressions in $p,\theta$ of degree $O((r+1)^2)$, using the cleared polynomial for $\chi$. The primitive minimal polynomial of $\theta$ divides that polynomial by Gauss's lemma and has the same degree bound. Evaluating at $W$ only introduces powers up to $2r$ of its common denominator and numerator matrices. The formulas for $K_i$ and $\ell$ introduce only determinants or Pfaffians of linear size in $p$ and one additional matrix inverse of $H$. Hence the selectors $e_{i\lambda}$ have the form of the lemma with $b=3$ and $L$ polynomial in $r+1$. This requires only the one eigenvalue, even when the splitting field has very large degree. Their idempotency certificates descend to $K(p,\theta)$ by linearity. The lemma replaces them by fixed selectors at an additional cost $O(\log(r+1))$.

### Static degree bookkeeping

We record why each other step has linear static degree.

* Support compression and transport have constant-degree certificates before the minor tests, whose telescoping multipliers have linear degree. The inverse of the stacked matrix in §3 uses one adjugate and one degree-$r$ Pfaffian comparison on bounded-degree entries. Equations (3) and the $\ell$ test use a bounded number of successive rounds of multiplication by degree $O(r+1)$ polynomials and arbitrary linear combinations. The power $s-1$ in the Jordan test is taken on constant matrices. The final power $r+1$ there uses cubic entries only. Thus (4) and the selector idempotencies have linear static degree.
* After descent, products with selectors cost constant additional degree. In §4 one first derives weighted two-row minors by boundedly many multiplications. Larger minors use those with multipliers given by complementary minors of bounded-degree entries. The two changes of basis, inverse cancellations and the final probe substitution each use multipliers of linear degree. Coefficient extraction itself is a linear operation on the spaces $N_d$. Thus (7) has linear static degree.
* Within a branch the line tests, determinant check and scalar equations are obtained in a bounded number of rounds with multipliers of at most linear degree. In the Steinitz step each consecutive comparison is derived separately from the scalar equations and inverse laws by multiplying by a single monomial and telescoping cancellations with multipliers of linear degree. The length of the list contributes only additions of these certificates. Multiply the resulting static identity by the branch product. Each assumed equation times this product uses (7) with at most $r-1$ further selectors. Finally the product of selector sums uses linear-degree telescoping. These costs add only $O(r+1)$.

This proves the static assertion. In particular the bounded-degree coefficient system for a static identity on concise inputs has $2^{O(r\log(r+1))}$ monomials including the multipliers. The linear bound for unrestricted tensors remains open here.

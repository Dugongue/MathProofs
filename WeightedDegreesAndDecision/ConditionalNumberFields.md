# Hilbert’s tenth problem over all number fields, conditional on $abc$

## The theorem

Let $K$ be a fixed number field of any signature. If the usual $abc$ conjecture holds over $K$, then there is a polynomial $D_K\in\mathbb Z[X,Y_1,\ldots,Y_r]$ with
$$
x\in\mathbb Z \quad\Longleftrightarrow\quad
(\exists y_1,\ldots,y_r\in K)\ D_K(x,y_1,\ldots,y_r)=0
\qquad (x\in K).
$$
In particular, the solvability of integer-coefficient polynomial equations over this **field** $K$ is $\Sigma^0_1$-complete. The proof uses only $abc$ over this particular $K$ and imposes no rank-stability hypothesis. The $abc$ input can be weakened to the single odd-contact estimate (1) below. Both statements are conditional theorems.

Bhargava–Burungale supply a rational-point sufficiency criterion for an equation that detects valuation parity. Pasten–Vidaux prove the odd-contact height estimate in greater generality in Lemma 2.2. Their theorem handles arbitrary signatures under $abc$ and the existence of a positive-rank elliptic curve over $\mathbb Q$ whose rank is unchanged over $K$. Ryan uses a marked CM curve, tensor-algebra norms, formal-group congruences, and Jaswal's height estimates to handle every fixed totally real field, and leaves fields with complex embeddings open. The contribution here is to remove the rank-stability hypothesis in Pasten–Vidaux's conditional theorem. The proof combines their height estimate with Ryan's construction, choosing the auxiliary quartic extension for arbitrary $K$ and using only first-order formal-group congruences. [Bhargava–Burungale, Lemma 2.2](https://arxiv.org/html/2611.16130v2#S2), [Pasten–Vidaux, Theorem 1.1 and Lemma 2.2](https://arxiv.org/html/2611.24748v1#S2), [Ryan, §1.2 and §§2–7](https://hexagonmath.org/pdf/2612.00096v1), [Jaswal, Theorems 1.6 and 10.2](https://hexagonmath.org/pdf/2611.01058v2).

## 1. An odd-contact height bound from $abc$

Pasten–Vidaux's Lemma 2.2 proves a more general estimate for squarefree integral polynomials, with leading factor $\deg G-4-\epsilon$ in front of $h(\xi)$. The estimate (1) is its specialization to $G$ of degree eight and the places outside $S$. Here is the argument in these normalizations. [Pasten–Vidaux, Conjecture 2.1 and Lemma 2.2](https://arxiv.org/html/2611.24748v1#S2).

Fix $G(T)=\prod_{i=0}^7(T-i)$. Let $S$ be a finite set of finite places of $K$ that contains all places at which two distinct roots have equal reduction. For $\xi\in K$ with $G(\xi)\ne0$, put
$$
M_S(\xi)=\prod_{\substack{w\notin S\\ v_w(G(\xi))>0\ \mathrm{odd}}}\mathrm N w,
\qquad d=[K: \mathbb Q].
$$
Here $v_w$ is normalized to have value group $\mathbb Z$ and $\mathrm Nw$ is the residue field cardinality. Write $h$ for the absolute logarithmic Weil height. Under $abc$ over $K$, a constant $C\ge1$ exists with
$$
h(\xi)\le C\bigl(1+\log M_S(\xi)\bigr). \tag{1}
$$
Enlarging $S$ only changes the constant.

Write $N^{(1)}_S(G,\xi)$ for the degree-normalized sum of $\log\mathrm Nw$ over $w\notin S$ with $v_w(G(\xi))>0$. The $abc(K)$ inequality for $0,1,\infty$ implies
$$
(6-\epsilon/2)h(\xi)\le N^{(1)}_S(G,\xi)+O_{\epsilon,K,G,S}(1).
$$
Indeed a Belyi map of degree $b$ over $\mathbb Q$ sending the eight roots into $0,1,\infty$ has reduced preimage of degree $b+2$ by Riemann–Hurwitz. Applying $abc$ to the image gives a lower bound arbitrarily close to $b h(\xi)$ for its truncated count. The other $b+2-8$ preimages contribute at most $(b+2-8)h(\xi)+O(1)$, by the ordinary height bound on the corresponding divisor. The finitely many places of bad reduction and the finitely many rational points in the remaining preimage can be absorbed into the constant. [Vojta, §§14 and 24](https://math.berkeley.edu/~vojta/cime/cime.pdf).

At each positive valuation $t=v_w(G(\xi))$, one has $2\le t+\mathbf 1_{t\text{ odd}}$, as in Pasten–Vidaux. Summing yields
$$
2N^{(1)}_S(G,\xi)
\le h(G(\xi))+\frac1d\log M_S(\xi)
\le 8h(\xi)+\frac1d\log M_S(\xi)+O(1).
$$
Together these give $(4-\epsilon)h(\xi)\le d^{-1}\log M_S(\xi)+O_{\epsilon,K,G,S}(1)$. Taking $\epsilon=1$ proves (1).

## 2. The marked CM curve and a set of primes

Write $\zeta=\zeta_3$, $k=\mathbb Q(\zeta)$, and $R=\mathbb Z[\zeta]$. Choose a rational prime $s>7$ unramified in $Kk$. If $\zeta\notin K$, use $F=Kk(\sqrt s)$. If $\zeta\in K$, choose a second positive rational prime $r$ unramified in $K(\sqrt s)$, distinct from $s$, and use $F=K(\sqrt s,\sqrt r)$. In both cases $[F:K]=4$, $F$ is totally complex, and there is an involution $\sigma$ fixing $K$ and $k$ with $\sigma(\sqrt s)=-\sqrt s$. The assertions about degrees follow from the odd valuation at a prime above each newly adjoined prime and the independence of the two quadratic extensions in the second case. Let $T/\mathbb Q$ be the normal closure of $F(\zeta_8)$, and $m=[F: \mathbb Q]$. Choose a rational prime $p_*$ splitting completely in $T$, away from 6, and a place $a$ of $F$ over $p_*$.

The marked curve construction in Ryan, §§2.2–2.4, applies to this $F,a$. In that argument the field beyond the preliminary setup is any totally complex field containing $\zeta$ with the chosen completely split prime. It gives $B_0\in\mathcal O_F$ with valuations $(1,0,\ldots,0)$ at the places over $p_*$, and an elliptic curve
$$
E: \quad y(y+B_0)=x^3
$$
with $R$-rank one and torsion of order three over $F$. Here $\zeta$ acts as $(x,y)\mapsto(\zeta x,y)$. Record the signature-independent parts of the construction explicitly:

- For $A\ne0$, the Kummer map for $\phi=1-\zeta$ on $E_A$ maps into $F^\times/F^{\times 3}$. At a tame place away from $3A$ the local image is the unit line, and at a tame place of valuation one in $A$ it is the line generated by $A$. The conditions are self-annihilating for the cubic Hilbert pairing. If $j$ old unit lines are changed to ramified lines, and the old Selmer group has dimension $n$ and rank $r_0$ on the $j$ old local lines, the new dimension is at most $n+j-2r_0$. Indeed the strict Selmer subgroup has dimension $n-r_0$, and the relaxed group has localization image of dimension $j$ by Poitou–Tate self-duality. Old and new images intersect trivially in that image because the two sets of local lines are complementary. These are the local conditions and comparison of Ryan, §2.2 and Lemma 2.1.
- Start with an integral $A$ with the specified mark, a unit at places over 6, using the Chinese remainder theorem. An auxiliary ray modulus contains all places over $6p_*A$ and has exponents at least $2v_w(3)+1$ there. Its ray class field contains the Kummer extension of the initial Selmer group by the local unit conditions and Hensel's lemma. Choose $n$ fresh primes with Frobenii lifting a dual basis for its characters, and a last prime in the inverse product of their ray classes. Their product ideal has a generator $Q_1$ congruent to 1 at the modulus. Replacing $A$ by $\rho=AQ_1$ changes $n+1$ local lines with rank $n$ and preserves the mark. Thus the Selmer dimension drops to one, generated by $[\rho]$, with nothing to do if it already equals one.
- Fix $C_*=54p_*|\mathrm N_{F/\mathbb Q}(\rho)|$ and use the prime triple theorem of Alpöge–Bhargava–Ho–Shnidman over the totally complex field $F$. With $\beta=C_*^3\rho$, choose prime elements $u,v,w$ of rational-prime norms with $w=\beta u-v$. At $a$ prescribe $u\equiv t,\ v\equiv-t\pmod{C_*\mathcal O_{F,a}}$ for a noncube unit $t\bmod a$. At other places over $C_*$ prescribe $u\equiv v\equiv1$. These unit residues give $w\equiv t$ at $a$ and $w\equiv-1$ at the other places, so $uvw$ is a local cube at all places over $C_*$. The norms of $u,v$ are positive and differ modulo $p_*$, so their prime ideals are distinct. The relation $w=\beta u-v$ and coprimality to $\beta$ rule out equality between $(w)$ and either of those ideals. Hilbert reciprocity gives a nontrivial pairing of $\rho,u$ at $(u)$, since the only other nontrivial pairing is at $a$. Thus replacing $\rho$ by $B_0=\rho uvw$ changes three tame conditions with restriction rank one and new Selmer dimension at most two. The point $(C_*\rho uv,\rho uv^2)$ on $E_{B_0}$ has Kummer valuation vector $(1,2,0)$ at the three new prime ideals, independent of the torsion vector $(1,1,1)$. The quotient $E(F)/\phi E(F)$ therefore has dimension two over $\mathbb F_3$. Exactly one dimension comes from the $\phi$-kernel on torsion. Since $R$ is a PID, the free $R$-rank is one.
- At $a$, the cubic extension adjoining $B_0^{1/3}$ is tame and totally ramified. It identifies $E$ with $y(y+1)=x^3$, a good reduction curve. The formal group there has no torsion because its logarithm is injective on the maximal ideal (absolute ramification degree 3 and $p_*>4$). Torsion over $F_a$ reduces to the fixed points of a nontrivial cubic twist automorphism, hence to the three $(1-\zeta)$-torsion points. This proves the exact torsion claim.

It follows that $\Lambda=[3]E(F)=R P_0$ for a fixed generator $P_0$ of infinite order. This set is existentially definable over $K$ by using $K$-coordinates for $F$ and the algebraic elliptic-curve group law. [Ryan, §§2.2–2.4](https://hexagonmath.org/pdf/2612.00096v1#page=6), [Alpöge–Bhargava–Ho–Shnidman, Proposition 3.1](https://arxiv.org/pdf/2501.18774#page=6).

There is a set $\mathcal P$ of positive relative density in the rational primes such that each $\ell\in\mathcal P$ splits completely in $T$, and $B_0^\sigma/B_0$ is a noncube modulo every place of $F$ over $\ell$. To see this, pair the embeddings $\tau:F\hookrightarrow T$ by $\tau\leftrightarrow\tau\sigma$. For a fixed place of $T$ over $p_*$, pulling it back through the $m$ embeddings gives all $m$ places of $F$ over $p_*$. Exactly one is the marked place. Varying the place of $T$ gives an independent valuation coordinate modulo 3 for every $[\tau(B_0)]$. Hence one class $[\tau(B_0^\sigma/B_0)]$ from each pair is independent. In the Kummer extension of $T$ generated by the cube roots of these classes, take those Frobenii that fix $T$ and are nontrivial in every one of the independent coordinates. This is a nonempty conjugation-invariant set, so Chebotarev gives positive density. Remove the finitely many primes of bad reduction and the other primes excluded below. Every remaining prime is $1\bmod 24$. [Ryan, Proposition 3.1](https://hexagonmath.org/pdf/2612.00096v1#page=12).


## 3. A valuation test with rational completeness

Set $A=K\otimes_{\mathbb Q}F$, and let $\pi:A\to F$ be multiplication. Under the product decomposition into finite separable field extensions of $K$, $F$ is one factor. The determinant norm on $A$ is the product of field norms over its factors. Every $y\in F$ has the distinguished lift $1\otimes y$. Take $S$ to contain full rational prime fibres for all primes ramifying in $T$, below a prime of bad reduction of $E$ or $E^\sigma$, dividing the differences of roots of $G$, or at most 7. Later add one completely split prime $p_0$ for integer recognition. Remove primes below $S$ from $\mathcal P$.

For a given shift $\xi\in K$ and a finite family of nonempty groups $(y_{ij})_j$ in $F$, put $D=14G(\xi)$. Define an existential test by requiring $D\ne0$, choosing lifts $Y_{ij}$ in $A$, and setting
$$
W_i=\prod_j\frac{D}{D+Y_{ij}^2},\qquad
Z=\prod_i(1-W_i),\qquad
u=N_{A/K}(1-Z),\qquad c=\frac{2D}{(D+u^2)^2}.
$$
Require invertibility of all denominators in their indicated algebras and require
$$
(1-c)(s_1^4-c^2)(s_2^4-c^2)=z^2
$$
for some $s_1,s_2,z\in K$. These are polynomial relations after introducing inverse variables. This is Ryan's determinant-norm test with the domain of shifts reduced to the single condition $G(\xi)\ne0$. Its behavior is as follows.

**Soundness.** Let $w\notin S$ have $v_w(G(\xi))>0$ odd and write $b=v_w(D)=v_w(G(\xi))$. Every local factor $J$ of $A\otimes_K K_w$ is unramified over $K_w$, so $v_J(D)=b$. Each ratio $D/(D+Y^2)$ is integral because the valuation $b$ is odd and cannot equal $2v_J(Y)$. If no group has all its $Y_{ij}$ in the maximal ideal of $J$, each group has an input of valuation at most zero and every product $W_i$ belongs to the $b$-th power of that ideal. Then $1-Z$ belongs to that power in $J$ and is integral in every other factor. Its determinant norm has $v_w(u)\ge b$. This gives $v_w(c)=-b$, a negative odd integer. In the last equation $1-c$ has odd valuation. The two quartic differences have even finite valuations because $4v_w(s_j)$ cannot equal $2v_w(c)$. The left side is nonzero of odd valuation, impossible for a square. Thus at each $F$-place over $w$, some group has all its $y_{ij}$ of positive valuation.

**Rational common shifts and completeness.** For any prescribed finite set of rational offsets $\mathcal H$ containing zero, there is a rational $\xi_0$ such that, for every $\alpha\in\mathcal H$ and $i=0,\ldots,7$,
$$
\xi_0+\alpha-i=\ell_{\alpha,i}/L
$$
with a common $L>0$ divisible by 14, distinct numerator primes for each fixed $\alpha$, and every $\ell_{\alpha,i}\in\mathcal P$ prime to $L$. In fact choose $D_0$ a multiple of 14 and all offset denominators. Green–Tao applies to the positive-density set $\mathcal P$ after deleting primes at most $D_0$. In a sufficiently long progression $b_0+\delta j$, reserve indices $j=J+D_0(\alpha-i)\ge 2D_0$ for a common $J$, and take $L=D_0\delta$ and $\xi_0=(b_0+\delta J)/L$. Positivity gives $\ell_{\alpha,i}>\delta$ and $\xi_0+\alpha-i>2$, so $D>14$. If a passing group of $y_{ij}$ exists at every $F$-place over the eight numerator primes for a given $\alpha$, use the distinguished lifts. Then $u$ is the rational norm from $F/\mathbb Q$, and $u\equiv1$ at every numerator prime because its reductions have $Z\equiv0$ in every split component. Here all denominators $D+y_{ij}^2$ are nonzero by odd parity at these primes, and $D+u^2>0$ in $\mathbb Q$.

At each numerator prime $v_\ell(c)=1$. At 2, writing $a=v_2(L)\ge1$ gives $v_2(D)=1-8a$, so $v_2(c)$ is even and at least $8a$. At 7 the same valuation of $D$ gives odd $v_7(c)\ge8v_7(L)-1$. At every other prime the valuation of $c$ is even, since the valuation of $D$ is even and its denominator in the expression for $c$ is a square. Thus $0<c<1$, the reduced denominator of $c$ is a square, $v_2(c)\ge3$, and the positive squarefree part is $7\prod_i\ell_{\alpha,i}\equiv7\bmod8$. Bhargava–Burungale's criterion then gives rational witnesses to the last equation. All valuations and rational sufficiency here work regardless of the signature of $K$. [Ryan, §§5.3–5.4](https://hexagonmath.org/pdf/2612.00096v1#page=18), [Bhargava–Burungale, Lemma 2.2](https://arxiv.org/html/2611.16130v2#S2), [Green–Tao, Theorem 1.2](https://arxiv.org/abs/math/0404188).

## 4. Ring operations on $\Lambda$

Give each affine point $P=(x,y)\in\Lambda\setminus\{O\}$ the coordinates $t(P)=-x/y$ and $\rho(P)=1/x$, with both defined to be zero at $O$. These coordinates are defined throughout $\Lambda$ because affine points with a zero denominator are 3-torsion and $\Lambda$ is torsion-free. Use the same coordinates $t^\sigma,\rho^\sigma$ on $E^\sigma$. At a good place off $S$, positivity of $v(\rho(P))$ is equivalent to $P$ reducing to $O$, and for such a nonzero point $v(\rho(P))=2v(t(P))$. This follows from the parameter at infinity and the reduction map of the integral Weierstrass model.

Consider $P_j=n_jP_0$ for $j=0,1,2$, with $n_0=1$. For a shift $\xi$, choose $8m$ groups of triples $U_j,V_j\in\Lambda$ satisfying $U_j+V_j=[3]P_j$ and with $U_0,V_0\ne O$. Set $B_j=t(U_j)/t(U_0)$ and $C_j=t^\sigma(\sigma V_j)/t^\sigma(\sigma V_0)$ for $j=1,2$. Apply the test of §3 with these nine entries per group:
$$
\rho(U_0),\rho(U_1),\rho(U_2),\
\rho^\sigma(\sigma V_0),\rho^\sigma(\sigma V_1),\rho^\sigma(\sigma V_2),\
B_1-C_1,\ B_2-C_2,\ B_1^2-B_2.
$$
All relations are existential over $K$. The congruence test uses the raw $t$ coordinates, since the logarithmic version of (1) only requires congruences modulo the prime.

If a group passes at a place over an odd contact, its six points belong to the two formal groups at that place. The local fields are unramified and the residue characteristic exceeds 7. The formal group logarithm is $t(1+O(\mathfrak m))$ on the maximal ideal. The term of degree $j\ge2$ is integral apart from the factor $1/j$, and $j-1-v_p(j)\ge1$. The logarithm is additive and $R$-equivariant because $\zeta$ acts on tangent space as $\zeta$. On the conjugate curve the same holds because $\sigma$ fixes $k$. Write $U_j=a_jP_0,\ V_j=b_jP_0$, so $a_j+b_j=3n_j$. From $a_0U_j=a_jU_0$ and the congruence for the logarithm, $a_0 B_j-a_j\in\mathfrak m$. To see this without dividing a congruence by $a_0$, write $\log(t_i)=t_i(1+\epsilon_i)$ and obtain $a_0 B_j=a_j(1+\epsilon_0)/(1+\epsilon_j)$. When $U_j=O$ both sides vanish. The same argument gives $b_0 C_j-b_j\in\mathfrak m$. Combining $B_j-C_j\in\mathfrak m$ and $a_0+b_0=3$ yields $B_j\equiv n_j\bmod\mathfrak m$ with $B_j$ integral. Thus $\Delta=n_1^2-n_2$ lies in every $F$-prime over every $K$-prime counted in $M_S(\xi)$. If $\Delta\ne0$, ideal norms and the CM norm give
$$
M_S(\xi)^4\le\left|N_{F/\mathbb Q}(\Delta)\right|=|\Delta|^{m},
\qquad h(\xi)\le C(1+d\log|\Delta|).
\tag{2}
$$

For completeness at a numerator prime $\ell\in\mathcal P$, consider a single place $P\mid\ell$ of $F$. In reduction the Frobenii of the two CM curves are $\varpi$ and $\mu\varpi$ in $R$, where $\mu\ne1$ is a cube root of unity. The scalar is the nontrivial cubic twist because $B_0^\sigma/B_0$ has noncube residue. Both Frobenii commute with $R$, and the CM centralizer shows that they belong to $R$. As the norm of $1-\mu$ is 3, the ideal generated by $1-\varpi$ and $1-\mu\varpi$ contains 3. Choose $a,b\in R\setminus\{0\}$ with $a+b=3$, $1-\varpi\mid a$ and $1-\mu\varpi\mid b$. If a coefficient initially vanishes, add and subtract a common multiple of the two nonzero generators. Taking $U_j=aP_j,\ V_j=bP_j$ makes all six reductions the identity. The logarithm comparison now gives $B_j,C_j\equiv n_j\bmod P$ directly because $U_j=n_jU_0$ and $\sigma V_j=n_j\sigma V_0$. If $n_2=n_1^2$, this group passes at $P$. There are $8m$ such pairs of numerator primes and places, so one can assign a group to each. Section 3 then gives the test. [Ryan, §6.2, for the Frobenius and group decomposition](https://hexagonmath.org/pdf/2612.00096v1#page=25).


To define squaring on $\Lambda$, take the identity pair $(O,O)$ as a separate branch and consider $P_1,P_2\ne O$. Choose a positive integer $L_1$, to be fixed uniformly below. For $j=1,2$, choose a lift $X_j\in A$ of $x([L_1]P_j)$. Write $c_{j,i}\in K$ for the $m$ nonleading coefficients of its multiplication characteristic polynomial. Require the group test just constructed at $\xi_0$ and at all $\xi_0+c_{j,i}$. These are finitely many existential conditions. If $\Delta\ne0$, (2) and the height inequality for a difference give $h(c_{j,i})\le C_1|\Delta|$ for a fixed $C_1$, since $|\Delta|\ge1$. The projection of $X_j$ to the distinguished factor is a root of its characteristic polynomial. The elementary bound for roots of a monic polynomial, applied at all places, gives
$$
h(x([L_1]P_j))\ \le\ \sum_i h(c_{j,i})+\log 2\ \le\ C_2|\Delta|.
$$
Indeed at a non-archimedean place the bound for the root is the maximum of 1 and the coefficient absolute values, and at an archimedean place one may multiply that maximum by 2. The constants here are independent of $L_1$. The canonical height on $R P_0$ is a positive multiple of the Eisenstein norm. Its invariance under $\zeta$ forces $\widehat h(nP_0)=|n|^2\widehat h(P_0)$. Its difference from $\tfrac12h(x(\cdot))$ is bounded. Thus, for a fixed $C_E\ge0$,
$$
2L_1^2\widehat h(P_0)(|n_1|^2+|n_2|^2)
\le 2C_2|\Delta|+2C_E .
$$
Since $n_2\ne0$, $|\Delta|\le |n_1|^2+|n_2|^2$. Choose $L_1$ with $L_1^2\widehat h(P_0)>C_2+C_E$ to exclude $\Delta\ne0$. For the converse, choose $X_j=1\otimes x([L_1]P_j)$. Its characteristic coefficients are rational, so all required shifts can be supplied simultaneously by §3 and the preceding completeness argument. Consequently the test defines exactly $P_2=n_1^2P_0$. Polarization identifies the product $n_1n_2$ uniquely by doubling its value and comparing the three squares. Addition is the elliptic addition on $\Lambda$, and $P_0$ represents 1.

Pell equations give an existential definition of the integer subring of $R$, which is used for integer computations in §5. Every $a,b\in R$ with $a^2-2b^2=1$ belongs to $\mathbb Z^2$. The unit $a+b\sqrt2$ of $\mathbb Q(\zeta,\sqrt2)$ is a product of a sixth root of unity and a power of $1+\sqrt2$. For this classification, multiply the unit by its complex conjugate to get a totally positive unit of $\mathbb Q(\sqrt2)$, hence an even power of $1+\sqrt2$. Divide by its real square root. All conjugates of the resulting algebraic integer have absolute value 1, so it is a root of unity by Kronecker. The only possibilities are the sixth roots of unity, as seen from the three quadratic subfields and the degree and Galois group of cyclotomic fields of degree dividing four. The norm to $k$ being 1 forces an even exponent and root of unity $\pm1$. Comparing the coefficients of $1,\sqrt2$ proves the assertion about $a,b$.

A nonzero $z\in R$ is an integer exactly when there are $a,b,q,c,v,w\in R$ with
$$
a^2-2b^2=1,\quad b\ne0,\quad b=zq,\quad
c^2-2(2abv)^2=1,\quad z-v=4b^2w.
$$
In one direction the two Pell equations give $a,b,v\in\mathbb Z$ using $ab\ne0$ and $R\cap\mathbb Q=\mathbb Z$. If $z=u_0+u_1\zeta$, its norm is at least $3u_1^2/4$ and at most $b^2$, by $z\mid b$. Hence $|u_1|<4b^2$ while $4b^2\mid u_1$, so $u_1=0$. Conversely, for $z\in\mathbb Z\setminus\{0\}$, finiteness of the quotient ring gives a positive power $a+b\sqrt2$ of the unit $3+2\sqrt2$ that is 1 modulo $|z|$. Its square has first coefficient $1+4b^2$ and second coefficient $2ab$. For signed integers $k$, the second coefficient of its $k$-th power is $2abv_k$, with $v_0=0,v_1=1$ and $v_{k+1}=2(1+4b^2)v_k-v_{k-1}$. This gives $v_k\equiv k\bmod 4b^2$, and take $k=z$. The zero element is handled separately. We have now interpreted $\mathbb Z$ on the points $nP_0$, with existential operations over $K$. [Ryan, Proposition 6.3](https://hexagonmath.org/pdf/2612.00096v1#page=26).

## 5. Detecting the actual integers in $K$

Fix a rational prime $p_0>7$ splitting completely in $T$ outside the preliminary $S$, and include all places above it in the final $S$. For nonzero $U\in\Lambda$, let $A_U$ be the positive integer norm of the numerator ideal of $(\rho(U))$ in $F$. If the test of §3 passes with one group and one input $\rho(U)$ at a shift $\xi$, all $F$-primes above all $K$-primes counted by $M_S(\xi)$ divide that numerator ideal. Therefore $M_S(\xi)^4\le A_U$. The one-input tests at $\xi_0$ and $\xi_0+x$ give
$$
h(x)\le 2C(1+\log A_U)+\log 2.
$$
Take $H$ to be the least integer $H\ge1$ with $A_U\le 2^H$. Then $h(x)\le C_3H$ for a fixed constant $C_3$.

Impose the following existential conditions:
1. There are $U,W\in\Lambda\setminus\{O\}$, a shift $\xi_0$, and an internally represented integer $n$ with $|n|\le 2^H$. Each place $l\mid p_0$ of $F$ has $v_l(x(W))<0$ and $v_l(t(W))\ge c_0H$, for a fixed positive integer $c_0$ with $c_0\log p_0>C_3+2\log 2$.
2. The one-input tests using $\rho(U)$ pass at both shifts.
3. Set $W'=[n]W$ using the interpreted multiplication in $R$. All nonleading coefficients of the characteristic polynomial over $K$ of the element
$$
\eta=\bigl(t(W')-x t(W)\bigr)/t(W)^2\in F
$$
belong to $\bigcap_{w\mid p_0}\mathcal O_{K,w}$.

For the first condition, encode $U,W$ by two internal integer coordinates each, using $(a,b)\mapsto (a+b\zeta)P_0$. The relation on these coordinates, $n,H$, and the stated bounds is computable by exact number-field arithmetic, since the field data, curve, $P_0$, and local primes are fixed. The Davis–Putnam–Robinson–Matiyasevich theorem makes this relation existential in the interpreted integers, including signed coordinates. For the third condition, use the existential definition of the indicated finite intersection of valuation rings by reduced traces from two quaternion algebras split at real places. The algebras can be chosen with common finite ramification exactly at the places over $p_0$. If their number is even, use the same ramification set twice. If their number is odd, append a different auxiliary place to each set. This follows from Albert–Brauer–Hasse–Noether and Daans's definition. At a place $w\mid p_0$, the characteristic polynomial splits into the four local components of $\eta$. Integrality of the coefficients is equivalent to integrality in every component, using the monic equation and the integrally closed valuation ring for the forward direction. [Daans, Theorem 5.1 and Lemma 5.2](https://arxiv.org/pdf/1812.04372v5).

For soundness, the first condition puts $W$ inside all the indicated formal groups. The formal group endomorphism $[n]$ has integral coefficients and linear term $nt$. It follows that $(t(W')-n t(W))/t(W)^2$ is integral there, including $n=0$ with $t(O)=0$. Subtracting the condition on $\eta$ gives $v_w(x-n)\ge c_0H$ at all $w\mid p_0$. If $x-n\ne0$, the split fibre contributes $c_0H\log p_0$ to $h((x-n)^{-1})$. But
$$
h(x-n)\le h(x)+h(n)+\log 2\le (C_3+2\log 2)H,
$$
a contradiction. Hence $x=n$. For completeness at an actual integer $x=n$, first obtain the two rational shifts for offsets $\{0,n\}$. Choose a nonzero $U\in\Lambda$ reducing to the identity at all the $F$-places above the finitely many numerator primes, and sufficiently deep in the formal groups above $p_0$ to ensure $2^H\ge|n|$. The preimages of these finitely many local open subgroups have finite index in the infinite group $\Lambda$, and the depth yields arbitrarily large $A_U$. The one-input tests now pass. Choose a nonzero $W$ sufficiently deep at every $l\mid p_0$, again by finite index, and use $W'=[n]W$. The integral formal group expansion proves the last condition. This proves native integer recognition with $K$-parameters.

## 6. Integer coefficients and scope

For parameter elimination, write every $K$-parameter as a rational polynomial in a primitive element $\theta$ of $K/\mathbb Q$. Replace $\theta$ by an existential root of its minimal polynomial in $K$. Every such root induces a $\mathbb Q$-automorphism of $K$, even when $K/\mathbb Q$ is non-Galois, since its degree equals $[K: \mathbb Q]$. These automorphisms preserve $\mathbb Z$ pointwise, so the formula still defines exactly $\mathbb Z$.

All algebras in the formula are represented in a finite basis. Replace inequalities by inverse variables and clear rational-number denominators. Combine a conjunction $f=g=0$ by $f^2-sg^2=0$ with $s$ as in §2. Since $s$ is a nonsquare in $K$, this is equivalent over any signature. Nest this construction for longer conjunctions and use products for disjunctions. This gives a single integer-coefficient defining polynomial. Substitution into integer Diophantine equations proves hardness. Enumerating rational coordinates in a basis of $K/\mathbb Q$ proves recursive enumerability. No effective value for the constant in (1) is needed for this fixed-field theorem, because a fixed choice of sufficiently large integer constants yields one finite reduction.

The unconditional arbitrary-signature question remains open. The proof constructs its rank-one curve directly over $F$. The sole unproved input is (1), obtained above from $abc(K)$. Faltings's theorem, applied to the quadratic twists of $Y^2=G(X)$ for a fixed finite support, gives finitely many shifts. The proof needs quantitative height control as the support varies, both in (2) and when isolating $x=n$ at a fixed split prime. Verification is by the mathematical argument and its cited inputs.

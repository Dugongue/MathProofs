# Nonreducedness of the Grothendieck ring of varieties in every positive characteristic

**Theorem.** For each prime $p$ there is a sequence $x_i\in K_0(\mathrm{Var}_{\mathbb F_p})$ of nilpotents such that over **every** field $k$ of characteristic $p$ their images are nonzero in
$$
R_k=K_0(\mathrm{Var}_k),\qquad M_k=R_k[\mathbb L^{-1}],\qquad \widehat M_k
$$
where $\mathbb L$ denotes the affine line and the completion is for the dimension filtration. In fact in the completion no finite relation
$$
\sum_i f_i(\mathbb L)x_i=0,\qquad f_i\in\mathbb Z((t^{-1})),
$$
is possible unless every coefficient series is divisible by two. This last assertion concerns relations equal to zero integrally. It makes no assertion about independence after reducing the target modulo two.

We use ordinary elliptic curves. This gives a positive characteristic counterpart to the nonreducedness theorem of [Ganz in characteristic zero](https://hexagonmath.org/pdf/2612.01162v1). It leaves open the specific supersingular comparison in Question 12.4 there. The two-prime permutation lattice argument and the use of transfer with ideal-class tests come from [Ganz, Square-Zero Classes of Infinite Order in the Dimension Completion of the Grothendieck Ring of Varieties](https://hexagonmath.org/pdf/2612.05881v1), Sections 3–4 and 9–12. We give the relation needed here directly. The arithmetic issue is to keep a nonprincipal class after inverting the characteristic and after transfer to the prime field. The geometric test uses numerical correspondences in place of Hodge lattices.

## 1. A ramified class surviving inversion of the characteristic

Choose distinct odd primes $\ell,m$ away from $p$ with $m>4$ and $p$ a square modulo both, by splitting in $\mathbb Q(\sqrt p)$. For a sufficiently large odd $n$ choose a bounded positive odd integer $a$ prime to $p$ such that
$$
\Delta=a^2-4p^n<0,\qquad v_\ell(\Delta)=v_m(\Delta)=1.
$$
Indeed choose square roots of $4p^n$ modulo the primes, avoiding the unique roots lifting those choices modulo the squares. The Chinese remainder theorem gives a bound independent of $n$ by taking a representative modulo $2p\ell^2m^2$.

Write $K=\mathbb Q(\sqrt\Delta)$, $\mathcal O=\mathcal O_K$, $\pi=(a+\sqrt\Delta)/2$. The discriminant of $K$ is odd and divisible by $\ell m$. The prime ideal $I$ over $\ell$ has class of order two. Its square is principal and a generator for $I$ would have norm $\ell$, impossible since every nonrational integer in $K$ has norm at least $|\operatorname{disc}K|/4>\ell$ and rational integers have square norm.

The ideals of $\pi,\bar\pi$ are coprime by the trace and norm. Thus $p$ splits and $(\pi)=\mathfrak p^n$ for one prime over $p$. Both primes over $p$ have classes of odd order. Consequently
$$
[I]\ne0\quad\text{in }\operatorname{Pic}(\mathcal O[1/p]).
$$
We can obtain infinitely many different $K$ by avoiding all previously ramified primes in the choice of $\ell$.

By [Waterhouse, Theorems 4.1 and 4.2](https://archive.numdam.org/item/10.24033/asens.1183.pdf#page=17) there is an ordinary elliptic curve $E/\mathbb F_{p^n}$ with Frobenius $\pi$ and endomorphism ring $\mathcal O$. All geometric endomorphisms are defined there. We use the identification of the endomorphism field sending Frobenius to the chosen root.

## 2. Two torsion planes over an odd extension

There are two distinct odd rational primes $q,r$ away from $p$ with degree-one primes $\mathfrak q,\mathfrak r$ of $K$ above them such that each chosen ideal has class $[I]$, the rational prime is three modulo four, and $\pi$ is a square in its residue field.

Indeed $K(i)$ and $K(\sqrt\pi)$ are independent quadratic extensions whose compositum meets the Hilbert class field trivially. For odd $p$ the latter quadratic extension and the product quadratic extension ramify at $\mathfrak p$ by odd valuation, whereas $K(i)$ ramifies at two because $K$ has odd discriminant. For $p=2$ the two dyadic completions of $K$ are $\mathbb Q_2$. The field $K(i)$ ramifies at both. The square class of $\pi$ has odd valuation at just one of these primes, so both $\pi$ and $-\pi$ give ramification there, and neither has the class of $-1$. This proves the assertion in either case. Prescribe the ideal class in the Hilbert class field, nontrivial action on $i$ and trivial action on $\sqrt\pi$. Chebotarev supplies infinitely many such primes of $K$ of degree one since primes of higher degree have density zero. Omit the finitely many ramified rational primes.

On $E[\mathfrak q]$ the Frobenius acts by the residue of $\pi$ in $\mathbb F_q^\times$, of odd order since it is a square and $q\equiv3\bmod4$. The same holds for $\mathfrak r$. Each kernel is a line over its residue field. Indeed at a split prime away from the characteristic the two idempotents act on the Tate module with rank one each, by faithfulness of the endomorphism action and total rank two. Hence both kernels become constant over a common finite extension $F/\mathbb F_p$ of **odd** degree $N$.

Over $F$ put
$$
E_J=J\otimes_{\mathcal O}E,\qquad A=E^2,\qquad B=E\times E_I,\qquad z=[A]-[B].
$$
Here the tensor construction applies a projective module idempotent to a power of $E$. It preserves direct sums as products and $\operatorname{Hom}(E,E_J)=J$ by taking the same summand. The inclusion $\mathcal O\subset\mathfrak q^{-1}$ induces the quotient by $E[\mathfrak q]$. In fact identifying $E_{\mathfrak q^{-1}}$ with $\operatorname{Hom}_{\mathcal O}(\mathfrak q,E)$, the map sends $x$ to $(u\mapsto ux)$, with that kernel. It is a nonzero map of elliptic curves.

The constant group $D_q=E[\mathfrak q]^2$ acts by translations on $A$. Every line quotient is isomorphic to $B$ since $\mathrm{SL}_2(\mathbb Z)$ acts transitively on lines modulo $q$ and $[\mathfrak q^{-1}]=[I]$. The full quotient is isomorphic to $A$ by the Steinitz classification and $[I]^2=1$ in multiplicative notation. Consequently
$$
b_q(A)=[A]-\sum_{|H|=q}[A/H]+q[A/D_q]=(q+1)z.
$$
We have the same formula at $r$. Also $[B]^2=[A]^2$ by Steinitz, whence $z^2=2[A]z$.

## 3. A monic annihilator and transfer

We prove $P(\mathbb L)b_q(A)b_r(A)=0$ for a monic integral polynomial $P$. For $s=q,r$ set
$$
X_s=D_s\sqcup s\{*\},\qquad Y_s=\coprod_{|H|=s}D_s/H.
$$
There is an integral equivariant map $f\colon \mathbb Z[X_q]\to\mathbb Z[Y_q]$ invertible after inverting $q$. Send each regular basis vector to the sum of its quotient images and the fixed vectors to constant vectors in the first $q$ quotient summands. To see the assertion let $e_H$ denote subgroup averaging with $q$ inverted. The $e_H-e_{D_q}$ for the lines are orthogonal idempotents summing to $1-e_{D_q}$ by counting elements. Their images map isomorphically to the respective augmentation kernels by averaging lifts. On constants the regular constant vector maps to $q$ times the sum of all quotient constant vectors, completing the basis. Use the analogous $g$ for $r$.

For $G=D_q\times D_r$ take the two $G$-sets
$$
S=(X_q\times X_r)\sqcup(Y_q\times Y_r),\qquad
T=(X_q\times Y_r)\sqcup(Y_q\times X_r).
$$
Their integral permutation lattices are isomorphic. Indeed take integral $f'=q^a f^{-1}$ and $g'=r^b g^{-1}$ and integers $u,v$ with $uq^a+vr^b=1$. With identity tensor factors implicit, inverse matrices are
$$
\begin{pmatrix} g&uf'\\ f&-vg'\end{pmatrix},
\qquad
\begin{pmatrix}vg'&uf'\\ f&-g\end{pmatrix}.
$$

In the Burnside ring $B(G)$ let $D=S-T$. All proper subgroup marks of $D$ vanish. Every subgroup splits into its two primary parts and on any proper subgroup of $D_s$ the sets $X_s,Y_s$ agree by orbit counts. The full mark is $qr$.

For a permutation set $W$ the torus with coordinates indexed by $W$, twisted by the $G$-torsor $A\times A\to (A\times A)/G$ using the two translation actions, has total class obtained by applying
$$
[G/H]t^j\longmapsto [(A\times A)/H]\mathbb L^j
$$
additively to a polynomial $P_W(t)\in B(G)[t]$. Its $J$-mark is $\prod_O(t^{|O|}-1)$ over $J$-orbits on $W$. Indeed start with the full affine bundle and subtract strata with proper supports. For a support with stabilizer $H$ the corresponding orbit of strata is the torus for that support over $(A\times A)/H$. Recursion subtracts its polynomial induced up from $H$. On marks this sums over invariant supports, which are exactly unions of orbits, proving the formula by expansion. This uses only descent of vector bundles and locally closed strata, valid in the present characteristic.

The tori for $S,T$ are isomorphic by the integral lattice isomorphism. In $P_T-P_S$ every coefficient has only the full mark possibly nonzero. Such an element is rationally proportional to $D$ by triangularity of the mark matrix. It is integrally proportional since $D$ has coefficient one on the regular orbit. Writing $d=|S|=|T|$, the coefficient of $t^{d-1}$ is $D$ by counting singleton orbits at every mark, and the leading terms cancel. Thus $P_T-P_S=P(t)D$ with $P$ monic. Evaluating gives the claimed annihilator since $D$ evaluates to $b_q(A)b_r(A)$.

Write $(q+1)(r+1)=2^h c$ with $c$ odd. We obtain
$$
2^h cP(\mathbb L) z^2=0,\qquad y=cP(\mathbb L)z,\qquad y^{h+2}=0,
$$
using $z^{h+2}=2^h[A]^h z^2$. Set $x=\operatorname{Tr}_{F/\mathbb F_p} y$ by composing structure maps. This additive transfer satisfies the projection formula by fibre products. Its restriction to $F$ is the sum of $N$ conjugates of $y$, hence has power $N(h+1)+1$ zero by the pigeonhole principle. Since $x^j=\operatorname{Tr}(y(\operatorname{res}x)^{j-1})$, the class $x$ is nilpotent over the prime field.

## 4. A continuous ideal-class test

It suffices to detect the images over an arbitrary algebraically closed field $k$ of characteristic $p$. We give details of the motivic input since both integral coefficients away from $p$ and continuity are important.

Use geometric motives over $k$ with coefficients $\Lambda=\mathbb Z[1/p]$ and write $L=\Lambda(1)[2]$. By [Bondarko, Proposition 3.1.3 and Section 3.5](https://arxiv.org/pdf/1002.2651) the Grothendieck group of geometric motives identifies via inclusion with the split Grothendieck group of Chow motives with these coefficients, likewise for effective motives. For a smooth pure $d$-dimensional variety take
$$
[U]\longmapsto [M(U)^\vee L^d].
$$
Here products denote tensor products. This rule is additive for cutting out a smooth closed subvariety of pure codimension $c$ by dualizing the Gysin triangle, whose third term is $M(Z)L^c$. Smooth stratification extends it to a ring map. Indeed smooth refinements can be made by removing smooth closed pieces successively, stratifying the boundary first, and common refinements give independence. Products use the tensor formula and smooth projective varieties give their own motives by duality. The affine line maps to $L$.

Write $H=h_1(E)$ in the covariant convention, and $\mathcal O'=\mathcal O[1/p]$. For a Chow motive $C$ define
$$
d_j(C)=\left[\det_{\mathcal O'}\operatorname{Hom}_{\rm num}(H L^j,C)\right]\in\operatorname{Pic}(\mathcal O').
$$
Numerical morphisms here mean the quotient by the radical of the trace pairing with reverse correspondences, over $\Lambda$. Precomposition gives the module structure. The quotient is torsion-free over $\Lambda$ and finite. Indeed every finite matrix of pairings has rational rank bounded by the dimensions of the corresponding spaces of linear maps in a fixed auxiliary adic realization away from $p$, by compatibility with categorical traces. A maximal nonsingular minor then supplies finitely many reverse tests embedding the quotient in a finite free $\Lambda$-module. It is torsion-free also over $\mathcal O'$ since every nonzero element divides a nonzero rational integer up to a unit. Hence it is projective over this Dedekind ring. Determinant class is additive on direct sums, with value zero for the zero module.

Only degree $1+2j$ of the graded homological realization of $C$ can contribute, since otherwise the pairing vanishes by realization. Thus $D_E(C)=\sum_j d_j(C)t^j$ has finite support on each Chow motive. It shifts by $t$ under $L$. Moreover for a smooth $U$ of dimension $d$, the class of $M(U)$ is a finite signed sum of effective Chow classes by the effective assertion above. Their realizations have nonnegative homological degrees. Dualizing and multiplying by $L^d$ gives only degrees at most $2d$, so the series has degree at most $d-1$. By stratification and the shift rule the same estimate holds with virtual dimension in the localization. This proves the additive test extends continuously to
$$
D_E\colon \widehat M_k\longrightarrow\operatorname{Pic}(\mathcal O')((t^{-1})).
$$
In particular the test commutes with multiplication by Laurent series in the affine line, interpreted on the right by scalar shifts.

## 5. Nonvanishing

For elliptic curves the numerical Hom between their degree-one motives is their ordinary Hom tensored with $\Lambda$. Indeed the degree-one projectors on the two sides of a divisor correspondence on a product of curves retain the normalized line bundle trivial on the two axes. These are the homomorphisms into the dual elliptic curve, identified via its principal polarization. Numerical quotient loses none of them, since a nonzero homomorphism pairs with its dual isogeny to give a nonzero trace on degree one. This also identifies the precomposition action.

By the splitting $h(E_J)=1\oplus h_1(E_J)\oplus L$, the degree-one terms of $A$ and $B$ give modules $\mathcal O'\oplus\mathcal O'$ and $\mathcal O'\oplus I[1/p]$, respectively. The degree-three terms give the same modules after shifting once. All other degrees are even. Consequently
$$
D_E(z)=-(1+t)[I].
$$
Each Frobenius conjugate has the same value since relative Frobenius is an isogeny of $p$-power degree, invertible on degree-one motives with these coefficients by the dual isogeny. After extension to $k$ the transfer splits into its $N$ conjugates. Therefore
$$
D_E(x)=-NcP(t)(1+t)[I]\ne0.
$$
Both $N,c$ are odd, $P$ is monic and $[I]$ has order two.

Repeat with distinct quadratic fields as above. The test for one field vanishes on every other example since elliptic curves with different geometric endomorphism algebras cannot be isogenous, and only degrees one and three before Tate shifts can contribute. Endomorphisms and homomorphisms are unchanged on extension of algebraically closed fields by rigidity. Applying each test separately to a relation gives the assertion on coefficients, since a nonzero Laurent series over $\mathbb F_2$ remains nonzero after multiplication by the monic polynomial $P(t)(1+t)$. Finally base extension preserves the dimension filtration, so detection after extending to an algebraic closure proves the result over every ground field of the indicated characteristic.

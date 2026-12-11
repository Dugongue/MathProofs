# Diamond's certificate criterion: uniformity, arithmetic placement and complexity

Status: informal, not independently audited.

## 0. Setting, inputs and conventions

Coordinates $Z=(X_0,X_1,X_2,Y_0,Y_1,Y_2)$, involution $\tau(X,Y)=(X,-Y)$. $S=\mathbb{Q}[Z]$, $S_d^{\pm}$ the $Y$-even/odd forms of degree $d$. The even sextics form an affine space $\mathbb{A}^{236}$ with coordinates $c=(c_m)$; $F_c=\sum_m c_m Z^m$ is the universal even sextic. $B\subset\mathbb{A}^{236}$ is the open set where $V(F_c)\subset\mathbb{P}^5$ is smooth; it is irreducible and defined over $\mathbb{Q}$. For $F\in B(\mathbb{C})$ put $X_F=V(F)$ and $H_F=H^4(X_F,\mathbb{Q})^{\tau}$.

**Certificate** (hodge.computer, Chapter 1, after Diamond, arXiv 2603.29157). For $q\ge1$ and $A$ homogeneous of degree $6q$, a certificate for $(F,q,A)$ is $v=N/D$ with $D$ homogeneous, $F\nmid D$, $\deg N_i=\deg D+6q-5$, such that
$$E(F,A;D,N):=A D^2-qD\,N(F)+F\bigl(D\,\mathrm{div}N-N(D)\bigr)=F^{q+1}Q$$
for a polynomial $Q$ (their §5.7 polynomial criterion). Its **degree** is $\deg D$.

**Cited inputs (theirs; not re-proved here).**
- (I1) *Diamond's equivalence, pointwise* (their Chapter 1: sufficiency from the key equation, converse from the prescribed-support theorem). For each $F\in B(\mathbb{C})$: $H_F\subset N^1H^4(X_F)$ iff $(F,2,A)$ has a certificate for every $Y$-odd monomial $A$ of degree 12.
- (I2) *Coefficient descent* (Chapter 1). If $F,A$ are defined over a field $k\subset\mathbb{C}$ and a complex certificate exists, one exists over $k$, with denominator the norm of the original one (degree multiplied by the field degree).
- (I3) *Specialization* (Chapter 1, Specialization theorem and Corollary). A certificate for $(F_c,q,A)$ over $\mathbb{Q}(B)=\mathbb{Q}(c)$ specializes to a certificate at every $c\in B(\mathbb{C})$; a certificate at one complex point lying on no proper $\mathbb{Q}$-closed subset yields one over $\mathbb{Q}(c)$.
- (I4) *Generic support criterion* (their §4.4). A certificate at the geometric generic point for one $q=1$ target with nonzero class gives divisor support for all of $H$ there. Its proof contains a finite exponent computation at the Fermat sextic.
- (I5) *Homogeneous strictification* (their §5.3). A certificate of degree $e$ yields a strict one ($q\,dF(v)=A$, $\mathrm{div}\,v=0$) with denominator $\Delta^q$, $\Delta=\mathrm{Res}_x(F,D)$, of degree $6qe$.

The **anchor target** is $A_\star=X_0X_1X_2Y_0Y_1Y_2$ ($q=1$). It is $Y$-odd and has all exponents $\le4$, so it is nonzero in the Fermat Jacobian ring (their §4.4). Nonvanishing in $R_F=S/J(F)$ is the open condition $A_\star\notin J(F)_6$, so $[A_\star]\neq0$ on a dense open subset of $B$. Its residue is a nonzero invariant $(3,1)$ class there.

For $q\in\{1,2\}$, a target $A$ and $e\ge0$ put
$$\Sigma^{q}_{e}(A)=\{F\in B(\mathbb{C}) : (F,q,A)\text{ has a certificate of degree}\le e\},\qquad \Sigma_e=\bigcap_{A}\Sigma^2_e(A),$$
where the intersection runs over the finitely many $Y$-odd monomials of degree 12.

A point $F_0\in B(\mathbb{C})$ is **$\mathbb{Q}$-generic** if it lies on no proper closed subset of $B$ defined over $\mathbb{Q}$, which is the same as being $\overline{\mathbb{Q}}$-generic and means its 236 coordinates are algebraically independent up to the scaling convention. A very general point is $\mathbb{Q}$-generic.

---

## 1. Constructibility

**Theorem 1 (constructibility and monotonicity). PROVED.**
(a) $\Sigma^q_e(A)$ is a constructible subset of $B$, defined over $\mathbb{Q}(A)$ (over $\mathbb{Q}$ for monomial $A$).
(b) $\Sigma^q_e(A)\subseteq\Sigma^q_{e+1}(A)$.
(c) $\Sigma^1_e(A)\subseteq\Sigma^2_e(AF)$, and $\Sigma^q_e(A_1)\cap\Sigma^q_{e'}(A_2)\subseteq\Sigma^q_{e+e'}(A_1+A_2)$.

*Proof.* (a) Fix $e$. Let $\mathcal{I}_e\subset B\times\mathbb{A}^{M}$ be the set of $(F,D,N,Q)$ with $D\in S_e$, $N\in S_{e+6q-5}^{6}$, $Q\in S_{2e-6}$ such that $E(F,A;D,N)=F^{q+1}Q$ coefficientwise and $D\notin F\cdot S_{e-6}$. The identity is a system of polynomial equations over $\mathbb{Q}(A)$ in all coordinates. The condition $D\in F\cdot S_{e-6}$ says that the matrix $[F\cdot(\text{basis of }S_{e-6})\mid D]$ has rank at most $\dim S_{e-6}$. That is closed, since for $F\neq0$ multiplication by $F$ is injective, so its complement is open. So $\mathcal{I}_e$ is locally closed and defined over $\mathbb{Q}(A)$. Clearing the denominator $D$ is harmless: $D$ is a unit in $\mathbb{C}[Z]_{(F)}$ ($F$ is irreducible, being smooth of degree 6 in $\ge 3$ variables), so the local divisibility is equivalent to polynomial divisibility of $E$ by $F^{q+1}$. Degree $<e$ is covered by (b). By Chevalley's theorem the projection $\Sigma^q_e(A)=\mathrm{pr}_B(\mathcal{I}_e)$ is constructible, and it is defined over the same field.
(b) Replace $(D,N)$ by $(\ell D,\ell N)$ for a linear form $\ell$. $F$ is irreducible of degree 6, so $F\nmid\ell D$. The rational field $v$ is unchanged.
(c) If $v$ serves $(F,1,A)$, then $w=Fv$ has components of degree $\deg v_i+6$, and $AF-2w(F)+F\,\mathrm{div}\,w=F\,(A-v(F)+F\,\mathrm{div}\,v)\in F^{3}\mathcal{R}_F$, with the same denominator. The second inclusion is their combination rule, with denominator $D_1D_2$. $\square$

**Remark 1.1 (not closed in general).** For fixed $D$ the condition is "a vector lies in the image of a linear map depending on $(F,D)$". That condition is constructible but not closed when the rank drops. So we do not claim the analogue of closedness from Theorem B of our earlier note *HodgeSandwichAndUniformWitnessReductions*. That closedness was proved through flatness of cycle classes on Hilbert schemes. Constructibility is enough for everything below, because $B$ is irreducible.

**Lemma 1.2.** Let $\Sigma\subseteq B$ be constructible and defined over $\mathbb{Q}$. (i) If $\Sigma$ is Zariski dense, it contains a dense open subset defined over $\mathbb{Q}$. (ii) If $\Sigma$ contains one $\mathbb{Q}$-generic point, it is Zariski dense.

*Proof.* Write $\Sigma=\bigcup_i (Z_i\cap U_i)$ with $Z_i$ irreducible closed, $U_i$ open, all over $\mathbb{Q}$ (Chevalley over $\mathbb{Q}$). (i) Density forces some $Z_i=B$, and then $U_i\subseteq\Sigma$. (ii) A $\mathbb{Q}$-generic point in $Z_i$ forces $Z_i=B$, and $U_i$ is nonempty. $\square$

---

## 2. Uniformity theorem and a zero–one law

**Theorem 2 (uniformity). PROVED modulo (I1)–(I4).** The following are equivalent.
1. $H_F\subset N^1H^4(X_F)$ for **every** smooth even sextic $F$.
2. $H_{F_0}\subset N^1H^4(X_{F_0})$ for **one** $\mathbb{Q}$-generic (for example very general) $F_0$.
3. There is $e$ with $\Sigma_e=B$: one degree bound serves every $q=2$ target on every smooth even sextic.
4. There are $e$ and a Zariski-dense set $T\subseteq B$ such that every $F\in T$ has a certificate of degree $\le e$ for the single anchor target $(1,A_\star)$.
5. The set $\bigcup_e\Sigma^1_e(A_\star)$ has positive Lebesgue measure, or is non-meagre, in $B(\mathbb{C})$.
6. *(Universal witness.)* There are polynomials $D\in\mathbb{Q}[c][Z]$ and $N_0,\dots,N_5\in\mathbb{Q}[c][Z]$, homogeneous in $Z$, with $D\not\equiv0 \bmod F_c$ in $\mathbb{Q}(c)[Z]$ and $F_c^{2}\mid E(F_c,A_\star;D,N)$ in $\mathbb{Q}[c][Z]$.
7. Item 6 holds for every $Y$-odd monomial of degree 12 with $q=2$, with $F_c^3$ in place of $F_c^2$.

*Proof.*
(1⇒2) Trivial.

(2⇒7) By (I1) at $F_0$, each of the finitely many targets $A$ has a complex certificate at $F_0$. By (I3) (last clause) each then has a certificate over $\mathbb{Q}(c)$. Clear the denominators that lie in $\mathbb{Q}[c]$ by multiplying $D$ and $N$ by a common polynomial in $c$ alone. Such a factor is a unit for coprimality with $F_c$ in $\mathbb{Q}(c)[Z]$. $E$ scales by its square. Since $F_c$ has content 1 in $\mathbb{Q}[c]$, Gauss's lemma makes the quotient polynomial.

(7⇒1) By (I3), the certificates specialize to every smooth member, for every target. Then (I1) applies at every $F$.

(1⇒3) For each target $A$, $B(\mathbb{C})=\bigcup_e\Sigma^2_e(A)$ by (I1), and the union is increasing by Theorem 1(b). So $B(\mathbb{C})=\bigcup_e\Sigma_e$, an increasing union of constructible sets. Claim: some $\Sigma_e$ equals $B$. Run noetherian induction on closed subsets $Y\subseteq B$, using: *if an irreducible complex variety $Y$ is a countable increasing union of constructible sets $\Sigma_e\cap Y$, some $\Sigma_e\cap Y$ contains a dense open subset of $Y$.* Otherwise each $\Sigma_e\cap Y$ lies in a proper closed subset, and $Y(\mathbb{C})$ would be a countable union of nowhere dense closed sets, contradicting Baire's theorem. Apply this to $Y=B$ to get $U_0\subseteq\Sigma_{e_0}$. Apply it to each irreducible component of $B\setminus U_0$, and so on. The process stops after finitely many steps by noetherianity. Take $e$ to be the largest $e_i$ that occurs.

(3⇒1) Immediate from (I1).

(2⇒6) As in (2⇒7), but for the anchor target. By (I1) and (I4), or directly by the prescribed-support theorem, divisor support of $H_{F_0}$ gives a $q=1$ certificate for $A_\star$ at $F_0$. Then (I3) gives one over $\mathbb{Q}(c)$, and we clear denominators.

(6⇒4) Let $T$ be the dense open set where $D(c,\cdot)\not\equiv0\bmod F_c$. That is an open condition (Theorem 1(a)), and it is nonempty because it holds over $\mathbb{Q}(c)$. On $T$ the universal witness specializes to certificates of $Z$-degree $\deg_ZD$.

(4⇒6) $\Sigma^1_e(A_\star)\supseteq T$ is constructible over $\mathbb{Q}$ and dense. By Lemma 1.2(i) it contains a dense open $\mathbb{Q}$-set $U$, so it contains a $\mathbb{Q}$-generic point. Apply (I3), last clause, and clear denominators as above.

(6⇒2) A certificate over $\mathbb{Q}(c)$ for the anchor target is a certificate at the geometric generic point for a nonzero $q=1$ target. By (I4) the whole of $H$ is divisor-supported at the geometric generic point. Transport to the complex point $F_0$ by an embedding $\overline{\mathbb{Q}(c)}\hookrightarrow\mathbb{C}$ sending $c\mapsto F_0$. Divisor support of all of $H$ is an algebraic statement, so it is invariant under abstract field isomorphisms: $H\otimes\mathbb{C}=H^4_{dR}(X)^{\tau}$, and $\ker(H^4\to H^4(X\setminus Z))$ is defined over $\mathbb{Q}$ in Betti cohomology, with complexification the algebraic de Rham kernel.

(4⇔5) (5⇒4): a countable union of proper subvarieties is null and meagre. So some $\Sigma^1_e(A_\star)$ is not contained in a proper closed subset, hence is dense. (4⇒5): by (4⇒6⇒4), $\Sigma^1_{e'}(A_\star)$ contains a dense open subset, which has positive measure and is non-meagre. $\square$

**Corollary 2.1 (zero–one law). PROVED modulo (I1)–(I4).** Exactly one of the following holds.
- (Uniform) Every smooth even sextic has $q=2$ certificates for all targets, all of degree $\le e$ for one $e$.
- (Rigid failure) For every $e$ and every target $A$ whose class is generically nonzero, the certificate locus $\Sigma^q_e(A)$ lies in a proper closed subvariety defined over $\mathbb{Q}$. Then the set of sextics on which even the single anchor class is divisor-supported is a countable union of proper subvarieties, so it is null and meagre. In particular the minimal certificate degree is unbounded on every Zariski-dense set of sextics where certificates exist.

For a general target $A$ with $[A]\neq0$ generically and $q=1$, the same proof works with $A$ in place of $A_\star$. For $q=2$ it works if the class of $A\Omega/F^3$ is generically nonzero: a sub-variation containing a nonzero class has nonzero $(3,1)$ part or is of type $(2,2)$, and their sector argument kills the second option.

**Corollary 2.2 (uniform bounds on proved families). PROVED modulo the cited support theorems.** Let $P\subseteq B$ be an irreducible locally closed family on which hodge.computer proves $H_F\subset N^1$ for every member (their table in §4.1: quadratic nets, two-reflection, cyclic-six, additive 4+2, block-sign 3+3, paired-sign exchange, polarized split). Then there is $e_P$ with $P\subseteq\Sigma_{e_P}$. *Proof.* Run the noetherian–Baire argument of (1⇒3) inside $P$. $\square$ The bound is ineffective in general. An explicit construction on $P$ gives an explicit one.

**Remark 2.3 (relation to our earlier Theorem C).** Our Weil-class Theorem C made generic HC equivalent to a uniform witness bound on a dense set of CM points. Here the analogue is stronger in two respects. (i) The very general case already implies every smooth member, by their specialization theorem (I3). For HC on Weil classes we had only the bounded locus. (ii) One target suffices, because of their irreducibility criterion (I4). There is no Hodge-class identification step: $H$ is cut out by $\tau$.

---

## 3. Arithmetic placement

**Theorem 3. PROVED modulo (I1)–(I4).**
(a) *Per instance.* For $F$ with coefficients in a number field $K$ (given exactly), "$H_F\subset N^1$" is $\Sigma^0_1$. Search over certificates with coefficients in $K$, one per $q=2$ monomial target, and check the polynomial identity, legality and degrees exactly. Completeness of the search is (I2). Its negation is $\Pi^0_1$. Decidability per instance is not known unconditionally. If item 1 of Theorem 2 holds, the problem is trivially decidable (always "yes"), and with a known $e$ each instance is a finite computation.
(b) *Family.* "Every smooth even sextic satisfies GHC for $H$" (equivalently the very general one) is $\Sigma^0_1$: search for a universal witness (Theorem 2, item 6) and check one polynomial identity in $\mathbb{Q}[c][Z]$ plus $D\not\equiv0\bmod F_c$, which is linear algebra over $\mathbb{Q}(c)$. Consequently, if the family statement is true it is provable in $\mathrm{I}\Sigma_1$, and it cannot be independent of ZFC unless it is false.
(c) *Fixed degree.* For fixed $e$, "$\Sigma^1_e(A_\star)$ is dense" and "$\Sigma_e=B$" are decidable. The first is the consistency of the polynomial system defining $\mathcal{I}_e$ (with a Rabinowitsch variable for legality) over $\overline{\mathbb{Q}(c)}$: $1\notin$ the ideal over $\mathbb{Q}(c)$, one Gröbner computation over the rational function field in 236 variables. The second is a $\forall\exists$ sentence of $\mathrm{ACF}_0$, decided by quantifier elimination.
(d) *Transcendental instances.* For $F\in B(\mathbb{C})$, by (I2) certificate existence depends only on the $\mathbb{Q}$-isomorphism type of the coefficient field, that is, on the prime ideal of algebraic relations among the coefficients. For $\mathbb{Q}$-generic $F$ it is the family statement (b).

*Proof.* (a) and (b) are as stated. The check in (b) is effective because $\mathbb{Q}[c][Z]$ arithmetic is exact. For (b) the equivalence with item 1 is Theorem 2 (1⇔6). $\Sigma^0_1$-completeness of $\mathrm{I}\Sigma_1$ gives provability. (c) Nullstellensatz over $\overline{\mathbb{Q}(c)}$, and decidability of $\mathrm{ACF}_0$ (Tarski–Chevalley). (d) is (I2) applied to an isomorphism of coefficient fields. $\square$

**Contrast.** In our earlier logic layer for the Hodge conjecture the per-instance statement is $\Pi^0_2$ (for all Hodge classes there is a cycle), because identifying Hodge classes is itself $\Pi^0_1$. In Diamond's setting the target space is given explicitly by the involution, which drops the per-instance statement to $\Sigma^0_1$. This is the logical reason the programme can be certificate-driven. The open problem is the absence of a uniform bound, not verification.

**Remark 3.1 (asymmetry).** The family statement is verifiable if true: a finite universal witness exists. Its failure can never be shown by finite search, since failure is $\Pi^0_1$ with no finite witness. Proving failure would need a structural argument showing $\Sigma^1_e(A_\star)$ is nowhere dense for every $e$.

---

## 4. No finite computation at algebraic points suffices

**Proposition 4.1 (pointwise barrier). PROVED.**
(a) No $F\in B(\overline{\mathbb{Q}})$ is $\mathbb{Q}$-generic. For every such $F$ and every $e$ there is a proper closed $\mathbb{Q}$-subset containing $F$. So certificates at countably many explicit algebraic sextics are consistent, by the formal properties of Theorem 1 alone, with the rigid-failure alternative of Corollary 2.1, whatever their degrees.
(b) The locus where hodge.computer proves support is contained in a finite union of proper closed subvarieties of $\mathbb{P}^{235}$ of dimension $\le127$ (their §4.1 table; the largest is the quadratic-net family). In particular it is not Zariski dense, so it cannot supply hypothesis 4 of Theorem 2 whatever the degrees. The about 85 catalogued instances are algebraic points and fall under (a).

*Proof.* (a) An algebraic point lies on the zero set of its minimal polynomials, a proper closed $\mathbb{Q}$-set. The constructible sets $\Sigma_e$ can contain any countable set of algebraic points while staying nowhere dense: take finite unions of their Galois orbits. (b) is their table. $\square$

So what a proof of the general case must add is one of: (i) a construction producing certificates of bounded degree on a Zariski-dense set, for example a dense countable union of families with one degree bound; (ii) a universal algebraic witness over $\mathbb{Q}(c)$, or over a finite extension (equivalent, by trace descent (I2)); (iii) a deformation mechanism (Section 5).

**Remark 4.2 (Hodge loci).** The natural dense countable unions are Hodge loci of $H$. $H$ has level 2 (types $(3,1),(2,2),(1,3)$), the range where Noether–Lefschetz-type loci can be dense. By Green's criterion, density follows from one pair $(F,\lambda)$ with $\lambda\in H^{2,2}$ real and $T_B\to H^{1,3}$, $t\mapsto\nabla_t\lambda$, surjective. In Jacobian-ring terms this asks for $\lambda\in(R_F)^-_{12}$ such that multiplication $(R_F)^+_6\to(R_F)^-_{18}$ is onto $208$ dimensions. Dually, $\lambda\cdot:(R_F)^-_6\to(R_F)^+_{18}$ must be injective. **CONJECTURAL** (a finite rank check not done here; no single monomial $\lambda$ works at Fermat, a general $\lambda$ is needed). Even if dense, these points carry no known support for $H$ (HC is open for sextic fourfolds), so they do not feed Theorem 2 directly.

---

## 5. A single-point deformation test

Let $\Phi_e(F;s)=0$, with $s=(D,N,C)$, be the normalized system (their §5.1, valid for arbitrary $F$ by their normalization):
$$E_1:\ q\,N(F)-AD=0\in S_{e+6q},\qquad E_2:\ D\,\mathrm{div}N-N(D)-F^qC=0\in S_{2e+6q-6}.$$

**Theorem 5.1 (unobstructed certificate criterion). PROVED modulo (I1)–(I4).** Suppose that at some smooth even $F_0$ there is a solution $s_0$ with $F_0\nmid D_0$, for the anchor target ($q=1$, $A=A_\star$) or for any target whose class is generically nonzero, such that the partial differential $\partial_s\Phi_e(F_0;s_0)$ is surjective onto the codomain. (Restricting to the parity-adapted subspaces is allowed: even $D$, $Y$-odd $X$-components and $Y$-even $Y$-components of $N$, odd codomain.) Then Theorem 2 holds: every smooth even sextic satisfies GHC for $H$.

*Proof.* By the holomorphic implicit function theorem, the zero set of $\Phi_e$ near $(F_0,s_0)$ projects onto an analytic neighbourhood of $F_0$, and legality is open. So $\Sigma^1_e(A)$ contains a Euclidean open set, which is analytically dense in a neighbourhood and hence Zariski dense. Apply Theorem 2 (4⇒1), or Corollary 2.1 for a general target. $\square$

The hypothesis is one exact rank computation over $\mathbb{Q}$ at one rational point. It is the certificate analogue of semiregularity, and of the submersivity condition in their curve-family corollary in §4.4.

**Proposition 5.2 (necessary conditions for the test). PROVED.**
(a) *Jacobian condition.* If $\partial_s\Phi_e(F_0;s_0)$ is surjective, then multiplication by $[A]$, $(R_{F_0})^+_e\to(R_{F_0})^-_{e+6q}$, is surjective. This is vacuous once $e+6q>24$, the socle degree.
(b) *Counting condition.* Surjectivity requires $\#\text{unknowns}\ge\#\text{equations}$. In parity-adapted coordinates (with $\dim S^{\pm}_d=\tfrac12[\binom{d+5}{5}\pm\varepsilon_d\binom{d/2+2}{2}]$, $\varepsilon_d=1$ for even $d$ and $0$ otherwise):

| $q$ | $e$ | unknowns $D+N+C$ | equations $E_1+E_2$ |
|---|---|---|---|
| 1 | 10 | $1512+13104+5796=20412$ | $10152+26532=36684$ |
| 2 | 10 | $1512+79002+5796=86310$ | $40326+84903=125229$ |

To leading order the excess of unknowns over equations is $\tfrac{6}{240}e^5-2e^4$ for $q=1$ and $\tfrac{6}{240}e^5-4e^4$ for $q=2$. For $q=1$ the exact count (dropping the $O(e^2)$ parity corrections) is still negative at $e=60$ (about $-1.5\cdot10^6$) and positive at $e=70$ (about $+3.2\cdot10^6$). So the test can succeed only for denominator degree $e\gtrsim 60$–$70$ ($q=1$), or about $160$ or more ($q=2$).

*Proof.* (a) The $E_1$-component of $\partial_s\Phi$ is $(\delta D,\delta N)\mapsto q\,\delta N(F_0)-A\,\delta D$. Its image modulo $J(F_0)$ is $A\cdot S^+_e$ mod $J$, and surjectivity onto $S^-_{e+6q}$ forces surjectivity modulo $J$. (b) Direct count: $D\in S^+_e$; $N$ has three components in $S^-_m$ and three in $S^+_m$, $m=e+6q-5$, giving $3\binom{m+5}{5}$; $C\in S^-_{2e-6}$; $E_1\in S^-_{e+6q}$; $E_2\in S^-_{2e+6q-6}$. Asymptotically $E_2$ minus $C$ is $\tfrac12[\binom{2e+6q-1}{5}-\binom{2e-1}{5}]\approx 6q\,(2e)^4/48$. $\square$

**Interpretation (heuristic, not a theorem).** Below $e\approx60$ the certificate system for a fixed target is overdetermined. A generic certificate there has to come from an excess (non-transversal) solution family. That fits the observation that every known certificate is geometric (Fano companions, quotients, Hodge loci) and lives on special loci.

---

## 6. Complexity of checking and finding certificates

**Theorem 6. Statuses as marked.**
(a) *Verification. PROVED.* Given $F$, $A$ and a candidate $(D,N,Q)$ over $\mathbb{Q}$ in dense representation, checking the §5.7 criterion is deterministic polynomial time: expand and compare, then test $F\nmid D$ by linear algebra or division. In sparse or factored representation (their Kronecker-grid checks) it is polynomial identity testing, in coRP by Schwartz–Zippel.
(b) *Fixed denominator. PROVED.* For fixed $(F,A,D)$, existence is solvability of a linear system over $\mathbb{Q}(F)$ of the size in the table of 5.2(b), so polynomial time in that size (Bareiss).
(c) *Unknown denominator, fixed degree, one instance. PROVED (upper bounds).* Existence is feasibility over $\overline{\mathbb{Q}}$ of a system of quadratic equations (bilinear in $(D,N)$ and $(D,C)$), with one inequation handled by a Rabinowitsch variable. This is an instance of Hilbert's Nullstellensatz problem, so it is in PSPACE, and in AM assuming GRH (Koiran 1996). Over a finite field $\mathbb{F}_p$, after reduction mod $p$, it is in NP: guess $D$, then solve a linear system.
(d) *Lower bounds. OPEN.* General quadratic feasibility is NP-hard, but no reduction to the sextic certificate systems is known. Their rigid structure ($E_1$ is solved universally) may make them easier.
(e) *$E_1$ is never the obstruction. PROVED (theirs).* $D_0=\det\mathrm{Hess}(F)$ (degree 24) and $N_0=\tfrac56\,\mathrm{adj}(\mathrm{Hess}F)\nabla A$ solve $E_1$ universally, and an even legal $E_1$-denominator of degree 10 always exists (their §5.2 table). All the difficulty is in $E_2$, which is also the term that dominates the count in 5.2(b).
(f) *Generic decision at fixed $e$. PROVED.* Decidable by 3(c). *Randomized reduction:* by generic freeness there is a nonzero $h\in\mathbb{Z}[c]$ such that for every integer point $c_0$ with $h(c_0)\neq0$, solvability at $c_0$ equals solvability at the generic point. Effective comprehensive Gröbner bases bound $\deg h$ (doubly exponentially in the number of unknowns). Schwartz–Zippel on a box of side $>2\deg h$ then decides generic existence from one random rational instance with error below $1/2$. The bound is astronomically large, so this is a decidability statement, not a practical algorithm.
(g) *Strictification and descent bookkeeping. PROVED from (I2), (I5).* $\Sigma^q_e(A)\subseteq\Sigma^{q,\mathrm{strict}}_{6qe}(A)\subseteq\Sigma^q_{6qe}(A)$, since a strict certificate is a certificate. Uniform bounds for ordinary and strict certificates are equivalent up to the factor $6q$, and the strict denominator can be taken free of one coordinate. Descent from a degree-$r$ field extension multiplies the degree by $r$. Combining $k$ targets multiplies it by at most $k$ (product of denominators). A universal witness over a finite extension $L/\mathbb{Q}(c)$ of degree $r$ gives one over $\mathbb{Q}(c)$ with $Z$-degree multiplied by $r$.

---

## 7. A geometric constraint on certificate denominators

**Proposition 7.1. PROVED.** Let $F$ be smooth even, and let $A$ be a $q=1$ target with $[A]\neq0$ in $R_F$. If $D$ is the denominator of a certificate for $(F,1,A)$, then some irreducible component $E_i$ of $X_F\cap V(D)$ has a resolution $\tilde E_i$ with $h^{2,0}(\tilde E_i)>0$. In particular, if $X_F\cap V(D)$ is irreducible and reduced with only rational singularities, $D$ serves no nonzero $q=1$ target.

*Proof.* The certificate makes the residue class $\alpha$ vanish on $X_F\setminus V(D)$, so $\alpha$ lies in the image of $H^4_{Z}(X_F)\to H^4(X_F)$, $Z=X_F\cap V(D)$. By Deligne's weight argument, used in their Chapter 3, this image equals the Gysin image of $\bigoplus_iH^2(\tilde E_i)(-1)$, and the Gysin map is a morphism of Hodge structures. $\alpha$ is a nonzero invariant class in $F^3$, and there is no invariant $(4,0)$ part, so $\alpha$ is of type $(3,1)$. Strictness forces some $H^{2,0}(\tilde E_i)\neq0$. For the second statement: $Z$ is a complete intersection of type $(6,e)$ in $\mathbb{P}^5$, so $H^2(\mathcal{O}_Z)=0$ by the Koszul complex. With rational singularities $R\pi_*\mathcal{O}_{\tilde Z}=\mathcal{O}_Z$, so $h^{2,0}(\tilde Z)=h^2(\mathcal{O}_{\tilde Z})=0$. $\square$

At the geometric generic point their §4.4 sharpens this to $\sum_ih^{2,0}(\tilde E_i)\ge208$ for a dominating support family.

---

## 8. Sanity checks against proved cases

1. **Fermat subset-Euler certificate** (their instance `fermat-q2`). $D=6(X_1^6+X_2^6)$, $q=2$, $A=X_0^3X_1^2X_2^2Y_0^3Y_1^2$, strict, degree 6.
   - *Prop. 7.1:* $X\cap V(D)$ splits into six components $X_1=\zeta X_2$ ($\zeta^6=-1$). On each, $F$ restricts to $X_0^6+Y_0^6+Y_1^6+Y_2^6$, independent of $X_2$, so each component is a cone over the Fermat sextic surface in $\mathbb{P}^3$. Its resolution is ruled over that surface, with $h^{2,0}=\binom{5}{3}=10>0$. Consistent: the singularity is a non-rational cone point. The total, $60<208$, is consistent with §4.4, which concerns dominating families only.
   - *Prop. 5.2(a):* at Fermat, multiplication by the monomial $A$ on $(R)^+_6$ hits only monomials $u+a$ with $u\le(1,2,2,1,2,4)$, $|u|=6$. Counting gives at most $[t^6](1+t)^2(1+t+t^2)^3(1+t+\dots+t^4)=96<208=\dim R^-_{18}$. So this certificate is obstructed, and the test correctly gives no general conclusion. This is necessary, since the subset-Euler mechanism uses the split form of $F$.
   - *Theorem 1:* the mechanism works exactly on the split locus $\{F=f(X_I)+g(X_{I^c})\}$, a proper closed set on which $E_I(E_IF)=6E_I(F)$. Consistent with $\Sigma_6$ being constructible and, for this target, nowhere dense unless something else happens.
2. **Low degree.** Their §5.1 remark that every normalized certificate with $\deg D\le3$ is strict ($C$ has negative degree or is a $Y$-odd constant) agrees with the parity bookkeeping in §5: $C\in S^-_{2e-6}$.
3. **Proved families.** Corollary 2.2 gives each family in their §4.1 table a uniform bound. This does not contradict Proposition 4.1(b), since each family is a proper closed subset.
4. **$E_1$ at degree 10.** Their table (dimensions 762 → 468 at $\deg D=10$) shows $E_1$ is unobstructed from degree 10 on. Consistent with 6(e) and with $E_2$ dominating the count.

---

## 9. Credits

- Certificate formulation, equivalence with divisor support: B. Diamond, arXiv 2603.29157, as developed in the hodge.computer `sextics` book (Chapter 1: key equation, prescribed support, descent, specialization; §4.4: generic support criterion; §5.1–5.3, §5.7: linear systems, strictification, polynomial criterion).
- Coniveau of $H$, consequences for K3 double planes: C. Voisin.
- Chevalley constructibility, Baire and noetherian induction, Green's density criterion, Deligne's weight theory, Koiran's AM bound for the Nullstellensatz problem: standard, by the named authors.
- The uniformity theorem, zero–one law, arithmetic placement, pointwise barrier, single-point deformation test with its counting obstruction, complexity census, the denominator constraint of §7 and the sanity checks are ours. They are assembled from the cited inputs and follow the pattern of our earlier note *HodgeSandwichAndUniformWitnessReductions* (Theorems B, C and Corollary B7).

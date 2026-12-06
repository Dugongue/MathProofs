# Nonsplit 2x2x2 cubes: a decidable fragment and a barrier for the dual numbers

Setting and notation follow `OneValuePairingExtensions/ArityAndOutputs.md` (Results 1, 2, 5, 6). A nondegenerate cube of dual-number type is, after rational changes of basis in the three slots, \(T(x,y,z)=\ell(xyz)\) on \(A=\mathbb Q[e]/(e^2)\) with \(\ell(n+be)=b\), and with full lattices \(L_1,L_2,L_3\subset A\) as the three slots. Write a vertex value as \((n,b)=n+be\). The *scalar part* \(n\) is the algebra map \(A\to A/(e)=\mathbb Q\). For \(n\neq0\) the *slope* is \(a=b/n\), so \(x=n(1+ae)\). Then
\[
\ell(xyz)=n_yn_zb_x+n_xn_zb_y+n_xn_yb_z=n_xn_yn_z\,(a_x+a_y+a_z)\quad(\text{all }n\neq0).
\]

**Explicit-domain instances.** Each vertex \(v\) carries a domain \(D_v\subseteq L_{\mathrm{slot}(v)}\): a point, a line lattice \(\{p+sq:s\in\mathbb Z\}\) (\(q\neq0\)), or the whole slot lattice. By `OneValuePairingExtensions/ArityAndOutputs.md` Results 1 and 2 (pins and affine-line tests), every explicit-domain instance is equivalent to a PAIR instance of polynomial size, and every PAIR instance is an explicit-domain instance with all domains whole. A domain is *scalar-constant* if \(n\) is constant on it (points, and lines with \(q\in\mathbb Qe\)), and *scalar-varying* otherwise (lines with \(n(q)\neq0\), and whole lattices). Scalar-constant lines with \(n\neq0\) are the *b-registers*; scalar-varying lines are the *n-registers*.

---

## Result 1. Slope normal form and the one-hyperedge classification (DN)

**Statement.**
(a) A label-0 hyperedge holds iff \(xyz=0\) or all three values are units with \(a_x+a_y+a_z=0\). If exactly one value is a zero divisor and the other two are units, the hyperedge holds iff that value is \(0\).
(b) An n-register \(p+sq\) (\(n(q)\neq0\)) has scalar part \(n=n(p)+s\,n(q)\), running through an arithmetic progression, and slope \(a=\kappa+\beta/n\) with \(\kappa=b(q)/n(q)\) and \(\beta=b(p)-\kappa n(p)\). A b-register has constant scalar part \(\nu\neq0\) and slope affine in \(s\) with rational coefficients.
(c) For registers \(x=p_1+sq_1\), \(y=p_2+tq_2\), \(z=p_3+wq_3\), the value \(\ell(xyz)\) has the form \(\alpha s+\beta t+\gamma w+\delta\) with \(\alpha\beta\gamma\neq0\) iff \(q_1,q_2,q_3\in\mathbb Qe\) and \(n(p_1)n(p_2)n(p_3)\neq0\).

**Status.** PROVED.

**Proof.** (a) \(\ker\ell=\mathbb Q\cdot1\). A product of two elements of \(\mathbb Qe\) is 0. If \(x=b_xe\) and \(y,z\) are units, \(xyz=b_xn_yn_ze\), which lies in \(\mathbb Q\cdot1\) only if \(b_x=0\). If all are units, \(xyz=n_xn_yn_z(1+(a_x+a_y+a_z)e)\).
(b) \(b(p+sq)=b(p)+s\,b(q)=\kappa n+\beta\).
(c) The coefficients of \(st\) and \(stw\) are \(\ell(q_1q_2p_3)\) and \(\ell(q_1q_2q_3)\). If \(p_3\parallel q_3\), then \(z=(\lambda+w)q_3\) and the value is \((\lambda+w)\ell(xyq_3)\); its \(sw\)-coefficient equals \(\alpha/\lambda\) (or \(\alpha=0\) if \(\lambda=0\)), so \(\alpha\neq0\) forces an \(sw\) term. Hence \(p_3,q_3\) span \(A\), and since \(\ell(uv)\) is nondegenerate, \(q_1q_2=0\). Symmetrically \(q_1q_3=q_2q_3=0\). A nonzero element outside \(\mathbb Qe\) is a unit, so all \(q_i\in\mathbb Qe\). Then \(\alpha=\ell(q_1p_2p_3)=b(q_1)n(p_2)n(p_3)\), and similarly for \(\beta,\gamma\). The converse is the same computation. \(\square\)

**Remark.** (c) confirms that the thick ternary addition \(s+t+w\) lives only among b-registers, and (a)-(b) show that label-0 hyperedges among units impose exactly \(\mathbb Q\)-linear relations among slopes, while n-registers contribute slopes \(\kappa+\beta/n\). The squaring gadget of the brief (\(x=(s,1)\), \(y=(t,1)\), pinned \((1,0)\) with label 1 gives \(s+t=1\); \(z=(w,1)\) with label \(c\) gives \(st+w=c\)) was checked by expansion and is correct. It uses nonzero labels on hyperedges with two and three scalar-varying vertices.

---

## Result 2. Reciprocal linear arithmetic is decidable

**Problem RLA.** Input: rational matrices \(A,B,C\), a rational vector \(f\), and arithmetic progressions \(P_k=p_k+q_k\mathbb Z\) (\(q_k\ge1\)), \(k=1,\dots,K\). Question: are there \(a\in\mathbb Q^R\), \(t\in\mathbb Z^I\) and nonzero \(\mu_k\in P_k\) with
\[
Aa+Bt+Cr=f,\qquad r_k=1/\mu_k ?
\]

**Statement.** RLA is decidable.

**Status.** PROVED, using the decidability of the first-order theory of \(\mathbb Q_\pi\) (Ax–Kochen, *Diophantine problems over local fields* II–III, Amer. J. Math. 1965 and Ann. of Math. 1966; Ershov 1965) for one step.

**Proof.** *Step 1 (rational unknowns).* \(a\) exists iff \(Bt+Cr-f\in\operatorname{col}A\), i.e. \(U(Bt+Cr)=Uf\) for a rational matrix \(U\) whose rows span the left kernel of \(A\). Rename: \(B't+C'r=f'\).

*Step 2 (integer unknowns).* \(\Lambda=B'\mathbb Z^I\) is a finitely generated subgroup of \((1/D)\mathbb Z^J\) for some \(D\), hence a lattice in \(W=B'\mathbb Q^I\). The condition \(f'-C'r\in\Lambda\) splits into exact equations (the image of \(f'-C'r\) in \(\mathbb Q^J/W\) vanishes) and, in coordinates of a \(\mathbb Z\)-basis of \(\Lambda\), conditions \(g_i-\psi_i(r)\in\mathbb Z\) with rational linear forms \(\psi_i\).

*Step 3 (bounded slack).* \(|r_k|\le1\), so \(z_i=g_i-\psi_i(r)\) satisfies \(|z_i|\le|g_i|+\|\psi_i\|_1\). Guess each \(z_i\) in this range. Every condition is now an exact rational linear equation \(Er=h\).

*Step 4 (descent).* Let \(S\) be the set of undetermined indices. If \(Er=h\) has no rational solution, reject the branch. If its solution set \(L\) is nonempty and \(0\notin L\), choose a rational form \(\varphi\) with \(\varphi\equiv1\) on \(L\) (possible because \(L=r_0+V\) with \(r_0\notin V\)). Then \(1\le\|\varphi\|_1\max_k|r_k|\), so some \(|\mu_k|\le\|\varphi\|_1\). Guess \(k\) and \(\mu_k\in P_k\setminus0\) in that range, substitute, and recurse on \(|S|-1\). The recursion has depth at most \(K\) and finite branching. If \(L=V\) is a linear subspace go to Step 5.

*Step 5 (homogeneous case).* We need \(r\in V\) with \(r_k=1/\mu_k\), \(\mu_k\in P_k\setminus0\). If some coordinate vanishes on \(V\), reject. Otherwise fix integral linear forms \(\ell_k\) on \(\mathbb Z^d\) with \(V=\{\ell(u)/M\}\). Every \(r\in V\) is \(\ell(u)/M\) with \(u\in\mathbb Z^d\), \(M\in\mathbb Q^\times\), and then \(\mu_k=M/\ell_k(u)\). Integrality of all \(\mu_k\) forces \(M\in\bigcap_k\ell_k(u)\mathbb Z\subseteq\mathbb Z\). So the branch is feasible iff there are \(u\in\mathbb Z^d\) with all \(\ell_k(u)\neq0\) and \(M\in\bigcap_k\big(p_k\ell_k(u)+q_k\ell_k(u)\mathbb Z\big)\). By the generalized Chinese remainder theorem this intersection is nonempty (and then it is a full residue class, containing \(M\neq0\)) iff for all \(j,k\)
\[
p_j\ell_j(u)\equiv p_k\ell_k(u)\pmod{\gcd(q_j\ell_j(u),q_k\ell_k(u))}.
\]
At a prime \(\pi\nmid q_jq_k\) both sides are divisible by the \(\pi\)-part of the modulus, so only primes \(\pi\mid Q=\prod q_k\) matter. For such \(\pi\) let \(S_\pi\subseteq\mathbb Z_\pi^d\) be the set of \(u\) with all \(\ell_k(u)\neq0\) and
\[
v_\pi\big(p_j\ell_j(u)-p_k\ell_k(u)\big)\ \ge\ \min\big(v_\pi(q_j)+v_\pi(\ell_j(u)),\,v_\pi(q_k)+v_\pi(\ell_k(u))\big)\quad\forall j,k .
\]
\(S_\pi\) is open: near a point where \(\ell_k\neq0\) the valuations \(v_\pi(\ell_k(u))\) are locally constant, so the thresholds are locally constant, and \(\{u:v_\pi(F(u))\ge T\}\) is open for continuous \(F\). Since \(\mathbb Z^d\) is dense in \(\prod_{\pi\mid Q}\mathbb Z_\pi^d\), an integral \(u\) exists iff every \(S_\pi\) is nonempty (if \(Q=1\), any \(u\) off the hyperplanes \(\ell_k=0\) works). Nonemptiness of \(S_\pi\) is a first-order sentence over \(\mathbb Q_\pi\) (\(\mathbb Z_\pi\) is definable, and \(v(x)\ge v(y)\iff\exists z\in\mathbb Z_\pi\,x=yz\) for \(y\neq0\)), hence decidable by Ax–Kochen–Ershov.

Conversely, any choice of guesses that survives all steps yields a solution by back-substitution. \(\square\)

**Self-audit.** Smallest homogeneous case: \(1/\mu_1+1/\mu_2+1/\mu_3=0\). Here \(V=\{r_3=-r_1-r_2\}\), \(\ell(u)=(u_1,u_2,-u_1-u_2)\). Without congruences, \(u=(2,1)\), \(M=6\) gives \(\mu=(3,6,-2)\), and indeed \(1/3+1/6-1/2=0\). With all \(\mu_k\) odd (\(p_k=1,q_k=2\)) the instance is infeasible, since \(\mu_1\mu_2+\mu_2\mu_3+\mu_3\mu_1\) is then odd. Step 5 detects this at \(\pi=2\): the CRT conditions require \(v_2(\ell_j(u)-\ell_k(u))\ge1+\min(v_2\ell_j(u),v_2\ell_k(u))\) for all pairs, i.e. \(v_2(u_1)=v_2(u_2)=v_2(u_1+u_2)\), which is impossible (if \(v_2(u_1)=v_2(u_2)=m\) then \(v_2(u_1+u_2)>m\)). The bound in Step 3 uses only \(\mu_k\neq0\).

---

## Result 3. A decidable fragment of the dual-number cube

**Fragment F1.** Explicit-domain DN instances in which every hyperedge with a nonzero label contains at most one vertex with a scalar-varying domain. Label-0 hyperedges are unrestricted. This contains all frames and line tests, all label-0 couplings among arbitrary vertices, all linear (Presburger-type) hyperedges among b-registers, and hyperedges coupling one n-register or one free vertex to b-registers and pins with any label.

**Statement.** \(\mathrm{PAIR}\) restricted to F1 is decidable, for every nondegenerate cube of dual-number type and arbitrary slot lattices.

**Status.** PROVED (modulo Result 2).

**Proof.** Fix \(N\) with \(N\mathbb Z^2\subseteq L_i\subseteq N^{-1}\mathbb Z^2\) in the coordinates \((n,b)\).

*Zero pattern.* Guess for each vertex whether \(n_v=0\), and if so whether \(x_v=0\). On a scalar-varying line \(n=0\) at most at one parameter, so the domain becomes a point (or the branch dies). On a whole lattice \(n=0\) gives the line \(L\cap\mathbb Qe\), scalar-constant. After the guess every vertex with \(n_v=0\) has a scalar-constant domain, and all others must have \(n_v\neq0\).

*Hyperedges with zero divisors.* With two or more zero-divisor values the hyperedge value is 0, so a nonzero label kills the branch. With exactly one, \(x\), the value is \(b_xn_yn_z\). For label 0 this forces \(x=0\) (Result 1(a)); check the guess. For label \(c\neq0\): if \(x\) was originally scalar-varying, then by F1 \(n_y,n_z\) are constants and the equation is linear in the parameter of \(x\). Otherwise at most one of \(y,z\), say \(y\), is scalar-varying, and \(b_xn_yn_z=c\) with \(b_x,n_y\in N^{-1}\mathbb Z\) leaves finitely many values for \(n_y\) and \(b_x\). Guess them. This only makes domains scalar-constant.

*Unit hyperedges.* Now all values in the hyperedge are units. With label 0: \(a_x+a_y+a_z=0\). With label \(c\neq0\): at most one vertex, say \(x\), is scalar-varying, \(\nu=n_yn_z\) is a nonzero constant, and
\[
a_x+a_y+a_z=\frac{c}{\nu}\cdot\frac1{n_x}.
\]
*Variables.* A b-register contributes a slope affine in an integer parameter. An n-register contributes \(a=\kappa+\beta/n\), and \(\mu=Nn\) runs through an integral arithmetic progression with \(\mu\neq0\), so its slope and \(1/n\) are linear in \(r=1/\mu\). A free vertex \(v\) (whole lattice, \(n_v\neq0\)) contributes a rational unknown \(a_v\), and, if it lies on a labeled hyperedge, also \(r_v=1/\mu_v\) with \(\mu_v=Nn_v\).

*Integrality of free vertices.* If \(v\) lies on no labeled hyperedge, any rational \(a_v\) is realized by \(n_v\in N\operatorname{den}(a_v)\mathbb Z\), because then \((n_v,a_vn_v)\in N\mathbb Z^2\subseteq L\). If \(v\) lies on a labeled hyperedge \(e\), then by F1 the other two vertices of \(e\) are scalar-constant, so \(a_v=\tfrac{c_e}{\nu_e n_v}-A_e(t)\) with \(A_e\) affine in the integer parameters, and \(x_v=(n_v,\tfrac{c_e}{\nu_e}-A_e(t)n_v)\). Membership in \(L\) is a finite set of integer-polynomial congruences in \((\mu_v,t)\) with a fixed modulus \(M\). Split into residue classes of \(\mu_v\) and of every parameter modulo \(M\) (substituting \(t=t_0+Mt'\)). Each case is: \(\mu_v\) in an arithmetic progression, plus the linear equation above.

*Result.* In each branch we have finitely many linear equations over \(\mathbb Q\) in rational unknowns, integer unknowns and reciprocals of nonzero integers lying in arithmetic progressions. That is an RLA instance, and the branch is feasible iff it is solvable, by construction of the case split. Decide each by Result 2. \(\square\)

**Remark (what F1 omits).** The squaring gadget, the NP-hardness reduction of `OneValuePairingExtensions/ArityAndOutputs.md` Result 3, and the n-register quadric \(st+sw+tw=c\) all use nonzero labels on hyperedges with two or three scalar-varying vertices. So Result 3 locates every known source of hardness for DN in such hyperedges. Whether F1 itself is NP-hard is open.

---

## Result 4. The missing relation for the dual numbers, and a barrier

Let \(\mathrm{EQ}\) be the relation between the parameter \(s\) of the n-register \((s,1)\) and the parameter \(t\) of the b-register \((1,t)\) given by \(s=t\). A *gadget* for a relation is an explicit-domain instance with two distinguished register vertices whose solution set projects exactly onto the relation.

**Statement.**
(a) If some gadget defines \(\mathrm{EQ}\), then \(\mathrm{PAIR}\) for the dual-number cube is c.e.-complete.
(b) No gadget all of whose hyperedges satisfy the F1 condition defines \(\mathrm{EQ}\).

**Status.** PROVED ((b) depends on Result 3).

**Proof.** Available F1 gadgets (Result 1, checked by expansion):
- b-registers in three slots with label \(c\): \(s+t+w=c\); with pins, copies and shifts between slots. This gives ternary addition on the b-sort.
- n-registers \((s,1),(s',-1)\) with pinned \((1,0)\) and label 0: slopes \(1/s-1/s'=0\), so \(s'=s\). These are copies between n-register types and slots.
- n-registers \((x,1)\), \((y,-1)\), \((w,-1)\) in the three slots with label 0: \(1/x-1/y-1/w=0\), and every vertex must be a unit (Result 1(a)).

(a)/(b) together: suppose \(\mathrm{EQ}\) has a gadget \(G\). For a b-sort value \(x\ge1\): copy \(x\) and \(x+1\) (b-sort shift) to n-registers through \(G\), impose \(1/x-1/(x+1)-1/w=0\), which forces \(w=x(x+1)\), and copy \(w\) back to the b-sort through \(G\). Then \(x^2=w-x\) by b-sort addition. Hence squaring on values \(\ge1\) and, by \(2z=(x+y)^2-x^2-y^2\), multiplication of values \(\ge1\). Write a polynomial \(P\) as \(P^+-P^-\) with nonnegative coefficients and evaluate both on variables shifted to be \(\ge1\). All intermediate values are \(\ge1\), and \(P^+=P^-\) is a copy. By the Davis–Putnam–Robinson–Matiyasevich theorem this is a c.e.-hard family, giving (a). If \(G\) satisfies F1, then every hyperedge in this construction satisfies F1: the arithmetic gadgets above do, and composing gadgets on shared register vertices preserves the per-hyperedge condition. F1 would then be c.e.-hard, contradicting Result 3. This proves (b). \(\square\)

**Remark.** The same argument works with \(\mathrm{EQ}\) replaced by \(s=\pm t+k\) for a fixed integer \(k\), or by any n-register type \((s,\beta)\) with \(\beta\neq0\), since copies and shifts between these are F1 gadgets. Squaring on the n-sort is not needed. Thus a cross-sort link is the exact missing piece for undecidability along this route, and it can only come from nonzero labels on hyperedges with at least two scalar-varying vertices. Tested candidates (a free vertex with pinned scalar part, zero-divisor vertices, shared pairs with label 0) all give thin relations: a b-register contributes an integer to a slope, which is invisible to every "mod 1" integrality condition.

---

## Result 5. Imaginary quadratic fields: the label-0 fragment is multiplicative

Let \(A=K\) be a quadratic field, \(\ell\) nondegenerate, \(\ker\ell=\mathbb Q\omega\), and \(T(\mathbb Q)=K^\times/\mathbb Q^\times\) with class map \(x\mapsto[x]\).

**Statement.**
(a) A label-0 hyperedge holds iff some value is 0 or \([x][y][z]=[\omega]\) in \(T(\mathbb Q)\). Hence the fragment of explicit-domain instances in which every hyperedge not inside a frame or line test has label 0 is equivalent to: given affine lines \(p_k+\mathbb Zq_k\) and points, and free class variables, decide whether there are integers \(s_k\) (and choices of which vertices vanish) such that prescribed products of the classes \([p_k+s_kq_k]\) and free classes equal prescribed classes. A free vertex can realize any class (scale by a suitable rational integer).
(b) Unlike the dual numbers, \(K\) has no thick additive sort: for \(q\neq0\) the norm \(N(p+sq)\) is a nonconstant quadratic in \(s\), so no line has constant "scalar part", and by the no-go of `OneValuePairingExtensions/ArityAndOutputs.md` Result 6 no single hyperedge on three registers gives a ternary affine relation.
(c) For \(K=\mathbb Q(i)\), \(\ell=\) imaginary part, the label-0 hyperedge on the registers \(s+i,\,t+i,\,w+i\) is \(st+sw+tw=1\), the arccotangent addition law. So the label-0 fragment already contains the n-register quadric of the dual numbers.

**Status.** (a), (b), (c) PROVED (direct computation). Decidability of the label-0 fragment for imaginary quadratic \(K\) is OPEN. For \(T(\mathbb Q)\) is a free abelian group of infinite rank times roots of unity (via the split-prime part of the ideal factorization of \(x/\bar x\)), and the question becomes the existence of integer points on systems of Machin-type relations \(\prod_k(s_k+\omega)^{\pm1}\in\mathbb Q^\times\). No analogue of the linear elimination in Result 2 is available.

**Proof.** (a) \(\ell(xyz)=0\iff xyz\in\mathbb Q\omega\). In a field \(xyz=0\) iff a factor vanishes. A free vertex with class \(\gamma\) is realized by \(m\gamma_0\) for a representative \(\gamma_0\) and \(m\in\mathbb Z\) clearing denominators into the lattice. (b) \(N(p+sq)=N(q)s^2+\operatorname{tr}(p\bar q)s+N(p)\) with \(N(q)\neq0\). (c) \((s+i)(t+i)(w+i)\) has real part \(stw-s-t-w\) and imaginary part \(st+sw+tw-1\). With \(\ell=\) imaginary part the relation is \(st+sw+tw=1\); with \(\ell=\) real part it is \(stw=s+t+w\). Both are \(\mathbb Q\)-linear-equivalent cubes. \(\square\)

---

## Summary

| Result | Status |
|---|---|
| 1. DN slope normal form; one-hyperedge classification; squaring gadget checked | PROVED |
| 2. Reciprocal linear arithmetic decidable | PROVED (uses Ax–Kochen–Ershov) |
| 3. DN fragment F1 decidable | PROVED |
| 4. DN: cross-sort link EQ gives c.e.-completeness; EQ not F1-definable | PROVED |
| 5. Imaginary quadratic: label-0 fragment is a multiplicative problem in \(K^\times/\mathbb Q^\times\); no additive sort | PROVED (reduction); decidability OPEN |

**Weakest step.** Result 2, Step 5: openness of \(S_\pi\) and the appeal to Ax–Kochen–Ershov. An elementary bound on the valuations \(v_\pi(\ell_k(u))\) in a minimal witness would make the procedure explicit and give complexity bounds.

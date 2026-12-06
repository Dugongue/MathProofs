# Real quadratic cubes: units, divisibility, and what the Pell route lacks

Setting. \(K\) is a real quadratic field, \(\sigma\) its conjugation, \(\mathcal O_K\) its maximal order, \(\varepsilon>1\) a generator of \(\mathcal O_K^*/\{\pm1\}\) in a fixed real embedding \(\sigma_1\) (\(\sigma_2=\sigma_1\circ\sigma\)). A cube of field type is \(T(x,y,z)=\ell(xyz)\) with \(x\in L_1,y\in L_2,z\in L_3\) (lattices in \(K\)) and \(\ell=\mathrm{Tr}(\theta\,\cdot)\), \(\theta\in K^*\) (`OneValuePairingExtensions/ArityAndOutputs.md`, Result 6). Pins and registers (vertices restricted to affine lines \(p+\mathbb Zq\)) are available by Results 1 and 2 there. For \(U,V\in K\) put \(\Delta(U,V)=U\sigma V-\sigma U\,V\); it is antisymmetric, satisfies \(\sigma\Delta=-\Delta\), and vanishes iff \(U,V\) are \(\mathbb Q\)-dependent.

The **standard cube** is \(\mathcal O=\mathbb Z[\omega]\), \(\omega^2=\mathsf T\omega-\mathsf n\), all three lattices \(\mathcal O\), and \(\ell(a+b\omega)=b\) (that is, \(\ell=\mathrm{Tr}(\cdot/\delta)\) with \(\delta=\omega-\sigma\omega\)). It is integral, nondegenerate and of field type, and is used for explicit gadgets.

---

## Result 1. Unit vertices and exact exponent addition

**Statement.**
1. (Unit pairs.) Let \(x\) in slot \(i\) and \(\bar x\) in slot \(j\) be joined by two hyperedges to pins \(z_1,z_2\) of slot \(k\) spanning \(K\), with labels \(\ell(\gamma z_1),\ell(\gamma z_2)\). Then \(x\bar x=\gamma\), and the set of possible \(x\) is a nonempty finite union of cosets \(a_r\mathcal O'^*\), \(\mathcal O'=\{\alpha:\alpha L_i\subseteq L_i,\ \alpha L_j\subseteq L_j\}\), computable from the data. In the standard cube with \(\gamma=1\) it is exactly \(\mathcal O^*\).
2. (Exponent addition.) Let \(X_1,X_2,X_3\) be unit-pair vertices in slots 1, 2, 3, and put label 0 on \((X_1,X_2,X_3)\). Then \(X_1X_2X_3\in\mathbb Q\cdot\theta^{-1}\delta\), and within each triple of cosets there is at most one solution up to sign. In the standard cube the hyperedge says exactly \(X_1X_2X_3=\pm1\), i.e. \(n_1+n_2+n_3=0\) for \(X_i=\pm\varepsilon_{\mathcal O}^{n_i}\).
3. With a nonzero label \(c\), the exponent sum lies in a computable set with at most 8 elements per coset triple.

**Status.** PROVED.

**Proof.** (1) The two pinned values determine \(\ell(x\bar x z_1),\ell(x\bar xz_2)\), and \(\pi\mapsto(\ell(\pi z_1),\ell(\pi z_2))\) is injective because \(\ell(\pi\,\cdot)\) is nondegenerate; so \(x\bar x=\gamma\). The set is \(S=\{x\in L_i:\gamma x^{-1}\in L_j\}\). Choose \(m\) with \(L_i,L_j\subseteq m^{-1}\mathcal O_K\). Then \(N(x)\) and \(N(\gamma)/N(x)\) lie in \(m^{-2}\mathbb Z\setminus0\), so \(N(x)\) takes finitely many values. Elements of \(m^{-1}\mathcal O_K\) of a given norm lie in finitely many \(\mathcal O_K^*\)-orbits (finitely many principal ideals of given norm), hence in finitely many \(\mathcal O'^*\)-orbits since \([\mathcal O_K^*:\mathcal O'^*]<\infty\). \(S\) is \(\mathcal O'^*\)-stable, so it is a finite union of these orbits. Standard cube: \(x,x^{-1}\in\mathcal O\) iff \(x\in\mathcal O^*\).

(2) Label 0 means \(\mathrm{Tr}(\theta X_1X_2X_3)=0\), i.e. \(\theta X_1X_2X_3\in\ker\mathrm{Tr}=\mathbb Q\delta\). Within a coset triple the product is \(\kappa u\) with \(\kappa\) fixed and \(u\) a unit. Two units on the same rational line through 0 differ by a rational unit, i.e. by \(\pm1\). Standard cube: \(\ell(u)=0\) iff \(u\in\mathbb Z\), and \(u\in\mathcal O^*\cap\mathbb Z=\{\pm1\}\).

(3) The equation is \(\mathrm{Tr}(\beta\varepsilon^n)=c\) with \(\beta\neq0\) fixed per coset triple and sign. On each parity class of \(n\) it reads \(\beta_1E^n+\beta_2'E^{-n}=c\) with \(E=\sigma_1\varepsilon\), \(\beta_1=\sigma_1\beta\neq0\) and \(\beta'_2\) constant. In \(y=E^n>0\) this is \(\beta_1y^2-cy+\beta_2'=0\), so it has at most two roots: at most \(2\cdot2\cdot2\) values counting parity and sign. \(\square\)

**Remark.** The torus law is the case \(c=0\) of (2) for arbitrary vertices: a zero label says that the classes of \(x,y,z\) in \(K^*/\mathbb Q^*\) multiply to the fixed class of \(\theta^{-1}\delta\). The group \(K^*/\mathbb Q^*\) is \(\mathbb P^1(\mathbb Q)\) with the law \(u*v=(uv+d)/(u+v)\) in the coordinate \(a/b\) of \(a+b\sqrt d\).

---

## Result 2. Units and registers interact only finitely

**Statement.** Let \(X=\kappa u\) range over a coset \(\kappa\mathcal O'^*\), and let \(y(s)=p_2+sq_2\), \(z(t)=p_3+tq_3\) be registers in the other two slots.
1. (Hyperbola identity.) For every \(X\in K\), write \(\ell(Xy(s)z(t))=a\,st+b\,s+c\,t+e\) with \(a=\mathrm{Tr}(\theta q_2q_3X)\), \(b=\mathrm{Tr}(\theta q_2p_3X)\), \(c=\mathrm{Tr}(\theta p_2q_3X)\), \(e=\mathrm{Tr}(\theta p_2p_3X)\). Then
\[
bc-ae=-N(\theta)\,\Delta(p_2,q_2)\,\Delta(p_3,q_3)\,N(X),
\]
so the hyperedge with label \(c_0\) is equivalent to \((as+c)(at+b)=a\,c_0-N(\theta)\Delta(p_2,q_2)\Delta(p_3,q_3)N(X)\).
2. (Finiteness.) The set of units \(u\) for which the hyperedge \((X,y(s),z(t))\) with label \(c_0\) has a solution with \(y(s)\neq0\neq z(t)\) is finite and computable. The same holds when \(y\) or \(z\) is a pin, and when \(X\) is replaced by a product \(X X'\) of two unit-pair vertices (the exponent sum is then bounded).
3. Consequently no hyperedge consisting of unit-pair vertices, pins and registers forces a register to take unboundedly many values along an infinite set of exponents. In particular a register cannot equal a Lucas coordinate of \(\varepsilon^n\) through such a hyperedge.

**Status.** PROVED.

**Proof.** (1) For \(\alpha,\beta\in K\): \(\mathrm{Tr}(\alpha X)\mathrm{Tr}(\beta X)=\mathrm{Tr}(\alpha\beta X^2)+N(X)\mathrm{Tr}(\alpha\sigma\beta)\), by expanding \((\alpha X+\sigma\alpha\sigma X)(\beta X+\sigma\beta\sigma X)\). Apply it to \(\alpha=\theta q_2p_3,\ \beta=\theta p_2q_3\) and to \(\gamma=\theta q_2q_3,\ \eta=\theta p_2p_3\). Since \(\alpha\beta=\gamma\eta\), the \(X^2\) terms cancel and
\[
bc-ae=N(X)N(\theta)\,\mathrm{Tr}\big(q_2\sigma p_2\,(p_3\sigma q_3-\sigma p_3\,q_3)\big)
=-N(X)N(\theta)\Delta(p_2,q_2)\Delta(p_3,q_3),
\]
using \(\Delta_3:=\Delta(p_3,q_3)\), \(\sigma\Delta_3=-\Delta_3\), so \(\mathrm{Tr}(q_2\sigma p_2\Delta_3)=\Delta_3(q_2\sigma p_2-\sigma q_2p_2)=-\Delta_2\Delta_3\). Finally \((as+c)(at+b)=a(ast+bs+ct+e)+bc-ae\).

(2) Write \(u=\pm\varepsilon^n\). Since \(\theta q_2q_3\kappa\neq0\), \(|a|\to\infty\) as \(|n|\to\infty\), dominated by the embedding \(\sigma_j\) with \(|\sigma_j\varepsilon^n|\to\infty\). Dividing (1) by \(a^2\):
\[
\Big(s+\frac ca\Big)\Big(t+\frac ba\Big)=\frac{c_0}{a}+O(a^{-2})\longrightarrow0,\qquad \frac ca\to\rho_2:=\sigma_j(p_2/q_2),\quad\frac ba\to\rho_3:=\sigma_j(p_3/q_3).
\]
If \(\rho_2,\rho_3\notin\mathbb Z\), the left side is eventually bounded below by \(\tfrac14\mathrm{dist}(\rho_2,\mathbb Z)\mathrm{dist}(\rho_3,\mathbb Z)>0\), a contradiction for large \(|n|\). If \(\rho_2\in\mathbb Z\), then \(p_2/q_2\in\mathbb Z\) (an element with a rational embedding is rational), and after the shift \(s\mapsto s-p_2/q_2\) we have \(p_2=0\), \(c=e=0\), and the hyperedge reads \(s(at+b)=c_0\) with \(s\neq0\). If \(c_0\neq0\) then \(|s|\le|c_0|\) and \(t+b/a=c_0/(sa)\to0\), impossible for large \(|n|\) unless \(\rho_3\in\mathbb Z\); in that case also \(p_3=0\), \(b=0\), and \(ast=c_0\) bounds \(|a|\). If \(c_0=0\) then \(at+b=0\), and the same dichotomy gives either a contradiction or \(t=0\), i.e. \(z=0\), excluded. The case \(\rho_3\in\mathbb Z\) is symmetric. Every step has explicit constants, so the bound on \(|n|\) is computable. A pin is a register with \(s\) fixed. For \(XX'\), the product is \(\kappa\kappa'\varepsilon^{n+n'}\) up to sign (all unit groups of orders have finite index in \(\mathcal O_K^*\), so exponents are measured against \(\varepsilon\)), and the argument applies to the exponent sum.

(3) is a restatement of (2). \(\square\)

---

## Result 3. Elimination of units

**Statement.** Call an instance *unit-register* if every vertex is a pin, a register (with its line tests), or a member of a unit pair (Result 1), and every further hyperedge joins three such vertices. From a unit-register instance \(I\) one can compute finitely many pairs \((I_k,\Pi_k)\), where \(I_k\) is an instance with only pins and registers and \(\Pi_k\) is a system of linear equations and congruences over \(\mathbb Z\), such that \(I\) is feasible iff some \(I_k\) and \(\Pi_k\) are both feasible. Hence unit vertices add no expressive power: PAIR on unit-register instances is disjunctively truth-table reducible to PAIR on pin-register instances.

**Status.** PROVED.

**Proof.** Fix \(\varepsilon\). By Result 1, each unit vertex \(v\) has the form \(\pm a_v\varepsilon^{n_v}\) with \(a_v\) in a finite computable set and \(n_v\) in a computable residue class; the partner of \(v\) has exponent \(-n_v\) plus a constant. Guess the coset, sign and the finitely many registers whose value is 0 (a register can be 0 only at one parameter). Then classify hyperedges by the number of unit vertices.
- Three unit vertices: Result 1(2)(3) gives \(n_1+n_2+n_3\in F_e\), a finite computable set. Guess the value.
- Two unit vertices and a pin or nonzero register: Result 2(2) bounds \(n_1+n_2\). Guess its value. The product of the two unit vertices is then a fixed element \(\pi\), and the hyperedge becomes a condition on the third vertex alone. Write it as the hyperedge \((P_1,P_2,\cdot)\) with pins \(P_1,P_2\) of product \(\pi\), for example the two unit values at any exponents with that sum.
- One unit vertex: Result 2(2) bounds \(n_v\). Guess it; the unit vertex becomes a pin.
- A hyperedge containing a zero register needs label 0 and imposes nothing else.

The guessed values give \(\Pi_k\): linear equations among the \(n_v\) with the residue conditions. The rewritten non-unit hyperedges, with pins and registers only, give \(I_k\). The two systems share no variables, so feasibility of \(I\) under the guess is the conjunction. There are finitely many guesses, and each solution of \(I\) realizes one of them. \(\square\)

**Consequence for the Pell route.** In any construction using only pins, registers and units, the unit exponents form a Presburger component that is disconnected from the registers after finitely many case distinctions. Exponent addition (Result 1) is thick and exact, but it is not coupled to anything. The route "registers carry Lucas values, exponents add, divisibility of Lucas values defines multiplication" therefore cannot be realized in this class. If units help at all, they must act through free (unrestricted, two-dimensional) vertices; see Result 5.

---

## Result 4. Reading a product into a register; a thick divisibility relation

**Statement.**
1. (Product reader, any nondegenerate cube.) Let \(x,y\) be vertices of slots 1, 2 (of any kind). Let \(q_3\) be a pin and \(z=p_3+wq_3\) a register of slot 3 with \(p_3,q_3\) independent. Put label \(c_2\neq0\) on \((x,y,q_3)\) and \(c\) on \((x,y,z)\). Then these two hyperedges hold iff
\[
xy=\pi_0+w\rho ,
\]
where \(\pi_0,\rho\) are fixed by \(\ell(\pi_0q_3)=c_2,\ \ell(\pi_0p_3)=c,\ \ell(\rho q_3)=0,\ \ell(\rho p_3)=-c_2\). Here \(\rho\neq0\) and \(\pi_0\notin\mathbb Q\rho\). The same holds for any arrangement of slots.
2. (Squaring, field type.) In the standard cube, take registers \(x=s+\omega\), \(y=t+\omega\), the pin \(1\) with label 1 and \(z=-\omega+w\) with label \(c\). Then \(t=1-\mathsf T-s\) and \(w=c-\mathsf n+\mathsf T+(1-\mathsf T)s-s^2\). So the squaring gadget holds for field type, and chains of it force doubly exponential witnesses.
3. (Divisibility.) In the standard cube, let \(y=t+\omega\) be a register of slot 2, \(x\) a free vertex of slot 1, and apply (1) with \(q_3=1\), \(c_2=1\), \(p_3=a-\omega\), \(c=a-\mathsf T\) (so \(z=(a+w)-\omega\)). The resulting relation between the registers \(t,w\), after eliminating \(x\), is
\[
D(t,w):\qquad f(t)\mid w-t,\qquad f(t)=N(t+\omega)=t^2+\mathsf Tt+\mathsf n .
\]
The witness is \(x=1+k(t+\sigma\omega)\) with \(w=t+kf(t)\). Varying the reader line gives \(f(t)\mid w-\lambda t-\mu\) for other fixed \(\lambda,\mu\). For a general field-type cube the relation is \(\pi(w)\in y(t)L_1\).
4. For every \(t\), the set of \(w\) with \(D(t,w)\) is a full residue class modulo \(|f(t)|\). So \(D\) is a binary relation with infinite fibres. This holds for none of the curve relations (affine copies, squaring) and for no one-hyperedge relation on three registers in a field.

**Status.** PROVED.

**Proof.** (1) The first label gives \(\ell(xyq_3)=c_2\). The second gives \(\ell(xyp_3)+w\,\ell(xyq_3)=c\), i.e. \(\ell(xyp_3)=c-c_2w\). The map \(\pi\mapsto(\ell(\pi q_3),\ell(\pi p_3))\) is a bijection \(K\to\mathbb Q^2\), so \(xy\) is the stated point. \(\rho\neq0\) because \(c_2\neq0\), and \(\ell(\pi_0q_3)\neq0=\ell(\rho q_3)\) gives \(\pi_0\notin\mathbb Q\rho\). The converse is the same computation.

(2) \(xy=st-\mathsf n+(s+t+\mathsf T)\omega\), so \(\ell(xy)=s+t+\mathsf T=1\). Next, \(\ell(xy\cdot(-\omega))=-(st-\mathsf n)-\mathsf T(s+t+\mathsf T)=-st+\mathsf n-\mathsf T\), so the second label reads \(-st+\mathsf n-\mathsf T+w=c\). Substitute \(t\).

(3) By (1), \(x(t+\omega)=\pi_0+w\rho\). Check: for \(\pi=w'+\omega\), \(\ell(\pi\cdot1)=1\) and \(\ell(\pi(a-\omega))=a-w'-\mathsf T\), so \(\ell(\pi z)=a-\mathsf T-w'+w\), which equals \(c\) iff \(w'=w\). Hence \(x=(w+\omega)/(t+\omega)=1+(w-t)/(t+\omega)=1+(w-t)(t+\sigma\omega)/f(t)\). In the basis \(1,\omega\), \(t+\sigma\omega=(t+\mathsf T)-\omega\) has coprime coordinates. So \(x\in\mathcal O\) iff \(f(t)\mid w-t\). Then \(x=1+k(t+\sigma\omega)\) with \(k=(w-t)/f(t)\). General reader lines \(\pi_0+w\rho=(a_0+wa_1)+(b_0+wb_1)\omega\) give, through \(\mathcal O/(t+\omega)\cong\mathbb Z/f(t)\) (\(\omega\mapsto-t\)), the condition \(f(t)\mid a_0-b_0t+w(a_1-b_1t)\).

(4) For fixed \(t\) the condition is \(w\equiv t\pmod{f(t)}\), and \(f(t)\neq0\) because \(f\) has nonsquare discriminant. One hyperedge on three field registers has only thin solution sets (`OneValuePairingExtensions/ArityAndOutputs.md`, Result 6, partial negative: no constant coefficient next to two varying registers). \(\square\)

---

## Result 5. A free vertex has at most one register partner

**Statement.** Let \(X\) be a vertex of slot 1 with no line restriction. Let \(A(t)=a_1+tb_1\) and \(B(t')=a_2+t'b_2\), with \(\Delta(b_1,b_2)\neq0\), be the tie elements of two hyperedges \(\mathrm{Tr}(A(t)X)=c_1\), \(\mathrm{Tr}(B(t')X)=c_2\). Each such hyperedge consists of \(X\), a register and a pin, so its tie element is \(\theta\cdot\text{pin}\cdot\text{line}\). Then every solution with \(X\neq0\) has \(\min(|t|,|t'|)\le C\), with \(C\) computable. If \(X=0\), then \(c_1=c_2=0\) and \(t,t'\) are unconstrained by these hyperedges.

So the thick relation of Result 4(3) uses up the free vertex. A second, independent register partner reduces the relation between the two partners to "one of them is bounded", which is thin.

**Status.** PROVED. The twisted variant below is a SKETCH.

**Proof.** Solving the two equations \(AX+\sigma A\sigma X=c_1\), \(BX+\sigma B\sigma X=c_2\) gives \(X=(c_1\sigma B-c_2\sigma A)/\Delta(A,B)\). As \(X\) lies in a lattice, \(X\neq0\) implies \(|N(X)|\ge m>0\). Also \(N(\Delta)=-\Delta^2\) and \(|N(c_1B-c_2A)|\le C_1(1+|t|+|t'|)^2\). Write \(\Delta(A,B)=\delta\,r(t,t')\) with \(r(t,t')=\kappa(t+\alpha)(t'+\beta)+\gamma\), where \(\kappa=\Delta(b_1,b_2)/\delta\neq0\). Then \(|r|\le C_2(1+|t|+|t'|)\). If \(|t|,|t'|\ge M\) for a suitable \(M\), then \(|r|\ge|\kappa||t||t'|/4-|\gamma|\), so \(|\kappa||t||t'|/4\le 3C_2\max(|t|,|t'|)+|\gamma|\), which bounds \(\min(|t|,|t'|)\). \(\square\)

**Remark (twisted ties; SKETCH).** If \(X\) also shares a hyperedge with a unit vertex \(u=\pm\varepsilon^N\), substituting \(X'=uX\) turns one tie into \(\mathrm{Tr}(u^{-1}B(t')X')\). The same computation then gives \(\min(|t|,|t'|)\le C\,\varepsilon^{c|N|}\), except for at most one \(N\), where \(\Delta(b_1,u^{-1}b_2)=0\). This is the only place found where a unit exponent can be coupled to registers of unbounded size, and the size is exponential in \(N\). Free vertices are the reason Result 3 does not cover all instances.

---

## Result 6. What the Pell route is missing

**Statement (status of the Pell route).** Definability of units and of multiplication of units holds: Result 1, exactly in the standard cube. Coupling exponents to registers fails for every instance built from pins, registers and units (Results 2 and 3). The relations among registers known so far in a real quadratic cube are:
- binary curves: affine copies and squaring (Result 4(2));
- one-hyperedge trilinear relations, which are thin;
- the binary divisibility relations \(f(t)\mid w-\lambda t-\mu\), whose moduli are values of a fixed binary quadratic form (Result 4(3));
- through free vertices, couplings to unit exponents with registers of size \(\exp(O(|N|))\) (Result 5, remark).

To run a Matiyasevich-type argument one needs one of the following. Neither is provided by any gadget above.
1. A relation \(M\mid W\) between two quantities that are both carried by registers, rather than a fixed-form modulus. Lucas divisibility \(U_m\mid U_n\) is a special case.
2. A thick ternary relation on registers, such as \(w=st+\text{affine}\) or \(w=s+t\).

**Status.** KILLED as stated (for instances without free vertices, by Result 3). OPEN in general. The decidability of the existential theory of \((\mathbb Z;\ \text{affine maps},\ s\mapsto s^2,\ D_{\lambda,\mu})\) is the sharpest concrete question these gadgets lead to. If that theory is undecidable for the specific affine maps and quadratics realized by copy and squaring gadgets in the standard cube, then that cube is undecidable. We do not know the answer.

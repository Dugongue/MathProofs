# One prescribed value per hyperedge: arity, outputs and noncommutative scalars

Throughout, a *d-linear integral form* is a multilinear map \(T:\mathbb Z^{m_1}\times\cdots\times\mathbb Z^{m_d}\to\mathbb Z\). The problem \(\mathrm{PAIR}(T)\) takes a finite \(d\)-partite \(d\)-uniform hypergraph (one vertex class per slot) with binary integer labels \(c_e\) on its hyperedges and asks for integral vectors at the vertices with \(T(x_{e,1},\dots,x_{e,d})=c_e\) on every hyperedge. For \(d=2\) this is the scalar problem of `OneValueIntegralPairings/Scalar.md`, whose Theorem 1 gives P / NP-complete / c.e.-complete at rational rank \(\le1\) / \(2\) / \(\ge3\). Reductions are polynomial-time many-one; "c.e.-complete" is under computable many-one reductions. Positive instances of every \(\mathrm{PAIR}(T)\) are enumerable, so c.e.-hardness always means c.e.-completeness.

The *radical* of slot \(i\) is \(R_i=\{x:T(\dots,x,\dots)\equiv0\}\) with \(x\) in slot \(i\). It is a saturated sublattice, \(T\) descends to the free quotients, and integral vectors lift, so \(\mathrm{PAIR}(T)\) and \(\mathrm{PAIR}(\bar T)\) are equivalent by identity maps on instances. We call \(T\) *nondegenerate* when every \(R_i=0\). A slot vector is a *pure tuple* when it is one vector in each of the other \(d-1\) slots.

---

## Result 1. The integral frame lemma holds in every arity

**Statement.** Let \(T\) be a nondegenerate d-linear integral form, \(d\ge2\), with standard bases \(e^{(i)}_1,\dots,e^{(i)}_{m_i}\). Add frame vertices \(a^{(i)}_1,\dots,a^{(i)}_{m_i}\) in every slot and prescribe the full table \(T(a^{(1)}_{j_1},\dots,a^{(d)}_{j_d})=T(e^{(1)}_{j_1},\dots,e^{(d)}_{j_d})\). In every integral solution the frame matrices \(P_i=[a^{(i)}_1\cdots a^{(i)}_{m_i}]\) are unimodular and \((P_1^{-1},\dots,P_d^{-1})\) is an integral automorphism of \(T\). Consequently, after this normalization, a further vertex \(u\) in slot 1 whose values against all frame tuples are prescribed as \(T(w,e^{(2)}_{j_2},\dots)\) equals \(w\). Any fixed integral vector can be *pinned* in any slot.

**Extends.** The frame lemma of `OneValueIntegralPairings/TwoOutputs.md` (section "Pinning and restricting the two input lattices"), which is the case \(d=2\) proved by a powers argument. The proof below is shorter and arity-free.

**Status.** PROVED.

**Proof.** Multilinearity gives \(T(P_1x_1,\dots,P_dx_d)=T(x_1,\dots,x_d)\) for all integral, hence all rational, \(x_i\). If \(P_1x=0\) then \(T(x,x_2,\dots,x_d)=T(0,P_2x_2,\dots)=0\) for all \(x_2,\dots\), so \(x\in R_1=0\). Thus every \(P_i\) is rationally invertible.

Fix a slot, say \(d\). Let \(M\) be the \(m_d\times(m_1\cdots m_{d-1})\) integral matrix with \(T(x_1,\dots,x_d)=x_d^{\mathsf T}M(x_1\otimes\cdots\otimes x_{d-1})\). Nondegeneracy in slot \(d\) says \(M\) has full row rank, so \(\Lambda=M\mathbb Z^{m_1\cdots m_{d-1}}\) is a full-rank sublattice of \(\mathbb Z^{m_d}\). The invariance reads \(P_d^{\mathsf T}M(P_1\otimes\cdots\otimes P_{d-1})=M\), so
\[
P_d^{-\mathsf T}\Lambda=M(P_1\otimes\cdots\otimes P_{d-1})\mathbb Z^{N}\subseteq M\mathbb Z^N=\Lambda ,
\]
because the Kronecker product of integral matrices is integral. A rational linear map carrying a full lattice into itself has integral determinant, so \(\det P_d^{-1}\in\mathbb Z\). Also \(\det P_d\in\mathbb Z\) since \(P_d\) is integral, and the product is 1. Hence \(\det P_d=\pm1\) and \(P_d\in\mathrm{GL}_{m_d}(\mathbb Z)\). The same argument applies to every slot.

Replacing every slot-\(i\) vertex \(x\) by \(P_i^{-1}x\) keeps all vectors integral and all labels unchanged, and sends the frame to the standard bases. Then for the extra vertex, \(T(u-w,e^{(2)}_{j_2},\dots,e^{(d)}_{j_d})=0\) for all indices, so \(u-w\in R_1=0\). \(\square\)

**Self-audit.** Smallest case \(d=3\), \(T=xyz\) on \(\mathbb Z\): the single frame edge with label 1 forces \(P_1P_2P_3=1\) with integers, so all are \(\pm1\). This agrees with the lemma. Where a rational automorphism such as \((2,\tfrac12,1)\) exists, it is never realized by integral frames, which is exactly what the lattice argument shows.

**Why new.** The repository contains only the bilinear case (`TwoOutputs.md`, `BilinearDiophantineUndecidability/PROOF.md`). No multilinear one-value statement was found under `RankTwo*`, `Manin*`, `Top*`, `Crossover*` or `BilinearDiophantineUndecidability`.

---

## Result 2. Affine lines are cut out by finitely many one-value tests

**Statement.** Let \(T\) be nondegenerate d-linear, \(d\ge2\), and let \(e\neq0\) and \(a\) be rational vectors in slot 1. There are finitely many integral pure tuples \(f^{(1)},\dots,f^{(s)}\), depending only on \(T,e\), such that the integral vectors \(x\) of slot 1 with \(T(x,f^{(k)})=T(a,f^{(k)})\) for all \(k\) are exactly the integral points of \(a+\mathbb Qe\). Together with Result 1 (pin the tuples), every instance of \(\mathrm{PAIR}\) can restrict any chosen variable vertex to an affine line, with fixed overhead.

**Status.** PROVED.

**Proof.** Put \(\beta=T(e,\cdot)\), a nonzero \((d-1)\)-linear form, and for any \(x\) put \(\alpha=T(x,\cdot)\).

*Claim.* If \(\alpha\) vanishes at every pure tuple at which \(\beta\) vanishes, then \(\alpha=c\beta\) for a rational \(c\). Induct on \(k=d-1\). For \(k=1\) both are linear functionals and kernel inclusion gives proportionality. For \(k\ge2\) fix the first argument \(f\). If \(\beta(f,\cdot)\ne0\), the induction hypothesis gives \(\alpha(f,\cdot)=c(f)\beta(f,\cdot)\). If \(\beta(f,\cdot)=0\), every tuple starting with \(f\) is a zero of \(\beta\), so \(\alpha(f,\cdot)=0\). Let \(K=\{f:\beta(f,\cdot)=0\}\), a proper subspace. For \(f,g\notin K\) with \(\beta(f,\cdot),\beta(g,\cdot)\) independent, \(f+g\notin K\). Comparing \(\alpha(f+g,\cdot)=c(f+g)(\beta(f,\cdot)+\beta(g,\cdot))\) with \(c(f)\beta(f,\cdot)+c(g)\beta(g,\cdot)\) gives \(c(f)=c(g)\). If instead \(\beta(g,\cdot)=\mu\beta(f,\cdot)\), then \(g-\mu f\in K\) and \(\alpha(g,\cdot)=\mu c(f)\beta(f,\cdot)=c(f)\beta(g,\cdot)\). Hence \(c\) is constant off \(K\), and \(\alpha=c\beta\) everywhere.

Now let \(F\) be the span of the functionals \(T(\cdot,f)\) over pure tuples \(f\) with \(T(e,f)=0\). Then \(F\subseteq e^\perp\). If \(F\neq e^\perp\), some \(x\notin\mathbb Qe\) is annihilated by \(F\). By the claim \(T(x,\cdot)=cT(e,\cdot)\), so \(x-ce\in R_1=0\), a contradiction. Choose finitely many such tuples whose functionals span \(e^\perp\), and clear denominators. The tests force \(x-a\in(e^\perp)^\perp=\mathbb Qe\), and every point of \(a+\mathbb Qe\) passes. Labels \(T(a,f^{(k)})\) are integers whenever \(a\) is integral, or more generally whenever the line contains integral points. \(\square\)

**Remark (failure for planes).** The analogous statement for 2-planes is false. For the field tensor \(\ell(xyz)\) on \(\mathbb Q(i)\) the slot-2,3 forms of two independent slices (dot product and determinant) have no common nonzero rational pure zero. So only lines are claimed.

---

## Result 3. For arity three or more the polynomial-time phase disappears

**Statement.** Let \(d\ge3\).
1. For every nonzero d-linear integral form \(T\), \(\mathrm{PAIR}(T)\) is NP-hard, already with a fixed finite label alphabet depending on \(T\).
2. If \(T\) has rational rank one (it is \(c\,\lambda_1\otimes\cdots\otimes\lambda_d\)), \(\mathrm{PAIR}(T)\) is NP-complete. Membership uses no factoring.

**Extends.** The rank-zero/one P phase of `Scalar.md` Theorem 1. The bilinear rank-one algorithm (tree propagation and an lcm) has no analogue: with three factors a prime label must be carried by exactly one endpoint.

**Status.** PROVED.

**Proof of membership (2).** A rank-one integral form is \(T=c\prod_i\lambda_i(x_i)\) with primitive integral functionals \(\lambda_i\) and \(c\in\mathbb Z\setminus0\): proportionality of the factors is rational, choose primitive representatives, and integrality of \(c\) follows from \(\lambda_i(\mathbb Z^{m_i})=\mathbb Z\). So the instance asks for integers \(s_v=\lambda(x_v)\) with \(c\prod s=c_e\). Call a vertex active if it lies on a nonzero label. A zero label all of whose vertices are active rejects. Otherwise put \(s_v=0\) at inactive vertices: every zero hyperedge then contains a zero, and nonzero hyperedges contain only active vertices. An active vertex satisfies \(0<|s_v|\le|c_e|\) for any incident nonzero label. A certificate lists these integers in binary, of length at most the label length, and is checked by multiplication. Lift each \(s_v\) to \(s_vt_i\) with a fixed \(t_i\), \(\lambda_i(t_i)=1\).

**Proof of hardness for \(c\,xyz\).** Divide labels by \(c\). We reduce positive 1-in-3-SAT, which is NP-complete (Schaefer, *The complexity of satisfiability problems*, STOC 1978). The instance has clauses of three variables, true when exactly one variable is true.
- *Units.* Vertices \(a_0\in X,b_0\in Y,c_0\in Z\) with label 1 on \((a_0,b_0,c_0)\). All three are \(\pm1\).
- *Masters.* For each variable \(v\), a vertex \(m_v\in X\) and fresh \(b_v\in Y\) with label 2 on \((m_v,b_v,c_0)\). So \(|m_v|\in\{1,2\}\).
- *Absolute copies.* To copy \(|p|\) from \(p\in X\) to \(o\in Y\), use a fresh \(w\in Z\) and labels 2 on \((p,b_0,w)\) and \((a_0,o,w)\). Then \(|p||w|=2=|o||w|\). Copies \(X\to Z\) use a fresh \(Y\)-vertex symmetrically, and \(Y\to X\) uses \((o',b_0,w)\) and \((a_0,o,w)\). So each occurrence of \(v\) gets its own vertex \(o\) in any desired part with \(|o|=|m_v|\).
- *Clauses.* For a clause \((v_1,v_2,v_3)\) take occurrence vertices \(o_1\in X,o_2\in Y,o_3\in Z\) and label 2 on \((o_1,o_2,o_3)\).

Given a satisfying assignment, set units to 1, \(m_v=2\) for true and 1 for false, every copy equal to its master, \(b_v=w=2/m_v\). Every label checks, and a clause product is 2 because exactly one factor is 2. Conversely, in any integral solution put \(v\) true iff \(|m_v|=2\). The clause hyperedge has \(|o_1o_2o_3|=2\) with each \(|o_k|\in\{1,2\}\), so exactly one variable is true. Signs are irrelevant in this direction. The alphabet is \(\{c,2c\}\). For \(d>3\) add unit vertices \(a_0^{(i)}\) in slots \(4,\dots,d\) to every hyperedge (the unit hyperedge forces them to \(\pm1\)), so (2) holds for all \(d\ge3\).

**Proof of (1).** Remove radicals. Choose integral \(e,f,g,h_4,\dots,h_d\) with \(T(e,f,g,h_4,\dots)\ne0\). Pin \(h_4,\dots,h_d\) (Result 1) and include them in every hyperedge. The resulting trilinear slice \(T'\) is nonzero. Apply Result 2 to \(T\) itself with lines \(\mathbb Qe,\mathbb Qf,\mathbb Qg\) in slots 1–3 (zero tests against pinned pure tuples). Every variable of slot 1 is now \(s\,e'\) with \(e'\) primitive in \(\mathbb Qe\) and \(s\in\mathbb Z\), and similarly for slots 2 and 3. The hyperedge values are \(t\,s_1s_2s_3\) with \(t=T(e',f',g',h_4,\dots)\ne0\). The construction above, run on these restricted variables with labels multiplied by \(t\), is a reduction from positive 1-in-3-SAT. Frame, pin and zero-test labels are fixed values of \(T\), so the alphabet is finite. \(\square\)

**Self-audit.** In this reduction signs never need control, because the reverse direction uses absolute values only and the forward direction uses positive values. The NP certificate uses divisors directly, so the coprime-base machinery is unnecessary. Smallest instance by hand: the single clause \((v_1,v_2,v_3)\) has the solutions \((|m_{v_1}|,|m_{v_2}|,|m_{v_3}|)\in\{(2,1,1),(1,2,1),(1,1,2)\}\) and no others, since an absolute copy forces equality with its master and the clause forces a product of 2.

**Why new.** A repository search for multilinear or trilinear one-value problems, tensor completion with integer factors, and 1-in-3 SAT found no overlap. The search returned rank-one tensor completion over the reals (uniqueness questions), not integer feasibility.

**Weakest step.** None beyond citing Schaefer's theorem for positive 1-in-3-SAT, which is standard.

---

## Result 4. Forms with a rank-one flattening, and large slices

**Statement.** Let \(T\) be a trilinear integral form.
1. If some bilinear slice \(T(\cdot,\cdot,g)\) (in any of the three directions, \(g\) integral) has rational rank \(\ge3\), then \(\mathrm{PAIR}(T)\) is c.e.-complete. More generally, for \(d\)-linear \(T\), a bilinear slice obtained by fixing \(d-2\) slots with rank \(\ge3\) gives c.e.-completeness.
2. Suppose \(T=\lambda(x)B(y,z)\) after radical removal (slot 1 has rank one), with \(B\) integral bilinear of rank \(r\). Then \(\mathrm{PAIR}(T)\) is NP-complete for \(r\in\{1,2\}\) and c.e.-complete for \(r\ge3\). The same holds for \(d\)-linear forms \(\lambda_1\otimes\cdots\otimes\lambda_{d-2}\otimes B\).

**Status.** PROVED.

**Proof.** (1) Remove radicals and pin \(g\) by Result 1. Map a \(\mathrm{PAIR}(T_g)\) instance to the hypergraph whose hyperedges are \((i,j,\text{pin})\) with the same labels, plus the frame. In any solution normalize by Result 1. The pin becomes \(g\), and the normalized slot-1 and slot-2 vertices solve the bilinear instance. The forward direction is immediate. \(T_g\) is an integral bilinear form of rank \(\ge3\), so `Scalar.md` Theorem 1 gives c.e.-hardness.

(2) Upper bound for \(r\le2\). Write \(s_a=\lambda(x_a)\in\mathbb Z\) (\(\lambda\) is primitive). A slot-1 vertex touching a nonzero label is active, and \(0<|s_a|\le\) that label. Set inactive \(s_a=0\). Guess the active \(s_a\) in binary and divide: each hyperedge with active \(a\) becomes the bilinear constraint \(B(y_b,z_c)=c_e/s_a\), rejecting non-divisibility. Hyperedges with inactive \(a\) carry label 0 by definition and are satisfied. Merge repeated constraints on the same pair \((b,c)\), rejecting conflicts. What remains is a \(\mathrm{PAIR}(B)\) instance, in NP by `Scalar.md` Theorem 1 for rank \(\le2\). Conversely every solution yields these guesses. Lower bound: Result 3(1). For \(r\ge3\), pin \(x\) with \(\lambda(x)=1\) and apply (1). The \(d\)-linear version guesses the \(d-2\) scalar factors in the same way. \(\square\)

---

## Result 5. The split cube encodes integer arithmetic; a complete phase table for diagonal forms

**Statement.**
1. Let \(T\) be a trilinear integral form, made nondegenerate by removing radicals. Suppose there are rational 2-planes \(X',Y',Z'\) in the three slots such that \(T|_{X'\times Y'\times Z'}\) is rationally equivalent to the split cube \(\langle2\rangle=x_1y_1z_1+x_2y_2z_2\). Then \(\mathrm{PAIR}(T)\) is c.e.-complete. In particular the split cube itself is c.e.-complete, although each of its slices has rank at most two.
2. (Phase table.) For a diagonal integral d-linear form \(D=\sum_{k=1}^r d_k\,x^{(1)}_k\cdots x^{(d)}_k\) with all \(d_k\neq0\):

| arity \(d\) | \(r=1\) | \(r=2\) | \(r\ge3\) |
|---|---|---|---|
| 1 | P | P | P |
| 2 | P | NP-complete | c.e.-complete |
| \(\ge3\) | NP-complete | c.e.-complete | c.e.-complete |

So every threshold drops by one as the arity passes from two to three, and the polynomial-time phase vanishes.

**Extends.** `Scalar.md` Theorem 1 (the row \(d=2\)). It also settles \(2\times2\times2\) forms in the split case (see Result 6).

**Status.** PROVED.

**Proof of (1).** Pin the frame (Result 1). Choose rational bases of the planes in which the restriction is \(x_1y_1z_1+x_2y_2z_2\); the coefficients are absorbed into the bases. Let \(L_X,L_Y,L_Z\subset\mathbb Q^2\) be the plane coordinates of the integral points of \(X',Y',Z'\). These are full lattices, and we fix \(N\ge1\) with \(N\mathbb Z^2\subseteq L_\bullet\subseteq N^{-1}\mathbb Z^2\). Write \(L_X\cap(\mathbb Q\times0)=g_X\mathbb Z\times0\), \(L_Y\cap(\mathbb Q\times0)=g_Y\mathbb Z\times0\) and \(L_Z\cap(0\times\mathbb Q)=0\times h_Z\mathbb Z\). Here \(g_X,g_Y,h_Z\in N^{-1}\mathbb Z\setminus0\). Put
\[
\alpha=N^3g_Xg_Y,\qquad \beta=N,\qquad \gamma=N^4h_Z .
\]
These lie in \(N\mathbb Z\), so \((0,\alpha)\in L_X\), \((0,\beta)\in L_Y\) and \((\gamma,0)\in L_Z\).

*Registers.* An **X-register** is a slot-1 vertex restricted to the affine line \(\{(x_1,\alpha)\}\subset X'\), by Result 2 applied to the line \(a+\mathbb Qe\) in \(\mathbb Q^{m_1}\). Its integral points are exactly \((g_Xu,\alpha)\) with \(u\in\mathbb Z\), and \(u\) is its *value*. Similarly a **Y-register** is \((g_Yv,\beta)\) and a **Z-register** is \((\gamma,h_Zw)\). Registers are forced to a constant value by one more test against pinned plane vectors, for example \((N,0),(N,0)\) for an X-register.

*Gadgets.* All values below are values of \(T\) on integral points, hence integers, so every prescribed label is legitimate.
- (Product) For registers \(u,v,w\) in slots 1, 2, 3: \(T=g_Xg_Y\gamma\,uv+\alpha\beta h_Z\,w=\kappa(uv+w)\) with \(\kappa=N^4g_Xg_Yh_Z\ne0\). Prescribing \(\kappa m\) imposes \(uv+w=m\).
- (Copy between slots 1 and 3) Pin the slot-2 vector \(y=(N\alpha h_Z,\mp N\gamma g_X)\). It lies in \(N\mathbb Z^2\), because \(\alpha h_Z=N^3g_Xg_Yh_Z\in\mathbb Z\) and \(\gamma g_X\in N^2\mathbb Z\). Then \(T=N\alpha\gamma g_Xh_Z\,(u\mp w)\), so we can impose \(u\mp w=m\) for any integer \(m\).
- (Copy between slots 2 and 3) Pin \(x=(N\beta h_Z,\mp N\gamma g_Y)\in N\mathbb Z^2\). Then \(T=N\beta\gamma g_Yh_Z\,(v\mp w)\).

So integer unknowns carried by registers support: equality and integer shifts (\(w=u+m\)), negation, constants, and multiplication \(w=uv\). For multiplication, impose \(uv+p=0\), then \(q+p=0\) with an X-register \(q\), then \(q-w=0\). Every unknown can be copied into a register of any slot.

*Addition.* For integers with \(z\neq0\),
\[
z=x+y\iff (xz+1)(yz+1)=z^2(xy+1)+1 ,
\]
since the difference of the two sides is \(z(x+y-z)\). This is Julia Robinson's classical definition of addition from successor and multiplication. To avoid the case \(z=0\), set \(\tilde x=2x\), \(\tilde y=2y+1\), \(\tilde z=2z+1\) by product gates with the constant 2 and shifts. Then \(\tilde z\) is odd, hence nonzero, and \(\tilde x+\tilde y=\tilde z\iff x+y=z\). Apply the identity to \(\tilde x,\tilde y,\tilde z\), building each side from product and shift gates and equating them.

*Reduction.* A polynomial \(P\in\mathbb Z[n,t_1,\dots,t_k]\) compiles to gates \(w=uv\), \(w=u+v\), \(w=\text{const}\), and each gate compiles to finitely many hyperedges as above. All tests, pins and the frame are fixed, so the instance has polynomial size. Its solutions restrict to integer solutions of \(P(n,t)=0\), and every integer solution extends: set every register at its intended value and every auxiliary vertex as the gadgets dictate. By the Davis–Putnam–Robinson–Matiyasevich theorem a c.e.-complete set is \(\{n:\exists t\,P(n,t)=0\}\) for a fixed \(P\), and \(n\mapsto\) instance is computable. Enumeration gives the upper bound. \(\square\)

**Proof of (2).** \(d=1\): each vertex has its own linear constraints \(\sum d_kx_k=c\), feasible iff the labels on the vertex agree and \(\gcd(d_k)\mid c\). Row \(d=2\) is `Scalar.md` Theorem 1, since a diagonal form has rational rank \(r\). For \(d\ge3\), \(r=1\) is Result 3(2). For \(r\ge2\), pin all-ones vectors in slots \(4,\dots,d\) to reach the trilinear diagonal form. Its restriction to the coordinate planes \(\langle e_1,e_2\rangle\) is \(d_1x_1y_1z_1+d_2x_2y_2z_2\), which becomes \(\langle2\rangle\) after rescaling \(x_1\mapsto d_1x_1\), \(x_2\mapsto d_2x_2\). Apply (1). \(\square\)

**Self-audit.** For the standard split cube on \(\mathbb Z^2\) (\(N=1\)) the gadgets reduce to: X-register \((u,1)\), Y-register \((v,1)\), Z-register \((1,w)\). Product \(T=uv+w\). Copies with pinned \(y=(1,\mp1)\) give \(u\mp w\), and with pinned \(x=(1,\mp1)\) give \(v\mp w\). Each was checked by expanding \(x_1y_1z_1+x_2y_2z_2\). The general-lattice choice of \(\alpha,\beta,\gamma\) was checked by tracking membership in \(N^{-1}\mathbb Z\) factor by factor. The Robinson identity was checked by expansion.

**Why new.** The repository's c.e.-hardness results all pass through a bilinear form of rank \(\ge3\) (Shitov's matrix) or a quadratic-field dot product of width \(\ge3\) (`HighRank.md`, `Gaussian.md`). Here no slice has rank above two; undecidability comes from three varying slots. No multilinear analogue was found in the repository.

**Weakest step.** Result 2 is applied to lines in the big ambient space, not just within the plane. This is legitimate because the restricted variable then lies on the line in \(\mathbb Q^{m_1}\), and the plane coordinates of its integral points are as stated.

---

## Result 6. Bhargava cubes: degenerate, split and nonsplit

**Statement.** Let \(A=(a_{ijk})\in\mathbb Z^{2\times2\times2}\) and \(T_A=\sum a_{ijk}x_iy_jz_k\). Let \(M_1,M_2\) be its slot-1 slices and \(q_A(s,t)=\det(sM_1+tM_2)\). (By Bhargava, *Higher composition laws I*, Ann. of Math. 2004, §2.1, the discriminant of \(q_A\) is the discriminant of the cube, i.e. Cayley's hyperdeterminant. This is used only as a name; the theorem is stated in terms of \(q_A\).)
1. If \(A=0\), the problem is trivial.
2. If \(A\neq0\) and \(T_A\) is degenerate (some slot has nonzero radical), then \(\mathrm{PAIR}(T_A)\) is NP-complete. In this case \(\operatorname{disc}q_A=0\).
3. If \(\operatorname{disc}q_A\) is a nonzero perfect square, \(\mathrm{PAIR}(T_A)\) is c.e.-complete.
4. In the remaining cases, a nondegenerate cube with \(\operatorname{disc}q_A\) either zero (dual-number type) or a nonsquare (quadratic-field type), \(\mathrm{PAIR}(T_A)\) is NP-hard. Its decidability is **open**.
5. (Larger shapes.) Every nondegenerate trilinear form of shape \(2\times2\times m\) with \(m\in\{3,4\}\) is c.e.-complete. More generally, \(T\) is c.e.-complete as soon as two slices in one direction, restricted to some \(2\times2\) block, are rank-one matrices \(ab^{\mathsf T},cd^{\mathsf T}\) with \(a,c\) independent and \(b,d\) independent.

**Status.** (1), (2), (3), (5) PROVED. (4) PROVED for NP-hardness; the upper bound is OPEN.

**Proof.** (2) A nonzero radical in slot 1 makes the slices dependent, so \(T_A=\lambda\otimes B\) with \(B\) of rank 1 or 2. Result 4(2) gives NP-completeness, and \(q_A=(s+ct)^2\det M_1\) (or the analogue) has discriminant zero. A nonzero radical in slot 2 or 3 makes every member of the pencil singular, so \(q_A\equiv0\). In that case \(T_A=\mu(y)C(x,z)\) or \(\nu(z)C(x,y)\), again covered by Result 4(2).

Nondegenerate cubes have regular pencils. Suppose every member of \(\mathrm{span}(M_1,M_2)\) is singular, and write the two independent slices as \(M_1=ab^{\mathsf T}\), \(M_2=cd^{\mathsf T}\), both nonzero of rank one. If \(a,c\) were independent and \(b,d\) independent, then \(M_1+M_2=[a\ c][b\ d]^{\mathsf T}\) would be invertible. Hence \(c\parallel a\) (every slice has image in \(\mathbb Qa\), a radical in the slot paired with \(a\)) or \(d\parallel b\) (every slice kills \(b^\perp\), a radical in the other slot). Either way the cube is degenerate.

(3) Let \(\operatorname{disc}q_A=\delta^2\neq0\). Then \(q_A\) has two distinct rational projective roots. After a rational change of the slot-1 basis the slices \(M_1',M_2'\) are both singular and nonzero, so \(M_1'=ab^{\mathsf T}\) and \(M_2'=cd^{\mathsf T}\). Then \(q=st\det[a\,c]\det[b\,d]\) is not identically zero, so \(a,c\) are independent and \(b,d\) are independent. In the coordinates \(y'=(a\cdot y,c\cdot y)\), \(z'=(b\cdot z,d\cdot z)\) we get \(T_A=x'_1y'_1z'_1+x'_2y'_2z'_2\). Result 5(1) applies with \(X',Y',Z'\) the whole slots.

(4) NP-hardness is Result 3(1). For the classification of types: a regular pencil contains an invertible member \(M\), and \(M^{-1}M'\) for an independent member is nonscalar. Its characteristic polynomial has a repeated rational root (Jordan block: the dual-number tensor \(x_0y_0z_1+x_0y_1z_0+x_1y_0z_0\)) or is irreducible (multiplication tensor \(\ell(xyz)\) of a quadratic field). Accordingly \(\operatorname{disc}q_A\) is zero or a nonsquare.

(5) For the general criterion, restricting to the two slices' span, the block and the third slot gives the pencil \(\mathrm{span}(ab^{\mathsf T},cd^{\mathsf T})\), which is split exactly as in (3); apply Result 5(1). For shape \(2\times2\times m\), the slot-3 slices form a subspace \(V\subseteq M_2(\mathbb Q)\) of dimension \(m\). If \(m=4\), \(V\) contains \(E_{11},E_{22}\). If \(m=3\), \(V=\{M:\operatorname{tr}(\Phi M)=0\}\) with \(\Phi\neq0\), and \(ab^{\mathsf T}\in V\iff b^{\mathsf T}\Phi a=0\). If \(\Phi\) is invertible, choose independent \(a,c\) and nonzero \(b\perp\Phi a\), \(d\perp\Phi c\). Since \(\Phi a,\Phi c\) are independent, so are \(b,d\). If \(\Phi=pq^{\mathsf T}\), the condition is \((q\cdot a)(b\cdot p)=0\). Take \(a_0\perp q\) with any \(b_1\), and \(b_0\perp p\) with any \(a_1\), choosing \(a_1\) independent of \(a_0\) and \(b_1\) independent of \(b_0\). In both cases the criterion applies. \(\square\)

**Partial negative for (4): no one-hyperedge multiplier exists.** Write a nondegenerate cube as \(\ell(xyz)\) over a 2-dimensional commutative algebra \(A\) with \(\ell(xy)\) nondegenerate (Frobenius form). With registers \(x=p_1+sq_1\), \(y=p_2+tq_2\), \(z=p_3+wq_3\), a hyperedge value of the form \(c_{12}st+c_3w+\text{const}\) with \(c_{12}c_3\ne0\) requires \(q_3\perp q_1q_2\) and \(p_3\not\perp q_1q_2\), so \(p_3,q_3\) are independent. Since \(q_1p_2\) and \(p_1q_2\) are orthogonal to both, they vanish. In a field this forces \(p_1=p_2=0\) and then \(c_3=0\). In the dual numbers, the four zero-divisor alternatives each contradict \(c_{12}\ne0\) or \(c_3\ne0\). So only the split algebra admits the gadget used in Result 5. The dual-number cube nonetheless realizes ternary addition: \(T((1,s),(1,t),(1,w))=s+t+w\) in the coordinates \(x_0y_0z_1+x_0y_1z_0+x_1y_0z_0\). It also realizes \(st+sw+tw\) and \(stw+s+t\). Neither a decision procedure nor a multiplication gadget was found.

**Why new.** The repository uses Bhargava cubes only in unrelated arithmetic statistics (grep of `bhargava`/`hyperdeterminant`). No one-value or completion problem for cubes was found.

**Weakest step.** The identification of \(\operatorname{disc}q_A\) with Cayley's hyperdeterminant is quoted from Bhargava and not re-derived; the theorem does not depend on it. Within the proofs, the weakest point is the use of Result 5(1) for cubes whose split basis is only rational. That use is covered by the general-lattice bookkeeping there.

---

## Result 7. Full matrix outputs and the multiplicative monoid \(M_n(\mathbb Z)\)

Let \(B_{a,r,b}(X,Y)=XY\) for \(X\in\mathbb Z^{a\times r}\), \(Y\in\mathbb Z^{r\times b}\). An edge prescribes the whole block \(X_iY_j=C_{ij}\in\mathbb Z^{a\times b}\) (binary entries). Write \(\mathrm{dot}_r\) for the scalar dot product on \(\mathbb Z^r\), with Smith entries all 1.

**Statement.**
1. For all \(a,b\ge1\), \(\mathrm{PAIR}(B_{a,r,b})\) is polynomial-time equivalent to \(\mathrm{PAIR}(\mathrm{dot}_r)\). Hence it is in P for \(r\le1\), NP-complete for \(r=2\) and c.e.-complete for \(r\ge3\), whatever \(a,b\). The shape parameters \(a,b\) play no role.
2. (Lattice sandwich.) For \(a=b=r\) and instances whose labels are all nonsingular, feasibility is decidable in deterministic polynomial time, for every \(r\). The test is \(\sum_jB_j\mathbb Z^r\subseteq\bigcap_iA_i^{-1}\mathbb Z^r\) per component, notation below.
3. (Sharpness in the label rank.) Put \(r=c+k\). The restriction of \(\mathrm{PAIR}(B_{r,r,r})\) to labels of rank \(\ge k\) (corank \(\le c\)) is at least as hard as \(\mathrm{PAIR}(\mathrm{dot}_c)\). It is c.e.-complete for \(c\ge3\) and NP-hard for \(c=2\). For \(r=2\), labels of rank \(\ge1\) (every label a nonzero matrix) already give NP-completeness. So at \(r=2\) the polynomial island of (2) is exactly the corank-zero class. For every \(r\ge3\), labels of corank 3 already give c.e.-completeness.
4. (Monoids and groups.) The bipartite problem "\(x_iy_j=c_{ij}\)" in the multiplicative monoid \(M_n(\mathbb Z)\) is \(\mathrm{PAIR}(B_{n,n,n})\). It is P for \(n=1\), NP-complete for \(n=2\) and c.e.-complete for \(n\ge3\). In any group, the same problem is decided by tree propagation with polynomially many word-problem queries. In particular it is in P for \(\mathrm{GL}_n(\mathbb Z)\) with binary matrices.

**Extends / tests.** The lattice-sandwich criterion holds for nonsingular labels and does not extend past corank 0 in general. It reuses `Scalar.md` Theorem 1.

**Status.** PROVED. Open: corank 1 and 2 upper bounds for \(r\ge3\).

**Proof of (1).** \(X_iY_j=C_{ij}\) says exactly that the \(k\)-th row of \(X_i\) has dot product \((C_{ij})_{kl}\) with the \(l\)-th column of \(Y_j\). Making each row and each column a vertex turns an instance into a \(\mathrm{dot}_r\) instance with \(ab\) edges per original edge. Conversely, a \(\mathrm{dot}_r\) instance maps to \(X_i=\binom{u_i^{\mathsf T}}{0}\), \(Y_j=(v_j\ 0)\), \(C_{ij}=c_{ij}E_{11}\). Any matrix solution yields a scalar one by taking first rows and first columns.

**Proof of (2).** Components are independent, and isolated vertices are free. In a component with at least one edge every \(X_i,Y_j\) is nonsingular, since \(\det X_i\det Y_j=\det C_{ij}\ne0\). Put \(X_{i_0}=G\) at a root. Along a spanning tree, \(Y_j=X_i^{-1}C_{ij}\) and \(X_i=C_{ij}Y_j^{-1}\), so \(X_i=A_iG\) and \(Y_j=G^{-1}B_j\) with rational \(A_i,B_j\). These are products of at most \(2n\) binary matrices and their inverses, so they have polynomial bit size. Check \(A_iB_j=C_{ij}\) on every edge; this is independent of \(G\) and necessary. Integrality: \(A_iG\) is integral iff \(G\mathbb Z^r\subseteq A_i^{-1}\mathbb Z^r\), and \(G^{-1}B_j\) is integral iff \(B_j\mathbb Z^r\subseteq G\mathbb Z^r\). Every full lattice is \(G\mathbb Z^r\) for some \(G\in\mathrm{GL}_r(\mathbb Q)\). So feasibility is the existence of a lattice \(\Lambda\) with
\[
J=\sum_jB_j\mathbb Z^r\ \subseteq\ \Lambda\ \subseteq\ I=\bigcap_iA_i^{-1}\mathbb Z^r ,
\]
that is, \(J\subseteq I\). Then \(\Lambda=I\) works and gives a polynomial-bit witness. \(I\) is the dual of \(\sum_iA_i^{\mathsf T}\mathbb Z^r\), and sums, duals and containment are Hermite-normal-form computations in polynomial time.

**Proof of (3).** Given a \(\mathrm{dot}_c\) instance, set \(X_i=\mathrm{diag}(U_i,I_k)\) and \(Y_j=\mathrm{diag}(V_j,I_k)\), where \(U_i\) has first row \(u_i^{\mathsf T}\) and zeros elsewhere and \(V_j\) has first column \(v_j\). Add frame vertices \(X_0,Y_0\), with intended values \(\mathrm{diag}(0_c,I_k)\), joined to all \(Y_j\) and all \(X_i\) respectively and to each other, each label \(\mathrm{diag}(0_c,I_k)\). Main labels are \(\mathrm{diag}(c_{ij}E_{11},I_k)\). Every label has rank \(\ge k\), and the forward direction is immediate.

Conversely take any integral solution. Write \(R_0\) for the last \(k\) rows of \(X_0\) and \(C_0\) for the last \(k\) columns of \(Y_0\), so \(R_0C_0=I_k\). The labels \(X_iY_0\) say that the first row \(x_i\) of \(X_i\) is orthogonal to \(C_0\). The labels \(X_0Y_j\) say that the first column \(y_j\) of \(Y_j\) lies in \(\ker R_0\). Put \(A=\{x\in\mathbb Z^r:x\perp C_0\}\) and \(A'=\ker R_0\cap\mathbb Z^r\), both of rank \(c\). Since \(R_0C_0=I\), every \(v\in\mathbb Z^r\) splits as \((v-C_0R_0v)+C_0R_0v\), so \(\mathbb Z^r=A'\oplus C_0\mathbb Z^k\), and dually for row vectors \(\mathbb Z^r=A\oplus\mathbb Z^kR_0\). In these decompositions the unimodular standard pairing has block Gram matrix \(\mathrm{diag}(M,I_k)\), with \(M\) the Gram matrix of \(A\times A'\): \(A\perp C_0\mathbb Z^k\), \(\mathbb Z^kR_0\perp A'\), and \(R_0C_0=I\). Hence \(\det M=\pm1\). Choosing bases of \(A,A'\) in which \(M=I_c\) turns \((x_i,y_j)\) into a \(\mathrm{dot}_c\) solution with \(x_i\cdot y_j=c_{ij}\).

For \(r=2\) without zero matrices: \(\mathrm{dot}_2\) is NP-hard with nonzero labels only. Use Result 1 with the left frame basis \((1,1),(2,1)\) and right frame basis \((1,1),(1,2)\). The frame table is \(\begin{pmatrix}2&3\\3&4\end{pmatrix}\), and the pinned vectors \(p=(0,1)\) (right) and \(q=(0,1)\) (left) have nonzero frame values \(1,1\) and \(1,2\). For each graph vertex \(i\), a row \(r_i\) with \(r_i\cdot p=1\), so \(r_i=(x_i,1)\), and a private column \(w_i\) with \(q\cdot w_i=1\) and \(r_i\cdot w_i=3\). This gives \(w_i=(\alpha,1)\) and \(x_i\alpha=2\), so \(x_i\in\{\pm1,\pm2\}\). For each graph edge \(ij\), a column \(z\) with \(r_i\cdot z=100\) and \(r_j\cdot z=88\). This forces \((x_i-x_j)z_1=12\), hence \(x_i\neq x_j\). Conversely \(z_1=12/(x_i-x_j)\in\mathbb Z\), since \(|x_i-x_j|\le4\), with \(z_2=100-x_iz_1\). This is graph 4-colourability, NP-hard (Garey–Johnson–Stockmeyer). The embedding of (1) then has labels \(cE_{11}\) with \(c\ne0\), all of rank 1, and membership is (1).

**Proof of (4).** The monoid statement is (1) with \(a=r=b=n\). In a group, on a component put \(x_{i_0}=g\). Tree propagation gives \(x_i=a_ig\) and \(y_j=g^{-1}b_j\), and every edge reads \(a_ib_j=c_{ij}\), independent of \(g\). So the instance is feasible iff these identities hold, with \(g=1\) a witness. \(\square\)

**Self-audit.** (2) at \(r=1\) is the package's rank-one lcm test restricted to nonzero labels: \(I=\bigcap a_i^{-1}\mathbb Z\) and \(J=\sum b_j\mathbb Z\). In (3), the decomposition \(\mathbb Z^r=A'\oplus C_0\mathbb Z^k\) needs both summands integral. \(v-C_0R_0v\) is integral because \(C_0,R_0\) are integral, and the sum is direct because \(R_0\) is injective on \(C_0\mathbb Z^k\).

**Why new.** `RankTwoCompletionFallout` and `ManinAIFrontiers/completion` treat ordinary partial matrices (scalar entries). No block-observation or monoid formulation was found in the repository.

**Weakest step.** In (3) the frames have corank exactly \(c\). Whether corank-1 or corank-2 labels admit an algorithm for \(r\ge3\) is left open, and no claim is made there.

---

## Result 8. Noncommutative scalars of width one, and the one-sorted skew form

**Statement.**
1. Let \(\mathcal H\) be the Hurwitz order in Hamilton's quaternions over \(\mathbb Q\). The problem "\(x_i,y_j\in\mathcal H\), \(x_iy_j=c_{ij}\)" (labels in \(\mathcal H\), binary coordinates) is in deterministic polynomial time. For the Lipschitz order \(\mathcal L=\mathbb Z\langle1,i,j,k\rangle\) the same problem is in NP.
2. (One-sorted skew.) For a fixed skew-symmetric integral form \(\omega\) and an arbitrary graph with labels \(\omega(u_i,u_j)=c_{ij}\) on oriented edges, the problem is in P at rank 0, NP-complete at rank 2 and c.e.-complete at rank \(\ge4\).

**Status.** (1) PROVED. (2) PROVED, a direct corollary of known results.

**Proof of (1).** \(\mathcal H\) has no zero divisors. Mark vertices on nonzero labels active, reject an active–active zero label, and set inactive vertices to 0. On a component of nonzero edges set \(x_{i_0}=g\). Tree propagation gives \(x_i=A_ig\) and \(y_j=g^{-1}B_j\) with \(A_i,B_j\) in the rational quaternion algebra, of polynomial size by multiplicativity of the norm. Check \(A_iB_j=c_{ij}\) on all edges. Then \(A_ig\in\mathcal H\iff g\in A_i^{-1}\mathcal H\), and \(g^{-1}B_j\in\mathcal H\iff B_j\in g\mathcal H\). So we need \(J=\sum_jB_j\mathcal H\subseteq g\mathcal H\subseteq I=\bigcap_iA_i^{-1}\mathcal H\). \(I\) is a full lattice closed under right multiplication by \(\mathcal H\), so it is a right fractional \(\mathcal H\)-ideal whose right order contains, hence equals, the maximal order \(\mathcal H\). Every right ideal of \(\mathcal H\) is principal (\(\mathcal H\) is right Euclidean for the reduced norm). Hence \(I=g\mathcal H\), and feasibility is equivalent to \(J\subseteq I\), a rank-4 lattice containment test. For \(\mathcal L\): the reduced norm is multiplicative and every nonzero element has norm \(\ge1\), so an active vertex has norm at most that of an incident label. Guess all coordinates in binary and check.

**Proof of (2).** After radical removal, rank 2 means \(\omega=d\det\) on \(\mathbb Z^2\). Dividing labels by \(d\) gives integer rank-two skew completion on the given graph, NP-complete by `RankTwoCompletionFallout/algebra/SkewCompletion.md` Theorem 1 (its upper bound treats an arbitrary graph). For rank \(\ge4\), a bipartite instance of \(\mathrm{PAIR}(\omega)\) is a one-sorted instance. \(\omega\) has rational rank \(\ge4\ge3\) as a bilinear form, so `Scalar.md` Theorem 1 gives c.e.-hardness. Rank 0 is trivial. \(\square\)

**Why new / scope.** (1) is the noncommutative analogue of the principal-ideal-ring case of `Pencils.md` Theorem 1. Its interest is that the one-sided ideal sandwich still works without commutativity. For the Lipschitz order, non-maximal with nonprincipal right ideals, the polynomial-time test fails and only NP is claimed. (2) is recorded only to complete the shape table. The symmetric one-sorted analogue is P at rank one (the package's anchored rank-one algorithm, scaled) and c.e.-complete at rank \(\ge3\) by the same bipartite embedding. At rank two it is NP-hard, and NP membership for non-unimodular forms is **open**: `SymmetricAnchors.md` needs a unimodular anchor.

---

## Summary table of shapes

| Shape | P | NP-complete | c.e.-complete | open |
|---|---|---|---|---|
| bilinear, rank \(r\) | \(r\le1\) | \(r=2\) | \(r\ge3\) | — |
| d-linear, \(d\ge3\), diagonal rank \(r\) | none | \(r=1\) | \(r\ge2\) | — |
| \(\lambda\otimes B\) trilinear | none | rank \(B\le2\) | rank \(B\ge3\) | — |
| \(2\times2\times2\) cube | \(A=0\) | degenerate | disc square \(\neq0\) | disc 0 nondegenerate, disc nonsquare (NP-hard) |
| \(2\times2\times m\), \(m=3,4\), nondegenerate | — | — | all | — |
| matrix output \(a\times r\times b\) | \(r\le1\) | \(r=2\) | \(r\ge3\) | — |
| square, nonsingular labels | all \(r\) | — | — | — |
| square, corank \(\le c\) labels | — | \(r=2\), \(c\ge1\) | \(c\ge3\) | \(c\in\{1,2\}\), \(r\ge3\) (\(c=2\) NP-hard) |
| \(M_n(\mathbb Z)\) monoid | \(n=1\) | \(n=2\) | \(n\ge3\) | — |
| Hurwitz quaternions, width 1 | yes | — | — | Lipschitz (NP) |
| one-sorted skew, rank \(r\) | \(r=0\) | \(r=2\) | \(r\ge4\) | — |

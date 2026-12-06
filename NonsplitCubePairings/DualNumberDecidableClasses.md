# The dual-number cube: reductions, an NP-complete register class, and the quadric frontier

**Setting.** Let \(\mathbb Z[\varepsilon]\), \(\varepsilon^2=0\). Write a vector of \(\mathbb Z^2\) as \(x=(n_x,b_x)=n_x+b_x\varepsilon\) and let \(\lambda(n+b\varepsilon)=b\). The *dual-number cube* is
\[
T(x,y,z)=\lambda(xyz)=n_xn_yb_z+n_xb_yn_z+b_xn_yn_z .
\]
It is the standard representative of the nondegenerate \(2\times2\times2\) cubes with \(\operatorname{disc}q_A=0\) (`OneValuePairingExtensions/ArityAndOutputs.md`, Result 6(4)), with the lattice \(\mathbb Z^2\) in all three slots. Everything below concerns this standard integral form; other lattices in \(\mathbb Q[\varepsilon]\) are not treated. An instance of \(\mathrm{PAIR}(T)\) is a tripartite 3-uniform hypergraph \((V,E)\) with labels \(c_e\in\mathbb Z\). For \(e=\{x,y,z\}\) put \(N_e=n_xn_yn_z\). The *derivation picture* is used throughout: \(T\) is the \(\varepsilon\)-coefficient of a product, so \(T(x,y,z)=\sum_{v\in e}b_v\prod_{u\in e\setminus v}n_u\).

\(\mathrm{PAIR}^{c}(T)\) is the variant in which some vertices are *constants* (prescribed integral vectors). By `OneValuePairingExtensions/ArityAndOutputs.md` Result 1 (pin the constants through the frame, then normalize by the integral automorphism), \(\mathrm{PAIR}^c(T)\) and \(\mathrm{PAIR}(T)\) are polynomial-time equivalent. With the constants \(1=(1,0)\) and \(\varepsilon=(0,1)\) in the other two slots,
\[
T(x,1,1)=b_x,\quad T(x,1,\varepsilon)=n_x,\quad T(x,y,1)=n_xb_y+n_yb_x,\quad T(x,y,\varepsilon)=n_xn_y .
\]
So any vertex can have its \(n\) or its \(b\) prescribed. A vertex with \(b\) prescribed (\(b_v=\beta_v\)) is an **n-register** with value \(s_v=n_v\). A vertex with \(n\) prescribed (\(n_v=\nu_v\)) is a **b-register** with value \(t_v=b_v\). Constants are treated as b-registers whose value is also fixed.

---

## Result 1. Normal-form reductions

**Statement.** For every instance of \(\mathrm{PAIR}(T)\) or \(\mathrm{PAIR}^c(T)\):
1. If all labels are 0, the instance is feasible.
2. A non-constant vertex lying on no nonzero label can be deleted together with its hyperedges without changing feasibility.
3. Let \(z\) be a non-constant vertex lying in exactly one hyperedge \(\{x,y,z\}\), with label \(c\). Write \(xy=N+B\varepsilon\), so \(N=n_xn_y\) and \(B=n_xb_y+n_yb_x\). Then the instance is equivalent to the instance with \(z\) and its hyperedge removed and the side condition \(\gcd(N,B)\mid c\) added, where \(\gcd(0,0)=0\) and \(0\mid c\) means \(c=0\).
4. On a hyperedge with \(c_e\neq0\) at most one vertex has \(n_v=0\). If \(n_x=0\), then \(n_y,n_z,b_x\) all divide \(c_e\). If no \(n_v\) vanishes, then for every prime \(p\) the two smallest of \(v_p(n_x),v_p(n_y),v_p(n_z)\) add up to at most \(v_p(c_e)\).
5. (Constant-free instances.) If the incidence system \(\sum_{v\in e}b_v=c_e\) (\(e\in E\)) has an integral solution, the instance is feasible. In particular every Berge-acyclic instance (incidence bipartite graph a forest) is feasible for all labels.

**Status.** PROVED.

**Proof.** (1) Take all vectors 0. (2) Setting the vertex to 0 makes every one of its hyperedges take the value 0, and those hyperedges all carry label 0. No other hyperedge changes. (3) For fixed \(x,y\) the value \(T(x,y,z)=\lambda((N+B\varepsilon)(n_z+b_z\varepsilon))=Nb_z+Bn_z\) ranges over \(\gcd(N,B)\mathbb Z\) as \(z\) ranges over \(\mathbb Z^2\). (4) If two \(n\) vanish, every monomial of \(T\) vanishes. If \(n_x=0\), then \(T=b_xn_yn_z\). Otherwise \(T\) is divisible by \(\gcd(n_xn_y,n_xn_z,n_yn_z)\), whose \(p\)-adic valuation is the sum of the two smallest valuations. (5) Put \(n_v=1\) everywhere. Then \(T=b_x+b_y+b_z\). For a Berge-acyclic hypergraph, root each tree of the incidence forest at a vertex. Every hyperedge then has one parent vertex and two child vertices, and each vertex other than a root is the child of exactly one hyperedge. Going from the roots down, set the root \(b\) to 0. At each hyperedge, whose parent already has a value, give one child the value that makes the sum equal to the label and the other child 0. \(\square\)

**Self-audit.** In (3), \(\gcd(N,B)\) is not multiplicative in \(x,y\): \((2,1)(2,-1)=(4,0)\) has content 4 although both factors have content 1. Only the stated equivalence is used. (5) is a sufficient condition only. Constants and the frame create cycles, and these are what make the problem hard.

---

## Result 2. Fixed scalars: an exact dual criterion and its local form

**Statement.** Fix \(n\in(\mathbb Z\setminus0)^V\) (zero entries are removed beforehand by finitely many guesses, by Result 1(4)). Let \(M(n)\) be the \(E\times V\) matrix of the linear system in \(b\), so \(M(n)_{e,v}=N_e/n_v\) for \(v\in e\). Then:
1. \(M(n)=\operatorname{diag}(N_e)\,I\,\operatorname{diag}(n_v)^{-1}\), where \(I\) is the incidence matrix.
2. The instance is feasible with these scalars iff for every \(u\in\mathbb Q^E\) with \(\sum_{e\ni v}u_e\in n_v\mathbb Z\) for all \(v\), one has \(\sum_eu_ec_e/N_e\in\mathbb Z\).
3. Equivalently, it is feasible iff (a) \(\sum_e y_ec_e/N_e=0\) for every integral cycle \(y\) (meaning \(I^{\mathsf T}y=0\)), and (b) the system is solvable over \(\mathbb Z_p\) for every prime \(p\) dividing \(\prod_vn_v\) or one of the nonzero invariant factors of \(I\). For every other prime, (a) implies \(\mathbb Z_p\)-solvability.

**Status.** PROVED (standard linear algebra, recorded because it is the exact interface for a decision procedure).

**Proof.** (1) is a direct check. (2) For an integral matrix \(M\), \(Mb=c\) has an integral solution iff every \(y\in\mathbb Q^E\) with \(y^{\mathsf T}M\in\mathbb Z^V\) satisfies \(y^{\mathsf T}c\in\mathbb Z\). If \(c\notin M\mathbb Q^V\), choose \(y\perp M\mathbb Q^V\) with \(y^{\mathsf T}c\notin\mathbb Z\). If \(c\in M\mathbb Q^V\setminus M\mathbb Z^V\), take a functional on the span that is integral on the full lattice \(M\mathbb Z^V\) but not at \(c\), and extend it. Now substitute \(u_e=y_eN_e\). Then \((y^{\mathsf T}M)_v=\sum_{e\ni v}u_e/n_v\) and \(y^{\mathsf T}c=\sum u_ec_e/N_e\). (3) Over \(\mathbb Z\), solvability is equivalent to solvability over \(\mathbb Q\) and over every \(\mathbb Z_p\) (Smith normal form). Rational solvability is (a). If \(p\nmid\prod n_v\), the diagonal matrices in (1) are invertible over \(\mathbb Z_p\), so solvability is that of \(Ia=(c_e/N_e)_e\) over \(\mathbb Z_p\). If moreover \(p\) divides no invariant factor of \(I\), that follows from rational solvability. \(\square\)

**Consequence.** Feasibility asks for nonzero integers \(n_v\) and rational slopes \(a_v=b_v/n_v\in n_v^{-1}\mathbb Z\) with \(N_e(a_x+a_y+a_z)=c_e\). Label-0 hyperedges are linear in the slopes (the torus law). The coupling between \(n\) and the slopes is the Egyptian-fraction system (3a) together with denominators that divide \(n_v\).

---

## Result 3. Check of the squaring gadget and doubly exponential witnesses

**Statement.**
1. (Gadget check.) Take n-registers \(x=(s,1)\in X\), \(y=(t,1)\in Y\), \(z=(w,1)\in Z\). Then \(T(x,y,1)=s+t\) and \(T(x,y,z)=st+sw+tw\). With labels 1 and \(c\) these force \(w=s^2-s+c\). For \(x'=(s',1)\in X\) and the constant \(1\in Y\), \(T(x',1,z)=s'+w\). Moreover \(st+sw+tw=c\iff(s+w)(t+w)=w^2+c\). Label-0 hyperedges say \(xyz\in\mathbb Q\cdot1\). For units this is \(a_x+a_y+a_z=0\) in \(\mathbb Q\cong\mathbb Q[\varepsilon]^\times/\mathbb Q^\times\) (via \(n+b\varepsilon\mapsto b/n\)).
2. (Witness size.) For every \(k\ge1\) there is an instance of \(\mathrm{PAIR}^c(T)\) with \(O(k)\) vertices and hyperedges and labels in \(\{0,1,2\}\) that is feasible, and in every solution some coordinate has absolute value at least \(2^{2^{k-1}}\). The same holds for \(\mathrm{PAIR}(T)\) with bound \(2^{2^{k-2}}\) after frame normalization. Hence minimal witnesses of \(\mathrm{PAIR}(T)\) can need \(2^{\Omega(m)}\) bits for instances of size \(m\). This contrasts with integral bilinear forms of rank two, which are in NP (`OneValueIntegralPairings/Scalar.md`, Theorem 1).

**Status.** PROVED.

**Proof.** (1) Expand: for \(x=(s,1)\), \(y=(t,1)\), \(z=(w,1)\) the three monomials are \(st\cdot1\), \(s\cdot1\cdot w\), \(1\cdot t\cdot w\). Against the constant \((1,0)\) only \(n_xb_y+n_yb_x=s+t\) survives. From \(t=1-s\) we get \(s(1-s)+w=c\). For the copy, \(T((s',1),(1,0),(w,1))=s'\cdot1\cdot1+s'\cdot0\cdot w+1\cdot1\cdot w\). The Selling identity is expansion. For the torus law, \(\lambda(xyz)=0\) iff \(xyz\in\mathbb Q\). For units, \(xyz=N_e(1+(a_x+a_y+a_z)\varepsilon)\).

(2) Registers: \(x_i=(s_i,1)\in X\) for \(0\le i\le k\), and \(y_i=(t_i,1)\in Y\), \(z_i=(w_i,1)\in Z\) for \(i<k\). Each \(b\) is fixed to 1 by a hyperedge with two constants and label 1. Set \(n_{x_0}=2\) by \(T(x_0,1,\varepsilon)=2\). For each \(i<k\) use the three hyperedges
\[
T(x_i,y_i,1)=1,\qquad T(x_i,y_i,z_i)=0,\qquad T(x_{i+1},1,z_i)=0 .
\]
By (1) these give \(t_i=1-s_i\), \(w_i=s_i^2-s_i\) and \(s_{i+1}=-w_i=s_i-s_i^2\). All values are forced: \(s_0=2,\ s_1=-2,\ s_2=-6,\ s_3=-42,\dots\). For \(s_i\le-2\), \(s_{i+1}=-|s_i|(|s_i|+1)\le-|s_i|^2\), so \(|s_k|\ge2^{2^{k-1}}\). The assignment is integral, so the instance is feasible. For \(\mathrm{PAIR}\), pin the constants by the frame. In any solution the normalized vectors are \(P_i^{-1}\) applied to the actual ones, with \(P_i\in\mathrm{GL}_2(\mathbb Z)\) the frame matrix, whose entries are coordinates of frame vertices. Since \(\|P^{-1}\|_\infty=\|P\|_\infty\) for \(2\times2\) unimodular matrices, \(|s_k|\le2\|P\|_\infty\cdot\max|\text{actual coordinate}|\). So the largest actual coordinate is at least \(\sqrt{|s_k|/2}\ge2^{2^{k-2}}\) for \(k\ge2\). \(\square\)

---

## Result 4. Axis-register systems without triple n-register edges are NP-complete

**Definition.** An *axis-register system* (ARS) is an instance of \(\mathrm{PAIR}^c(T)\) in which every non-constant vertex is declared an n-register or a b-register, each declaration enforced by one hyperedge with two constants as above. A *triple-n edge* is a hyperedge whose three vertices are all n-registers.

**Statement.** Feasibility of ARS without triple-n edges is NP-complete. Every feasible such instance has a solution of bit length polynomial in the instance. After the branching below, the n-register values and the b-register values satisfy disjoint systems of linear equations, and every linear equation among n-register values involves at most two of them.

**Status.** PROVED.

**Proof.** Write \(\beta_v\) for the fixed \(b\) of an n-register and \(\nu_v\) for the fixed \(n\) of a b-register (or constant). Classify hyperedges by the number of n-registers.

*No n-register.* \(T=\nu_x\nu_yt_z+\nu_x\nu_zt_y+\nu_y\nu_zt_x\) is linear in the b-values.

*One n-register \(s\)* (others \(y,z\)). \(T=s\,L+\nu_y\nu_z\beta_s\) with \(L=\nu_yt_z+\nu_zt_y\), linear in b-values. The equation is \(sL=\gamma\) with \(\gamma=c-\nu_y\nu_z\beta_s\). Its solutions are the union of: \(\{s=0,\ \gamma=0\}\); \(\{L=0,\ \gamma=0\}\); and \(\{s=\sigma,\ L=\gamma/\sigma\}\) for each divisor \(\sigma\) of \(\gamma\neq0\).

*Two n-registers \(s_1,s_2\)* and a b-register or constant \(t\) with \(n\)-part \(\nu\). \(T=s_1s_2t+\nu(\beta_2s_1+\beta_1s_2)\). If \(s_1=0\) the equation becomes \(\nu\beta_1s_2=c\) and \(t\) is free; symmetrically for \(s_2=0\). If \(s_1s_2\neq0\), then
\[
|t|=\frac{|c-\nu\beta_2s_1-\nu\beta_1s_2|}{|s_1s_2|}\le|c|+|\nu\beta_1|+|\nu\beta_2|=:K .
\]
Branch on \(t=\tau\in[-K,K]\). For \(\tau=0\) the equation is the binary linear equation \(\nu(\beta_2s_1+\beta_1s_2)=c\). For \(\tau\ne0\) it is \((\tau s_1+\nu\beta_1)(\tau s_2+\nu\beta_2)=\kappa:=\tau c+\nu^2\beta_1\beta_2\). If \(\kappa\ne0\), branch over the factorizations \(\kappa=d\,d'\), giving the two unary equations \(\tau s_1+\nu\beta_1=d\) and \(\tau s_2+\nu\beta_2=d'\). If \(\kappa=0\), branch on which factor vanishes.

Each alternative is the hyperedge equation together with extra equations. The alternatives cover all solutions, and each is a conjunction of linear equations of three kinds: in b-values only; unary or binary in n-values; or a fixing \(t=\tau\). An instance is feasible iff for some choice of one alternative per hyperedge the resulting integral linear system is solvable. Every alternative has polynomial bit size: divisors of labels, and \(|\tau|\le K\). Integral linear systems are decidable in polynomial time and have polynomial-size solutions (Hermite normal form; Kannan–Bachem, SIAM J. Comput. 1979). This gives membership in NP and the witness bound. Decoupling and binarity can be read off the list.

*Hardness.* Run the reduction of `OneValuePairingExtensions/ArityAndOutputs.md` Result 3 with \(e=f=(1,0)\) and \(g=(0,1)\), where \(T(e,f,g)=1\). In ARS terms, slot-1 and slot-2 vertices are n-registers with \(\beta=0\) (via \(T(v,1,1)=0\)), and slot-3 vertices are b-registers with \(\nu=0\) (via \(T(1,\varepsilon,v)=0\)). Every hyperedge of the reduction then has value \(s_1s_2t\) and contains exactly two n-registers. \(\square\)

**Self-audit.** Smallest nontrivial case: \(s=(s,1)\), \(t=(2,t)\), constant \((1,0)\): \(T=s\cdot2\cdot0+s\cdot t\cdot1+1\cdot2\cdot1=st+2\). With label 2 the alternatives are \(s=0\) or \(t=0\), and that is exactly the solution set. The bound \(K\) was checked on \(s_1=s_2=1\), \(\beta_i=\nu=1\): \(t=c-2\) and \(|t|\le|c|+2\).

---

## Result 5. Triple-n edges: structure, an expressible curve family, and a decidable forest class

**Statement.**
1. (Structure.) Every ARS is equivalent to a computable finite disjunction of systems, each consisting of (i) an integral linear system in the b-values and (ii) in the n-values, unary and binary linear equations together with one *Selling quadric*
\[
\beta_zs\,t+\beta_ys\,w+\beta_xt\,w=c
\]
for each triple-n edge \(\{x,y,z\}\) with values \(s,t,w\). The two parts share no variable. Group the n-registers into components of the graph of binary linear equations. Each component is either infeasible or parametrized by at most one integer \(u_C\) running over \(\mathbb Z\), with every register affine in \(u_C\). A quadric then has one of three types:
   - (iii) all three registers in one component: a polynomial equation in \(u_C\);
   - (ii) exactly two in one component \(C\), the third in \(C'\): either finitely many \(u_C\) (computable), or an affine relation, or a relation \(u_{C'}=P(u_C)\) with \(P\in\mathbb Q[u]\) of degree 2;
   - (i) three distinct components.
2. (Expressibility.) Let \(\mathcal F\) be the set of compositions of the maps \(s\mapsto s^2-s+c\) and \(s\mapsto\pm s+m\) (\(c,m\in\mathbb Z\)). For \(F,G\in\mathcal F\) there is an ARS whose feasibility is equivalent to \(\exists x,y\in\mathbb Z:\ F(x)=G(y)\). More generally, any conjunction of equations \(F_i(x_{a_i})=G_i(x_{b_i})\) with \(F_i,G_i\in\mathcal F\) can be expressed.
3. (Decidable forest class.) Call an ARS a *squaring forest* when it satisfies three conditions. (a) Every edge with two n-registers either has a constant third vertex of the form \((k,0)\) or is a triple-n edge. (b) Every triple-n edge \(\{x,y,z\}\) is accompanied by a hyperedge \(\{x,y,1\}\) with nonzero label (\(z\) is the *output*). (c) In the digraph on components with an arc from the component of \(\{x,y\}\) to that of the output, every component has in-degree at most one, no output lies in the component of its inputs, and the underlying graph has no cycle. Feasibility of squaring forests is decidable. Every feasible instance has a solution of magnitude at most \(C^{2^{d}}\), where \(d\) is the depth of the digraph and \(\log C\) is polynomial in the instance. By Result 3 this doubly exponential magnitude is attained.
4. (No identity embedding into addition-and-divisibility.) The graph \(\{(s,s^2-s)\}\), which ARS define on pairs of n-register values, is not existentially definable in \((\mathbb Z;0,1,+,\mid)\). Consequently no reduction of \(\mathrm{PAIR}(T)\) to the existential theory of addition and divisibility (Lipshitz) can keep n-register values as integers of that structure. The same holds with Presburger arithmetic in place of that structure.

**Status.** (1), (2), (3), (4) PROVED. Decidability of general ARS (type-(i) quadrics, components with in-degree \(\ge2\), cycles) is OPEN.

**Proof.** (1) Branch every non-triple edge as in Result 4. Triple-n edges are untouched and involve only n-values, so the two parts share no variable. A connected component of binary linear equations \(\alpha s+\alpha's'=\gamma\) is solved by a rational affine parametrization in one variable, or it is rigid or empty. Its integral points form a residue class in the parameter (an intersection of congruences) or are empty. Re-parametrize that class by \(u_C\in\mathbb Z\). Type (ii): let \(s,t\in C\) and \(w\in C'\), and put \(\mu=\beta_ys+\beta_xt\), affine in \(u_C\). The quadric reads \(\mu\,w=c-\beta_zst\). If \(\mu\equiv0\), it is a polynomial equation in \(u_C\). If \(\mu\) is nonconstant, divide: \(c-\beta_zst=\mu q+r\) with \(q\) affine and \(r\in\mathbb Q\). Then \(\mu(w-q)=r\). If \(r\ne0\), then \(|\mu(u_C)|\le D|r|\), where \(D\) is a denominator of \(q\); this leaves finitely many \(u_C\). If \(r=0\), then \(w=q(u_C)\) is affine. If \(\mu\) is a nonzero constant, \(w=(c-\beta_zst)/\mu\) is quadratic in \(u_C\). Since \(w\) is affine in \(u_{C'}\), this gives \(u_{C'}=P(u_C)\).

(2) The squaring gadget of Result 3(1) realizes \(w=s^2-s+c\) from an X-register to a Z-register. Copies \(T(x',1,z)=s'+w\) and \(T(x,y,1)=s+t\) give \(s\mapsto-s+m\) between any two slots, and two copies give \(s\mapsto s+m\). So each \(F\in\mathcal F\) is realized by a chain from a register holding \(x\) to a register holding \(F(x)\). Two chains ending in the same slot are tied by two copies that force the values equal.

(3) After branching, every edge with two n-registers but no triple edge gives a binary linear equation (from \(k_b=0\)), and every edge with one n-register gives a unary fixing or nothing. Within each component, cycles of binary equations give linear equations in \(u_C\). Condition (b) makes \(\mu=c_1\neq0\) constant in every quadric, so each quadric is an arc \(u_{C'}=P(u_C)\) of type (ii) with \(\deg P\le2\), or a finite set. By (c) each tree of the component digraph has a root parameter \(u\). Every register in the tree equals \(R(u)\) for a polynomial \(R\in\mathbb Q[u]\) obtained by composition, of degree at most \(2^d\). The constraints on \(u\) are of two kinds.
- Finitely many polynomial equations \(R_j(u)=\rho_j\). These come from unary fixings, finite-set branches and cycle equations. If some equation is nontrivial, its integer roots are finitely many and computable (rational root test).
- Integrality of every register. If \(R=Q/D\) with \(Q\in\mathbb Z[u]\), then \(R(u)\in\mathbb Z\) iff \(Q(u)\equiv0\pmod D\), which depends only on \(u\bmod D\). Along a chain, if the parent is integral, the child's integrality depends on the parent modulo the child's denominator. So the whole tree's integrality condition is periodic in \(u\) with modulus the product \(M\) of the denominators.

Hence the tree is feasible iff one of finitely many computable candidates (the integer roots, or the residues \(0\le u<M\) when no nontrivial equation occurs) passes, and each test is a finite computation. Trees are independent, and the b-part is an integral linear system. For the magnitude, \(u\) can be chosen with \(|u|\le\max(M,\text{root bound})\), both of size \(2^{\mathrm{poly}}\). Each arc at most squares the magnitude, up to a factor of size \(2^{\mathrm{poly}}\). This gives \(C^{2^d}\).

(4) Suppose \(\mathrm{Sq}(s,w):\iff w=s^2-s\) were existentially definable in \((\mathbb Z;0,1,+,\mid)\). Since
\[
(x+y)^2-(x+y)-(x^2-x)-(y^2-y)=2xy,
\]
we would have \(z=xy\iff\exists a,b,c:\ \mathrm{Sq}(x+y,a)\wedge\mathrm{Sq}(x,b)\wedge\mathrm{Sq}(y,c)\wedge a-b-c=z+z\). So the existential theory of \((\mathbb Z;+,\cdot)\) would reduce to that of \((\mathbb Z;+,\mid)\), which is decidable (L. Lipshitz, *The Diophantine problem for addition and divisibility*, Trans. AMS 235, 1978). This contradicts the Davis–Putnam–Robinson–Matiyasevich theorem. Presburger arithmetic is a reduct, so the same argument applies. \(\square\)

**Remarks on the frontier (not proved).**
- *Binary map systems.* When every quadric is of type (ii) but components may have in-degree \(\ge2\), feasibility becomes a question about integer points on curves \(F(x)=G(y)\) and their fibre products. If \(G=g\circ G'\) with \(g\) quadratic, completing the square maps solutions to \(Y^2=H(x)\) with \(H=4aF+\text{const}\). Baker's theorem (1969) bounds these effectively when \(H\) has at least three simple roots. The degenerate cases, where \(H\) is a square times a polynomial of degree at most 2, leave Pell-type families. Those must then meet further polynomial images, which is again a curve problem. I expect this class to be decidable by Baker's method, but the degenerate recursion has not been closed. Status: SKETCH.
- *Type (i).* A triple-n edge across three independent components defines the surface \((\beta_zs+\beta_yw)(\beta_zt+\beta_xw)=\beta_x\beta_yw^2+\beta_zc\). Each of its coordinate fibres is finite (divisor-like), so it is thin in the counting sense but two-dimensional algebraically. With label 0 it reads \(\beta_x/s+\beta_y/t+\beta_z/w=0\): addition on reciprocals. Composed with squaring chains, it gives existence questions for integer points on surfaces such as \((P(u)+w)(Q(v)+w)=w^2+c\). No decision method for such systems is known to me, and no reduction from Hilbert's tenth problem was found: n-registers carry no ternary addition.

---

## Summary

| Class | Status |
|---|---|
| all labels 0; Berge-acyclic constant-free | always feasible |
| fixed scalars \(n\) | exact criterion (Result 2) |
| ARS without triple-n edges | NP-complete, polynomial witnesses |
| ARS squaring forests | decidable, witnesses of doubly exponential magnitude, attained |
| ARS binary map systems | expected decidable via Baker (sketch) |
| ARS with type-(i) quadrics; free (non-register) vertices; general \(\mathrm{PAIR}(T)\) | open |

**Weakest step.** Result 5(3) quotes the existence of computable integer-root bounds and the periodicity of integrality for compositions with rational coefficients. Both are elementary, but the bookkeeping of residue classes through re-parametrized components was checked only in outline. The scope is also narrow: all decidability statements concern axis-register systems, and general \(\mathrm{PAIR}(T)\) contains free vertices whose two coordinates both vary. Whether those reduce to registers is open.

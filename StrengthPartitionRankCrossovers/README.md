# Strength, partition rank and characteristic two: crossover theorems for permanents, injective forms and paired determinants

**Status:** written informal proofs, self-checked, not independently audited. "Entry n" refers to a working list of thirty results in this repository; every source file is named in the text.

Six results. Theorems 1–4 connect the exact border partition rank theorems for the determinant, the permanent and the injective forms \(E_{d,m}\) (*Border partition rank*, entry 10) with the strength–partition-rank separation (*Strength vs partition rank*, entry 29). Theorems 5–6 carry the six-row and exterior Segre lower bounds for the permanent (entry 7) to every integral tensor congruent to the permanent, in particular to the determinant tensor, through the characteristic-two coincidence \(\operatorname{per}=\det\) on which entry 10's permanent drop rests.

Repository sources: `HeadlineResearchProofs/DeterminantBorderRank.md` (DBR), `PortfolioCrossoverTheorems/Permanent.md` (PERM), `GrochowUniverseSecondRound/ExactQuinticStrength.md` (EQS), `StrengthPartitionRank/Counterexample/Counterexample.md` (CE), `RankAndBorderRank/SixRowPermanentExact.md` (SIX), `RankAndBorderRank/PermanentExteriorBounds.md` (EXT). All were read in full at the cited sections.

**Conventions.** \(k\) is a field and \(\bar k\) an algebraic closure. For a homogeneous polynomial \(F\), \(\operatorname{str}(F)\) is the least number of products of positive-degree homogeneous forms summing to \(F\). For a block-multilinear \(F\), \(\operatorname{prk}(F)\) requires each product to split along complementary nonempty sets of blocks. Border versions \(\underline{\operatorname{str}},\underline{\operatorname{prk}}\) use Zariski closure over \(\bar k\). Always \(\underline{\operatorname{str}}\le\operatorname{str}_{\bar k}\le\operatorname{str}_k\le\operatorname{prk}_k\) and \(\underline{\operatorname{str}}\le\underline{\operatorname{prk}}\le\operatorname{prk}\). For \(F\) in \(N\) variables let \(\operatorname{Sing}(F)\subseteq\mathbb A^N_{\bar k}\) be the common zero set of all first partial derivatives.

## Lemma S (singular-locus bound, ordinary and border)

*If \(F\ne0\) is homogeneous and \(c=\operatorname{codim}\operatorname{Sing}(F)\), then \(\underline{\operatorname{str}}(F)\ge\lceil c/2\rceil\).*

*Proof.* Ordinary case: if \(F=\sum_{i\le r}G_iH_i\), the product rule shows every partial derivative vanishes on \(V(G_1,\dots,H_r)\), so this set lies in \(\operatorname{Sing}(F)\). It contains the origin, so by Krull's height theorem it has a component of codimension at most \(2r\). Hence \(c\le 2r\).

Border case: there are finitely many degree patterns. The curve-selection construction of DBR, section "From border membership to a discrete valuation ring", gives a DVR \(R\) with residue field \(\bar k\) and fraction field \(L\), a family \(F_R\) with special fibre \(F\), and a decomposition \(F_L=\sum_{i\le r}G_iH_i\) over \(L\). If \(2r\ge N\) there is nothing to prove. Otherwise the projective common zero set of the \(G_i,H_i\) in \(\mathbb P^{N-1}_L\) has a component \(Z_L\) of dimension at least \(N-1-2r\), and \(Z_L\) lies in the projective critical locus of \(F_L\). The schematic closure \(Z\) of \(Z_L\) in \(\mathbb P^{N-1}_R\) is integral, flat and proper over \(R\). So its special fibre is nonempty and has the same dimension, and it lies in the closed critical subscheme of \(F_R\), whose special fibre is \(\operatorname{Sing}(F)\). Thus the projective dimension of \(\operatorname{Sing}(F)\) is at least \(N-1-2r\), i.e. \(c\le 2r\). This is the argument DBR uses for \(\operatorname{per}_n\) (DBR, section "The quartic determinant and the permanent"), after Chen–Zhao, Lemma 6.2. ∎

**Lemma D.** Let \(D_m=\sum_{j=1}^m\prod_{a=1}^d v_{a,j}\) with \(d\ge2\) blocks \(v_a\in k^m\). Then \(\underline{\operatorname{str}}(D_m)=\operatorname{str}(D_m)=\operatorname{prk}(D_m)=m\) over every field.

*Proof.* \(\partial D_m/\partial v_{a,j}=\prod_{b\ne a}v_{b,j}\). All of them vanish iff each column \(j\) has at least two zero coordinates. This union of coordinate subspaces has codimension \(2m\), so Lemma S gives \(\underline{\operatorname{str}}\ge m\). The \(m\) summands give \(\operatorname{prk}\le m\). No characteristic enters. ∎

---

## Theorem 1 (strength equals partition rank for the injective cubic)

Let \(m\ge3\) and let \(E_{3,m}(u,v,w)=\sum_{i,j,l\ \text{distinct}}u_iv_jw_l\) on three blocks \(k^m\). Then
\[
\underline{\operatorname{str}}=\operatorname{str}=\underline{\operatorname{prk}}=\operatorname{prk}=
\begin{cases}m,&\operatorname{char}k\ne2,\ m-2\ne0\text{ in }k,\\ m-1,&\operatorname{char}k\ne2,\ m-2=0\text{ in }k,\\ 3,&\operatorname{char}k=2.\end{cases}
\]

**Entries used.** Entry 10: PERM §5 (the ranks \(\underline{\operatorname{prk}}=\operatorname{prk}\) of \(E_{3,m}\), the matrix \(B(y)\) and its kernel analysis) and DBR, "Prime-size homogeneous border strength" (\(\underline{\operatorname{str}}(\det_p)=p\) for prime \(p\)). Entry 29: the strength notion and the singular-locus method (CE, "Homogeneous strength is three").

**Status.** PROVED (self-checked, not independently audited).

**Proof.** The upper bounds are entry 10's partition-rank values, since \(\operatorname{str}\le\operatorname{prk}\). It remains to bound \(\underline{\operatorname{str}}\) from below.

*Case \(\operatorname{char}k\ne2\), \(m-2\ne0\).* Following PERM §5, write \(E=v^{\mathsf T}M(u)w\), where \(M(u)_{jl}=S_u-u_j-u_l\) for \(j\ne l\) and \(M(u)_{jj}=0\). Here \(S_u=\sum u_i\). With \(a=a(u)=S_u/2-u\) this is \(M=\mathbf 1a^{\mathsf T}+a\mathbf 1^{\mathsf T}-2\operatorname{diag}(a)\). The map \(u\mapsto a\) is a linear isomorphism, because \(m-2\ne0\). The gradient blocks of \(E\) are \(\partial_wE=M(u)v\), \(\partial_vE=M(u)w\) and \(\partial_uE=M(v)w\). A direct expansion shows \(M(u)v=M(v)u\), since both equal \(\partial_wE\). Hence
\[
\operatorname{Sing}(E)\subseteq\{(u,v,w):v,w\in\ker M(a(u)),\ w\in\ker M(a(v))\}.
\]
From \((M(a)x)_l=U+a_lS-2a_lx_l\), where \(S=\sum x_i\) and \(U=\sum a_ix_i\), we get PERM's kernel description. Let \(A=\operatorname{supp}a\), \(s=|A|\) and \(Z=[m]\setminus A\).
- (K0) \(a=0\): the kernel is everything.
- (K1) \(0<s<m\), \(\sum a\ne0\): \(\ker=\{x:x|_A=0,\ \sum x=0\}\), of dimension \(m-s-1\).
- (K2) \(0<s<m\), \(\sum a=0\): \(\ker=\{x:x_i=S/2\ (i\in A),\ \sum_Zx=(1-s/2)S\}\), of dimension \(m-s\).
- (K3) \(s=m\): nullity at most \(1\), and equal to \(1\) only on a proper closed subset of the torus (PERM §5, using \(2-m\ne0\)).

The \(a\)-stratum of type (K1) has dimension \(s\), and that of type (K2) has dimension \(s-1\). We bound \(\dim\operatorname{Sing}(E)\) by cases on \(a=a(u)\).
1. (K3): \(v=w=0\) on a set of dimension \(\le m\), or \(v,w\) lie on a line over a set of dimension \(\le m-1\). Total \(\le m+1\).
2. (K0): then \(u=0\) and we need \(w\in\ker M(a(v))\). The same case split on \(b=a(v)\) bounds the pairs by \(m\): \(m\) or \((m-1)+1\) in (K3); \(s+(m-s-1)\) in (K1); \((s-1)+(m-s)\) in (K2); \(0+m\) when \(b=0\).
3. (K1): \(v\in\ker\) forces \(S_v=0\), so \(b=a(v)=-v\). Its support \(T\subseteq Z\) and \(\sum b=0\). If \(v=0\) the total is \(\le s+(m-s-1)\). Otherwise (K2) for \(b\) gives \(w_i=S_w/2=0\) on \(T\). So \(w\) has support in \(Z\setminus T\) with zero sum, and the total is \(\le s+(|T|-1)+(m-s-|T|-1)=m-2\).
4. (K2), \(S_v\ne0\): \(b=S_v/2-v\) vanishes on \(A\) and has \(\sum b=(m-2)S_v/2\ne0\). Its support \(T\subseteq Z\) is nonempty and proper. Then \(v=(S_v/2)\mathbf 1-b\) ranges over a set of dimension \(\le|T|\). By (K1) for \(b\) and (K2) for \(a\), \(w\) has support in \(Z\setminus T\) and zero sum. Total \(\le(s-1)+|T|+\max(0,m-s-|T|-1)\le m-1\).
5. (K2), \(S_v=0\): then \(v|_A=0\), \(\sum_Zv=0\) and \(b=-v\). If \(v=0\), the total is \((s-1)+(m-s)\). Otherwise (K2) for \(b\) (support \(T\), \(|T|=t\)) and for \(a\) leaves \(w\) with at most \(m-s-t\) free parameters. Total \(\le(s-1)+(t-1)+(m-s-t)=m-2\).

So \(\dim\operatorname{Sing}(E)\le m+1\) and \(\operatorname{codim}\ge 2m-1\). Lemma S gives \(\underline{\operatorname{str}}\ge m\).

*Case \(\operatorname{char}k\ne2\), \(m-2=0\) in \(k\)* (so \(m\ge5\)). Möbius inversion on the partitions of three slots gives the integral identity
\[
E_{3,m}=S_uS_vS_w-P_{uv}S_w-P_{uw}S_v-P_{vw}S_u+2D_m,\qquad P_{uv}=\textstyle\sum_iu_iv_i .
\]
On \(L=\{S_u=S_v=S_w=0\}\) we get \(E|_L=2D_m|_L\). Restriction maps the closed locus \(\{\underline{\operatorname{str}}\le r\}\) into itself, so \(\underline{\operatorname{str}}(E)\ge\underline{\operatorname{str}}(D_m|_L)\). On \(L\), a point is singular iff \((v_jw_j)_j=\alpha\mathbf 1\), \((u_jw_j)_j=\beta\mathbf 1\) and \((u_jv_j)_j=\gamma\mathbf 1\). Count the solutions by the number of nonzero values among \(\alpha,\beta,\gamma\).
- All three nonzero: \(u\) is determined up to signs by one scale, and \(v=\gamma/u\), \(w=\beta/u\). Dimension \(\le3\).
- Exactly one zero: impossible, since two nonzero products force all coordinates to be nonzero.
- Exactly two zero, say \(\beta=\gamma=0\): then \(u=0\) and \(w=\alpha/v\). Dimension \(\le m\).
- All zero: the supports of \(u,v,w\) are disjoint with zero sums. Dimension \(\le m-1\).

So \(\operatorname{codim}_L\operatorname{Sing}\ge(3m-3)-m=2m-3\), and Lemma S gives \(\ge m-1\).

*Case \(\operatorname{char}k=2\).* Restricting all blocks to three columns sends \(E_{3,m}\) to \(E_{3,3}=\operatorname{per}_3=\det_3\). DBR proves \(\underline{\operatorname{str}}(\det_3)=3\). ∎

**Why new.** PERM determines only \(\operatorname{prk}\) and \(\underline{\operatorname{prk}}\) of \(E_{3,m}\). DBR determines strength for \(\det_p\), \(\det_4\) and \(\operatorname{per}_n\), but not for \(E_{3,m}\) with \(m>3\). We searched the repository for strength statements about permanents and injective forms. Matches: DBR; `StrengthPartitionRank/StrengthTwoMultilinearForms.md`, which proves strength = partition rank only at strength \(\le2\); EQS; CE. Theorem 1 gives an infinite family with strength exactly equal to partition rank at every value. It contrasts with entry 29's unbounded gap.

**Weakest step.** Case 2 and Case 3 of the singular-locus count are elementary but long. The (K3) properness is quoted from PERM §5.

---

## Theorem 2 (strength dichotomy for injective forms)

Fix \(d\ge3\) and \(m\ge d\). Let \(C_{d,k}\) be as in PERM §4: the number of set partitions of \([d]\) into at least two blocks with \(\prod_B(|B|-1)!\ne0\) in \(k\).
- If \(\operatorname{char}k=0\) or \(\operatorname{char}k>d-1\), then \(m-C_{d,k}\le\underline{\operatorname{str}}(E_{d,m})\le\operatorname{str}(E_{d,m})\le\operatorname{prk}(E_{d,m})\le m\).
- If \(0<\operatorname{char}k\le d-1\), then \(\operatorname{str}(E_{d,m})\le C_{d,k}\) uniformly in \(m\).

So strength, like partition rank, grows like \(m-O_d(1)\) exactly in characteristic \(0\) or above \(d-1\). In that range strength and partition rank differ by at most \(C_{d,k}\).

**Entries used.** Entry 10: PERM §4 (the partition-indicator expansion \(E_{d,m}=\sum_\pi\prod_B(-1)^{|B|-1}(|B|-1)!\,T_\pi\), and the upper bounds). Entry 29: the strength notion and the singular-locus method. Lemma D.

**Status.** PROVED.

**Proof.** In the first case, the coefficient of \(T_{\{[d]\}}=D_m\) is \(\pm(d-1)!\ne0\). Each other \(T_\pi\) is a product of polynomials in disjoint nonempty sets of blocks, so it has strength \(1\). There are \(C_{d,k}\) of them with nonzero coefficient. Translating a border decomposition by this fixed correction gives \(\underline{\operatorname{str}}(D_m)\le\underline{\operatorname{str}}(E_{d,m})+C_{d,k}\). This uses the argument of PERM §4: translation is an automorphism of the coefficient space and sends the strength-\(\le r\) locus into the strength-\(\le r+C\) locus. Lemma D now gives the lower bound. The upper bounds are PERM §4's partition-rank bounds, since \(\operatorname{str}\le\operatorname{prk}\). ∎

**Why new.** PERM §4 proves the dichotomy for \(\operatorname{prk}\) and \(\underline{\operatorname{prk}}\). Its strength lower bound needs the separate singular-locus input (Lemma D, border version).

**Weakest step.** None beyond Lemma S. The constant \(C_{d,k}\) is not optimized. For \(d=3\), Theorem 1 gives the exact value.

---

## Theorem 3 (the paired permanent has no strength gap outside characteristic two)

Let \(\operatorname{char}k\ne2\).
- **(a) Five-block family.** For \(m\ge1\) and wire dimension \(N\ge4\), let \(F^{\rm per}_m=\sum_{i=1}^m\operatorname{per}\bigl[\,p_{\cdot i}\mid M_i\,\bigr]\). This is EQS's five-block construction with each \(4\times4\) determinant replaced by the permanent: \(p_{ji}=x_{ji}\cdot y_{ji}\), the \(M_i\) are independent generic \(4\times3\) matrices, block \(j\le4\) holds the \(x_{ji}\) and row \(j\) of every \(M_i\), and block 5 holds all \(y_{ji}\). Then \(\underline{\operatorname{str}}=\operatorname{str}=\underline{\operatorname{prk}}=\operatorname{prk}=4m\).
- **(b) Six-block form.** For CE's matrix \(P\), \(\operatorname{per}P\) has \(\underline{\operatorname{str}}=\operatorname{str}=\operatorname{prk}=\underline{\operatorname{prk}}=4\).
- **(c) All sizes.** For \(m\ge2\) and \(m\)-dimensional pairings \(p_{ij}=x_{ij}\cdot y_{ij}\) on blocks \(X_i,Y_j\), \(\operatorname{per}(p_{ij})\) has all four invariants equal to \(m\).

Part (c) holds for \(m=2\) in every characteristic. In characteristic two these permanents are entry 29's determinants: by EQS and CE, (a) then has strength \(3m<4m\) (for \(N\) large), (b) has \(3<4\), and (c) has \(\le m-1<m\) for even \(m\ge4\). So the strength–partition-rank separations of entry 29 hold for the paired permanent exactly in characteristic two. This parallels entry 10's theorem that the permanent's border partition rank drops exactly in characteristic two.

**Entries used.** Entry 29: EQS, "Application to the determinant family" (the construction and the value \(3m\)); CE (the six-block form, the even-size family and the Pfaffian upper bounds). Entry 10: DBR, final section, citing Xie's codimension theorem: for \(n\ge2\) and \(\operatorname{char}\ne2\), the common zero set of the \((n-1)\)-subpermanents has codimension \(2n\) in \(\operatorname{Mat}_n\). The theorem is cited there; we did not read Xie's source. We also use PERM's char-2 identification.

**Status.** PROVED, relative to Xie's published codimension theorem as cited in DBR.

**Proof.** *Paired-substitution bound.* Let \(g\) be a polynomial in matrix coordinates \(z_e\). Substitute \(z_e=x_e\cdot y_e\) (an \(N_e\)-dimensional dot product) for the entries \(e\) in a set \(\mathcal B\), and leave the other entries as variables. Call the result \(g\circ p\). By the chain rule, \(\partial(g\circ p)/\partial x_{e,a}=(\partial g/\partial z_e)\,y_{e,a}\) and symmetrically for \(y\). So at a singular point either \(\partial g/\partial z_e=0\) or \(x_e=y_e=0\), for each \(e\in\mathcal B\). For \(e\notin\mathcal B\), \(\partial g/\partial z_e=0\) directly. Hence
\[
\operatorname{Sing}(g\circ p)\subseteq p^{-1}(\operatorname{Sing}g)\ \cup\bigcup_{e\in\mathcal B}\{x_e=y_e=0\}.
\]
Every fibre of \(p\) is a product of quadric hypersurfaces \(\{x_e\cdot y_e=c\}\), each of dimension \(2N_e-1\), so all fibres have the same dimension. The fibre-dimension inequality \(\dim p^{-1}(Z)\le\dim Z+\dim(\text{fibre})\) gives \(\operatorname{codim}p^{-1}(Z)\ge\operatorname{codim}Z\). Therefore
\[
\operatorname{codim}\operatorname{Sing}(g\circ p)\ \ge\ \min\bigl(\operatorname{codim}\operatorname{Sing}g,\ \min_{e\in\mathcal B}2N_e\bigr).
\]

(c) Take \(g=\operatorname{per}_m\), \(\mathcal B\) = all entries and \(N_e=m\). Xie gives codimension \(2m\) for \(m\ge3\). For \(m=2\), \(\operatorname{Sing}(\operatorname{per}_2)=\{0\}\) has codimension \(4\) in every characteristic. So the codimension is \(\ge 2m\), and Lemma S gives \(\underline{\operatorname{str}}\ge m\). Laplace expansion along row 1 gives \(m\) products \(p_{1j}\cdot\operatorname{per}(\text{minor})\), each split along the cut \(\{X_1,Y_j\}\). So \(\operatorname{prk}\le m\).

(b) Take \(g=\operatorname{per}_4\), with \(\mathcal B\) the first two columns and \(N_e=4\). The codimension is \(\ge\min(8,8)=8\), so \(\underline{\operatorname{str}}\ge4\). Expansion along the scalar column \(s_i\) gives four products split along the cuts \(\{X_i\}\). So \(\operatorname{prk}\le4\).

(a) The \(m\) summands \(G_i=\operatorname{per}[p_{\cdot i}\mid M_i]\) use disjoint variables. So \(\operatorname{Sing}(F^{\rm per}_m)=\prod_i\operatorname{Sing}(G_i)\), and codimensions add. For each \(G_i\), take \(g=\operatorname{per}_4\) with \(\mathcal B\) the first column and \(N_e=N\ge4\). This gives codimension \(\ge\min(8,2N)=8\). Hence \(\operatorname{codim}\operatorname{Sing}(F^{\rm per}_m)\ge 8m\) and \(\underline{\operatorname{str}}\ge4m\). Expanding each permanent along its first column gives \(4m\) products \(p_{ji}\cdot c_{ji}\). Here \(p_{ji}\) lives on blocks \(\{j,5\}\) and the permanental minor \(c_{ji}\) on the other three blocks. So \(\operatorname{prk}\le4m\).

In all three parts the chain \(\underline{\operatorname{str}}\le\operatorname{str}\le\operatorname{prk}\) and \(\underline{\operatorname{str}}\le\underline{\operatorname{prk}}\le\operatorname{prk}\) closes. In characteristic two \(\operatorname{per}=\det\), and the cited values of entry 29 apply verbatim. ∎

**Why new.** EQS and CE treat only determinants; their upper bounds come from the symplectic Pfaffian identity, which has no permanental analogue. We found no permanental version in the repository. Theorem 3 shows that the Pfaffian, not the pairing, is the source of every known strength–partition-rank separation in this family. It also gives exact values for every \(N\ge4\), where EQS needs \(N>D\).

**Weakest step.** The dependence on Xie's codimension \(2n\) for \(n=4\) and for general \(m\), which we used as cited. Part (c) at \(m=2\) and all upper bounds are unconditional.

---

## Theorem 4 (border version of the paired-diagonal bound; border partition rank of the even determinant family)

- (a) Let \(D=\prod_{a=1}^m(u_a\cdot v_a)\) on \(m\) disjoint pairs of \(n\)-dimensional blocks. Every border partition decomposition of \(D\) in which each cut separates the endpoints of at least one pair has at least \(n\) terms.
- (b) For every even \(m\ge4\), CE's form \(\det(p_{ij})\), with \(m\)-dimensional pairings, has \(\underline{\operatorname{prk}}=\operatorname{prk}=m\) over every field. Its strength is \(\le m-1\).

**Entries used.** Entry 29: CE, "A lower bound for products of paired diagonals" (the Chow ring \(\operatorname{CH}^*(U)=\mathbb Z[A_1,\dots,A_m]/(A_a^n)\) with \(B_a=-A_a\)) and "Counterexamples in every even matrix size" (cut counting and the upper bounds). Entry 10: DBR, "A Chow obstruction that survives coefficient degeneration" (criterion (1)) and "From border membership to a discrete valuation ring".

**Status.** PROVED.

**Proof.** (a) Suppose \(D\) lies in the closure of a layout with \(r<n\) such cuts. DBR's DVR construction gives \(D_L=\sum_jF_jG_j\) over \(L\) with \(F_j\) of fixed multidegree. Apply DBR's criterion (1) on \(X=(\mathbb P^{n-1}\times\mathbb P^{n-1})^m\), with \(T=D\) and \(X\setminus V(D)=U\). It gives \(\prod_jc_1(M_j)=0\) in \(\operatorname{CH}^r(U)\). By CE, \(c_1(M_j)\) is an integral linear form in the \(A_a\), with coefficient \(\pm1\) on each pair separated by cut \(j\) (both endpoints on one side contribute \(A_a+B_a=0\)). So \(c_1(M_j)\ne0\). A product of \(r<n\) nonzero integral linear forms is a nonzero polynomial whose monomials all have exponents \(<n\), so it is nonzero in \(\mathbb Z[A]/(A_a^n)\). Contradiction.

(b) Suppose \(\underline{\operatorname{prk}}\le r<m\). Then some fixed cut list of length \(r\) has \(\det(p_{ij})\) in its closure. By CE's count, each cut respects at most \((m-1)!\) perfect matchings, so some matching \(\sigma\) is respected by none of them. The coordinate projection onto the pairs \((X_i,Y_{\sigma(i)})\) is linear and maps the layout's closure into the closure of the same cut list. It sends \(\det(p_{ij})\) to \(\pm\prod_ip_{i\sigma(i)}\), a paired diagonal with \(n=m\). Every cut separates some pair of \(\sigma\). Part (a) gives \(r\ge m\), a contradiction. The upper bounds \(\operatorname{prk}\le m\) (Laplace) and \(\operatorname{str}\le m-1\) (Pfaffian) are CE's. ∎

**Why new.** CE proves the ordinary statements. The border proof for entry 29's quintic family (`GrochowUniverseSecondRound/Background/StrengthPartitionRank/Fallout/README.md`) uses saturated kernels and does not cover the even family. Part (a) may already be implicit in Peng's paired-diagonal theorem. We have not checked Peng's source for a border statement.

**Weakest step.** Novelty of (a). The mathematics is a direct application of DBR's criterion.

---

## Theorem 5 (six-row Segre bound for every tensor congruent to the permanent mod 2)

Let \(T\in(\mathbb Z^6)^{\otimes6}\) satisfy \(T\equiv P_6\pmod2\) coefficientwise, where \(P_6=\sum_{\sigma\in S_6}e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(6)}\). Then the geometric Segre border rank of \(T\) is
- at least \(32\) over every algebraically closed field of characteristic \(0\);
- at least \(32\) in characteristic \(p\) for all but finitely many primes \(p\), the exceptions depending on \(T\);
- exactly \(32\) in characteristic \(2\).

In particular the six-slot determinant (antisymmetrizer) tensor \(\Delta_6=\sum_\sigma\operatorname{sgn}(\sigma)e_\sigma\), and every signed permanent \(\sum_\sigma\varepsilon(\sigma)e_\sigma\) with \(\varepsilon(\sigma)=\pm1\), has border rank \(\ge32\) over \(\mathbb C\). The flattening bound gives \(20\).

**Entries used.** Entry 7: SIX, "Three marked summands and a valuation ring" and "The two possible coefficients". These give the integral projective incidence \(X\) over \(\mathbb Z\), whose closed image contains the geometric length-31 secant in every fibre, and the emptiness of the geometric fibre of \(X\) over \([P_6\bmod2]\). Entry 10: the coincidence \(\operatorname{per}=\det\) in characteristic two (PERM §3), which drives entry 10's permanent drop.

**Status.** PROVED.

**Proof.** Dividing by the odd content, assume \(T\) is primitive. Then \(T\) defines a section \(s_T :\operatorname{Spec}\mathbb Z\to\mathbb P(\text{tensors})_{\mathbb Z}\) with \(s_T(2)=[P_6\bmod2]\). Let \(\operatorname{Im}\) be the closed image of \(X\). If \(T\) had border rank \(\le31\) over \(\bar{\mathbb Q}\), the generic point of \(s_T\) would lie in \(\operatorname{Im}\). Since \(\operatorname{Im}\) is closed, the whole section, including \(s_T(2)\), would lie in \(\operatorname{Im}\). That would make the fibre of \(X\) over \([P_6\bmod2]\) nonempty, contrary to SIX. Border rank of an integral tensor over algebraically closed fields of characteristic zero does not depend on the field, because the secant closures are defined over \(\mathbb Q\). For the second claim, \(\operatorname{Im}\cap s_T(\operatorname{Spec}\mathbb Z)\) is closed and omits \(s_T(2)\), hence omits the generic point, so it is a finite set of closed points. In characteristic two \(T\equiv P_6\), and SIX gives both the lower and the upper bound. ∎

**Why new.** SIX states the result for \(P_6\) only. The mod-2 transfer of the specialization argument to other integral tensors, and the resulting bound for \(\Delta_6\), are not in the repository. We have not checked the external determinant-tensor literature beyond the flattening bound, so novelty of the \(\Delta_6\) value is unverified.

**Weakest step.** Novelty. The mechanism itself is a two-line consequence of SIX's integral setup.

---

## Theorem 6 (exterior bounds for every tensor congruent to the permanent modulo a prime)

Let \(\ell\) be a prime and let \(T_n\in(\mathbb Z^n)^{\otimes n}\) satisfy \(T_n\equiv P_n\pmod\ell\). Then, over \(\mathbb C\), \(\underline{R}(T_n)\ge L_n(a,b,p)\) for every admissible parameter triple of EXT (§1). Consequently
\[
\liminf_{n\to\infty}\frac{n^{1/4}\,\underline R(T_n)}{2^n}\ \ge\ 0.5761 .
\]
With \(\ell=2\) this applies to the determinant tensors \(\Delta_n\). Their flattening bound \(\binom n{\lfloor n/2\rfloor}\) has order \(2^n/\sqrt n\).

**Entries used.** Entry 7: EXT, "The exterior rank calculation" (rank of the exterior row map on \(P_n\) equals \(\binom{n-a}{p}L_n(a,b,p)\) over every characteristic, with diagonal \(D_ie_j=z_j^{i-1}e_j\) for distinct \(z_j\)) and "The square-root shift" (the asymptotic constant from \(L_n\)). Entry 10: the char-2 coincidence, as in Theorem 5.

**Status.** PROVED.

**Proof.** Choose \(q=\ell^s\ge n\). Let \(\mathcal O\) be the localization of \(\mathbb Z[\zeta_{q-1}]\) at a prime above \(\ell\). Its residue field contains \(\mathbb F_q\), and the \((q-1)\)-st roots of unity together with \(0\) reduce injectively. Take the \(z_j\) among these lifts, so that the exterior map \(M(T)\) of EXT §1 is a matrix over \(\mathcal O\). Then \(M(T_n)\bmod\mathfrak m=M(P_n)\) in characteristic \(\ell\), where EXT computes its rank as \(d\,L_n(a,b,p)\) with \(d=\binom{n-a}{p}\). A minor that is a unit mod \(\mathfrak m\) stays nonzero, so \(\operatorname{rank}_{\operatorname{Frac}\mathcal O}M(T_n)\ge dL_n\). Over \(\mathbb C\supseteq\operatorname{Frac}\mathcal O\), each simple tensor's exterior matrix has rank \(\le d\), and rank \(\le dr\) is closed. Hence \(\underline R(T_n)\ge L_n\). The limit is EXT's computation, which uses only \(L_n\). ∎

**Why new.** EXT proves the bound for \(P_n\) in every characteristic. The transfer by lower semicontinuity of matrix rank under reduction gives the same asymptotic lower bound for the determinant tensor in characteristic zero without computing its exterior ranks. We did not find this in the repository. External novelty for \(\Delta_n\) is unchecked.

**Weakest step.** Whether the exterior ranks of \(\Delta_n\) were already computed directly in the literature.

---

## Candidates examined and killed

| candidate | entries | rung | reason |
|---|---|---|---|
| direct-sum amplification of the 14-vs-15 product gap | #20, #29 | barrier | requires a direct-sum theorem for commutative complexity; the 13-product proof uses a single quotient class |
| moment invariants decide unitary equivalence of spectral k-UM tuples | #23, #5/#28 | counterexample | inequivalent complex Hadamard pairs in dimension 4 have identical spectral data |
| four-PVM certificate value versus three-POVM optimum | #23, #6 | barrier | a single numerical comparison |
| slice rank of compiled algebra tensors equals dimension | #28, #29 | barrier | the unit controls only flattening rank |
| undecidable TI over a fixed ring | #28, #2 | barrier | TI over \(\mathbb Z\) is decidable; no undecidable free-module instance available |
| shattering in high ambient dimension | #24, #10 | typecheck | single-entry remark |

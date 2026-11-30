# Signed cube-zero algebra isomorphism with a thin tangent quotient

Work over \(F=\mathbb F_3\). For a scalar-residue commutative local algebra \(D\) with radical \(J^3=0\), write \(V=J/J^2\), \(W=J^2\), and \(b:V\times V\to W\) for the symmetric multiplication bimap. Its image spans \(W\). An invertible compatible pair \(g_V,g_W\) lifts to an isomorphism of \(D\), fixing the unit and using any sections of \(V,V'\). The extra freedom is a determinant-one radical shear. The raw determinant is \((\Delta'/\Delta)\det(g_V)\det(g_W)\), where \(\Delta,\Delta'\) are the determinants of the two adapted coordinate frames in the input frames.

## Theorem

Suppose an isomorphism-equivariant subspace \(Y\le V\) can be found in polynomial time, so every bimap isomorphism sends the selected source subspace onto the selected target subspace. If \(k=\dim(V/Y)>0\) and \(c=\dim\operatorname{span}b(Y,Y)\) are bounded constants, one can compute all attainable determinants of isomorphisms between two such raw algebras, and one witness for each attainable determinant, in deterministic polynomial time. In particular both centroid signs have a many-one reduction to fixed ordinary TI YES and NO instances. The two radical layers and the entire mixed multiplication kernel may be large. If \(Y\) is recoverable in polynomial time, the same algorithm works for \(k,c=O(\sqrt{\log M})\), where \(M\) is the input length.

One raw way to recover \(Y\) for fixed \(k\) is a rank gap. Put \(C=\operatorname{span}b(Y,Y)\), \(L=V/Y\), and \(B=W/C\). Suppose for every nonzero \(\ell\in L\) the mixed map \(Y\to B\) given by multiplication by a lift of \(\ell\) has rank greater than \(k+c\). Then \(Y\) is precisely the set of \(v\in V\) with \(\operatorname{rank} b(v,\cdot)\le k+c\). A vector in \(Y\) has image in \(C\) on \(Y\), with at most \(k\) extra directions on a complement. The stipulated mixed map gives the opposite bound for every vector outside \(Y\). Recover \(Y\) by spanning the vectors of rank at most \(k+c\) supported on at most \(k+1\) members of the raw basis of \(V\). Such vectors span \(Y\), since one can choose \(k\) raw vectors projecting to a basis of \(L\) and correct every remaining basis vector by them. Try all rank thresholds if necessary, and verify the rank condition on the discovered subspace. Two qualifying subspaces of the same codimension coincide since rank sublevel sets are nested. The prior rank-gap cancellation came with an odd-codimension and small mixed-quotient hypothesis. The present algorithm uses neither of those conditions.

## Fixed quotient maps and a linear category

Enumerate maps on \(L\) and \(C\), then align bases so that the prescribed maps on both are identities. This enumeration costs at most \(3^{k^2+c^2}\). Fix sections of \(L\) in \(V\) and of \(B\) in \(W=C\oplus B\) independently at each endpoint. Use the quotient coordinates \(\pi_i:V\to F\), \(1\le i\le k\), and let \(s_j\) lift the \(j\)-th coordinate vector. Denote the \(C\)-component of \(b\) by \(b_C\), and the \(B\)-component by \(b_B\). Because \(b_B(Y,Y)=0\), choose linear maps \(\beta_i:V\to B\) with
\[
 b_B(v,v')=\sum_i \pi_i(v)\beta_i(v')+\pi_i(v')\beta_i(v).
\]
Concretely \(\beta_i(y)=b_B(s_i,y)\) and \(\beta_i(s_j)=b_B(s_i,s_j)/2\). Let \(U=V\oplus C^k\) and \(X=U\oplus W\).

Define a linear space of morphisms between any two marked endpoints. Use linear maps \(g:V\to V'\), \(Q:B\to B'\), \(R:B\to C'\), a scalar \(t\), and a skew-symmetric \(k\)-by-\(k\) matrix \(K\) with entries in \(C'\). Require
\[
 \pi_i'g=t\pi_i,\qquad
 D_i=(\beta_i'g-Q\beta_i),\quad D_i|_Y=0,\qquad
 (D_i(s_j))_{ij}\text{ skew-symmetric}.
\]
The last condition is independent of the section because the difference vanishes on \(Y\). Define
\[
 g_W(c,z)=(tc+Rz,Qz),\qquad
 \widetilde g(v,(c_i)_i)=
 \big(gv,\big(tc_i-R\beta_i(v)+\sum_j K_{ij}\pi_j(v)\big)_i\big).
\]
These are homogeneous linear conditions in entries of the block maps on \(X\). The scalar \(t\) is read from the action on \(L\), so the representation of these morphisms is faithful.

The spaces contain identities and are closed under composition, including singular morphisms. For a composite \(hg\), \(t_{hg}=t_ht_g\), \(Q_{hg}=Q_hQ_g\), and \(R_{hg}=t_hR_g+R_hQ_g\). Its projected differences are \(Q_hD_{g,i}+D_{h,i}g\) and consequently vanish on \(Y\) and have skew coefficient matrices. The auxiliary shear of the composite is
\[
 -(t_hR_g+R_hQ_g)\beta_i-R_hD_{g,i}
 +\sum_j(t_h K_{g,ij}+t_g K_{h,ij})\pi_j .
\]
The term \(-R_hD_{g,i}\) has skew coefficient matrix and is absorbed in \(K\). Identity maps have \(t=1\), identity diagonal blocks and zero \(R,K\). Thus the four Hom blocks on a pair produce a unital associative matrix algebra on the direct sum of the endpoint spaces.

An invertible morphism has a categorical inverse. Its triangular diagonal blocks are invertible, including \(t\). The projected difference of the inverse is \(-Q^{-1} D_{g,i}g^{-1}\), which has skew quotient coefficients because \(g^{-1}\) is scalar \(t^{-1}\) on the quotient. The inverse output shear is \(-t^{-1} RQ^{-1}\). Substituting the inverse into the composite shear formula above determines its required skew coefficients. In particular every genuine bimap map, with \(t=1\) and \(K=0\), gives a categorical isomorphism.

To find a categorical isomorphism, compare the idempotents \(e,f\) projecting onto the two endpoint summands. In the semisimple quotient of the direct-sum algebra, test whether their ranks coincide in every simple matrix factor. Equality is exactly conjugacy of the quotient idempotents. Lift a conjugating quotient unit to a unit \(u\), possible because the Jacobson radical is nilpotent. Then \(fue+(1-f)u(1-e)\) has the same image modulo the radical and conjugates \(e\) to \(f\) exactly. Restriction to \(eX\) supplies the categorical isomorphism. The reverse direction follows by swapping the summands with a categorical isomorphism and its inverse. The needed radical and explicit finite-algebra decomposition are deterministic at fixed characteristic. [Ivanyos and Qiao, Theorem 18](https://arxiv.org/html/1708.03495#S3.SS5.SSS1)

## Restoring the omitted component

For \(c>0\), use a \(C\)-valued symmetric form tuple on \(U\), extended by zero on \(W\), with form
\[
 \Theta((v,(c_i)),(v',(c_i')))=
 b_C(v,v')+\sum_i \pi_i(v)c_i'+\pi_i(v')c_i .
\]
An invertible categorical morphism has \(t\in F^\times\), hence \(t^2=1\). The skew correction to \(\widetilde g\) contributes zero to this form. The \(R\)-terms contribute \(-tR b_B(v,v')\). Therefore the categorical morphism preserves the form tuple exactly when
\[
 b_C'(gv,gv')=b_C(v,v')+tR b_B(v,v').
\]
Independently, the projected equations give \(b_B'(gv,gv')=tQb_B(v,v')\). Together these give \(b'(gv,gv')=t g_W b(v,v')\), so \((g/t,g_W/t)\) is a bimap isomorphism with identity on the prescribed spaces. When \(c=0\), the projected equation alone suffices. Every actual bimap isomorphism in the branch lifts to a tuple preserver with \(t=1\), its output shear \(R\), and \(K=0\). This proves the equivalence with no restriction on output shears.

To find a categorical isomorphism that also preserves the tuple, first find any categorical isomorphism \(f_0\) by the idempotent algorithm. Pull the target tuple back along \(f_0\). The remaining question is simultaneous congruence of symmetric forms on \(X\) under the unit group of its explicit endomorphism algebra \(A\subseteq\operatorname{End}_F(X)\). To solve it, add a role \(\mathcal R=A\) with right multiplication operators for a basis of \(A\). For each basis vector \(x\in X\), include the arrow \(\mathcal R\to X,\ a\mapsto ax\). An automorphism of this linear diagram acts on \(\mathcal R\) by left multiplication by a unit \(u\in A\), since it commutes with right multiplication. The arrows force \(x\mapsto ux\) on \(X\). Conversely each unit gives such an automorphism.

Encode the linear diagram and the given symmetric forms by a single ordered symmetric form tuple. For every role \(E\), take two tagged copies \(E_s\oplus E_s^*\), \(s=0,1\). Include their global hyperbolic pairing and each supported local pairing. These force the tagged decomposition. Add the symmetric cross-pairings of \(E_0\) with \(E_1^*\) and of \(E_1\) with \(E_0^*\), extended by zero on the remaining halves. The restricted radicals distinguish positive from negative halves, and the cross-pairings tie the positive actions across the copies. The local pairings force contragredient dual actions. For each arrow \(T:E\to E'\), put in the symmetric form pairing \(Tx\) for \(x\in E_0\) with the \(E_0'^*\) role, plus its transpose. Its preservation is the original arrow equation. Include the desired symmetric forms on the positive \(X_0\) role by zero extension. This tuple has polynomial dimension and length. Constructive simultaneous congruence over \(F\) supplies an isometry or rejects. The positive action gives \(u\) as required, and \(f_0u\) supplies the branch morphism. [Ivanyos and Qiao, Theorem 7](https://arxiv.org/html/1708.03495#S1.SS4)

## Computing signs of all witnesses

A nonempty branch of bimap transporters is a coset of the source bimap automorphism group \(G_0\) acting trivially on \(L,C\). Compute its sign image once. For \(c=0\), the units of the homogeneous endomorphism algebra map onto \(G_0\) by normalization by \(t\). For \(c>0\), the strict isometry group of the self-comparison symmetric tuple above maps onto \(G_0\) by restriction and normalization, as proved by the lift. Its global hyperbolic form is nonsingular, so the strict group is the unitary group of its adjoint algebra \(\mathcal B\) with involution.

The adjoint algebra preserves the tagged pairs and their halves. Indeed, with global hyperbolic matrix \(J\), its defining equations say its elements commute with the operators \(J^{-1}M\) of the other symmetric tuple matrices \(M\). The tag projections and the kernels within the tags of the cross-pairing operators establish these preservations for singular adjoint elements as well. Commutation with the operators from the linear diagram gives the original linear-arrow compatibility on the positive roles. Consequently the \(X\) role carries the action through \(A\) just described, and the subspace \(C^k\le X\) is invariant. The module \(X/C^k\) is \(V\oplus W\). The scalar \(t\) on \(L\) is the action on a one-dimensional module \(F_t\). Use the determinant on \(V\oplus W\) when its dimension is even, and on \((V\oplus W)\oplus F_t\) when odd. Since \(t^{-1}=t\) for units, this is precisely the determinant after normalization by \(t\).

On either endomorphism algebra, compute determinant characters via the radical filtration of this chosen module. For a simple factor \(M_d(K)\) of the semisimple quotient, if the multiplicity of its natural module over all layers is \(m\), its character is \(N_{K/F}(\det_K)^{m}\). The multiplicity is the sum of the ranks of a primitive matrix idempotent on the layers divided by \([K:F]\). Radical units act with determinant one. In the ordinary unit-group case each factor realizes a negative sign exactly when \(m\) is odd, by a diagonal unit of nonsquare determinant norm. For the unitary case, every quotient unitary element lifts. If \(u\) is a unit lift, \(r=u^*u\in1+\operatorname{rad}\mathcal B\); correct it to \(u r^{-a}\) for \(2a=1\bmod 3^j\), with \(3^j\) large enough to kill \(r\). A fixed orthogonal factor contributes a negative sign exactly when \([K:F]m\) is odd, by a reflection. Fixed symplectic and unitary factors have trivial determinant norm. For two exchanged factors the pair of norm determinants is equal, so they realize a negative sign exactly when the sum of their multiplicities is odd. These tests construct a correcting element if the sign image contains \(-1\). Multiplying the sign of the found branch witness by this image and then by the raw basis correction gives every attainable sign and its witness. All operations here are polynomial over \(F\). [Finite-algebra and involution decomposition](https://arxiv.org/html/1708.03495#S3.SS5)

## Explicit even-dimensional sign-rigid family

Take \(L=F^2\), and for each of the four projective lines \(\ell\) in \(L^*\) take a large vector space \(Y_\ell\), of pairwise distinct positive even dimensions. Set \(Y=\bigoplus_\ell Y_\ell\), \(B=\bigoplus_\ell Y_\ell'\) with matched copies, and \(C=F\). For \(u\in L,y\in Y\) use the mixed product \(b_B(u,y)|_{Y_\ell'}=\ell(u)y_\ell\). Use zero \(B\)-components on \(Y^2,L^2\). Use a nonzero rank-one \(C\)-valued form on one of the blocks for the product on \(Y^2\), and any \(C\)-components on the mixed or \(L^2\) products. Set \(D=F1\oplus(L\oplus Y)\oplus(C\oplus B)\) with these products and zero triple radical products. If \(n=\dim Y\), the dimension is \(2n+4\), and the kernel of \(L\otimes Y\to B\) has dimension \(n\).

For any nonzero \(u\in L\), the pivot has rank \(n-\dim Y_\ell\) for the unique \(\ell\) annihilating \(u\), and misses a large block. The ranks exceed \(k+c=3\), so rank-gap recognition is raw. The distinct ranks force every self-isomorphism to fix all four lines in \(L\), making its induced map \(aI\) with \(a=\pm1\). The mixed maps then force preservation of each kernel \(Y_\ell\) and force \(g_B\) on each matched block to be \(a\) times the corresponding map on \(Y_\ell\). Their joint determinant is \(a^n=1\). The determinant on \(L\) is one. The rank-one form forces the multiplier on \(C\) to be one since every nonzero square in \(F\) is one. The ring is therefore sign-rigid for all the allowed extra \(C\)-components. Reflecting one raw basis gives an ordinarily isomorphic pair of relative sign \(-1\). These examples have nonisotropic \(Y\), large radical layers and mixed kernel, and no pivot of almost-full rank.

This is a written proof of the scoped deterministic algorithm. Arbitrary cube-zero centroid rings need not have a recoverable thin characteristic quotient, so the unrestricted coverage step remains open.

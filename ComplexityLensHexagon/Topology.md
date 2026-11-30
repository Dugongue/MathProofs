# Two Hexagon consequences for the Complexity Lens

## 1. Kronecker division and factorization of geometrically diagonal tensors

Fix a finite field \(k=\mathbb F_q\). A three-tensor of format \(n\times n\times n\), with \(n>0\), is geometrically diagonal if, over an algebraic closure of \(k\), it is isomorphic under separate changes of basis in its three modes to
\[
 \Delta_n=\sum_{i=1}^n e_i\otimes e_i\otimes e_i.
\]
Inputs are explicit coordinate tables. The Kronecker product \(S\boxtimes U\) groups the corresponding modes of the two factors together.

**Theorem.** Geometrically diagonal three-tensors over a fixed finite field can be recognized in deterministic polynomial time. For such tensors the following two problems are NP-complete under polynomial-time many-one reductions.

1. Given \(A,B\), decide whether \(A\boxtimes U\cong B\) for some nonzero three-tensor \(U\). Counting isomorphism classes of such \(U\) is \(\#\mathrm P\)-complete under parsimonious reductions.
2. Given \(B\), decide whether \(S\boxtimes U\cong B\) with both factors nontrivial. Here nontrivial excludes the nonzero \(1\times1\times1\) tensor, which is the product unit. Counting unordered pairs of factor isomorphism classes is \(\#\mathrm P\)-complete under parsimonious reductions. On the recognizable nonunit family, irreducibility is coNP-complete.

The unknown tensors are arbitrary at the outset, including arbitrary formats. Every successful factor is geometrically diagonal. The classification and the count use only the input tensors, with no bases or certificates for their diagonal forms. In the division problem, hardness holds even when the degrees of the finite field factors of the centroid of \(A\) are distinct, squarefree and pairwise coprime, and all degrees for \(B\) are squarefree. In the two-factor problem, hardness holds even when every nontrivial pair has two distinct irreducible factors and includes the same distinguished irreducible factor, whose centroid type is read directly from the even degrees for \(B\).

### Every factor of a geometrically diagonal tensor is geometrically diagonal

A tensor is concise if each mode flattening has rank equal to the dimension of that mode. Work first over an algebraic closure. With product coordinates in each mode, every corresponding flattening of \(S\boxtimes U\) is a Kronecker product of the flattenings of \(S\) and \(U\), up to row and column permutations. Their ranks multiply. Thus conciseness of the product implies conciseness of both factors.

For a chosen mode, let \(\mathcal S\) and \(\mathcal U\) be the matrix spaces obtained by contraction in that mode. The product matrix space, with grouped row and column coordinates, is \(\mathcal S\otimes\mathcal U\). Because the product is geometrically diagonal, this space is spanned by rank-one matrices. Fix a coordinate-entry functional on the second matrix space that is nonzero on \(\mathcal U\). Contracting separately on the second factor of the row space and the second factor of the column space gives that functional on \(\mathcal U\). It maps \(\mathcal S\otimes\mathcal U\) onto \(\mathcal S\). Applied to a rank-one matrix on the grouped row and column spaces, it gives a rank-one matrix or zero. Hence \(\mathcal S\) is spanned by rank-one matrices. The same holds for \(\mathcal U\) by exchanging the factors, and for every choice of contracted mode.

For a concise tensor with mode sizes \(a,b,c\), choose a rank-one basis of its first matrix space. This has \(a\) members. Their row and column factors span the two remaining mode spaces, by conciseness there, so \(b,c\le a\). The other two contractions give \(a=b=c\). The row and column factors of any such rank-one basis are now themselves bases. The first-mode coordinates dual to the slice basis give a diagonal form. This proves reflection under a Kronecker product with arbitrary factors.

### Intrinsic finite field types and effective recognition

Use the standard tensor centroid of First, Maglione and Wilson. For a concise \(T\in V_1\otimes V_2\otimes V_3\), compute
\[
 E_T=\{(P_1,P_2,P_3)\in\prod_i\operatorname{End}_k(V_i)
        :P_1^{(1)}T=P_2^{(2)}T=P_3^{(3)}T\},
\]
where superscripts indicate the acted-on mode. The equations are linear. Conciseness makes each projection of \(E_T\) to an endomorphism algebra injective. Indeed, if one entry vanishes, each of the other two entries acts as zero on \(T\). In a given mode the image of the complementary contraction spans the entire mode space, forcing that entry to vanish.

The solution space is a commutative algebra under componentwise composition. For two tuples \(P,Q\), and distinct \(i,j,\ell\), use their defining equalities and commutation of endomorphisms on distinct modes to obtain
\[
 P_i^{(i)}Q_i^{(i)}T
 =P_i^{(i)}Q_\ell^{(\ell)}T
 =Q_\ell^{(\ell)}P_j^{(j)}T
 =P_j^{(j)}Q_j^{(j)}T.
\]
This proves closure. Using \(Q_j\) in place of \(Q_\ell\) for the middle move also gives the same result as \(Q_j^{(j)}P_j^{(j)}T\). Conciseness implies \(P_jQ_j=Q_jP_j\). The identity is the tuple of identity matrices. The definition and multiplication commute with field extension, by linear algebra. [First–Maglione–Wilson, tensor centroid](https://arxiv.org/abs/1911.02518)

For \(\Delta_n\) the three entries in a centroid tuple are diagonal in the displayed bases and have equal diagonal entries. This follows by testing coordinate tensors with two of the three indices equal and the third different, then testing tensors with all indices equal. Hence \(E_{\Delta_n}=k^n\). For a concise tensor of equal mode size \(n\), the recognition criterion is
\[
 \dim_k E_T=n,\qquad e\longmapsto e^q\text{ is invertible on }E_T.
\]
Necessity follows after base change for a geometrically diagonal tensor, since its centroid is a finite étale algebra. For sufficiency, invertibility of the Frobenius implies that \(E_T\) has no nonzero nilpotents. A finite-dimensional reduced commutative algebra over a finite field is a product of finite fields and becomes a product of \(n\) copies of the algebraic closure after base change. Its primitive idempotents act on every mode space, and each image is nonzero by faithfulness. The images yield \(n\) summands in dimension \(n\), so each has dimension one. For every idempotent, its action on \(T\) agrees in the three modes. Consequently \(T\) has support only in the matched triple of summands for each label. Each corresponding coefficient is nonzero by conciseness. This is exactly the geometric diagonal condition. All tests are linear algebra and multiplication in the computed algebra. Frobenius is \(k\)-linear and can be computed by fixed-field powering on a basis.

In fact \(T\) is isomorphic over \(k\) to the multiplication tensor \(T_{E_T}\) of \(E_T\). Each \(V_i\) is a free rank-one \(E_T\)-module, because after base change its primitive idempotent spaces have dimension one. Explicitly, if \(E_T=\prod_j K_j\), the corresponding part of \(V_i\) is a \(K_j\)-vector space of dimension one, as can be tested after base change. Choose \(E_T\)-linear identifications with \(E_T\). For the two dual input modes of \(T_{E_T}\), the nondegenerate étale trace pairing identifies \(E_T^*\) with \(E_T\) as an \(E_T\)-module. Both tensors satisfy the same balancing equations that the action of \(e\in E_T\) agrees in all three modes. After scalar extension, the balanced subspace is exactly the space of diagonal tensors in the primitive idempotent bases, and all coordinates of \(T_{E_T}\) are nonzero. Acting on the third mode therefore gives an isomorphism from \(E_T\) onto this balanced subspace, already over \(k\). The unique element carrying \(T_{E_T}\) to \(T\) is a unit because none of its primitive coordinates vanishes. Thus two geometrically diagonal tensors are isomorphic exactly when their finite étale centroid algebras have the same field-degree multiset.

To recover this multiset without constructing any algebra factors, let \(c_d\) count factors of degree \(d\) and let \(s_m=\dim_k\ker(F^m-1)\), where \(F(e)=e^q\). On a degree-\(d\) field, the fixed space has dimension \(\gcd(m,d)\). Hence for \(1\le m\le n\),
\[
 s_m=\sum_{d=1}^n c_d\gcd(m,d)
 =\sum_{r\mid m}\varphi(r)\sum_{\substack{d\le n\\r\mid d}}c_d .
\]
Möbius inversion recovers each multiple sum in the last formula, and descending subtraction recovers the \(c_d\). All matrix and integer operations are polynomial in the explicit input length.

### Transporting the decision and counting problems

A degree-\(a\) field tensored over \(k\) with a degree-\(b\) field splits into \(\gcd(a,b)\) fields of degree \(\operatorname{lcm}(a,b)\). For example, primitive idempotents over a splitting field form a transitive cycle of length \(a\) or \(b\) under Frobenius, and the diagonal action on pairs has precisely those orbit sizes and multiplicities. Multiplication tensors respect the Kronecker product. It follows that the isomorphism classes of geometrically diagonal tensors, with direct sum and Kronecker product, obey exactly the cycle arithmetic of finite permutations. The reflection argument above supplies the reverse direction even when the factor is given as an arbitrary tensor.

From a permutation table take its cycle lengths, construct a degree-\(d\) finite field for each cycle length \(d\), and write the corresponding full multiplication tensor. This is deterministic polynomial time for fixed \(k\). Shoup's algorithm constructs irreducible polynomials in the required degrees, and the output has at most \(N^3\) entries for a table with \(N\) states. The inverse computation extracts the centroid degree multiset and gives a permutation table if needed. In a division instance a quotient is uniquely encoded by its multiplicities \(c_d\) in fixed-width binary with zero padding and total dimension forced by the input sizes. In a factorization instance take two such arrays and put them in lexicographic order to account for unordered pairs, including a repeated factor. Multiplying the multisets and comparing with the target is deterministic polynomial time. Consequently each valid isomorphism class or unordered pair contributes exactly one accepting branch.

Kuosa's November 22 division theorem and Corollary 3 now supply the decision and parsimonious counting hardness. Kuosa's November 27 Theorem 1.1 supplies the hardness of finding both factors and its stronger factor restrictions. The irreducibility claim is the complement on nonunit inputs in the recognizable family. These reductions concern explicit coordinate tensors. The finite étale type is a complete invariant here. Its effective recovery from raw tensors makes the upper and lower bounds use the same input representation. [Kuosa, explicit division](https://hexagonmath.org/2611.00886v1) · [Kuosa, factoring sums of cycles](https://hexagonmath.org/2611.01191v1) · [Shoup, deterministic finite field construction](https://www.shoup.net/papers/detirred.pdf)

### The boundary when the divisor has two centroid fields

The correspondence preserves exact quotient counts and is polynomial time in both directions on explicit inputs. If the two centroid field degrees of the divisor are \(2\) and an odd \(b>1\), Kuosa's two-cycle algorithm yields a deterministic polynomial-time decision, construction, and exact count on the raw tensor inputs. A returned successor table is converted back to the étale multiplication tensor as above. If the two degrees \(a,b>1\) are instead arbitrary coprime integers, also part of the input, polynomial-time tensor division is equivalent to deterministic SAT time \(m^{O(\log\log m)}\) on \(m\)-bit inputs. In particular this explicit tensor division problem is NP-intermediate under many-one reductions exactly when SAT has no such algorithm. This transfers the boundary for the explicit model; the binary cycle-list hardness uses a different input size. [Kuosa, Division by Two Cycles, Theorem 1.1](https://hexagonmath.org/pdf/2611.01091v1)

## 2. Fixed-source quiver mutation can be Halting-complete inside its congruence closure

For a fixed integer skew-symmetric matrix \(B_0\), let \(\mathcal O(B_0)\) be the set of endpoints of finite words of ordinary integral quiver mutations, allowing a simultaneous row and column permutation at the end. In these mutations signs are evaluated in the integers. A matrix \(C\) passes the modulus \(m\) test if it is entrywise congruent modulo \(m\) to some member of \(\mathcal O(B_0)\). The possible member and mutation word may depend on \(m\).

**Theorem.** There are a fixed all-even matrix \(B_0\) and a computable family \(C(u)\) of all-even matrices of the same fixed order, indexed by words \(u\) in a fixed finite alphabet, such that deciding \(C(u)\in\mathcal O(B_0)\) is computably enumerable complete under computable many-one reductions. For every \(u\) and every \(m\ge1\), \(C(u)\) passes the modulus \(m\) test. A witnessing integral mutation word and permutation can be found computably from \(u,m\). In particular, the exact membership problem remains computably enumerable complete on a family contained entirely in the congruence closure of the single orbit.

### A hard group invisible in finite quotients

Take the finitely presented group \(G\) with a computably enumerable complete word problem from the first part of §2 of Tang's paper. Write its generators as \(a_1,\ldots,a_s\). In the free product of \(G\) with free generators \(t_1,\ldots,t_s\), each of \(t_i\) and \(a_i t_i\) has infinite order. For \(a_i\ne1\) the latter follows by the reduced form of each nonzero power, and for \(a_i=1\) it is a free generator.

For every one of these \(2s\) cyclic subgroups, amalgamate a separate copy of Higman's four-generator group, identifying the indicated generator of that subgroup with one of Higman's infinite-order generators. Normal form for amalgamated products preserves injectivity into each subsequent group. This gives a finitely presented \(P\) containing \(G\). Any homomorphism from \(P\) to a finite group kills the Higman copies, hence kills every \(t_i\) and \(a_i t_i\), and then every \(a_i\). Thus \(P\) has no nontrivial finite quotient. The word problem remains computably enumerable complete, also when restricted to the alphabet from \(G\). [Higman, the four-generator group](https://doi.org/10.1112/jlms/s1-26.1.61) · [Tang, §2](https://hexagonmath.org/pdf/2611.00158v2#page=3)

Apply Tang's inversion amalgamations to \(P\) to obtain the group \(G_0\) generated by involutions that his subsequent construction requires. This embeds \(P\). The image of \(P\) in every finite quotient of \(G_0\) is still trivial, because restricting a finite quotient map to \(P\) gives a finite image. The input \(u\) will range over the original generators of \(G\), expressed in the involution alphabet by fixed words. It is trivial in \(G_0\) exactly when it was trivial in \(G\).

### Tang's quotient and its finite residual

Use the notation \(F,E,\pi,\theta\) of Tang's §2. In particular \(F\) is free on the involution alphabet and an extra \(x\). The images under \(\pi:F\to E\) of the finitely many defining relators \(R_j\) of \(G_0\) are central in \(E\). The quotient by their subgroup is \(G_0*\langle x\rangle\). To see the latter directly, each generator of Tang's normal subgroup defining \(E\) already vanishes in \(G_0*\langle x\rangle\), as proved in §2, and imposing \(R_j=1\) is exactly what defines \(G_0*\langle x\rangle\) as a quotient of \(F\). Tang's equation (2) gives
\[
 \pi([x,u])=1 \quad\Longleftrightarrow\quad u=1\ \text{in }G_0.
\]
Let \(w=[x,u]\). For any homomorphism \(\psi:E\to Q\) with \(Q\) finite, restrict \(Q\) to the image of \(\psi\). The subgroup \(Z\) generated by the images of the \(R_j\) is central in \(Q\). The resulting map \(E\to Q/Z\) factors through \(G_0*\langle x\rangle\), so it kills \(P\) and in particular \(u\). Thus \(\psi(\pi(u))\in Z\), which implies \(\psi(\pi(w))=1\). This proves that \(\pi(w)\) belongs to the intersection of the kernels of all finite quotient maps of \(E\), independently of whether \(u\) is the identity.

Let \(\tau_m:F\to\mathrm{SL}_2(\mathbb Z/m\mathbb Z)\) be reduction of Tang's fixed integral representation (for \(m=1\) use the trivial group). Write \(N=\ker\pi\) and \(J_m=\ker\tau_m\). Then \(F/(NJ_m)\) is finite and is a quotient of \(E\), so \(w\in NJ_m\). Therefore there exists \(z_m\in N\) with \(\tau_m(z_m)=\tau_m(w)\). One can find such \(z_m\) by enumerating the normal closure \(N\) in \(F\) and comparing its residues with the supplied residue of \(w\).

### The congruence test on the actual mutation orbit

Use the fixed quiver, the row frames, and the final all-mutable enlargement in Tang's §§3–8. Write \(C_z\) for the target built with left multiplication \(L_z\) on \(2\times2\) matrices in the role of \(L_w\) in his construction. Its only entries that depend on \(z\) are the four duplicated framed rows, scaled by fixed integers, and their skew counterparts. These entries are integral linear functions of the entries of \(L_z\). The principal blocks, marker rows, final zero frozen–frozen block, and triangles are fixed. The source is \(B_0=C_1\).

When \(z\in N\), Tang's fiber product identity (3) gives \((z,1)\in M\), and the reflection representation in §2 gives \(L_z\in K_0\). The forward construction in the simultaneous frame argument and Proposition 5.1 realizes this by actual paired integral mutations on the principal and mixed data. This part uses only \(L_z\in K_0\), so applies to any such \(z\). The four-vertex corrections in §6 restore the frozen–frozen entries, and Proposition 7.1 lifts the resulting path to the all-mutable enlargement. Therefore \(C_z\in\mathcal O(B_0)\). For the actual input \(w=[x,u]\), Tang's converse in §8 gives \(C_w\in\mathcal O(B_0)\) exactly when \(u=1\). The upper bound follows by enumeration of integral mutation words and final permutations.

Since \(z_m\) and \(w\) have identical matrix residues, their left-multiplication matrices agree modulo \(m\), and therefore \(C_{z_m}\equiv C_w\pmod m\). This exhibits a reachable endpoint for every probe. A witnessing path can be computed by first finding \(z_m\) as above, then enumerating mutation words and final permutations until one reaches \(C_{z_m}\). The argument uses actual integer endpoints everywhere. It does not posit a residue-ring mutation operation, which would require a choice of signs on residue classes. [Tang, equations (2)–(6), Proposition 5.1 and §§6–8](https://hexagonmath.org/pdf/2611.00158v2)

## Scope

The tensor theorem combines the exact finite permutation product rule with recognition and factor reflection for raw three-tensors. The quiver theorem strengthens Tang's fixed-source construction by imposing congruence indistinguishability from an actual orbit member at every modulus. Both are written arguments using the cited Hexagon papers as mathematical inputs. They have no end-to-end Lean certification. A targeted search of related project papers and public titles found no earlier statement of these precise conclusions. Publication priority remains unverified.

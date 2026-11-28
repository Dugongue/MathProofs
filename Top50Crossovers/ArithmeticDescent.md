# A Hasse principle for descent of a prescribed SL₂ character

Let \(H\triangleleft \Gamma\) be a normal subgroup with finite quotient \(F\), and let \(k\) be a global field of characteristic different from two. Suppose that \(r:H\to\mathrm{SL}_2(\bar k)\) is absolutely irreducible and its trace function \(x\) takes values in \(k\). For any quaternion algebra \(D\) over \(k\), write \(D^1\) for its reduced norm one group.

**Theorem.** There is a representation \(\Gamma\to D^1\) whose reduced trace restricts to \(x\) on \(H\) if and only if there is one into \((D\otimes_k k_v)^1\) over every completion \(k_v\) of \(k\). If \(|F|\) is odd and \(x\) is invariant under conjugation by \(\Gamma\), there is exactly one extension into the norm one group of the quaternion algebra of \(x\), up to conjugation by its units. In particular, in the odd-degree case with \(D=M_2(k)\), it suffices to test whether \(x\) is itself the trace of an \(\mathrm{SL}_2(k)\) representation of \(H\).

Here the input is a prescribed character. In the manifold case one can take \(H=\pi_1(\widetilde M)\) and \(\Gamma=\pi_1(M)\) for any connected finite regular cover.

## The trace algebra

Burnside's theorem supplies four matrices \(r(h_i)\) forming a basis of \(M_2(\bar k)\), since the image group acts irreducibly and its span is an algebra. Their trace Gram matrix is invertible by nondegeneracy of the matrix trace pairing. Its entries, and the pairings of each \(r(h)\) with the basis, belong to \(k\). It follows by solving the four linear equations that every \(r(h)\) lies in their \(k\)-span \(A\). The span is closed under multiplication and contains the identity. Since \(A\otimes_k\bar k=M_2(\bar k)\), \(A\) is a quaternion algebra, with reduced trace and norm coinciding with the matrix trace and determinant after scalar extension.

An absolutely irreducible representation with the same traces over an algebraically closed extension is conjugate to \(r\). Indeed its four corresponding word matrices have the same invertible Gram matrix and span the matrix algebra. Their structure constants and the coordinates of every word are determined by traces of words, so the resulting isomorphism of matrix algebras is inner. The same linear algebra applied inside \(D\) shows that a trace realization of \(x\) in \(D^1\) gives a \(k\)-algebra isomorphism \(A\simeq D\) intertwining the representations. Conversely an isomorphism transports \(r\), viewed as a representation into \(A^1\), to \(D^1\). This construction also applies after scalar extension of \(k\).

## The two extension obstructions in the trace algebra

Any extension implies conjugation invariance of \(x\). Assume invariance and fix representatives \(t_f\in\Gamma\) for \(f\in F\), with \(t_1=1\). Write \(\alpha_f(h)=t_fht_f^{-1}\) and \(h_{f,g}=t_ft_gt_{fg}^{-1}\). The substitutions \(r(h)\mapsto r(\alpha_f(h))\) give \(k\)-algebra automorphisms of \(A\) by the trace-algebra argument. By Skolem–Noether they are implemented by elements \(u_f\in A^\times\). Choose \(u_1=1\). Each implementing element is determined up to a scalar because the matrices of \(r\) span \(A\).

The equality \(\alpha_f\alpha_g=\operatorname{Inn}(h_{f,g})\alpha_{fg}\) gives scalars \(c_{f,g}\in k^\times\) with
\[
u_fu_g=c_{f,g}\,r(h_{f,g})u_{fg}.
\]
Taking reduced norms shows that \(f\mapsto [\operatorname{Nrd}(u_f)]\) is a homomorphism \(F\to k^\times/k^{\times 2}\). Its class is independent of representatives and intertwiners, since replacing \(t_f\) by \(h t_f\) multiplies the intertwiner by a norm one element, up to scalar. The homomorphism vanishes exactly when the \(u_f\) can all be rescaled to reduced norm one.

After making that normalization, the same equality has \(c_{f,g}\in\mu_2=\{1,-1\}\). Associativity gives the cocycle identity
\[
c_{f,g}c_{fg,j}=c_{g,j}c_{f,gj}.
\]
To see this, use \(u_f r(h)=r(\alpha_f(h))u_f\) and \(h_{f,g}h_{fg,j}=\alpha_f(h_{g,j})h_{f,gj}\) in the products \((u_fu_g)u_j\) and \(u_f(u_gu_j)\). Changing the normalized intertwiners by signs changes the cocycle by a coboundary. Changing coset representatives and replacing each \(u_f\) by \(r(h)u_f\) leaves the cocycle unchanged by direct substitution. The class in \(H^2(F,\mu_2)\), with trivial action, therefore obstructs the remaining normalization. When it vanishes, choose the signs to make all the \(c_{f,g}\) equal to one. The formula \(h t_f\mapsto r(h)u_f\) defines a representation into \(A^1\), since multiplication in \(\Gamma\) uses exactly \(\alpha_f\) and \(h_{f,g}\). An extension conversely supplies this normalization.

Up to conjugation by units, the extensions form a torsor under \(\operatorname{Hom}(F,\mu_2)\) when nonempty. After conjugating to fix the restriction \(r\), two choices differ by signs which, by the multiplication relation, are characters of \(F\). A further conjugation fixing every \(r(h)\) is scalar and acts trivially. For odd \(|F|\), homomorphisms to either square classes or signs vanish. Also \(H^2(F,\mu_2)=0\), since positive-degree cohomology of a finite group is killed by its order and here is also killed by two.

## Passage from the completions

If local extensions exist, conjugation invariance follows by comparing the traces on \(H\) in any one completion. The trace-algebra argument gives \(A\otimes_k k_v\simeq D\otimes_k k_v\) for each \(v\). The Albert–Brauer–Hasse–Noether theorem implies equality of the global Brauer classes, hence \(A\simeq D\) since their degrees are both two. Fix this identification. Existence over each \(k_v\) makes every \(\operatorname{Nrd}(u_f)\) a square in each completion, hence globally. For the latter fact, a nonsquare defines a separable quadratic extension and Chebotarev supplies a place with nontrivial Frobenius. Normalize the intertwiners over \(k\). Then the class of the resulting sign cocycle is the same over each \(k_v\), since the signs are precisely the same two elements. Thus a local extension kills the global sign class. The preceding construction gives the global extension. The reverse implication is scalar extension. \(\square\)

The quaternion trace algebra is the usual trace-field construction. The two additional tests come from the projective deck intertwiners and their norm one lifts. This gives a proof at the level of a specified character and a specified inner form. [Maclachlan and Reid, trace-field and quaternion-algebra construction](https://doi.org/10.1007/978-1-4757-6720-9) · [Voight, quaternion algebras over global fields](https://link.springer.com/book/10.1007/978-3-030-56694-4).

## Higher degree and coprime covers

The Hasse principle holds in degree \(n\) if \(k\) is a global field containing all \(n\)th roots of unity and \(n\) is invertible in \(k\). Replace the quaternion inner form by any central simple algebra \(D\) of degree \(n\) and take the traces of an absolutely irreducible representation into \(\mathrm{SL}_n(\bar k)\). To prove this, choose \(n^2\) word matrices for the trace Gram construction, and use central simple algebras of degree \(n\) in the argument. Reduced norm of a scalar is its \(n\)th power, so the two obstructions take values in \(\operatorname{Hom}(F,k^\times/k^{\times n})\) and \(H^2(F,\mu_n(k))\), respectively. The local trace algebras again determine the global Brauer class. For an element of \(k^\times\) which is an \(n\)th power at every place, the Kummer extension obtained by adjoining one \(n\)th root must be trivial. Otherwise a place with nonidentity Frobenius has no such root, since the Galois group acts on all the roots by multiplication by roots of unity. The sign-class argument uses all of \(\mu_n\) as coefficients, and they remain the same in every completion by assumption.

The extension and uniqueness statement into the trace algebra also holds over any field of characteristic prime to \(n\) for conjugation-invariant traces when \(\gcd(n,|F|)=1\), with no assumption on roots of unity. Both obstructions and the torsor action vanish for the same relatively prime exponent reason.

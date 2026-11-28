# Density of primes where a prescribed character descends

Let \(\Gamma\) be finitely generated and \(H\triangleleft\Gamma\) have finite quotient \(F\). Let \(k\) be a global field and \(n\ge2\) be prime to its characteristic. Assume that \(k\) contains all \(n\)th roots of unity. Suppose \(r:H\to\mathrm{SL}_n(\bar k)\) is absolutely irreducible, its traces \(x\) take values in \(k\), and \(x\) is invariant under conjugation by \(\Gamma\).

Write \(A\) for the degree-\(n\) central simple trace algebra. For each \(f\in F\), choose a representative \(t_f\) and a projective intertwiner \(u_f\in A^\times\) for the action of \(t_f\) on \(r(H)\). Put \(d_f=\operatorname{Nrd}(u_f)\) and let
\[
K=k\bigl(\sqrt[n]{d_f}:f\in F\bigr).
\]
This field is independent of the choices because changing a lift or an intertwiner changes \(d_f\) by an \(n\)th power. Let \(\omega\in H^2(F,\mu_n)\) be the central obstruction of the geometric character, formed after normalizing the intertwiners by the selected roots in \(K\).

**Theorem.** Outside a finite set of places the reduced trace \(x_v\) of \(H\) is absolutely irreducible and admits an extension to an \(\mathrm{SL}_n(\kappa(v))\) representation of \(\Gamma\) exactly when \(\omega=0\) and \(v\) splits completely in \(K/k\). When nonempty, the extensions form a torsor on conjugacy classes under \(\operatorname{Hom}(F,\mu_n)\), with conjugacy taken by \(\mathrm{GL}_n(\kappa(v))\). Consequently the good primes permitting descent have Dirichlet density zero if \(\omega\ne0\), and \(1/[K:k]\) if \(\omega=0\). For \(n=2\) the latter number is \(2^{-s}\), where \(s\) is the dimension of the span of the classes of the \(d_f\) in \(k^\times/k^{\times2}\).

In particular, a density greater than \(1/2\) is equivalent to the existence of a global extension into the reduced norm one group of the trace algebra. Descent into split \(\mathrm{SL}_n(k)\) additionally requires that \(A\) be split over \(k\).

## Proof

Use the trace-basis and intertwiner constructions of the [Hasse principle](ArithmeticDescent.md). Choose \(n^2\) word matrices spanning \(A\), and let \(R\) be the ring of integers outside a sufficiently large finite set of places. For a function field use the corresponding ring of functions regular away from those places. The word matrices span an \(R\)-order \(\mathscr A\): invert the denominators of the multiplication table and identity coefficients. The canonical map
\[
\mathscr A\otimes_R\mathscr A^{\mathrm{op}}\longrightarrow\operatorname{End}_R(\mathscr A)
\]
is an isomorphism after inverting its determinant, since it is an isomorphism over \(k\). Thus \(\mathscr A\) is Azumaya. Invert also the trace Gram determinant and the denominators of the matrices of generators of \(H\) and their inverses, and those of the \(u_f\) and their inverses. This is a finite list because \(H\) has finite index in a finitely generated group. After possibly enlarging the excluded set all reduced traces and norms are defined over the resulting \(R\), as can be seen from étale-local matrix models of an Azumaya algebra. The images of \(H\) preserve reduced norm one. The intertwining relations hold over \(R\) because \(\mathscr A\) embeds in its generic fibre.

For a place \(v\) in this open set, the special fibre is a central simple algebra over the finite field \(\kappa(v)\), hence split by Wedderburn's theorem. Its word matrices still span by construction and the reduced character is absolutely irreducible. Exclude primes dividing \(n\), where the roots of unity could coalesce, and primes ramified in \(K/k\). Over any residue field of \(K\) above such a \(v\), the chosen roots of the unit elements \(d_f\) remain nonzero. Normalize \(u_f\) over \(K\) by these roots. The normalized multiplication relations have factors in \(\mu_n(k)\), and upon reduction these factors give the same cocycle in the identically labelled copy of \(\mu_n\) in the residue field. This works even if the residue characteristic divides \(|F|\), since the cocycle identities and equivalence of cocycles are identities over the constant finite group of signs or roots.

An extension over \(\kappa(v)\) must use norm one intertwiners and hence every \(d_f\) must reduce to an \(n\)th power. It also kills the geometric class, which is the class \(\omega\) by the preceding calculation. Conversely, if all the reductions are \(n\)th powers then all the selected roots reduce to elements of \(\kappa(v)\) because this field contains \(\mu_n\). The reduced normalized intertwiners are defined over \(\kappa(v)\); if \(\omega=0\), multiplying by the same cochain in \(\mu_n\) trivializes their multiplication factors. This gives descent, and the ambiguity is the torsor of central characters.

For the unramified places under consideration, Frobenius acts on the selected roots by elements of \(\mu_n\). These roots and \(\mu_n\) generate the extension, and their reductions distinguish all the multiples by roots of unity. Thus Frobenius is trivial precisely when all the reductions are \(n\)th powers. Chebotarev gives the density of completely split places. The quadratic degree formula follows from the ordinary Kummer correspondence. Finally density greater than \(1/2\) forces \(K=k\) and \(\omega=0\); the norm and the central obstruction therefore both vanish over \(k\). A global extension conversely makes both vanish. \(\square\)

## Why splitness is an additional test

Take \(k=\mathbb Q\), \(n=2\), and \(H\) the quaternion group of order eight inside the reduced norm one group of the rational Hamilton quaternions. Let \(\Gamma=H\times C_3\). Splitting the trace algebra over \(\overline{\mathbb Q}\) realizes an absolutely irreducible character with integral traces, and the character extends into the Hamilton norm one group by killing \(C_3\). It therefore descends into split \(\mathrm{SL}_2\) at every sufficiently large finite prime. The trace algebra is ramified at the real place, so there is no split realization of even the restricted character over \(\mathbb Q\).

The theorem is an informal consequence of the trace-algebra obstructions, spreading out, and Chebotarev. It gives a congruence test for prescribed-character descent in the inner form, and isolates the finite set of places at which Brauer splitness must still be checked. Publication priority remains provisional. [Chebotarev density theorem](https://math.mit.edu/classes/18.785/2021fa/LectureNotes28.pdf).

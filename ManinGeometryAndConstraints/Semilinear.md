# Effective classification for semilinear scalar bilinear targets

Consider integer instances consisting of linear equations with a named unit and atoms \(B_i(u,v)\in C_i\). Each \(B_i\) is a fixed scalar bilinear form on specified tuples of integer variables and has rational rank at least two. Each \(C_i\subseteq\mathbb Z\) is fixed and is eventually periodic on both tails. The values of \(B_i\) are used only in the membership test. The form matrices and eventual periods are data of the language, independent of an instance.

Divide each form matrix by the positive gcd of its entries, replacing \(C_i\) by its inverse image under multiplication by that gcd. This preserves the relations and makes every integer an attained output. Fix a common positive period \(L\) for the new \(C_i\) on both tails. For a residue \(a\bmod L\), record whether its positive and negative tails are accepted and consider any finitely many deviations from those tails. Remove empty predicates while rejecting each instance that uses one.

**Theorem.** Satisfiability is computably enumerable complete if for some \(i\) and some residue one of these conditions holds:

- Exactly one of its two tails is accepted.
- Neither tail is accepted, but the residue contains an accepted value.

In all other cases each \(C_i\) is a union of residue classes with finitely many points removed. Let \(S_i\subseteq\mathbb Z/L\mathbb Z\) list those residue classes and set
\[
 \overline R_i=\{(\bar u,\bar v):\overline B_i(\bar u,\bar v)\in S_i\}.
\]
The integer problem is in P if all these relations are empty or cosets of additive subgroups of the corresponding powers of \(\mathbb Z/L\mathbb Z\). It is NP-complete otherwise. All tests in this classification are effective from the fixed finite data describing the two eventually periodic tails and their exceptions.

## Extracting multiplication from either hard case

In Smith coordinates choose integral pairs \(u_0,v_0\) and \(u_1,v_1\) with scalar values \(1\) and \(b\ne0\), and with each cross value zero. The pivot 1 exists by the gcd normalization, and the second pair exists by rank at least two. For any accepted anchor \(c\) and any integer \(D\) divisible by \(b\), the substitution
\[
u=(c-Dz)u_0+(D/b)x u_1,\qquad v=v_0+yv_1
\]
gives scalar output \(c+D(xy-z)\). These substitutions are available through additive equations with the named unit.

If the anchor lies in a residue with both tails rejected, the accepted values of that residue form a finite set. Choose positive \(D\) divisible by \(L\) and \(b\), strictly larger than every distance from \(c\) to another accepted value of that residue. The atom with this substitution holds exactly when \(xy=z\). This includes an exceptional accepted point inside a residue whose tails never accept.

If the tails differ, choose an accepted anchor \(c\) in the residue, and a positive \(D\) divisible by \(L\) and \(b\) so large that \(c+D\) and \(c-D\) have passed both periodicity thresholds. Use two atoms, one for each sign of \(D\). If \(xy-z\ne0\), their outputs lie on opposite tails in the same residue and the rejected tail makes the conjunction false. If \(xy=z\), both atoms test the accepted anchor. Finite tail deviations cannot affect the gadget because all nonzero displacements jump beyond them.

One can now compile integer arithmetic gates with only addition, named constants, and the allowed atoms. The Davis–Putnam–Robinson–Matiyasevich theorem gives computable-enumerability hardness. Direct enumeration of integer tuples gives the matching upper bound. [Matiyasevich, *The Diophantineness of Enumerable Sets*](https://www.mathnet.ru/eng/dan35274)

## Exact reduction to a finite residue problem

In the remaining case write \(C_i=\{z:z\bmod L\in S_i\}\setminus H_i\), with \(H_i\) finite. First handle the linear equations using a polynomial-time Smith or Hermite algorithm. If they are inconsistent over the integers, reject. Otherwise obtain an integral affine parametrization \(x=x_0+Tz\) of all their solutions. Every integer parameter vector \(z\) is permitted. The input atoms become integral polynomials \(p_i(z)\) of degree at most two in the parameters, one for each occurrence of a bilinear relation.

Reject if any polynomial \(p_i\) is identically a forbidden constant in the finite set \(H_i\) for its relation. Otherwise the corresponding tests \(p_i-h\ne0\) are all nonzero polynomials. For a fixed parameter residue \(\alpha\bmod L\), substituting \(z=\alpha+Lt\) preserves their nonvanishing as polynomials, since this is an invertible affine substitution over the rationals. Therefore every residue vector satisfying the finite membership tests can be lifted to an exact solution. Indeed, a product of finitely many nonzero rational polynomials is nonzero and cannot vanish at every integer tuple.

The lift can also be constructed in polynomial time once the finite residue assignment is known. With \(Q\) nonvanishing conditions, for each remaining variable and each condition choose one nonzero coefficient polynomial in that variable, treating the other variables as indeterminates. Each such coefficient has at most two roots. One value in \(\{0,\ldots,2Q\}\) therefore keeps every condition nonzero after substitution. Iterate over the variables. All intermediate polynomials have degree at most two and coefficients of polynomial bit length. The resulting \(t\) gives a certified lift.

The finite membership tests use the fixed residue relations \(\overline R_i\) on \(\mathbb Z/L\mathbb Z\), together with addition and a named unit. The affine forms \(x_0+Tz\bmod L\) are implemented using addition and constants in that finite template. This proves a polynomial reduction of the integer problem to the finite CSP, with any early rejection output as a fixed unsatisfiable instance or handled directly.

Conversely, lift a finite instance into integer variables. A condition of additive equality modulo \(L\) is an exact linear equality with a fresh multiple of \(L\). A named residue is enforced the same way. When lifting a residue-bilinear atom, choose fresh integer coordinates for each argument of the atom and require them to agree modulo \(L\) with the finite variables they represent. The fresh coordinates remain independent within their residue classes, even if the same finite variable appears in several argument positions. Their bilinear polynomial is nonconstant on that full shifted lattice because the original form is nonzero. Hence if its residue is allowed one can choose the coordinates to avoid its finitely many holes, independently for each occurrence. The lifted predicate is then exactly the original integer atom. The two satisfiability problems are thus polynomial-time equivalent, apart from trivial templates handled by the immediate consistency checks above. [Kannan–Bachem, polynomial Smith and Hermite normal forms](https://doi.org/10.1137/0208040)

## The finite coset test

A nonempty relation on a power of an abelian group is a coset of a subgroup exactly when it is closed under the ternary operation \(x-y+z\). One direction is immediate. In the other direction, translate a chosen element to zero. Closure under \(x-y+z\) then gives both addition and inverse. When all residue relations are cosets, encode membership in each using a fixed subgroup generating set and solve the resulting linear modular constraints. Empty relations give immediate rejection.

For the converse use the finite CSP dichotomy. The residue template includes ternary addition and the singleton \(\{1\}\), so its sole endomorphism is the identity and it is a core. Every operation preserving addition is linear over the finite cyclic group. Preservation of \(\{1\}\) says its coefficients sum to one, so it is idempotent. If an operation of arity \(k\ge3\) also satisfies the weak near-unanimity identities, those identities force all coefficients to equal some \(a\), with \(ka=1\bmod L\).

Iterate that operation on a complete \(k\)-ary tree to obtain an operation of arity \(K=k^s\) with every coefficient \(a^s=K^{-1}\bmod L\). Take \(s\) so large that \(K\ge3(L-1)\). Choose three nonnegative multiplicities summing to \(K\) and congruent to \(K,-K,K\bmod L\). This is possible by taking least nonnegative residues and putting the remaining multiple of \(L\) in one multiplicity. Identify the inputs in these multiplicities with \(x,y,z\). The resulting polymorphism is \(x-y+z\). Thus if a nonempty residue relation fails the coset test, no weak near-unanimity polymorphism exists. The finite CSP dichotomy then gives NP-completeness. When \(L=1\), the residue template has one element and the coset branch applies directly. [Bulatov, *A Dichotomy Theorem for Nonuniform CSPs*](https://arxiv.org/abs/1703.03021) · [Zhuk, *A Proof of the CSP Dichotomy Conjecture*](https://doi.org/10.1145/3402029)

For example, \(B(u,v)=u_1v_1+u_2v_2\) with target the nonnegative integers is computably enumerable complete by the opposite-tail case. With target the even integers together with the singleton \(\{1\}\), it is complete by an exceptional accepted value in the odd residue. With target the nonzero even integers, it is NP-complete. Its even residue relation contains both coordinate axes and omits some pairs, so it cannot be an additive subgroup or a coset. Finally \(B(u,v)=u_1v_1+2u_2v_2\) with target the odd integers other than 1 is in P. Modulo two it requires exactly \(u_1=v_1=1\) and imposes no condition on the other coordinates, giving a coset. The finite exclusions do not affect the reduction.

The result concerns fixed scalar tests of rational rank at least two with a named integer unit. The finite-target classification separately handles rank one and unpinned languages. The standard arithmetic reductions, integer normal forms, and finite CSP dichotomy are established results. The additional claims are the tail criterion, the polynomial lift across finite exclusions, and the explicit coset test. Publication priority for this combination remains unverified. This is a written proof.

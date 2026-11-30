# Exact comparison of solutions, witness classes, and counts

Fix an input \(x\) and its translation \(Tx\). A witness model specifies a groupoid \(\mathcal X_x\) of source solutions and allowed identifications, a target groupoid \(\mathcal Y_{Tx}\), and a functor \(F_x\) between them. Raw witnesses use discrete groupoids. Counting classes means counting isomorphism classes. If a problem instead counts representatives or weights classes by symmetry groups, the model must specify that convention.

For a target witness \(y\), define the lifting groupoid \(\mathcal L_y\). An object is a source witness \(a\) with a chosen isomorphism \(\lambda:F_x(a)\to y\). An arrow \(a\to a'\) in this groupoid is an allowed source isomorphism \(\alpha\) with \(\lambda'F_x(\alpha)=\lambda\). The target symmetry group \(\operatorname{Aut}(y)\) acts by changing \(\lambda\).

## The exact criterion

**Theorem.** For each input the following hold.

1. The answer is reflected precisely when, if the target has any witness, some lifting groupoid is nonempty. The forward implication is automatic for the given functor.
2. Every target witness class is attained precisely when every \(\mathcal L_y\) is nonempty. The map on classes is injective precisely when each nonempty \(\pi_0\mathcal L_y\) has a transitive action of \(\operatorname{Aut}(y)\). Both conditions together are equivalent to one orbit for every target class.
3. With finite class sets the exact source count is
\[
 \#\pi_0\mathcal X_x
 =\sum_{[y]\in\pi_0\mathcal Y_{Tx}}
     \#\bigl(\pi_0\mathcal L_y/\operatorname{Aut}(y)\bigr).
\]
In particular the total count agrees precisely when this sum equals the number of target classes. The terms in the sum can compensate. If one can pin any target class as a separate instance, and the question asks for equality at each such pin, the condition is one orbit per class.
4. The whole witness groupoids are equivalent via \(F_x\) precisely when each \(\mathcal L_y\) is equivalent to a point. For finite groupoids with the symmetry-weighted convention \(|\mathcal C|=\sum_{[a]}1/|\operatorname{Aut}(a)|\), the exact source weight is
\[
 |\mathcal X_x|=\sum_{[y]}\frac{|\mathcal L_y|}{|\operatorname{Aut}(y)|}.
\]

**Proof.** Two marked lifts represent the same source class precisely when one marking can be changed by a target automorphism so that an isomorphism of the source objects respects the markings. This identifies source classes lying above \([y]\) with the displayed orbit set. Both the answer and class statements follow, and summing over target classes proves the count. If \(F_x\) is an equivalence, a lift exists and each ordered pair of marked lifts has exactly one matching arrow by fullness and faithfulness. Conversely, this latter property on every fibre gives essential surjectivity. To lift a target arrow \(F(a)\to F(a')\), treat \(a\) with that arrow and \(a'\) with the identity as two objects of the same fibre. Their unique connecting arrow proves fullness and faithfulness. Finally for a source representative \(a\) mapping to \([y]\), \(\operatorname{Aut}(a)\) acts on the set of \(|\operatorname{Aut}(y)|\) markings by precomposition. Orbit–stabilizer gives the total weight of this action groupoid as \(|\operatorname{Aut}(y)|/|\operatorname{Aut}(a)|\). Sum over \(a\) and divide by \(|\operatorname{Aut}(y)|\). [Groupoid cardinality background](https://arxiv.org/abs/math/0004133)

This identifies the required mathematical data. It becomes an operational criterion when the fibres can be computed from a construction. This packet proves such tests for a finite grammar of separator gluings, abelian cochain complexes, finite-quotient action towers, and tensor factorizations. In each case the test is on explicit state tables, linear maps, finite quotient images, or unit groups, respectively.

## Why an effective criterion needs structural hypotheses

**Theorem.** For arbitrary computably encoded witness problems with decidable witness predicates and a supplied computable sound witness translation, universal answer reflection is \(\Pi^0_2\)-complete. Universal bijection of raw witnesses and universal equality of their cardinal counts are also \(\Pi^0_2\)-complete. Hardness for all three holds with at most one valid source witness at each input and exactly one valid target witness.

For answer reflection, the upper bound is the condition that for every input and target witness satisfying its predicate there exists a valid source witness. For witness bijection, add the universal injectivity condition and require each target witness to be the image of a source witness. For counting, equality of two finite or countably infinite sets is equivalent to agreement, for every natural number \(k\), about whether the set has at least \(k\) distinct valid witnesses. Each implication between these existence checks has a universal quantifier over the proposed \(k\)-tuple followed by an existential quantifier over the matching tuple. Decidable predicates and computable translations can be represented by explicit terminating computations, or supplied by their graphs with finite computation certificates. Thus the indicated index sets lie in \(\Pi^0_2\) on valid descriptions. One can equivalently work with primitive recursive witness predicates and translations, which makes validity a syntactic promise.

For hardness, take a machine \(e\), use its input \(n\) as the Lens input, and allow only a time \(t\) at which \(e(n)\) halts for the first time as a witness. This is a bounded computation predicate. Map any source witness to the target's single witness. The answers, natural witness map, and cardinal counts agree for every \(n\) precisely when \(e\) halts on every input, which is the \(\Pi^0_2\)-complete totality problem. The same transformation works in all three cases. Exact computable criteria about unrestricted translations therefore require hypotheses on their representation or mathematical structure. [Computability background](https://plato.stanford.edu/entries/recursive-functions/)

The formalization in this packet checks an additive pinned-fibre implication. The comparison and its applications are written arguments.

# Single equations in the Baumslag–Gersten groups

For each integer \(d\ge 2\), let
\[
 B_d=\langle a,t\mid (tat^{-1})a(tat^{-1})^{-1}=a^d\rangle.
\]
An equation over \(B_d\) is a word in variables and coefficients in \(B_d\), with coefficients supplied as words in \(a,t\).

**Theorem.** Fix \(d\ge 2\).

1. There is a polynomial-time compiler from finite systems of equations over \(B_d\) to single equations over \(B_d\) with the same solution sets in the same variables.
2. For any computably enumerable set \(S\subseteq\mathbb N_{>0}^k\), there is a fixed group word \(W(\mathbf P,\mathbf X;a,t)\) such that
   \[
   \mathbf n\in S\quad\Longleftrightarrow\quad
   B_d\models\exists\mathbf X\ W(a^{n_1},\ldots,a^{n_k},\mathbf X;a,t)=1 .
   \]
   The coefficients and number of variables are fixed for \(S,d\). In particular, for each \(d\) there is a one-parameter family with c.e.-complete solvability. The single-equation problem over \(B_d\) is c.e.-complete.
3. In the case \(d=2\), every equation of the family in part 2 has the all-identity tuple as a solution after applying any homomorphism from \(B_2\) into a residually finite group. In particular the same tuple works in every finite quotient, in the profinite completion, and after applying every finite-dimensional linear representation over any field.

Gray and Levine proved undecidability for systems in \(B_p\) for prime \(p\), and their single-equation reduction used \(B_p*\mathbb Z\). Nyberg-Brodda proved undecidability for systems in \(B_d\) for every \(d\ge 2\). The theorem above gives single-equation hardness in the two-generator group itself, with a fixed syntactic template, and gives uniform polynomial compilation when the group is fixed. [Gray–Levine, Theorem 1.1 and Corollary 1.2](https://arxiv.org/abs/2607.24189) · [Nyberg-Brodda, Theorem A](https://arxiv.org/abs/2608.01983)

## Compression inside \(B_d\)

Write \(b=tat^{-1}\). Set \(H=\langle a,b\mid bab^{-1}=a^d\rangle\), the Baumslag–Solitar group \(\mathrm{BS}(1,d)\). Thus \(B_d\) is the HNN extension of \(H\) with stable letter \(t\) identifying \(\langle a\rangle\) and \(\langle b\rangle\). Britton's lemma embeds \(H\), which is \(\mathbb Z[1/d]\rtimes\mathbb Z\) with the second factor acting by multiplication by \(d\); \(a=(1,0)\) and \(b=(0,1)\). In particular \(a,b\) have infinite order. The two edge subgroups are proper and intersect trivially, since the map \(H\to\mathbb Z\) sending \(b\) to 1 and \(a\) to 0 is injective on \(\langle b\rangle\). Thus \(\langle a\rangle\) is weakly malnormal in \(B_d\), witnessed by \(t\), and the HNN criterion of Minasyan–Osin makes \(B_d\) acylindrically hyperbolic. The group is torsion-free: finite-order elements fix vertices of the Bass–Serre tree and hence are conjugate into the torsion-free group \(H\). [Minasyan–Osin, Corollary 2.3 and Remark 2.4](https://arxiv.org/abs/1310.6289)

Bogopolski's Theorem A(1), applied once to the system \(U=V=1\) over \(B_d\), gives a finite word \(D(U,V)\) with coefficients in \(B_d\) satisfying
\[
 D(u,v)=1\quad\Longleftrightarrow\quad u=v=1
 \qquad(u,v\in B_d).
\]
Fix coefficient words in \(a,t\) for this one \(D\). This is an application to a fixed two-variable system using a proved existence theorem. Thus for each fixed \(d\) the finitely many letters of \(D\) can be part of a program. No search for an equivalent equation on the input, or simultaneous computability of these choices as \(d\) varies, is required. [Bogopolski, Theorem A(1)](https://arxiv.org/abs/1903.10906)

Normalize equations to words \(s_i=1\). Place the words \(s_i\) at the leaves of a balanced binary tree, padding with identity words to a power of two. At every internal node substitute the words of its two children into \(D\), taking the formal inverse wherever the corresponding letter has negative exponent. The word at a node vanishes exactly when every leaf below it vanishes, by induction on the tree. The empty system can be sent to the identity equation. If \(L\ge 2\) is the written length of the fixed template after expanding its coefficients into generators, a tree of depth \(h\) yields at most \(O(L^{h+1}(1+\max_i |s_i|))\) written letters, with the same polynomial bound up to a factor \(h+1\) for the work of generating the intermediate words. Since \(h=\lceil\log_2 m\rceil\) for \(m\ge 1\) input equations, this proves part 1.

## One fixed equation for each computably enumerable relation

The Davis–Putnam–Robinson–Matiyasevich theorem gives a fixed polynomial \(P(\mathbf n,\mathbf z)\) over the integers with \(\mathbf n\in S\) if and only if \(P(\mathbf n,\mathbf z)=0\) has a solution in nonnegative integers. Shift the existential coordinates to positive integers by substituting \(z_i=y_i-1\). To apply the multiplication formulas below, shift each arithmetic wire \(x\), including the positive input coordinates, by \(C=2d^2+1\) and operate on encoded values \(u=x+C\). Constants and the zero test become fixed integer equalities, addition becomes \(u+v=w+C\), and multiplication becomes
\[
 uv+C^2+C=w+C(u+v).
\]
We enforce \(u\ge C\) on each wire. Thus every multiplication in this translated system involves two inputs \(>2d^2\), and the only shifted polynomial terms with arbitrary integer coefficients can be separated into their positive and negative parts. The original positive parameter \(n_i\) is joined to its shifted wire by the additive equation \(u_i=n_i+C\). Equivalently one may first write the equality of the nonnegative-coefficient parts of \(P\) as a circuit over nonnegative integers and then apply this wire shift. All of this gives a finite constraint system with fixed parameters and fixed auxiliary variables. [DPRM theorem, mechanized by Larchey-Wendling–Forster](https://arxiv.org/abs/2003.04604)

The proof of Nyberg-Brodda's Theorem 1.2 gives a primitive-positive multiplication predicate \(uv=e\) for inputs \(u,v>2d^2\) in the structure
\[
 (\mathbb N_{>0};+,\ (\xi,\eta)\mapsto \xi d^\eta,\ \le,\ 1).
\]
In the shifted multiplication equation, use a fresh \(e\) for \(uv\), and express the products by the fixed constant \(C\) as repeated additions. The stated predicate for \(uv=e\) is obtained there by defining base-\(d\) integer logarithm bounds and divisibility in this structure, using them to define the graph of squaring on \(x>2d^2\), and imposing \(2e+u^2+v^2=(u+v)^2\). Applying it to the finitely many shifted multiplication gates produces one fixed primitive-positive formula in the displayed language. [Nyberg-Brodda, proof of Theorem 1.2](https://arxiv.org/html/2608.01983v1)

Theorem 3.1 of the same paper interprets that structure in \(B_d\) via \(n\mapsto a^n\). The following details record the coefficient and quotient behavior. Put
\[
 Z_b(X):\ [X,b]=[XaX^{-1},a]=1,\qquad Z_a(X):\ Z_b(tXt^{-1}).
\]
Proposition 2.5 identifies their loci with \(\langle b\rangle\) and \(\langle a\rangle\), respectively. The condition
\(Z_b(X)\wedge Z_a(XaX^{-1})\) cuts out \(b^{\mathbb N}\), since conjugating by \(b^j\) gives the additive \(\mathbb Z[1/d]\)-coordinate \(d^j\), integral precisely when \(j\ge 0\). Conjugating this condition by \(t\) in its argument yields the locus \(a^{\mathbb N}\). A further equation \(X=aY\) with \(Y\in a^{\mathbb N}\) cuts out the positive powers. Addition on the domain is \(XY=Z\). Order is \(XU=Y\) with \(U\in a^{\mathbb N}\). The power operation is \((tYt^{-1})X(tYt^{-1})^{-1}=Z\) on positive powers. These definitions are finite conjunctions of equations with existential auxiliary variables. With each arithmetic variable constrained to the domain, translation of the fixed arithmetic formula gives a system \(s_1(\mathbf P,\mathbf X),\ldots,s_m(\mathbf P,\mathbf X)\). Repeated application of \(D\) gives \(W\), proving both directions of the displayed equivalence. [Nyberg-Brodda, Proposition 2.5 and Theorem 3.1](https://arxiv.org/html/2608.01983v1)

For \(k=1\), taking \(S\) to be a c.e.-complete set yields c.e.-hardness by \(n\mapsto W(a^n,\mathbf X;a,t)\), a substitution of polynomial written length for a binary input \(n\). For \(n=dq+r\), \(0\le r<d\), use \(a^n=b\,a^q b^{-1}a^r\) and recurse on \(q\). This writes \(a^n\) with \(O(\log(n+1))\) letters in \(a,t\) for fixed \(d\), without compressed-word syntax. Semidecidability follows by enumerating words for the tuple and finite proofs in the given presentation that the evaluation is the identity. This dovetailed enumeration needs no algorithm for deciding the word problem.

## Every instance passes the finite-quotient tests for \(d=2\)

In a finite image of \(B_2\), write \(A,B\) for the images of \(a,b\). They are conjugate and have the same finite order \(m\). From \(BAB^{-1}=A^2\) we obtain \(m\mid 2^m-1\). If \(m>1\), let \(p\) be its least prime divisor. The multiplicative order of 2 modulo \(p\) divides both \(m\) and \(p-1\), so it is 1 by the minimality of \(p\). This is impossible. Thus \(a,b\) die in every finite quotient, as in Baumslag's finite-quotient theorem. For any homomorphism into a residually finite group, a nontrivial image of \(a\) could be detected in a finite quotient of that group, yielding the same contradiction. A finitely generated linear image is residually finite by Mal'cev's theorem. [Baumslag](https://doi.org/10.1017/S1446788700007783) · [Nica, Mal'cev's theorem](https://arxiv.org/abs/1306.2385)

After killing \(a\) and setting every free parameter and unknown to 1, each original arithmetic equation word evaluates to 1. In fact \(b\) dies, conjugation by \(t\) fixes the identity, and the only arithmetic constants were powers of \(a\). As \(D(1,1)=1\) already in \(B_2\), this identity persists after any homomorphism on its coefficients. Induction up the compression tree proves part 3, using one common tuple throughout.

## Fixed two-dimensional extension problem

Let \(Y\) be the presentation complex for \(B_2\). It is a homology circle: the cellular differential of its only 2-cell has coefficient \(1-2\) at \(a\) and zero at \(t\). Its defining relator is not a proper power, since the total exponent of \(a\) is \(-1\), so the classical asphericity theorem for one-relator presentations also makes \(Y\) a \(K(B_2,1)\).

For the one-parameter c.e.-complete set choose the word \(W\) established above and expand its constant coefficients as words on formal letters \(A,T\). Form a fixed pair \((X,R)\) by taking a wedge of circles \(A,T,P\) and one circle for every \(X_i\), then attaching one 2-cell along \(W(P,\mathbf X;A,T)\). The wedge \(R\) comprises the first three circles. The boundary map \(f_n:R\to Y\) sends \(A,T,P\) to loops for \(a,t,a^n\). Its based extension over the extra circles and 2-cell exists exactly when \(W\) has a solution with \(P=a^n\): the unknown loops specify elements of \(B_2\), and the 2-cell fills exactly when its attaching loop is nullhomotopic. A continuous extension of the specified map already preserves the basepoint. All the spaces admit fixed finite simplicial models of these pairs and maps, or one can use based cellular data directly. Subdivision or mapping-cylinder replacement of the attaching maps preserves the extension question by the homotopy extension property.

After composing \(f_n\) with any based map from \(Y\) to a space whose fundamental group receives a residually finite image of \(B_2\), the constant unknown loops suffice by part 3, and the 2-cell attaches. In particular, the simultaneous extensions to all finite classifying-space quotients come from the single compatible choice of identity values for the unknown loops. Hence one loop winding in a fixed two-dimensional source pair and a fixed two-dimensional aspherical homology-circle target realizes a c.e.-complete extension problem even though every finite-group probe admits extension.


## An acyclic target with no nontrivial finite images

There is also a fixed finitely presented torsion-free group \(J\) with an acyclic finite two-dimensional \(K(J,1)\) and no nontrivial finite quotient, in which the one-parameter conclusion of part 2 still holds. The construction preserves the arithmetic interpretation itself.

Let \(Q\) be Higman's four-generator group, and \(h\) one of its standard generators. It has an acyclic aspherical presentation complex, no nontrivial finite quotients, and each of its standard generators has infinite order. Form
\[
 J=B_2*_{\langle t\rangle=\langle h\rangle}Q.
\]
The graph of spaces formed by the two aspherical presentation complexes and a cylinder on the edge circle is again aspherical, since both maps of the edge group are injective. Its integral reduced homology vanishes by Mayer–Vietoris: the edge circle maps isomorphically on \(H_1\) to the \(B_2\) complex and \(Q\) is acyclic. Every finite image kills the \(Q\) factor, hence \(t\), and the \(B_2\) relation then gives \(a=a^2\). Thus it kills \(a\) also. [Dyer–Vasquez asphericity theorem and acyclicity of \(Q\), as used by Grant–Lupton–Oprea](https://arxiv.org/abs/1309.4192)

In the Bass–Serre tree of this amalgam, \(a\) fixes the \(B_2\) vertex and no incident edge. Indeed, the height map \(\epsilon:B_2\to\mathbb Z\) sends \(a\) to 0 and \(t\) to 1, so nonidentity \(a\) cannot be in any \(B_2\)-conjugate of \(\langle t\rangle\). The same holds for \(b=tat^{-1}\). Since fixed subtrees are convex, these elements each fix just that vertex, and their centralizers in \(J\) lie in \(B_2\). In the formula \(Z_b(X)\) the first conjunct forces \(X\in B_2\). Therefore \(Z_b\), \(Z_a\), and all the arithmetic formulas above have exactly the same loci in \(J\) as in \(B_2\). In particular auxiliaries for the positivity, order, and power tests are in \(B_2\) by the domain restrictions or by their defining equalities.

To compress the equations in \(J\), first verify weak malnormality of \(\langle t\rangle\). Use the HNN Bass–Serre tree of \(B_2\), in which \(t\) translates the axis through the vertices \(t^i H\), \(i\in\mathbb Z\). If \(a t^i a^{-1}=t^j\) with \(i\ne 0\), then \(i=j\) by the height map. Hence \(a\) preserves the axis and commutes with a nontrivial translation of it. It acts on the axis by a translation and fixes its vertex \(H\), so it acts there trivially. The stabilizers at the two incident edges of that axis are \(\langle a\rangle\) and \(\langle b\rangle\), which intersect trivially. This would give \(a=1\), a contradiction. Thus \(\langle t\rangle\) is weakly malnormal already in \(B_2\). The amalgam criterion in Minasyan–Osin, Corollary 2.2, makes \(J\) acylindrically hyperbolic or virtually cyclic. It is not virtually cyclic, since \(B_2\) embeds and is itself acylindrically hyperbolic. Vertex stabilizers are torsion-free, so finite-order elements of \(J\) are trivial. The compression argument now applies over \(J\) by Bogopolski's Theorem A(1). Consequently the fixed template and c.e.-completeness hold in \(J\) as well. Using its finite \(K(J,1)\) in the fixed-pair construction gives an acyclic target for which every homomorphism from the target group to a finite group or a finite-dimensional linear group is trivial.

## A closed homology 4-sphere target

There is a fixed closed smooth integral homology 4-sphere \(\Sigma\) with fundamental group \(J\) for which the same fixed-pair extension problem is c.e.-complete. Start with the finite presentation of \(J\) given by the amalgam. Use one copy of each identified generator, eliminating the redundant generator and identification relator from the graph-of-spaces presentation. Its presentation complex is homotopy equivalent to the graph of spaces above, by collapsing the cylinder on the identified generator circle to that circle. Realize this finite presentation by an orientable smooth 4-dimensional handlebody \(V\) with one 0-handle, one 1-handle per generator and one 2-handle per relator. The boundary after the 1-handles has the same fundamental group as that handlebody. The relators admit disjoint embedded loop representatives in its three-dimensional boundary by general position, with framings for their 2-handles. The resulting \(V\) has the homotopy type of the acyclic presentation complex.

Double \(V\) along its boundary to obtain \(\Sigma\). Poincaré–Lefschetz duality and the acyclicity of \(V\) show that \(\partial V\) has the homology of \(S^3\). Mayer–Vietoris gives the homology of \(S^4\) for the double. The map \(\pi_1(\partial V)\to\pi_1 V\) is surjective: the relative handle decomposition turned upside down has only handles of index at least two. Van Kampen on the double therefore gives \(\pi_1\Sigma\cong J\). In the fixed-pair construction, take loops for the coefficients in \(V\subseteq\Sigma\). The two-dimensional extension criterion sees only the fundamental group and is equivalent to satisfaction of the fixed word \(W\) over \(J\). Every finite or linear image of the target fundamental group is trivial. The entire finite-probe extension family consequently has the constant tuple as compatible solutions.

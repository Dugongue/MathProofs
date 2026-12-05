# Undecidability with finite nonabelian lamps

Let \(D_8\) denote the dihedral group of order eight, and let \(H\) be a finitely generated group with a specified infinite-order element \(t\). Use the convention \([x,y]=xyx^{-1}y^{-1}\) for commutators. Use the left regular action of \(H\) on the lamp coordinates in the restricted wreath product
\[
 G=D_8\wr H=D_8^{(H)}\rtimes H .
\]
For a lamp value \(z\) and a coordinate \(a\in H\), denote by \(\delta_a(z)\) the configuration with value \(z\) at \(a\) and identity elsewhere. Write \(z\) for the nonidentity central element of \(D_8\), and \(M=\delta_1(z)\).

**Theorem.** The Diophantine problem in \(D_8\wr H\) is undecidable. More precisely, for every computably enumerable set \(S\subseteq\mathbb N\) there is a fixed finite system of group equations with coefficients in \(M,t\) and one parameter \(P\), such that
\[
 n\in S \quad\Longleftrightarrow\quad
 \text{the system at }P=t^{n+1}Mt^{-(n+1)}
 \text{ has a solution in }D_8\wr H .
\]
All variables except for one shift are required by equations to lie in the finitely supported lamp group. If \(H\) has decidable word problem, the Diophantine problem in \(G\) is c.e.-complete. In particular this holds for \(D_8\wr\mathbb Z\). The fixed parameter family also transfers to \(B\wr H\) whenever \(B\) has a retract isomorphic to \(D_8\), by inclusion and the induced coordinatewise retraction.

Catli and Myasnikov prove undecidability under hypotheses including two indicable factors or an infinite finitely generated abelian lamp factor with a suitable active subgroup. A finite nonabelian lamp can produce undecidability by a different mechanism. The same conclusions are proved below for quaternion and odd dihedral lamp groups, including the symmetric group of order six. The proof below writes a finite computation as a solution of equations involving finitely supported configurations and variable translation. The decidability questions for general equations in \((\mathbb Z/2)\wr\mathbb Z\) are outside its scope. [Catli–Myasnikov](https://arxiv.org/abs/2610.22719) · [Bartholdi–Dong–Pernak–Wächter](https://arxiv.org/abs/2410.04905)

## Lamps, translations and pointwise Boolean gates

Write \(N=D_8^{(H)}\). The equation \([g,M]=1\) defines \(N\) in \(G\). Indeed, conjugation by an element with active part \(a\) sends \(M\) to \(\delta_a(z)\), because conjugation inside each lamp preserves \(z\). This is \(M\) exactly when \(a=1\). The centralizer of the pure element \(t\) in \(G\) consists exactly of the pure elements of \(C_H(t)\). Commutation requires the active part to commute with \(t\) and the configuration to be invariant under translation by \(t\). Every orbit of that translation is infinite, so an invariant finitely supported configuration is trivial. An unknown \(s\) satisfying \([s,t]=1\) can therefore be used as a pure shift commuting with \(t\). These definitions are independent of the torsion or word problem of \(H\).

Use the quotient \(D_8/\langle z\rangle\cong\mathbb F_2^2\). Choose two reflections \(u_0,v_0\) whose images are a basis and whose commutator is \(z\). At an individual site the commutator of group elements is \(z\) raised to the determinant of their two quotient coordinates. This follows from bilinearity of the commutator in a group of nilpotency class two and \([u_0,v_0]=z\).

Introduce two lamp variables \(U,V\), called the frame, and write \(E=[U,V]\). For every Boolean wire use a central value \(W\) and two lamp variables \(X_W,Y_W\) with equations
\[
 [X_W,U]=[Y_W,V]=1,\qquad
 [X_W,V]=W=[U,Y_W].
 \tag{1}
\]
Here \(W\) can also be a prescribed expression in data lamps and shifts. All auxiliary lamp variables are constrained to \(N\) via \(M\). At a site where \(E=z\), the images of \(U,V\) in \(\mathbb F_2^2\) are a basis. If \(W=z^b\), the commutator equations (1) force the images of \(X_W,Y_W\) to be \(b\bar U,b\bar V\). At a site where \(E=1\), the images of \(U,V\) are dependent. If one image vanishes, one of the two expressions for \(W\) is trivial. If both are nonzero, they coincide, so \([X_W,U]=1\) makes \([X_W,V]\) trivial. Thus every wire is zero at an inactive site.

On active sites the following equations are exactly the indicated gates on the bits:
\[
 \begin{array}{c|c}
 \text{gate}&\text{equation}\\ \hline
 W=A\mathbin{\mathrm{XOR}}B & W=AB\\
 W=A\mathbin{\mathrm{AND}}B & W=[X_A,Y_B]\\
 W=\mathrm{NOT}(A) & W=EA .
 \end{array}
 \tag{2}
\]
Their verification uses (1), the central order two of the wire values, and the determinant formula for commutators. Constants zero and one on active sites are \(1\) and \(E\). Each output also obeys (1). On inactive sites the equations cannot create a nonzero wire. In the existence direction we may simply set all auxiliaries to the identity there, so every required commutator is trivial.

As a consequence, any Boolean predicate of a finite list of central lamp values can be enforced at all sites by group equations, provided the predicate accepts the all-zero list. Put the input expressions into (1), build a Boolean circuit with gates (2) for the predicate, and equate its output to \(E\). At an active site this says the predicate is true. At an inactive site all inputs are zero by (1), so the predicate is true there as well. Conversely, given finitely supported central input functions satisfying the predicate everywhere, choose \(U=u_0,V=v_0\) at each site with any nonzero input, identity elsewhere. Take \(X_W=u_0^b,Y_W=v_0^b\) on active sites for each circuit bit \(b\), and identity on inactive sites. This realizes all the equations with finite support. The construction applies to input bits which are data variables, translates of data variables, or fixed central lamp configurations. Including each data variable at least once as an unshifted input ensures that every data value is central. No infinite constant lamp configuration is used.

## Local rules for a finite computation

Fix a deterministic one-tape Turing machine \(T\) semideciding \(S\) on unary inputs. We use the equivalent standard model in which the tape has a left end, cell \(0\) contains a permanent left sentinel, and the head begins there in the initial state. Cells \(1,\ldots,n\) contain the unary input symbol, and all later cells are blank. The machine never crosses the left end and enters a distinguished accepting state exactly on successful inputs. We may take the accepting state to be the only halt and ensure acceptance takes at least one step by adding a first transition.

We use a finite set of cell labels with one special outside label encoded by the zero bit vector. Nonoutside labels have a horizontal role in \(\{L,I,R\}\), a vertical role in \(\{B,I',T'\}\), a tape symbol, and a head-status tag. The latter is either before the head, the head with its machine state, or after the head. Additional bottom-row tags enforce the input rule below. Any fixed injective binary coding of this finite set with outside coded by zero suffices. For each bit introduce one data lamp in \(N\). Values not coding a valid label are rejected by the local rules. The neighborhood of a site \(a\in H\) includes the values at \(ta,t^{-1}a,sa,s^{-1}a\) and the translated horizontal neighbors in the next row if needed. These are read by conjugating data lamps by the inverse of the required shifts, because a conjugate by \(g^{-1}\) has value at \(a\) equal to the original at \(ga\). The shifts commute.

The predicate is the conjunction of the following finite local checks, including the data values of the two input markers \(M,P\) at the center.

1. A nonoutside cell of horizontal role \(L\) requires an outside left neighbor and to its right a cell of role \(I\) or \(R\). A cell of role \(R\) requires an outside right neighbor and to its left a cell of role \(L\) or \(I\). A cell with role \(I\) requires role \(L\) or \(I\) on the left and role \(I\) or \(R\) on the right. Wherever a horizontal neighbor is required to be nonoutside, its vertical role agrees with that of the center. Vertically there are the analogous rules for \(B,I',T'\), with increasing direction \(s\); nonoutside vertical neighbors have the same horizontal role. Thus a bottom row has an outside row below it and a nonoutside row above it, whereas a top row has an outside row above it. Height one is excluded.
2. Along a row, the head-status tags form a string of before-head tags, one head, then after-head tags. The first or last run may be empty. This is a nearest-neighbor condition: the allowed transitions are before-to-before, before-to-head, head-to-after, and after-to-after. At a left boundary the first tag cannot be after, and at a right boundary the last tag cannot be before. In a top row the unique head must be accepting; in every other row the head must be nonaccepting.
3. The origin marker \(M\) forces its site to have roles \(L,B\). The end marker \(P\) marks exactly the unary end position in a bottom run. Concretely, a bottom row starts with an unmarked left sentinel at \(L\), carrying the head in the initial state. In the rest of the row the bottom tags must form a string of unary-symbol tags, one end tag, and a string of after-end tags, with either string allowed to be empty. Use the same nearest-neighbor before/at/after rule and endpoint conditions as for head status, applied after the left sentinel. The end tag occurs if and only if \(P\) is nonzero at that cell. The end and after-end symbols are blank, and no other head state occurs in a bottom row. If \(P\) is nonzero at any center, it must be a bottom end cell.
4. A non-top row and its upward neighbor obey the transition of \(T\). At each center the next row's tape symbol and possible head state are determined by the source label and its two horizontal neighbors, by the usual radius-one rule for a one-head Turing machine. If the source head is at a boundary and its prescribed move would leave the row, reject. A missing neighbor across a horizontal boundary carries no head.

Each check reads a bounded number of cells. The checks at an outside center only require that a marked center cannot be outside. Hence the complete predicate accepts the all-zero neighborhood including markers. It is a Boolean predicate on a finite list, with a finite circuit obtainable from its truth table. The compiler in (1)–(2) produces a fixed system of group equations, using \(M\) and \(t\) as fixed coefficients, \(P\) as a coefficient parameter, and \(s\) as the shift variable. Its construction is independent of \(n\).

## Equivalence to successful computation

Suppose the equations have a solution with \(P=\delta_{t^{n+1}}(z)\). The marker at \(1\) selects the left endpoint of a bottom run. Follow the \(t\) direction starting at that endpoint. It is an infinite orbit and the configuration is finitely supported. The horizontal rules therefore give a finite row from role \(L\) to role \(R\). The bottom tags require one end marker in that same row. Since \(P\) is supported only at \(t^{n+1}\) and the powers of \(t\) are distinct, the bottom labels form exactly the initial unary tape of length \(n\).

For a non-top row with sites \(a,ta,\ldots,t^{w-1}a\), all upward neighbors must be present, with the same horizontal roles. They are \(sa,tsa,\ldots,t^{w-1}sa\) since the shifts commute. The endpoint roles require their left and right exterior neighbors to be outside, and their vertical roles are constant along the row. Thus there is an upward row of exactly the same width. Starting at the bottom row, every upward step leads to a role \(I'\) or \(T'\), never back to a bottom role. If the upward sequence never reaches a top row and \(s\) has infinite order, its left endpoints are distinct and give infinitely many nonzero sites. If \(s\) has finite order, a left endpoint eventually returns to the starting site, which is labelled \(B\). Both contradict the local conditions. In particular \(s=1\) cannot occur in a solution. This reasoning does not require that sites in different rows be distinct. The rows, read in order as an abstract finite array, are well defined even if some sites coincide. The transition checks give a correct computation inside that array, starting on the required unary input and ending at an accepting head. Extending its finite tape interval to the right by blanks preserves every step, since no step moved outside the interval. Thus \(n\in S\).

Conversely, if \(T\) accepts \(n\), its finite run fits into a tape interval \([0,w-1]\) with \(w\ge n+2\) and width at least two. Set \(s=t^{w+1}\), and at time \(j\) place the row at sites \(t^{(w+1)j+i}\) for \(0\le i<w\). The one missing site between adjacent rows ensures both horizontal exterior conditions; translation by \(s\) matches precisely the vertical neighbors of each column. Sites off the tableau have the zero label. The initial and accepting rows have the required boundary roles, and the two markers have the prescribed positions. This finite-support configuration satisfies every local check. The gate compiler therefore gives a solution in \(G\).

The map \(n\mapsto P\) is computable in the fixed generators chosen for \(H\) and the lamp group. Taking \(S\) c.e.-complete proves hardness. If \(H\) has decidable word problem, so does \(G\): read a word in semidirect-product form, compare the finitely many support coordinates using the word problem in \(H\), and multiply lamp values at equal coordinates. Enumerating variable tuples and testing the equations proves the c.e. upper bound. Conversely, for any nonabelian finite lamp group, semidecidability of the Diophantine problem in the wreath product already implies decidability of the word problem in \(H\). Group word equality in \(H\) is a special case. Its complement is also a special case after a reduction: for fixed noncommuting lamp values \(u,v\), the equation
\[
 [\delta_1(u),\,w\delta_1(v)w^{-1}]=1
\]
holds exactly when the word \(w\) in the active generators is nonidentity in \(H\). Distinct support coordinates commute, and coinciding ones give the fixed nontrivial commutator. If the Diophantine problem is c.e. then both tests are c.e., making the word problem of \(H\) decidable. For a retract \(D_8\hookrightarrow B\twoheadrightarrow D_8\), every coefficient is in the embedded wreath product and the retraction fixes it. Solutions therefore transfer in both directions.

## Other finite lamps, including the group of order six

The same theorem holds for every finite group \(B\) with \(B/Z(B)\cong\mathbb F_2^2\). Such a group has class at most two. Choose lifts \(u_0,v_0\) of a quotient basis. The commutator \([u_0,v_0]\) is nontrivial, since otherwise the two lifts and the center would generate an abelian group. It has order two, since \(u_0^2\) is central and commutators are bilinear modulo the center. Put \(z=[u_0,v_0]\); then the commutator of any two elements is \(z\) raised to the determinant of their quotient coordinates. The proof above uses only this formula and the centrality of \(z\), so it applies unchanged. In particular the quaternion group \(Q_8\) is also a valid lamp group.

There is a second construction for \(B=A\rtimes\langle r\rangle\) with \(A\) a nontrivial finite abelian group of odd order, \(r\) an involution, and conjugation by \(r\) acting as inversion. It includes the usual dihedral groups of order \(2m\) for odd \(m\ge 3\), and hence \(S_3\). Let \(m\) be the odd exponent of \(A\), choose \(a_0\ne 1\) in \(A\), and take origin constants \(M=\delta_1(a_0)\), \(R_0=\delta_1(r)\). For \(g\in B\wr H\), let \(L_g=gMg^{-1}\). It is supported exactly at the active coordinate of \(g\), with local value either \(a_0\) or \(a_0^{-1}\). Thus
\[
 [R_0,L_g]=L_g^{-2}
\]
defines the lamp subgroup. At the origin the reflection inverts the rotation, giving the identity as stated, whereas at a different support coordinate the left side is trivial and the right side nontrivial by odd order. The pure centralizer of \(t\) is unchanged.

At a site take a frame \(U,V\), restricting \(U\) to \(A\) by \(U^m=1\), and set \(E=[V,U]\). Elements outside \(A\) invert \(A\) and elements inside \(A\) centralize it. Thus \(E\) is \(U^{-2}\) if \(V\) is outside \(A\), and \(1\) otherwise. For each wire \(W\) use lamp auxiliaries \(X_W,Y_W\), with \(Y_W^m=1\), and require
\[
 W=[X_W,U]=[V,Y_W].
\]
If \(E\ne 1\), the wire is \(1\) or \(E\); it is \(E\) exactly when \(X_W\) is outside \(A\). Since squaring is an automorphism of \(A\), the equality \([V,Y_W]=W\) forces \(Y_W=U\) in that case and \(Y_W=1\) in the other. If \(E=1\), either \(U=1\) or \(V\in A\), so one of the two expressions for \(W\) is trivial and every wire is zero. For active sites use AND equation \(W=[X_A,Y_B]\) for input wires \(A,B\), and NOT equation \(W=EA^{-1}\) for input \(A\). These gates generate all Boolean predicates. The proof of completeness uses a uniform choice of \(U\) on all active sites, namely the unique square root of \(a_0^{-1}\) in \(A\), and \(V=r\). Then \(E=a_0\), so a nonzero input is encoded by the same group element at every site and both markers have the required value. Conversely, at any solution interpret every nonidentity wire value as one. Constraints on the frame, even if it varies with the site, still yield exactly the Boolean gates pointwise. Thus the same tableau argument and fixed parameter \(t^{n+1}Mt^{-(n+1)}\) work, with \(R_0\) one additional fixed coefficient.

Finally, when \(H=\mathbb Z\) with its generator \(t\), the systems above can be required to have precisely one free projected height even in the linear height equations. For each lamp unknown impose also \(X^{e}=1\), where \(e\) is the exponent of the finite group \(B\). This holds for every lamp element and forces height zero after projection. The equations involving the shift \(s\) use it only in conjugations or commutators, and impose no additional linear height condition. Thus the hardness occurs for finite nonabelian lamps even with only one free height.

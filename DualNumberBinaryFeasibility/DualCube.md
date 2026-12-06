# Binary-labelled feasibility for the integral dual-number trilinear form

Let \(A=\mathbb Z[\varepsilon]/(\varepsilon^2)\). Write a vector \(x=(a,b)\) for \(a+b\varepsilon\), and let \(T(x,y,z)\) be the coefficient of \(\varepsilon\) in \(xyz\). An instance is a finite tripartite 3-uniform hypergraph with one bit on each present hyperedge. A solution assigns a vector in \(\mathbb Z^2\) to every vertex, making each evaluation equal its bit. All vertices, including the frame vertices below, are unknowns.

**Theorem.** Rational polynomial feasibility reduces in polynomial time to this problem even at maximum vertex degree 15. Consequently the binary-labelled, constant-free problem is computably enumerable complete, using the Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\) in Bhargava–Burungale, version 2, together with the Davis–Putnam–Robinson–Matiyasevich theorem. The alphabet has the smallest possible size: with a single fixed label \(c\), assign \((1,c),(1,0),(1,0)\) on the three parts to satisfy every instance.

The reduction to the trilinear form is elementary. The number-theoretic result enters only when identifying its hardness degree. No transfer of an integer between a scalar register and a slope register is assumed.

## 1. Pinning with eight binary labels

Write \(e=(1,0)\) and \(h=(0,1)\). Create two frame vertices in each part. Label their eight triples by the corresponding entries of \(T\) on \(e,h\), namely 1 for exactly one \(h\) and 0 otherwise. Let \(P_i\) be the integral matrix whose columns are the two actual frame values in part \(i\). The eight equations imply
\[
 T(P_1x,P_2y,P_3z)=T(x,y,z)
\]
by trilinearity. Fix one part. Evaluating its two frame columns against the other slots' pairs \((h,e)\) and \((e,e)\) gives a \(2\times2\) identity matrix of evaluations, since these two tests extract the scalar and the nilpotent coordinate respectively. This matrix factors through \(P_i\) over the integers. Taking determinants gives \(\det P_i=\pm1\). This works in each part. Apply \(P_i^{-1}\) to the entire assignment in part \(i\): the frame becomes \(e,h\) and all hyperedge values are preserved. Conversely a normalized assignment is a solution of the original unpinned instance.

Henceforth the letters \(e,h\) refer to these frame vertices. The vertex \(R(s)=(s,1)\) is imposed by \(T(R(s),e,e)=1\), where \(s\) ranges freely over all integers. Two scalar registers in different parts satisfy \(s+t=c\) exactly when \(T(R(s),R(t),e)=c\). Use only \(c=0,1\). Reflection about 0 gives negation and reflection \(s\mapsto1-s\) together with negation gives both unit shifts. A copy between any two parts is obtained by two negations with the intermediate in a part different from both endpoints. Within one part use either other part for the intermediate. Thus each argument of each test can use a fresh copy in its required part. The known register \(R(0)\) is \(h\); shifts from it supply \(R(2),R(3)\). All these constructions use only bits, including when an operand occurs twice.

## 2. A test that a scalar is nonzero

Three elementary tests will be used.

* A free \(F=(a,b)\) with \(T(F,R(n),e)=1\) and \(T(F,R(n),R(-w))=0\) imposes exactly \(n^2\mid w-n\). The first equation says \(a+bn=1\); the second gives \(w=an=n-bn^2\). Conversely choose \(b=-k,\ a=1+kn\) for \(w=n+kn^2\). This calculation includes \(n=0\).
* A free \(F=(a,b)\) with \(T(R(s),R(k),F)=1\) imposes exactly \(\gcd(s,k)=1\). Indeed it asks for \(a(s+k)+bsk=1\). A prime divides \(s+k\) and \(sk\) precisely when it divides both \(s,k\). Bézout also covers the cases with a zero argument.
* A register \(R(w)\) with \(T(R(x),R(1-x),R(w))=0\) imposes \(w=x(x-1)\) by expansion.

Given \(R(n)\), introduce \(x,w\) and combine the three tests to impose
\[
 w=x(x-1),\qquad \gcd(x,2)=1,\qquad
 \gcd(x-1,3)=1,\qquad n^2\mid w-n. \tag{1}
\]
**Lemma.** This conjunction has an integral witness exactly for \(n\ne0\). If \(n=0\), divisibility forces \(w=0\), so \(x=0\) or \(1\). The two coprimality tests exclude those two values. If \(n\ne0\), write \(n^2=2^a m\) with \(m\) positive and odd. Choose \(x\) by the Chinese remainder theorem as follows:

* If \(a>0\), use \(x\equiv1+n\bmod 2^a\). If \(a=0\), use \(x\equiv1\bmod2\).
* Use \(x\equiv-n\bmod m\). If \(3\nmid m\), also use \(x\equiv0\bmod3\).

The moduli are pairwise coprime. The resulting \(x\) is odd and divisible by 3, including when \(3\mid m\). Modulo each factor of \(n^2\) the value of \(x(x-1)\) agrees with \(n(n+1)\), hence with \(n\). This proves the lemma, for both signs of \(n\) and also for \(n=\pm1\). Attach fresh copies of (1) to every register that is interpreted as a denominator. The intermediate witnesses inside (1) are ordinary scalar registers and need no recursive tests.

## 3. Homogeneous rational arithmetic

A guarded scalar \(n\) now carries the rational number \(U=1/n\). For guarded \(n,m,k\), the bit-zero equation
\[
 T(R(n),R(m),R(-k))=nm-k(n+m)=0
\]
says precisely \(1/n+1/m=1/k\). A second gate, with bit one, is
\[
 T(R(1+n),R(1-n),R(w))=1-n^2+2w=1 .
\]
It says \(2w=n^2\), so \(1/w=2U^2\). For even \(n\) the witness \(w\) is integral. The construction in Section 4 ensures evenness when lifting solutions. The two shifted inputs may have zero scalar and are never interpreted as reciprocals.

Give the circuit a distinguished guarded unit wire carrying some \(u\ne0\). A wire carrying \(a\) decodes as \(a/u\); the unit decodes as 1. Addition of decoded values is just the reciprocal addition gate. To impose multiplication of decoded values on wires \(a,b,c\), we need \(ab=cu\). Form \(a+b\) and \(c+u\) by addition gates, and impose
\[
 (a+b)^2+c^2+u^2=(c+u)^2+a^2+b^2. \tag{2}
\]
For each square use the second gate above, obtaining twice the square. Add the resulting three entries on either side by binary reciprocal additions, then copy the final register on one side to the other. The common factor 2 cancels. Expanding (2) gives exactly \(2ab=2cu\), as required. This builds multiplication from the stated binary-labelled tests even though the sum of two arbitrary unit fractions is usually not a unit fraction. Existence of the required intermediate registers for each source witness is the next step.

## 4. Lifting all gates at once

Given an integer polynomial equation over \(\mathbb Q\), write each original variable as the difference of two new variables. Expand, move terms with negative coefficients to the opposite side, and add 1 to both sides. Express the sides by additions and multiplications of these variables and 1, and compare the two circuit outputs. Empty sums are absorbed by the added 1. A rational root supplies values for the two variables in each difference that are both strictly positive rationals, for example by choosing the subtracted variable large enough. Hence every circuit wire can be chosen strictly positive. In the reverse direction any rational circuit solution, regardless of signs, gives an original rational root by subtraction. This is an effective preprocessing; no sign predicate is required in the hypergraph.

Fix a positive circuit solution, with the unit equal to 1. Record the positive rational value \(q\) of each ordinary wire, and of the two additional sums inside each multiplication gadget. Call this finite list the first list. For every multiplication gadget make a second list containing each square on either side of (2) and each partial or final sum of those squares, evaluated at the original positive wire values. All these numbers \(r\) are positive. Choose a positive integer \(D\) divisible by twice every reduced numerator appearing in either list, including the numerator of 1. Use the following integral scalar registers:
\[
 n_q=D/q,\qquad n_r'=D^2/(2r).
\]
Every \(n_q\) is an even positive integer, and each \(n_r'\) is a positive integer. On an ordinary wire the represented reciprocal is \(q/D\). On a square or sum of squares it is \(2r/D^2\). All addition gates are therefore feasible, and the square gate takes \(n_q\) to \(D^2/(2q^2)=n'_{{q^2}}\). The equality imposed at each product gate follows from the source multiplication. The coprimality and divisibility witnesses exist independently for every guarded register by Section 2. Include the standard frame. This gives a genuine integral solution of the whole hypergraph. The reduction builds the graph without knowing \(D\); the scale is chosen only to prove existence of a witness.

Conversely normalize an arbitrary integral solution at its frame. Every reciprocal used by the circuit exists by (1). Sections 2 and 3 force the stated equalities exactly, and division by the nonzero unit \(u\) yields a rational solution of every original circuit gate. Subtracting the input pairs gives a root of the polynomial. In particular the zero-denominator assignment cannot make an unsatisfiable circuit pass.

Every gadget has a fixed number of vertices and triples. Use fresh internal vertices and local copies, taking one endpoint in each part. Repeated identical triples with the same bit can be merged. Separate uses of a test can always be made on fresh copies when needed. This proves the many-one reduction.

## 5. Maximum vertex degree 15

Use a fresh frame in every block and order the blocks in a path. Between an old frame and the next frame, for each part \(i\) use the cyclic choices \(j=i+1,\ k=i+2\) modulo 3. Test each new frame column against \((h_j,e_k)\) and \((e_j,e_k)\) in the old frame. The desired scalar and nilpotent coordinates are its two bits. Once the first frame is normalized, induction shows that all frame values are the same standard values. All added edges still have labels 0 or 1.

Start from the normalized construction above. Create one block for each original primitive hyperedge outside the frame. Use its local frame for any named basis vector. Each occurrence of a scalar register receives a fresh vertex of the same part with a local height-one test. The free Bézout vertices occur once, and a free vertex of the divisibility test occurs twice. Leave each of these free vertices shared across its original occurrences. For each logical scalar register, order its copies arbitrarily and link consecutive copies in a path. Each link receives its own block. If both endpoint copies have part \(i\), take a fresh height-one register in part \(j=i+1\), and impose the sum-zero test between that register and each endpoint using the local \(e_k\). This forces equality of the endpoints. All occurrences of one original register have the same part here, since the original construction had already compiled its cross-part copies. Propagating values down the paths and restricting to representatives prove feasibility in both directions.

Here is the degree count. A frame vertex has four edges in its own frame and at most two readings from its predecessor. In the transition to a successor an old \(e_i\) is used four times in the role of \(e_k\) and twice in the role of \(e_j\). An old \(h_i\) is used twice. This accounts for at most 12 edges at any frame vertex. In a primitive block, a basis vertex appears at most once in the original triple and at most twice in height tests for registers in the other two parts. In a link block it is used at most twice for sum-zero tests and once for the middle height test. The resulting bound is 15. A scalar occurrence has its own height test, one original constraint and at most two links. Each middle register has degree at most three, and the original free vertices have degree at most two. This proves the same hardness result at maximum degree 15.

The graph size is linear in the size of the positive arithmetic circuit. For a sparse polynomial with binary integer coefficients and binary exponents one can also avoid expanding the substitution. Carry a difference as a pair \((p,q)\) representing \(p-q\). Add componentwise and multiply pairs as \((p,q)(s,t)=(ps+qt,pt+qs)\). Use repeated squaring for exponents, binary doubling for positive constants, and \((1,1)\) for zero. This yields polynomial circuit size in the sparse input length, with all registers positive on the chosen witness. Hence the reduction from rational polynomial feasibility itself can be taken polynomial time.

## 6. Completeness and scope

By the Davis–Putnam–Robinson–Matiyasevich theorem every computably enumerable set reduces to integral polynomial feasibility. Bhargava and Burungale's theorem gives a fixed rational-polynomial existential definition of the integers inside the rationals. Conjoin a copy of it for each integer variable and combine the resulting equations by a sum of squares. This gives the required many-one reduction to rational polynomial feasibility. On the other hand one can enumerate finite tuples of integer vectors and evaluate every hyperedge exactly; this semidecides the binary-labelled problem. The two directions give computable-enumerable completeness. The external arithmetic input is the November 19, 2026 preprint, specifically its Diophantine definition; the cube reduction in Sections 1–4 is independent of that result. [Bhargava and Burungale, version 2](https://arxiv.org/html/2611.16130v2)

The proof concerns the standard integral dual-number form. Its arithmetic takes place in ratios of reciprocal registers. It does not establish that one gadget realizes the graph \(s=t\) on the two individual registers \((s,1)\) and \((1,t)\).

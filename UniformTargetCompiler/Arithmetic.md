# A uniform Hilbert-tenth compiler for number-field orders

**Theorem.** There is a single algorithm that takes a unital order \(R\) in a number field \(F\), presented by its integral multiplication table and unit, and an integer polynomial \(P\). It outputs an integer polynomial \(Q_R\) such that \(P=0\) is solvable over \(\mathbb Z\) if and only if \(Q_R=0\) is solvable over \(R\). The subscript records the algorithm's dependence on the given order. Even the output coefficients can be taken in \(\mathbb Z\).

The proof uses the certified rank-stable curves constructed by Koymans and Pagano, Poonen's rank-to-definition construction with an explicit replacement for the Mordell–Weil index, and Denef's totally real construction. This is an effectivity statement. It makes no complexity or practical runtime claim.

## 1. Find rank-stable curves by verifiable search

From \(R\) compute \(F=R\otimes_{\mathbb Z}\mathbb Q\), then a primitive element and an effective algebraic-number presentation. Compute the Galois compositum
\[
 L=\widetilde F\,\mathbb Q(i,\sqrt5,\sqrt7,\sqrt{11},\sqrt{13},\sqrt{17},\sqrt{19}),
\]
where \(\widetilde F\) is the normal closure. For each complex conjugation \(\sigma\) of \(L\) take \(K_\sigma=L^{\langle\sigma\rangle}\). The groups, embeddings and fixed fields are computable by exact algebraic-number arithmetic. Each \(K_\sigma\) has a real embedding, contains \(\mathbb Q(\sqrt5,\sqrt7,\sqrt{11},\sqrt{13},\sqrt{17},\sqrt{19})\), and satisfies \(L=K_\sigma(i)\). These are precisely the hypotheses used in Koymans–Pagano Corollary 2.5. Its proof allows Theorem 2.4 and therefore the certificates of §5.1 for each required pair, rather than just an unverified equality of ranks. [Koymans–Pagano, §§2 and 5](https://arxiv.org/html/2412.01768v3)

For one such \(K=K_\sigma\), enumerate elliptic curves \(D/K\) with full rational \(2\)-torsion, for example by enumerating distinct ordered roots of an affine split cubic. Compute \(\dim_{\mathbb F_2}\operatorname{Sel}_2(D/K)\) by full \(2\)-descent. This computation uses the finite group of allowed square classes from primes above \(2\) and bad reduction, obtained from ideal classes and units. It applies the finitely many local image conditions at those primes and the archimedean places. The class and unit computations and local tests are effective, with no assumption on finiteness of the Tate–Shafarevich group. Retain curves with dimension two. The injection of \(D(K)/2D(K)\) into the computed Selmer group and the two-dimensional rational \(2\)-torsion prove \(\operatorname{rank}D(K)=0\). [Schaefer–Stoll, *How to Do a p-Descent on an Elliptic Curve*](https://www.mathe2.uni-bayreuth.de/stoll/papers/p-descent-long.pdf)

Concurrently enumerate \(K\)-points on the \((-1)\)-twists \(E=D^{(-1)}\) of the retained curves. For any particular \(E\), compute an integer \(T>0\) annihilating the torsion of \(E(L)\) as follows. Choose two primes of good reduction of different residue characteristics and multiply the orders of the two finite reduction groups. The prime-to-residue-characteristic part of torsion injects under each respective reduction, so each primary torsion component is annihilated by this product. The primes and the finite point counts are computable by search and finite-field arithmetic. A point \(P\in E(K)\) passes the infinite-order test exactly when \([T]P\) is nonzero. Dovetail the searches so that a rank-zero twist does not block progress.

The process terminates because the proof of Koymans–Pagano Theorem 2.4 constructs exactly a split \(D\) with Selmer dimension two and a nontorsion point on \(D^{(-1)}\), as recorded in (5.1) and verified for its suitable twist. For the returned curve \(E\) the quadratic-twist rank formula gives
\[
0<\operatorname{rank}E(K)=\operatorname{rank}E(K)+\operatorname{rank}D(K)
 =\operatorname{rank}E(L).
\]
Thus the algorithm uses a computable upper bound on the rank of one twist and a verifiable lower bound on the other. The same search does not purport to decide ranks of arbitrary input curves. [Koymans–Pagano, Lemma 3.3 and §5.1](https://arxiv.org/html/2412.01768v3)

## 2. Obtain an effective definition of the smaller ring of integers

Fix a returned curve \(E/K\) and its torsion annihilator \(T\) for \(E(L)\). The nonidentity element \(\sigma\) of \(\operatorname{Gal}(L/K)\) acts trivially on \(E(L)\otimes\mathbb Q\), since \(E(K)\otimes\mathbb Q\) already spans it. Thus \((\sigma-1)Q\) is torsion for every \(Q\in E(L)\), and \([T]Q\in E(K)\). The subgroup
\[
 H=[T]E(L)\subset E(K)
\]
is infinite because \(E(K)\) has positive rank. Its graph has an effective existential description over \(L\) using the curve equation, the group law, and the fixed multiplication-by-\(T\) map. Projective charts and exceptional cases of the group law give a finite union of systems of polynomial equations and nonvanishing tests. Poonen's proof starts with a coset description of \(E(K)\); the following step needs only this infinite subgroup and its integer multiples. It therefore requires no computation of the index or generators of \(E(K)\).

Let \(t\) be the usual formal group coordinate \(-x/y\) at the identity of \(E\). Form \(S\subset K\) from the nonzero ratios \(t(Q)/t(P)\) for \(P,Q\in H\) on the charts where the ratio is defined. This has an effective existential description over \(\mathcal O_L\): represent each \(L\)-variable by an integral numerator and nonzero integral denominator, and clear denominators. For any nonzero \(u\in\mathcal O_L\), nonvanishing is expressed by
\[
 \exists v,w\in\mathcal O_L: \quad (2v-1)(3v-1)=uw .
\]
Indeed, for \(u\ne0\) solve the congruence locally modulo the prime powers dividing \(u\), using that one of \(2,3\) is invertible at each prime, and use the Chinese remainder theorem. When \(u=0\), neither linear factor can vanish at an algebraic integer.

For every nonzero integer \(j\) and any finite set of nonarchimedean places of \(K\), choose a nontorsion point \(a\in H\) and set \(P_N=[N!]a\). At each place \(P_N\) eventually enters the formal group and tends to the identity, since it is divisible by arbitrarily large powers of the residue characteristic as well as by the exponent of the necessary finite quotient. The local multiplication series satisfies \(t([j]P)=j\,t(P)+O(t(P)^2)\). Therefore the ratios \(t([j]P_N)/t(P_N)\) tend to \(j\) simultaneously. They are nonzero and defined for sufficiently large \(N\). Every congruence class of an integer modulo an integral ideal also contains nonzero integers. Thus \(S\) approximates all integers simultaneously modulo every nonzero integral ideal of \(\mathcal O_K\), with only nonzero witnesses used.

Let \(\ell=[L: \mathbb Q]\) and compute an integer \(n\) with \(n>23\ell\) and \(10^{n-20\ell}>(4n)^\ell\). These bounds suffice in the norm estimate in Poonen's Lemma 3.2. Put \(h(X)=\prod_{j=1}^n(X-j)\). Define \(U\subseteq\mathcal O_L\) to contain the integers \(1,\ldots,n\) and all \(\alpha\) admitting \(s,k\in S\) with
\[
 I=\operatorname{num}_{\mathcal O_K}(s),\qquad
 h(\alpha)\mathcal O_L\mid I\mathcal O_L,\qquad
 \exists t\in\mathcal O_L: \quad (t)+I\mathcal O_L=\mathcal O_L,\quad t(\alpha-k)\in I\mathcal O_L .
\]
The numerator ideal is nonzero because \(s\ne0\). One can encode the ideal entirely over \(\mathcal O_L\), since the numerator of \(s\in K^\times\) extends to the numerator ideal at \(L\). An integral ideal in \(\mathcal O_L\) is generated by two elements. To impose that \(I'\) is the numerator of \(s=a/b\), quantify two-generator ideals \(I',J'\) with \(aJ'=bI'\) and \(I'+J'=\mathcal O_L\). Ideal equality is containment on both generating pairs, and individual membership is a linear combination of two generators. Coprimality is membership of 1 in the sum. Divisibility by \(h(\alpha)\) and the congruence are further explicit polynomial equations. This gives the required existential formula for \(U\).

The multiplier \(t\) expresses congruence at the primes dividing \(I\). Such a multiplier exists whenever \(\alpha-k\) has the required valuations there. Indeed its denominator ideal is then coprime to \(I\), so choose an element of that ideal congruent to 1 modulo \(I\). This allows poles of \(k\) elsewhere. For the nonidentity automorphism \(\sigma\) of \(L/K\), the ideal \(I\mathcal O_L\) is invariant and \(\sigma k=k\). Subtract the two local congruences. The integral element \(\sigma\alpha-\alpha\) belongs to \(I\mathcal O_L\) globally. This is exactly the divisibility used in the norm proof. The congruence and divisibility yield \(\alpha\in\mathcal O_K\) by Poonen's Lemma 3.2. In the reverse direction, if \(\alpha\in\mathbb Z\) and \(h(\alpha)\ne0\), approximate zero with an \(s\in S\) modulo \(h(\alpha)\mathcal O_K\), giving the required divisibility. Approximate \(\alpha\) with a \(k\in S\) modulo the resulting numerator ideal. The other integers were included explicitly. We have \(\mathbb Z\subseteq U\subseteq\mathcal O_K\). An effective integral basis \(b_1,\ldots,b_d\) of \(\mathcal O_K\) gives the exact existential definition
\[
 \mathcal O_K=b_1U+\cdots+b_dU .
\]
All data for the formula are computable. This is Poonen's norm and approximation construction with the explicit subgroup \(H\) and no index or coset selection. [Poonen, Lemmas 2.1, 3.2 and Theorem 4.2](https://arxiv.org/html/2510.19553)

## 3. Handle the totally real intersection

Set \(M=\bigcap_\sigma K_\sigma\), computable by field intersections or as the fixed field of the generated subgroup. In every embedding of \(L\) its associated conjugation fixes \(M\), so \(M\) is totally real. Intersecting the constructed definitions of \(\mathcal O_{K_\sigma}\) gives a definition of \(\mathcal O_M\) over \(\mathcal O_L\). We next spell out the effective ingredients in Denef's definition of \(\mathbb Z\) over \(\mathcal O_M\). The case \(M=\mathbb Q\) is immediate.

Let \(d=[M: \mathbb Q]>1\) and enumerate its \(d\) real embeddings. Denef's main lemma starts with an \(a\in\mathcal O_M\) satisfying \(a_1\ge 2^{2d}\) at the chosen first embedding and \(|a_i|\le 1/8\) at all the others. This choice is effective. Minkowski's convex-body theorem gives a nonzero lattice point with arbitrarily small conjugates at the other embeddings by taking the first bound sufficiently large. The norm then forces the first conjugate to have sufficiently large absolute value, and one can reverse the sign. Enumerating integral elements and comparing real algebraic numbers finds an \(a\) satisfying the strict forms of the displayed weak bounds.

The lemma defines an intermediate set of \(\xi\in\mathcal O_M\) by existentially choosing \(x,y,w,z,u,v,s,t,b\in\mathcal O_M\) with the Pell equations
\[
 x^2-(a^2-1)y^2=w^2-(a^2-1)z^2
 =u^2-(a^2-1)v^2=s^2-(b^2-1)t^2=1 .
\]
The other conditions are \(v\ne0\), \(z^2\mid v\), \(b_1\ge 2^{2d}\), and for \(i>1\) the bounds \(|b_i|\le1/2,\ |u_i|\ge1/2,\ |z_i|\ge1/2\). Impose moreover
\[
 b\equiv1\pmod z,\quad b\equiv a\pmod u,\quad
 s\equiv x\pmod u,\quad t\equiv\xi\pmod z,\quad
 2^{2d+1}\!\prod_{i=0}^{d-1}(\xi+i)^d
             \prod_{j=0}^{d-1}(x+j)^d\mid z .
\]
Denef's lemma proves that this set is contained in \(\mathbb Z\) and contains the positive integers. Adding zero and allowing both signs gives exactly \(\mathbb Z\). The displayed description makes the finite nature of the formula explicit. [Denef, *Diophantine Sets Over Algebraic Integer Rings II*](https://doi.org/10.1090/S0002-9947-1980-0549163-X)

Each displayed real-embedding test is also effectively existential. For a specified embedding \(i\), find \(c_i\in M\) positive at \(i\) and negative at the others by weak approximation and enumeration with algebraic sign tests. Then, for \(x\in M\),
\[
 \sigma_i(x)\ge0 \quad\Longleftrightarrow\quad
 \exists y,z_1,\ldots,z_4\in M: \quad
 x=c_i y^2+z_1^2+\cdots+z_4^2 .
\]
For the forward implication, if \(x=0\) take zero witnesses. Otherwise choose \(y\) small enough at \(i\) and large enough at every other embedding to make \(x-c_i y^2\) totally positive. A totally positive element of a number field is a sum of four field squares by Hasse–Minkowski. The reverse implication follows at embedding \(i\). Thus the bounds on squares and on the first conjugate are expressible through this test, representing field elements by fractions of integral elements as above. The divisibilities and congruences are ordinary additive equations with integral quotient variables.

Relativize the resulting Denef formula to the defined copy of \(\mathcal O_M\) in \(\mathcal O_L\), including the integral numerators and denominators used for tests. This produces a computable positive existential formula defining \(\mathbb Z\) inside \(\mathcal O_L\). [Poonen, Theorem 5.1 and Remark 5.2](https://arxiv.org/html/2510.19553)

## 4. Descend and eliminate algebraic coefficients

Restrict every input unknown in \(P=0\) to the defined integers to obtain a positive existential sentence over \(\mathcal O_L\). There is an effective descent directly to the given order \(R\). Choose an integral basis \(w_1,\ldots,w_N\) of \(\mathcal O_L\) with \(w_1=1\). Then \(R^N\to\mathcal O_L\), \((r_i)\mapsto\sum_i r_iw_i\), is a surjective \(R\)-module map. Compute its kernel as an integer lattice using the embeddings and the given basis of \(R\). A \(\mathbb Z\)-basis of the kernel also generates the kernel over \(R\), since the kernel is an \(R\)-submodule. Membership in it is therefore an existential system of linear equations over \(R\). Use the integral multiplication constants of the \(w_i\) to compute products of representative tuples. Equalities of represented elements become kernel membership of differences. This interprets every part of the sentence in \(R\). It is effective even when \(R\) is not the maximal order. [Koymans–Pagano, Lemma 2.1(iii)](https://arxiv.org/html/2412.01768v3)

To remove constants from \(R\) other than rational integers, choose a primitive element \(\theta\in R\) of \(F/\mathbb Q\) and compute its irreducible monic polynomial \(m_\theta\in\mathbb Z[Z]\). Every coefficient \(c\) used by the sentence, and every member of the given integral basis of \(R\), has the form \(g_c(\theta)/d_c\) with \(g_c\in\mathbb Z[Z]\) and \(d_c\in\mathbb Z\setminus\{0\}\). Introduce a new variable \(\Theta\) with \(m_\theta(\Theta)=0\) and a variable \(C_c\) with \(d_c C_c=g_c(\Theta)\) for each such \(c\). The given \(\theta\) and its coefficients satisfy these equations. Conversely, any \(\Theta\in R\) satisfying its equation determines a \(\mathbb Q\)-automorphism of \(F\), since it gives a field embedding \(F\to F\) of equal degrees. The equations for the \(R\)-basis force its image of \(R\) to lie in \(R\). A field automorphism has finite order, so that inclusion is equality. All represented constants and witnesses can be transported back by its inverse. Hence the coefficient replacement preserves the sentence's truth in \(R\).

Finally expand the positive existential sentence into a finite disjunction of systems of integer-coefficient polynomial equations. A conjunction \(q_0=\cdots=q_{m-1}=0\) can be encoded by one polynomial. Choose a rational prime \(p\) unramified in \(F\), which is effective from the discriminant. Then \(Z^m-p\) is Eisenstein at a prime of \(F\) above \(p\). The determinant of multiplication by \(\sum_{j=0}^{m-1}q_j Z^j\) in the free \(\mathbb Z[\mathbf X]\)-algebra with relation \(Z^m=p\) has integer coefficients. Over \(F\) it is a field norm and vanishes exactly when all the \(q_j\) vanish. A disjunction of such equations is encoded by their product, because an order is a domain. Empty constant cases can be encoded by \(0\) or \(1\). This constructs the single claimed polynomial \(Q_R\).

## Scope and prior work

The theorem asserts a terminating compiler on the finite presentation of the target order. One cannot replace it by a compiler whose output is independent of the target order and works for every ring of integers. Indeed, an integer-coefficient polynomial has a solution over the ring of all algebraic integers exactly when its finitely many witnesses lie in the ring of integers of some number field. A target-independent reduction valid for every such ring would therefore also reduce Hilbert's tenth problem over \(\mathbb Z\) to the ring of all algebraic integers, where Rumely gave a decision algorithm. The same argument applies to fixed coefficients from a fixed number field if the target fields range over all finite extensions of it. This rules out a universal field-independent existential parameter package of that type, while allowing the order-dependent compiler above. [Rumely, *Arithmetic over the Ring of All Algebraic Integers*](https://doi.org/10.1515/crll.1986.368.127)

The rank-stability existence theorem, the descent methods, and the definitions proved by Denef and Poonen are prior work. The construction here makes the selection of arithmetic data effective, replaces the index-dependent Mordell–Weil step by a computable multiplication image, and assembles the translations to one integer-coefficient target polynomial for any presented order. This is a written mathematical proof.

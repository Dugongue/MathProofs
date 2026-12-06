# A two-dimensional rational-point reduction over number fields

## Poonen's question

Fix a number field \(k\) and \(n\ge 0\). An algorithm for deciding whether a smooth projective geometrically integral \(k\)-variety of dimension \(n+2\) has a \(k\)-point gives both of the following algorithms.

1. Decide whether any \(k\)-variety of dimension at most \(n\) has a \(k\)-point.
2. Compute all \(k\)-points of any such variety whose \(k\)-point set is finite.

This answers Question 12(i) in the published paper, which requests the dimension bound \(n+2\) in both clauses of Theorem 1.1. The arXiv version numbers the question §11(i). The decision reduction consists of an effective finite disjunction of nonadaptive queries. Smooth and regular agree for varieties over \(k\). [Poonen, J. Eur. Math. Soc. 11 (2009), 529–543, §12(i)](https://doi.org/10.4171/JEMS/159)

## A one-parameter projective family

Use the Châtelet surface bundle \(\mu:W\to\mathbb P^1_k\) in Proposition 7.2 of the published paper. It is projective, is smooth above every \(k\)-rational point of \(\mathbb P^1_k\), and satisfies \(\mu(W(k))=\mathbb A^1(k)\). Each fibre has dimension two, including above the nonrational parameters. Indeed the bundle is pulled back from the diagonal conic bundle over \(\mathbb P^1\times\mathbb P^1\) in §6, and fixing the first parameter leaves a conic fibration over the second projective line. Its first two coefficients are nonzero constants, so all conic fibres have dimension one. Equivalently, the conic is the zero scheme of a nonzero quadratic in every \(\mathbb P^2\) fibre, and the \(\mathbb P^1\)-base adds one dimension.

For fixed \(k\), one choice of \(W\) can be built into the algorithm. For uniformity in \(k\), use the finite collection from the effectivity argument of published §9. Each candidate \(W_c\to\mathbb P^1\) is smooth above the rational points and has no \(k\)-point above infinity. Some candidate has \(k\)-points above every finite rational parameter. Specifically, checking that the square class of the final parameter \(c\) avoids the finite set of rational nonsmooth fibres ensures smoothness at rational points. The finite exclusion of additional square classes needed for all the affine rational fibres has an effective cardinality bound in §9. Taking more allowable classes than the bound gives the finite collection, without needing to identify the good candidate. The relative dimension is two for every candidate because these are all base changes of the same conic bundle. [Poonen, journal PDF, §§6, 7.2 and 9](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/07Poonen.pdf)

## Separating a rational open set

Let \(X\subset\mathbb P^M_k\) be a reduced projective variety and let \(U\subset X\) be a smooth open subset, dense in each component retained in \(X\). For the affine case, take \(X\) to be the projective closure of a chosen affine embedding of \(U\). Choose a field extension \(L/k\) of degree \(M+1\) and basis \(e_0,\ldots,e_M\). The homogeneous form
\[
F(X_0,\ldots,X_M)=N_{L/k}(e_0 X_0+\cdots+e_M X_M)
\]
has no projective \(k\)-point in its zero locus. Indeed the norm of an element of a field is zero only when the element is zero. Such an extension can be computed, for example by taking an Eisenstein polynomial at a finite prime of \(k\). In the affine case the rational map
\[
f=[F:X_0^{M+1}]\colon X\dashrightarrow\mathbb P^1
\]
is defined at every \(k\)-point, sends the points of \(U(k)\) to the affine chart, and sends the rational boundary to infinity.

The same separation works for any smooth open \(U\) as above. Choose homogeneous forms \(h_1,\ldots,h_r\) of the same positive degree whose common zero locus on \(X\) is \(X\setminus U\). Homogeneous generators of different degrees can be made equal in degree by multiplying each by every monomial of the required complementary degree. For an extension \(L'/k\) of degree \(r\) and a basis \(d_1,\ldots,d_r\), the norm
\[
G=N_{L'/k}(d_1 h_1+\cdots+d_r h_r)
\]
vanishes at a \(k\)-point of \(X\) precisely on the boundary. Take \(f=[F^{\deg G}:G^{\deg F}]\) on the open where the two equal-degree forms do not both vanish. This domain contains \(X(k)\), which is all that the rational-point comparison needs even if a component without rational points is omitted. If the boundary is empty, the constant map to \(0\) works. The norm is used on \(k\)-points. Over an algebraic closure, the forms can have simultaneous zeros on the boundary.

Let \(\Gamma\subset X\times\mathbb P^1\) be the reduced closure of the graph on the domain of \(f\). The projection \(\Gamma\to X\) is an isomorphism over that domain since the graph is closed there. Resolve \(\Gamma\) by a projective characteristic-zero resolution that is an isomorphism over its smooth locus. The resulting \(X'\to X\) is an isomorphism over \(U\cap\operatorname{Dom}(f)\), where the graph is smooth. The second projection gives a morphism \(f':X'\to\mathbb P^1\). For any \(x'\in X'(k)\), its image \(x\in X(k)\) lies in the original domain of \(f\), because \(F\) is nonzero there. Consequently
\[
f'(x')\in\mathbb A^1(k)\quad\Longleftrightarrow\quad x\in U(k).
\]
No statement about the exceptional divisors over geometric indeterminacy points is needed. A rational point of \(X'\) always has rational image in \(X\). [Bierstone and Milman, Canonical desingularization in characteristic zero](https://arxiv.org/abs/alg-geom/9508005)

## The \(n+2\) varieties

For each candidate \(W_c\), form
\[
Y_{0,c}=X'\times_{\mathbb P^1}W_c.
\]
It is projective over \(k\) and every component has dimension at most \(\dim X+2\), by the two-dimensional fibre bound. Every rational point of \(Y_{0,c}\) maps to a finite rational parameter, because \(W_c\) has no rational point over infinity. It therefore projects to a member of \(U(k)\). For each \(x\in U(k)\), the unique lift \(x'\) in the graph resolution lies over the original domain and in its smooth locus. Over \(f'(x')\) there is a point of a good \(W_c\), and \(W_c\to\mathbb P^1\) is smooth there. Thus the resulting point of the fibre product is in its smooth locus over \(k\). Passing to the reduction and then resolving, isomorphically over that smooth locus, preserves this point. Conversely every rational point of the resolution gives one of the original fibre product and hence projects into \(U(k)\). There is no need to decide which Châtelet candidate is good.

Decompose the resolutions into their connected components. Discard a component if it is not geometrically integral. Over a number field, a smooth connected variety is integral, and if it has a rational point it is geometrically integral. For the latter implication, geometric components of a smooth connected variety are disjoint and Galois acts transitively on them. A rational point belongs to a unique geometric component, so that component is Galois-fixed and is the only one. The decomposition and geometric-integrality tests are effective. The surviving pieces are smooth, projective and geometrically integral, and their rational-point images cover exactly \(U(k)\). [Poonen, Lemma 10.1 and the proof of Theorem 1.1(i)](https://www.imo.universite-paris-saclay.fr/~jean-louis.colliot-thelene/07Poonen.pdf)

For an arbitrary \(k\)-variety of dimension at most \(n\), pass to its reduction and a finite affine cover, then stratify each affine piece into finitely many smooth locally closed pieces. This is effective by taking the smooth locus and descending through its reduced closed complement, with dimension dropping because the field is perfect. The pieces can be handled as smooth opens in their projective closures. Alternatively, take finite affine covers of the smooth pieces and use the affine formula. The rational points of the original input are covered by those of the pieces, including points of singular strata. For each surviving projective component \(Z\) of dimension \(d\le n+2\), use \(Z\times\mathbb P^{n+2-d}\). This preserves rational-point existence and makes the oracle input have exactly dimension \(n+2\). Taking the disjunction proves the decision statement.

When the input has finitely many \(k\)-points, the decision algorithm gives a stopping test. On an affirmative answer enumerate until one rational point is found, delete that closed point, and repeat. This process terminates and lists exactly the original points. Deletion preserves the dimension bound. More generally, for an open subset of a projective variety the construction gives a finite list of smooth projective varieties of dimension at most \(\dim X+2\) with morphisms to \(X\) whose combined rational-point image is exactly the open subset's rational-point set. In this formulation apply the same smooth stratification to the open subset and take closures inside \(X\).

## Check against the published reduction

Poonen's Lemma 8.1 uses the product of \(M\) Châtelet surface bundles to exclude the full projective boundary. Remark 8.2 uses one bundle for a smooth projective curve by prescribing a pole divisor. The norm argument supplies the latter one-parameter separation on rational points in every dimension. In particular its geometric base locus is allowed, since it lies outside every rational point of \(X\). The proof preserves open smooth strata through both resolutions and uses no rational-point-surjectivity assertion for resolution of singular strata. I did not find an earlier solution of the same dimension question in the primary sources checked. [Poonen, Lemma 8.1, Remark 8.2 and Question 12(i)](https://doi.org/10.4171/JEMS/159)

## Hasse-principle decision in fixed dimension

On smooth projective geometrically integral varieties over a fixed number field, everywhere-local solubility is decidable uniformly. Compute a smooth geometrically integral reduction model outside finitely many primes by spreading out. The bad set can be found by effective polynomial algebra, using a flat model and testing the fibre conditions. Outside this bad set, an effective Lang–Weil estimate gives a computable large-residue-field bound guaranteeing a residue point. Smoothness and Hensel lifting then give a local point. Check the remaining finite primes and archimedean places by the local-field decision procedures. In dimension zero the input variety is the spectrum of the base field. [Ghorpade and Lachaud, effective Lang–Weil bounds](https://arxiv.org/abs/0808.2169), [Poonen, Rational Points on Varieties, Remark 2.6.4](https://math.mit.edu/~poonen/papers/Qpoints.pdf)

It follows that global rational-point existence and Hasse-principle failure are Turing equivalent in each exact dimension on this input class. Given a global decider, use failure if the local test returns positive and the global test returns negative. Given a failure decider, first run the local test. A locally insoluble variety has no global point, and on a locally soluble one the negation of failure is exactly global existence. In the latter direction the algorithm uses the failure oracle only on inputs satisfying the everywhere-local promise. The failure predicate is co-computably enumerable on valid inputs, since nonfailure is the union of the decidable locally insoluble class and the computably enumerable globally soluble class.

Consequently any undecidability theorem for rational solvability of polynomials in at most \(m\) rational unknowns implies undecidability of Hasse-principle failure on smooth projective geometrically integral varieties of every fixed dimension \(d\ge m+1\), even under the everywhere-local promise. Handle constant equations directly. A nonconstant polynomial has a reduced affine zero scheme of dimension at most \(m-1\), so the dimension bound is \((m-1)+2\). For larger \(d\), pad outputs with projective-space factors. Taking the 38-unknowns result asserted in Sun's preprint, version 4 of 27 November 2026, gives the numerical bound \(d\ge39\) over \(\mathbb Q\), contingent on that arithmetic proof. This consequence uses a Turing reduction. The cited 38-variable argument itself permits an unbounded sequence of rational-solubility tests and does not by itself give a many-one reduction from a halting set. [Sun, 38 unknowns for Hilbert's tenth problem over the rationals, Theorem 1.1 and §20](https://arxiv.org/abs/2610.20691v4)

A fixed target for stable maps determines a different decision problem, involving the varying coarse evaluation fibres. Such fibres can be singular or reducible. A fixed degree and fixed target bound their dimensions, so the geometric reduction above can transfer a global-solubility decision problem for that family to a smooth projective decision problem in one fixed dimension. The local filter then transfers it to the everywhere-local Hasse-failure promise. A degree-quantified stable-map existence result with no dimension bound on the evaluation fibres does not yield that transfer in a single fixed dimension.

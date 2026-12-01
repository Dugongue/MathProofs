# Directional chains and explicit representatives in matrix tuple quotients

Let \(V=\operatorname{Mat}_{n,n}^{m}\), let \(H=\mathrm{SL}_n\times\mathrm{SL}_n\) act by left-right multiplication, and write \(\pi:V\to Q=V/\!/H\). The slice group \(K=\mathrm{SL}_m\) acts on \(Q\). The group acting on the slice coordinates has fixed dimension throughout the chain theorem. In characteristic zero the input coefficients lie in \(\mathbb Q(i)\) and the orbits are complex. In fixed finite characteristic the input field is explicit and the orbits are taken over its algebraic closure.

**Directional chain theorem.** One can decide in deterministic polynomial bit time whether \(\pi(Y)\) belongs to a \(K\)-orbit reachable from \(K\pi(X)\) by a finite chain of cocharacter limits in \(Q\). The target may have a nonclosed orbit. On a positive instance the algorithm returns a shortest chain as diagonal integer cocharacters and explicit algebraic slice matrices. The algorithm extends to the shared slice actions on simultaneous quotients and to the rectangular embedding.

**Representative theorem.** For a Laurent arc of coefficient matrices with a regular left-right quotient limit, one can construct an actual matrix tuple representing that limit. One attaining nonzero determinant chart suffices. The construction handles every characteristic and uses polynomial work in the explicit coefficient field and Laurent degree bounds. It gives a reusable exact evaluator for determinant semi-invariants of all later query sizes.

**Full complex directional theorem.** With Gaussian-rational input, membership of \(\pi(Y)\) in the Zariski closure of \(K\pi(X)\) is decidable in deterministic polynomial bit time. The procedure can return a Laurent polynomial slice arc with coefficients in an explicit number field whose quotient limit is \(\pi(Y)\). This theorem also applies to the shared slice actions and the rectangular embedding over \(\mathbb C\).

The chain theorem uses the quotient-arc comparison and refinement machinery of the fixed-slice proof. The representative theorem uses the stable-lattice construction for the letters of one determinant chart. [Fixed-slice orbit-closure algorithm](https://github.com/Dugongue/MathProofs/blob/bba4cd5018dd35452c56e414a7f0dcc5bf19f694/TensorIsomorphismFrontiers/OrbitClosure.md)

## 1. Directional reachability by slice cocharacters

A step in a chain has the following form. Start from \(q\in Q\), move it by an element of \(K\), and take a regular limit along a cocharacter of \(K\). The location within the resulting orbit can be changed by a final element of \(K\). Since any cocharacter is conjugate into a chosen diagonal torus, a chain of \(s\) steps has a description

\[
q_0=\pi(X),\qquad
q_i=\lim_{t_i\to0}\lambda_i(t_i)g_{i-1}q_{i-1}
\quad (1\le i\le s),\qquad
g_s q_s=\pi(Y).
\]

Here \(g_i\in K\) and each \(\lambda_i\) is diagonal. A step that stays in the same \(K\)-orbit can be deleted by absorbing a constant group element into the next rotation. Every step to a different orbit strictly decreases orbit dimension. In fact, the orbit of a connected algebraic group is irreducible and locally closed, and the boundary of its closure has smaller dimension. The different orbit is contained in that boundary. Hence every chain can be shortened to at most \(\dim K\) steps, a constant in our model.

### Bounded weights and the collapse to one arc

Let \(\beta=mn^4\). Embed \(Q\) by the dual of the finite-dimensional space of endpoint invariants of degree at most \(\beta\). That space generates the coordinate ring, and the resulting embedding is closed and \(K\)-equivariant. Its diagonal weights have polynomially bounded coordinates. As in the fixed-slice proof, the existence and value of a diagonal limit on this embedding depend only on the signs of pairings with these weights. A bounded integral representative for every realized sign pattern follows from a vertex of the fixed-dimensional rational system of zero and correctly signed inequalities. Thus one can enumerate a polynomial-size integer box for each \(\lambda_i\). This replacement preserves the individual limit map wherever it is defined, so it can be carried out successively throughout a chain.

For a fixed tuple of candidate cocharacters, consider the Laurent tuple

\[
\mathcal X(t_1,\ldots,t_s)
=g_s\lambda_s(t_s)g_{s-1}\cdots\lambda_1(t_1)g_0\cdot X .
\]

For each coordinate of the quotient embedding, every exponent in every individual variable \(t_i\) has magnitude at most an explicit polynomial bound \(D\). For instance, with the standard slice action use the generator degree bound times the largest enumerated cocharacter coordinate. For a specified polynomial slice representation, also multiply by its degree. Choose \(M=\max(2,2D+1)\) and specialize

\[
t_i=t^{M^{s-i}}.
\]

On exponent vectors in \([-D,D]^s\), the map \(e\mapsto\sum_i e_iM^{s-i}\) is injective and preserves the sign of the first nonzero coordinate. Indeed, at the first differing coordinate the magnitude of the combined difference from the later coordinates is at most \(M^{s-i}-1\). In particular, a monomial becomes constant precisely when all its exponents vanish.

All sequential limits of \(\pi(\mathcal X)\), in the order \(t_1,\ldots,t_s\), exist exactly when every supported exponent in the embedding is lexicographically nonnegative. To justify that this criterion tests the actual geometric steps, regard the later parameters as nonzero indeterminates over the working field. In the linear equivariant embedding, multiplication by all later group elements is an invertible linear operator over their Laurent function field, independent of \(t_1\). Negative coefficients in \(t_1\) vanish after this multiplication exactly when they vanish before it. Taking the coefficient of \(t_1^0\) gives the later group elements acting on the first quotient limit, which lies in the closed embedded quotient. Repeat for \(t_2\) and each later parameter. This discards precisely the terms whose first nonzero exponent is positive and excludes precisely those whose first nonzero exponent is negative.

By injectivity of the specialization, the sequential quotient limits therefore exist if and only if the collapsed one-variable quotient arc is regular. If they exist, its constant value equals the final sequential limit. This argument is in the embedded quotient. It does not require the intermediate representatives of the original matrices to have entrywise limits.

### The exact search

For each \(s\) from zero to \(\dim K\), and each choice of its bounded diagonal cocharacters, search over the entries of the \(s+1\) constant group elements. The number of such entries is fixed. The Laurent exponents in the collapsed arc are polynomially bounded because \(s\) is bounded. For \(s=0\) the arc means the constant tuple \(g_0X\). For other \(s\) the collapsed tuple is still an invertible slice change of \(X\) at every nonzero parameter.

At an algebraic sample of the current equations, test regular equality of the collapsed quotient limit and the constant quotient of \(Y\). The convolution tests and determinant charts give either success, a nonvanishing negative coefficient, or a disagreement of constant coefficients. In finite characteristic the stable-lattice chart method supplies characteristic-coefficient witnesses on regular arcs. Append the vanishing condition on the exhibited coefficient after symbolic substitution in the group parameters. It holds for every feasible chain with the chosen weights, and it excludes the sample that produced it. In particular the appended polynomial is linearly independent of the previous equations over the fixed coefficient field.

All witness degrees and Laurent ranges are bounded by polynomials in the input size, uniformly in the samples and iterations. With fixed parameter count, the dimension of the space containing all witness conditions is polynomial. Thus refinement terminates after polynomially many constraints per cocharacter choice. Fixed-dimensional algebraic sampling and the prescribed-size blowup method used here are deterministic over Gaussian rationals and over explicit finite fields of fixed characteristic. In both models a successful sample returns algebraic slice matrices of polynomial description length. Searching increasing \(s\) gives the shortest chain, measured in nontrivial orbit steps. This determines the reachability relation generated by slice cocharacter limits on \(Q\).

For simultaneous lists use the product of the endpoint quotients. The invariant embedding uses the sum of the degree-bounded spaces from all components. The same cocharacters and constant rotations act in every component, and a failure in any component produces one refinement equation. A polynomially specified representation of the shared fixed-dimensional slice group changes only the polynomial exponent bounds. The rectangular embedding is equivariant for this same slice action, so it gives the corresponding rectangular theorem.

## 2. A quotient limit represented by one integral pair of lattices

Write \(O=E[[t]]\), \(F=E((t))\), and suppose \(X_i(t)\in\operatorname{Mat}_{n,n}(E[t,t^{-1}])\) has exponents in \([-c,c]\). If its regular quotient limit is the zero quotient point, the zero tuple is a representative. Otherwise take an attaining chart \(T\) of size \(d\) from the two convolution truncations, so

\[
M(t)=\sum_i T_i\otimes X_i(t),\qquad f(t)=\det M(t)\in O^\times .
\]

Work over the explicit coefficient field containing \(T\). For each slice \(i\) and each pair of block indices \(a,b\), form the \(n\times n\) adjugate chart letter \(X_i(\operatorname{adj} M)_{ab}\). All characteristic coefficients of all words in these letters are polynomial left-right invariants of \(X\). They are integral because the quotient limit is regular. By the stable-lattice theorem choose a full output lattice \(L\) containing \(O^n\) and preserved by every chart letter. The normalized letters \(X_i(M^{-1})_{ab}\) preserve the same lattice, since \(f(t)\) is an \(O\)-unit.

In the input mode define an \(O\)-module

\[
L'=\sum_{a,b}(M^{-1})_{ab}L .
\]

Every \(X_i\) sends \(L'\) into \(L\). The blocks of \(M\) are linear combinations of the \(X_i\), so \(M(L'^{\oplus d})\subset L^{\oplus d}\). In the other direction \(M^{-1}L^{\oplus d}\subset L'^{\oplus d}\) by the definition of \(L'\). Therefore

\[
M(L'^{\oplus d})=L^{\oplus d}.
\]

In particular \(L'\) is a full lattice. If \(P,Q\) are bases of \(L,L'\), respectively, this equality of lattices gives

\[
0=\operatorname{ord}_t\det\!\big((I_d\otimes P^{-1})M(I_d\otimes Q)\big)
=d\big(\operatorname{ord}_t\det Q-\operatorname{ord}_t\det P\big),
\]

where \(\operatorname{ord}_t\det M=0\). We may choose Laurent polynomial triangular bases whose diagonal entries are pure powers of \(t\), so the equality of valuations yields \(\det P=\det Q\) exactly. The tuple

\[
Y_i(t)=P^{-1}X_i(t)Q
\]

is integral, and every blowup determinant is unchanged because the two basis determinants agree. By the determinantal spanning theorem, every endpoint invariant is unchanged. The residue tuple \(Y(0)\) over the coefficient field thus represents the desired quotient limit.

The bases can be computed by finite linear algebra. If \(L\subset t^{-B}O^n\) is the bound returned by the stable-lattice theorem, then the generators of \(L'\) can be taken to be the columns of \((\operatorname{adj} M)_{ab}P\). Multiplying all generators by the same unit \(f(t)\) does not change the lattice. These Laurent columns imply \(L'\subset t^{-C}O^n\) with \(C=B+(dn-1)c\). Also \(t^cO^{dn}\subset M^{-1}O^{dn}\subset L'^{\oplus d}\), since the entries of \(M\) have valuation at least \(-c\) and \(O^n\subset L\). It follows that \(t^cO^n\subset L'\). Rescaling to an interval between a nonnegative power of \(t\) times \(O^n\) and \(O^n\), construct the triangular basis of \(L'\) by the finite coefficient quotient algorithm for stable lattices. That algorithm uses linear equations for one leading pure power in each successive coordinate. All ranges are polynomial. The transformed matrices are Laurent polynomials by the monomial determinant of \(P\), and the computation of their degree-zero entries is exact.

For an explicit finite field, the attaining chart can be obtained over a polynomial-degree coefficient extension by the finite-field rank algorithm. One can keep the representative over the original field \(E\) by replacing each chart matrix entry over the extension by its multiplication matrix over \(E\). This restricts each convolution specialization to \(E\), multiplying both the achieved ranks and the blowup size by the same extension degree, so the new chart is again attaining and nonzero at the limit. For a number field the prescribed chart construction already uses rational chart coefficients. These constructions have polynomial bit cost in the coefficient models of the fixed-slice algorithms.

Store the single tuple \(Y(0)\). Given later blowup coefficients \(U_i\) of any common size \(e\), evaluate

\[
\det\!\left(\sum_i U_i\otimes Y_i(0)\right)
\]

directly in polynomial bit time over the coefficient field of the query. This is exactly the value of that determinant at the quotient limit. The procedure uses one fixed stored tuple for all queries. It also applies in positive characteristic, where recovering large determinants from traces by Newton identities would involve division by zero.

## 3. Full complex directional closure membership

We use a polynomial map \(g:\mathbb C^r\to K\), with fixed \(r\), whose image contains the dense Gaussian elimination cell. For \(\mathrm{SL}_m\) multiply lower triangular unipotents, torus factors and upper triangular unipotents. Replace each torus factor in a coordinate two-plane by a product of four elementary unipotents with independent scalar parameters. Indeed, if \(E_{ij}(u)=I+u e_{ij}\), then on two coordinates

\[
\operatorname{diag}(a,a^{-1})
=E_{12}(a-1)E_{21}(1)E_{12}(a^{-1}-1)E_{21}(-a).
\]

All parameters may range independently in the polynomial map. Their specializations include all required torus matrices, and every specialization belongs to the group. A fixed product of special-linear slice groups uses the product of their parametrizations. Thus \(\overline{\{\pi(g(z)X):z\in\mathbb C^r\}}=\overline{K\pi(X)}\).

### Test a finite selection of quotient coordinates

Maintain a list of explicit polynomial endpoint invariants \(f_1,\ldots,f_h\) in the form of determinant or characteristic-coefficient words. Write \(P_j(z)=f_j(g(z)X)\) and \(b_j=f_j(Y)\). Test whether \(b=(b_j)_j\) belongs to the Euclidean closure of the image of the polynomial map \(P=(P_j)_j\). This is the same as the Zariski closure, since the image is constructible over \(\mathbb C\). If it does not, the full directional answer is negative. If \(h=0\), use any constant Laurent arc in parameter space to start the procedure.

For a nonempty list, perform semialgebraic sampling in the fixed \(2r\) real and imaginary unknowns over the ordered field \(\mathbb Q(\epsilon)\), with \(\epsilon>0\) infinitesimal, for the inequality

\[
\sum_j |P_j(z)-b_j|^2<\epsilon .
\]

Solvability in the real closure of this ordered field is equivalent to the Euclidean closure condition, by real quantifier elimination. Real univariate sampling in fixed dimension decides solvability and, when feasible, gives all real and imaginary coordinates of one sample as \(G_i(\epsilon,\theta)/G_0(\epsilon,\theta)\), with a specified real root \(\theta\) of \(F(\epsilon,U)\). After clearing denominators, the \(F,G_i\) have rational coefficients and polynomial degree and height bounds. The fixed-dimensional sampling bounds apply to the ordered coefficient ring with \(\epsilon\) as an additional formal parameter. Its signs are computed by leading coefficients at zero. Equivalently one can use parameterized sampling with one free real variable \(\epsilon\) on the first sufficiently small positive sign cell. [Basu–Pollack–Roy, semialgebraic sampling and parameterized univariate representation](https://doi.org/10.1007/3-540-33099-2) · [Basu, Theorem 2.16 and §2.5](https://arxiv.org/abs/1409.1534)

The sample can be replaced by Laurent polynomial parameters with polynomial degree and coefficient bit lengths. Here are details of this conversion. Make \(F\) squarefree over \(\mathbb Q(\epsilon)\), and discard any factors shared with \(G_0\) by a gcd since the sample has nonzero denominator. Clear denominators again. For every root \(\theta\) of the remaining \(F\), the lower bound on its \(\epsilon\)-valuation is the negative of the maximum coefficient degree in \(\epsilon\). A root of smaller valuation would make the leading monomial in \(U\) uniquely smallest in valuation. The resultant with \(G_0\) is nonzero. Writing it as the leading-coefficient factor times the product of \(G_0\) over all roots gives an upper valuation bound on each such denominator. Indeed, that resultant has polynomial degree, and all other factors have polynomial lower bounds from the root bound. As a result, the coordinate ratios have polynomial lower valuation bounds. After \(\epsilon=t^e\), where \(e\) is the branch ramification index and at most \(\deg_U F\), these bounds remain polynomial in \(t\)-valuation.

Compute the singular parts of the Puiseux branches of \(F\) with Walsh's polynomial bit-time algorithm. Their ramification and distinguishing exponents, and the description of their coefficient fields, have polynomial bounds. If a rational branch description uses \(\epsilon=\gamma t^e\), extend the coefficient field by an \(e\)-th root of the nonzero algebraic constant and reparameterize. Once a singular truncation \(\theta_0(t)\) distinguishes one branch from the others, substitute \(U=\theta_0(t)+t^u Z\), with \(u\) the first integer exponent beyond the truncation, into \(F(t^e,U)\). Divide by its common lowest power of \(t\). Reduction at \(t=0\) then has a simple root in \(Z\). In the factorization by branches over Puiseux series, the chosen factor supplies one linear factor in \(Z\), and every other branch has an earlier distinguishing coefficient and supplies a nonzero constant factor. This also works when the chosen branch is already a finite Laurent polynomial. [Walsh, polynomial bit complexity of singular Puiseux parts](https://doi.org/10.1090/S0025-5718-00-01246-1)

After shifting the simple root to zero, ordinary implicit-function coefficient recursion extends this expansion to any polynomial precision in polynomial bit time. To see the bit bound, write the recursion as \(Z=-a^{-1}(H(t,Z)-aZ)\), where \(a\) is the nonzero \(Z\)-derivative at the origin. There are no terms of types \(t^0Z^0\) or \(t^0Z^1\) on the right. In the rooted-tree expansion of the coefficient of \(t^k\), every leaf and every unary node consumes a positive \(t\)-degree and there are at most \(k-1\) branching nodes. Each term uses at most \(2k\) input coefficients and there are at most exponentially many terms in \(k\) times the logarithm of the input monomial count. A common denominator for those coefficients and the field multiplication table gives polynomial bit bounds for all intermediate truncated power series. Compute the coordinate ratios by convolution and division by their denominators, whose valuations have already been bounded.

Choose a polynomial truncation precision larger than \((d-1)H+1\), where \(d=\max_j\deg P_j\) and \(H\) bounds the negative \(t\)-valuations of all coordinates. Changing one parameter by a term of that precision leaves every retained \(P_j\) unchanged modulo positive powers of \(t\), by expanding a monomial and using the lower bound \(-H\) for its other factors. A polynomial precision for \(\theta\) suffices to reach this precision for the coordinate ratios, by the valuation bounds for their polynomial numerators and denominators. One may enumerate the computed branch types instead of identifying the original real root, and check the desired Laurent regularity and constants directly after truncation. A branch satisfying the original real inequality supplies a successful truncation. The retained conditions use rational real and imaginary coefficients before adjoining \(i\), so algebraic conjugate branch descriptions and nonzero constant parameter rescalings preserve the relevant Laurent equalities. The result is an explicit Laurent polynomial vector \(\widetilde z(t)\) for which all \(P_j(\widetilde z(t))\) are regular and have constants \(b_j\). Its exponents, coefficient field degree and bit length are polynomially bounded.

### Find uniformly bounded separators

Now the tuple \(X'(t)=g(\widetilde z(t))X\) is a Laurent polynomial arc lying in the source slice orbit for nonzero \(t\). Apply the convolution test for quotient regularity. On a regular arc, construct the representative of §2 and compare its endpoint quotient with that of \(Y\). If they agree, accept and return this arc.

If the regular limit disagrees with \(Y\), test the two static representatives using the two determinant charts. A common jet bound for static representatives uses a direct sum of two coefficient matrices of side \(n\), so the chart sizes are \(O(n)\), independently of the input arc's Laurent range. If one point is zero, a small determinant suffices. Otherwise either a chart determinant differs, or a trace word from one of the static charts differs. The characteristic-zero trace length bound, together with the fixed small integral choices for the chart matrices, gives an explicit \(f\) of degree polynomial in \(n\) with uniformly polynomial coefficient construction data. Its limit along \(X'(t)\) differs from \(f(Y)\).

A pole can also be witnessed at a degree bound independent of the arc. If the convolution computation gives \(\alpha-cn<0\) in the notation of the fixed-slice proof, form

\[
X''(u)=u^{cn-\alpha}X'(u^n).
\]

For every size-\(e\) blowup, the original valuation bound is \(e(\alpha-cn)\). Replacing \(t\) by \(u^n\) multiplies this by \(n\), and multiplying the tuple by \(u^{cn-\alpha}\) adds \(en(cn-\alpha)\). Thus on \(X''\) every determinant is regular, and an attaining chart has nonzero constant. Construct its nonzero quotient representative by §2. On this static representative choose a nonzero blowup determinant \(f\) of size \(O(n)\) with fixed bounded integer chart coefficients. Since this determinant has nonzero constant on \(X''\), it has a pole on \(X'\). In particular the same uniform degree bound can be used for the negative branch.

### Polynomial termination

On either failure, add the new invariant \(f\) to the list, retaining the pair

\[
\big(f(g(z)X), f(Y)\big).
\]

This pair is linearly independent of the preceding pairs over the Gaussian rationals. Otherwise evaluation on the current Laurent arc, which has all preceding limits equal to their required values, would give a regular limit equal to \(f(Y)\) for the new coordinate. All retained pairs belong to a polynomial-dimensional space since the polynomials have uniformly polynomial degree in the fixed number of variables \(z\). Their dense coefficient bit lengths are bounded independently of the intermediate samples because witnesses use bounded integer chart matrices, and substitution uses only the original inputs and the fixed polynomial parametrization. Thus there are at most polynomially many rounds. Each projected closure test, arc construction, and endpoint calculation takes polynomial bit time. A feasible projected problem at every round without eventual acceptance would contradict the dimension bound. The output is exactly the full Zariski membership decision in \(Q\).

For the product quotient in a shared action, test each component on the sampled arc. Any failure provides a coordinate on that single factor with the same uniform bounds. The rectangular reduction preserves endpoint quotient points equivariantly. Both versions keep the parameter count fixed and obey the same termination argument.

# Which Galois actions occur on the roots of graph independence polynomials?

For a finite simple graph \(H\), let \(I_H(x)=\sum_{j\ge0}i_j(H)x^j\), where \(i_j(H)\) counts its independent sets of size \(j\). Let \(L\subset\mathbb C\) be a finite Galois extension of \(\mathbb Q\), let \(G=\mathrm{Gal}(L/\mathbb Q)\), and let \(c\in G\) be complex conjugation. A well-covered graph is one whose maximal independent sets all have the same size. A cograph is built from single vertices by disjoint unions and joins.

**Theorem.** A nonempty finite faithful \(G\)-set \(X\) is the action on the distinct roots of an independence polynomial with splitting field \(L\) if and only if \(c\) fixes a point of \(X\). When this holds, a connected well-covered cograph realizes the action with a squarefree independence polynomial of degree \(|X|\). Every such action has realizations on infinitely many pairwise nonisomorphic connected well-covered cographs.

In particular the smallest possible independence number of a nonempty graph whose independence polynomial has splitting field \(L\) is
\[
\mu_c(G)=\min\{ |X|: X\ne\varnothing,\ X\text{ a faithful }G\text{-set},\ X^c\ne\varnothing\}.
\]
For nontrivial \(G\), this is either the ordinary minimum faithful permutation degree \(\mu(G)\) or \(\mu(G)+1\). The minimum equals \(\mu(G)\) for totally real \(L\). The dependence on \(c\) is essential. A real quadratic field requires independence number two, and an imaginary quadratic field requires three.

## Necessity

Every nonempty graph has a negative real independence root. For completeness, the largest real root is monotone under passing from an induced subgraph to the whole graph. Prove the two assertions together by induction. A single vertex gives the root \(-1\). For a larger graph \(H\), choose \(v\) so that the largest real root \(\tau\) of \(I_{H-v}\) is maximal among all one-vertex deletions. By induction the largest real root of \(I_{H-N[v]}\), if that subgraph is nonempty, is at most \(\tau\). This polynomial is nonnegative at \(\tau\), since it is positive at zero. The empty subgraph contributes \(1\). Thus
\[
I_H(\tau)=I_{H-v}(\tau)+\tau I_{H-N[v]}(\tau)\le0.
\]
As \(I_H(0)=1\), a root occurs in \([\tau,0)\). The largest one is at least the largest real root for every induced subgraph by the choice of \(v\) and the induction hypothesis. The real root is fixed by \(c\). Faithfulness of the action on distinct roots follows because the roots generate the splitting field. The independence number bounds their number from above. [Brown–Dilcher–Nowakowski](https://doi.org/10.1023/A:1008705614290)

## Exact graph realization along a coefficient direction

Fix \(d\ge1\) and put
\[
v_k(x)=x^k(1+x)^{d-k}\qquad(1\le k\le d).
\]
Suppose integer polynomials \(1+A_s(x)\) have degree at most \(d\), satisfy \(A_s(0)=0\), and converge coefficientwise after scaling in the sense that \(A_s/R_s\to a\) for some real \(R_s\to\infty\). If \(a\) has strictly positive coordinates in the basis \(v_1,\dots,v_d\), then for all sufficiently large \(s\) the polynomial \(1+A_s\) is the independence polynomial of a connected well-covered cograph of independence number \(d\).

To prove this, identify integer polynomials with zero constant term of degree at most \(d\) with \(\mathbb Z^d\). The basis \(v_k\) is unimodular by triangularity. For integers \(q\ge2\) and \(0\le k\le d\), set
\[
w_{k,q}(x)=(1+q x)^k(1+x)^{d-k}-1.
\]
The polynomial \(1+w_{k,q}\) is that of \(k\) disjoint \(q\)-cliques and \(d-k\) isolated vertices. Every maximal independent set takes one vertex from each of the \(d\) cliques, including the isolated vertices counted as cliques of size one. Graph joins add the polynomials with their constant terms removed. They preserve well-coveredness and independence number within this family, and a join of two or more nonempty blocks is connected.

For \(1\le k\le d\), \(q^{-k}w_{k,q}\to v_k\) as \(q\to\infty\). Fix a sufficiently large integer \(q\) that \(w_{1,q},\dots,w_{d,q}\) are linearly independent and that \(a\) has strictly positive coordinates in this new basis. This is possible by continuity of the inverse matrix and the harmless positive column scalings. Let \(\Lambda\) be their integer span, a finite-index subgroup of \(\mathbb Z^d\). The smaller blocks \(w_{j,2}\), \(0\le j\le d\), span \(\mathbb Z^d\) over the integers, because the binomial identity
\[
\sum_{j=0}^{k}(-1)^{k-j}\binom{k}{j}w_{j,2}(x)
=x^k(1+x)^{d-k}
\]
gives every \(v_k\). The identity follows by factoring \((1+x)^{d-k}\) and expanding \(((1+2x)-(1+x))^k\), with the constant subtractions summing to zero.

In the finite quotient \(\mathbb Z^d/\Lambda\), nonnegative combinations of the \(w_{j,2}\) therefore reach every residue, since the additive inverse of each generator is a nonnegative multiple of it. For each residue choose one such polynomial \(b\). Subtract from \(A_s\) the chosen representative of its residue. The result lies in \(\Lambda\), and its coordinates in \(w_{1,q},\dots,w_{d,q}\) are integers. Divided by \(R_s\), those coordinates converge to the strictly positive coordinates of \(a\), since the representative ranges over a finite set. Thus for large \(s\) all coefficients are nonnegative integers and grow unboundedly. Joining the corresponding blocks, including those for \(b\), proves the assertion. It is an exact integer realization of every sequence approaching one of the directions in the stated open cone. [Cutler–Pebody's coefficient cones](https://arxiv.org/abs/1412.4595) · [Recent exact coefficient results for independence polynomials](https://evidencepress.org/releases/which-numbers-are-independence-roots/)

## Realizing a given root action

Write \(X=\coprod_j G/H_j\) and set \(F_j=L^{H_j}\). Choose the orbit indexed by \(j=0\) to contain a point fixed by \(c\), and choose its representative so that \(c\in H_0\). Then \(F_0\) lies in \(\mathbb R\) in the given embedding. Put \(d=|X|\).

For every other orbit choose an integral primitive element of \(F_j\). Shift it by an integer until all its conjugates have real part greater than one. By using distinct shifts for these finitely many choices, their conjugate sets can be made disjoint. A field of degree one contributes an ordinary integer.

If \([F_0:\mathbb Q]>1\), choose a Pisot unit \(u\in F_0\), meaning that \(u>1\) at the distinguished real embedding and all its other conjugates have absolute value less than one. This follows directly from Dirichlet's unit theorem. In logarithmic coordinates, weighted by one at real places and two at complex places, the unit lattice is full in the hyperplane where the sum is zero. The open cone of a positive distinguished coordinate and strictly negative other coordinates meets that lattice by approximating large multiples of a vector in the cone within a bounded fundamental parallelepiped. Squaring a unit from the cone makes its distinguished value positive. For each positive integer \(s\) use
\[
\beta_s=m+u^s
\]
with \(m>2\) an integer. For all sufficiently large \(s\), \(\beta_s\) is a primitive element of \(F_0\): were it in a proper intermediate field, the distinguished embedding restricted to that field would have at least two extensions to \(F_0\) with equal value on \(\beta_s\). Its distinguished value tends to positive infinity while all the others tend to \(m\), so this is impossible. Choose \(m\) large enough to separate those bounded conjugates from the other orbits. If \(F_0=\mathbb Q\), use \(\beta_s=m+s\) instead. [Vávra–Veneziano on Pisot unit generators](https://doi.org/10.1016/j.jsc.2017.11.005)

Now define \(P_s(x)\) as the product of \(1+\beta x\) over all those conjugates in all orbits, using \(\beta_s\) for the distinguished orbit. It is an integer polynomial with constant term one since its coefficients are rational algebraic integers. Its roots are the distinct numbers \(-1/\beta\), and the action on them is equivariantly isomorphic to \(X\) by the stabilizer of each integral primitive element. Faithfulness implies that the splitting field is exactly \(L\).

Let \(R_s\) be the distinguished value of \(\beta_s\). The remaining \(d-1\) values converge to a conjugation-invariant list \(b_i\) with real parts greater than one. Thus
\[
\frac{P_s(x)-1}{R_s}\longrightarrow a(x)=x\prod_{i=1}^{d-1}(1+b_i x).
\]
For \(z=x/(1+x)\), this direction satisfies
\[
\frac{a(x)}{(1+x)^d}=z\prod_{i=1}^{d-1}(1+(b_i-1)z).
\]
Every real \(b_i-1\) is positive. A conjugate pair gives a quadratic all three of whose coefficients are positive. The displayed polynomial therefore has strictly positive coefficients of \(z,\dots,z^d\), which are the \(v_k\)-coordinates required by the graph realization argument. This proves sufficiency with a squarefree polynomial of degree \(d\). The graph orders grow unboundedly since the coefficient of \(x\) in \(P_s\) is \(R_s+O(1)\).

## Consequences and examples

Adding a single trivial orbit to a minimum faithful action guarantees a \(c\)-fixed point, giving \(\mu(G)\le\mu_c(G)\le\mu(G)+1\) for nontrivial \(G\). For a totally real field \(c=1\). For an imaginary quadratic field the faithful action of degree two is the regular action of its group of order two. The nontrivial conjugation fixes no point, and the minimum is three.

For \(L=\mathbb Q(\sqrt2)\), the graph \(K_{2,2}\) has independence polynomial \(1+4x+2x^2\). For \(L=\mathbb Q(i)\), join a block consisting of three disjoint two-cliques to a block consisting of disjoint cliques of sizes \(3,3,8\). Its polynomial is
\[
(1+2x)^3+(1+3x)^2(1+8x)-1=(1+16x)(1+4x+5x^2).
\]
The two fields have the same abstract Galois group but different minimum independence numbers. More generally, every finite Galois extension occurs exactly as a splitting field of a connected well-covered cograph. This classifies the full action on the roots and controls the graph's independence number. The distinct inverse Galois questions for chromatic and domination polynomials have other constraints. [Cameron–Morgan](https://doi.org/10.1112/S1461157012001052) · [Cosme-Álvarez–Zenteno](https://arxiv.org/abs/2611.37797)

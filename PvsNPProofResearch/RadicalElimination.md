# Radical elimination for quadratic systems

Let \(q_1,\ldots,q_m\) be explicitly given polynomials of total degree at most two in \(n\) variables over a fixed finite field \(F\). Let \(B_i\) be their polar forms, namely
\[
B_i(u,v)=q_i(u+v)-q_i(u)-q_i(v)+q_i(0).
\]
Define \(R=\operatorname{rank}_{F(t_1,\ldots,t_m)}\sum_i t_i B_i\), with the tensors written as matrices. If the list is empty the pencil is zero.

**Theorem 1.** Deterministic polynomial-time preprocessing finds a subspace \(W\) on which every \(B_i\) vanishes. Its codimension \(k\) satisfies \(k\le R\) and \(k\le 2b\), where \(b\) is the smallest codimension of a simultaneous isotropic subspace. In fact \(R/2\le b\le k\le R\). The algorithm uses only linear algebra over \(F\) and requires no rank computation over a rational function field.

Over this subspace each coset has an affine linear description of its roots over the prime field, using the fixed field coordinates. Consequently \(q_1=\cdots=q_m=0\) can be decided in \(|F|^k\operatorname{poly}(\text{input size})\) bit time, with exact counting and a witness. The algorithm can output the entire solution set as a disjoint union of at most \(|F|^k\) prime-field affine subspaces. Over \(\mathbb F_2\), if the system has no solution, it also constructs a reusable algebraic refutation of degree at most \(k+2\) and circuit size at most \(2^k\operatorname{poly}(\text{input size})\).

## Extracting the radical over the ground field

Start on the entire coordinate space \(V\). Whenever a basis form restricts nontrivially to the current space, take the radical of that restriction and restrict every form again. If all restrictions vanish, stop. Each step is exact elimination of an ordinary matrix on the current basis. The polar forms are symmetric, including in characteristic two, so their row and column radicals agree. No choice of a generic ground-field combination is needed.

Here is the rank decrease controlling the process. Assume the current symbolic pencil has rank \(R'\), and choose a nonzero ground-field form \(A\) of rank \(r\) from its linear span. Write the space as \(U\oplus K\) with \(K\) the radical of \(A\) and \(U\) any complement. In these coordinates \(A\) has an invertible \(r\)-by-\(r\) upper block \(J\) and all other blocks zero. Write the generic pencil \(D(t)\) in the same decomposition. Over \(F(t_1,\ldots,t_m)(s)\), the matrix \(A+sD(t)\) still has rank at most \(R'\): every larger minor is the substitution of a zero polynomial minor of the generic pencil. Its upper block \(J+sD_{UU}\) is invertible and regular at \(s=0\). Block Gaussian elimination gives
\[
\operatorname{rank}(A+sD)
=r+\operatorname{rank}\left(sD_{KK}-s^2D_{KU}(J+sD_{UU})^{-1}D_{UK}\right).
\]
Divide the second matrix by \(s\). It is regular at zero and specializes to \(D_{KK}(t)\), so each minor that is nonzero after specialization was nonzero over the function field. Thus the rank of the pencil restricted to \(K\) is at most \(R'-r\). Summing the successive dimension drops proves \(k\le R\).

For the other bound, in a basis whose last vectors span any simultaneous isotropic subspace of codimension \(b\), the bottom-right block of the pencil is zero. Its first \(b\) columns span a space of dimension at most \(b\), and the remaining columns all have zeros after the first \(b\) entries, so its rank is at most \(2b\). This also proves that any returned \(k\) is at least \(R/2\).

The argument uses the bounded-rank extraction principle. Its Laurent-parameter form works over every field because the rank parameter concerns a symbolic pencil. The iterative algorithm avoids asking whether a specific linear combination over a small ground field attains the symbolic rank. [De Seguins Pazzis, Extraction Lemma 2.1](https://arxiv.org/pdf/1507.05375#page=12) · [Qiao, simultaneous isotropic subspaces](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ITCS.2020.8)

## Solving and certifying the cosets

Choose a linear complement of \(W\) over \(F\) and enumerate its \(|F|^k\) vectors \(a\). On \(a+W\) the degree-two part in the \(W\) coordinates has zero polar form. In odd characteristic, that homogeneous quadratic part vanishes because its value at \(w\) is half its polar value at \((w,w)\). In characteristic two, it consists only of squares of individual coordinates. Squaring is linear over the prime field, so the entire restriction is affine prime-field linear. Solve each linear system by elimination over that field. The dimension of the kernel gives the count on that coset, and a particular solution gives a witness. Cosets are disjoint, so the counts add. At every step all bases, affine systems and counts can be constructed with a number of bit operations polynomial in the explicit input and the number of enumerated cosets.

For the refutation claim work over \(F=\mathbb F_2\) and use linear coordinates \(y\in F^k\) on the complement and \(z\) on \(W\). Reduce each transformed polynomial to its multilinear representative. In particular \(q_i(a,z)\) is affine for any \(a\in F^k\). If all cosets are inconsistent, Gaussian elimination gives coefficients \(\lambda_{a,i}\in F\) with
\[
 \sum_i\lambda_{a,i}q_i(a,z)=1
\]
as a polynomial identity. Vary one \(y\)-coordinate at a time to write
\[
 \sum_i\lambda_{a,i}q_i(y,z)-1
 = \sum_{h=1}^k(y_h+a_h)G_{a,h}(y,z)
\]
with each \(G_{a,h}\) of degree at most one. Define \(I_a(y)=\prod_h(1+y_h+a_h)\), and \(I_{a,-h}\) by omitting factor \(h\). Over the formal polynomial ring,
\[
(y_h+a_h) I_a=(y_h^2+y_h)I_{a,-h},\qquad \sum_{a\in F^k}I_a=1.
\]
Multiply the coset identity by \(I_a\) and sum over \(a\) to get
\[
1=\sum_i q_i\sum_a\lambda_{a,i}I_a
   +\sum_{h=1}^k(y_h^2+y_h)\sum_a I_{a,-h}G_{a,h}.
\]
This is a Nullstellensatz refutation. Its multipliers have polynomial-size circuits per assignment \(a\), and its degree is at most \(k+2\). Undoing the linear change of coordinates preserves these two bounds because every square reduction and every Boolean axiom in the new coordinates is a linear combination of the original Boolean axioms. A verifier can check the basis split, the affine Gaussian contradictions, and every \(G_{a,h}\) identity by polynomial-time coefficient arithmetic per coset. It can then accept the whole transcript by the two displayed identities, without a general circuit identity test. This provides a specific short proof whenever the input is unsatisfiable and \(k\) is small.

In the adapted coordinates there is also an expanded Nullstellensatz refutation and a Polynomial Calculus refutation with total monomial size \(3^k\operatorname{poly}(\text{input size})\) and degree at most \(k+2\). Indeed \(I_a\) has at most \(2^{k-|a|_1}\) monomials, because its factor for \(a_h=1\) is \(y_h\). Each \(I_{a,-h}G_{a,h}\) has at most \((n+1)2^{k-|a|_1}\) monomials. Summing over \(a\) uses \(\sum_a2^{k-|a|_1}=3^k\). In Polynomial Calculus, first derive \(\sum_i\lambda_{a,i}q_i\) for each \(a\) by linear combination. Build each required monomial multiple of this polynomial and of the Boolean axioms by repeated variable multiplication, then add them with a balanced sum tree to derive \(I_a\). This takes at most a logarithmic factor in the number of terms over the total sizes of the summands. A second balanced tree adds the \(I_a\) to derive \(1\). Each variable multiplication respects the stated degree bound.

The same Polynomial Calculus bound holds for the original formulas when linear extension axioms are allowed. Introduce new coordinates \(v=Tx\) and derive \(x=T^{-1}v\) by linear combinations of the extension axioms. A telescoping substitution expresses \(q_i(x)+q_i(T^{-1}v)\) as a sum of inverse extension axioms multiplied by affine linear forms. Each product is a linear combination of variable multiples of the corresponding axiom and the axiom itself. Boolean axioms in \(v\) follow by adding and squaring each linear extension equation and using \(x_j^2+x_j=0\). All these Polynomial Calculus steps have degree at most two and polynomial total monomial size. Multilinearize the transformed equations by adding the derived Boolean axioms and apply the adapted-coordinate derivation.


## Exact structural rank for private-variable 3-CNF equations

Take a 3-CNF in which literals of each clause involve distinct variables. For each clause \(\ell_1\lor\ell_2\lor\ell_3\) use a fresh \(u\), writing the literals as affine functions taking value one when true, and impose
\[
u+(1+\ell_1)(1+\ell_2)=0,\qquad u(1+\ell_3)=0.
\]
The extension is unique for each satisfying assignment. Let \(S\) be the set of input variable indices used as third literals. Let \(G\) join the first two variable indices from each clause. Parallel edges are merged. Then the pencil of the quadratic encoding has exact rank
\[
 R=2\bigl(|S|+\nu(G-S)\bigr),
\]
where \(\nu\) is the maximum matching number of the indicated induced graph.

Indeed the pencil is a block matrix \(\bigl[\begin{smallmatrix}C&D\\D^\top&0\end{smallmatrix}\bigr]\). Each \(u\)-column of \(D\) is a nonzero independent indeterminate in the row for its third-literal variable. Thus the image of \(D\) is exactly the coordinate span on \(S\). Change the basis on the auxiliary variables over the rational function field so that \(D\) has an identity block pairing \(S\) with \(|S|\) auxiliary directions, and all its other columns are zero. The remaining auxiliaries are in the kernel. The paired block \(\bigl[\begin{smallmatrix}C_{SS}&I\\I&0\end{smallmatrix}\bigr]\) is invertible, and the upper-left block of its inverse is zero. The input coordinates outside \(S\) couple only to that upper half. Their Schur complement is therefore \(C\) restricted to the outside coordinates, giving the \(2|S|\) term.

The latter restriction is the generic alternating graph matrix of \(G-S\). If parallel input edges were merged, their coefficient is a sum of independent indeterminates, and coefficients for different edges remain algebraically independent because the summands are disjoint. The polynomial Pfaffian of each principal even minor has a distinct monomial for each perfect matching. Thus the principal minor is nonsingular exactly when its vertex set has a perfect matching. The largest nonsingular principal submatrix realizes the rank of an alternating matrix, by successive nondegenerate pair pivots. This proves the formula in characteristic two as well. [Tutte's matrix method and symbolic rank](https://doi.org/10.1016/j.laa.2017.04.016)

### A rank-preserving elimination to width-four SAT

Given the 3-CNF and the choice of private-variable encoding, one can eliminate input variables to an equisatisfiable 4-CNF on at most (R) variables, with deterministic polynomial-time witness lifting. To do this, let (C) consist of (S) and the endpoints of a maximal matching of (G-S), found greedily. The endpoints cover (G-S), and (|C|le |S|+2
u(G-S)le R). Each clause has its third variable in (S) and at least one of its first two variables in (C), so at most one literal is outside (C).

Retain all clauses on (C). For an outside variable (x), write its positive clauses as (xlor A_i) and its negative clauses as (
eg xlor B_j), where (A_i,B_j) are disjunctions of two literals on (C). Add (A_ilor B_j) for every positive-negative pair, and eliminate all original clauses containing (x). This constructs at most a quadratic number of new clauses. Any satisfying assignment before elimination satisfies every new clause. Conversely, once the (C)-variables are fixed, the new clauses ensure that no outside variable is simultaneously forced to both values. Choose any compatible bits and then evaluate the private quadratic auxiliary variables. This proves the reduction.

Thus any fixed-width subexponential SAT theorem gives (2^{o(R)}operatorname{poly}(	ext{size})) decision and search on this private-variable family, including systems where many input variables were eliminated. The October 25 OpenAI preprint states such an algorithm for every fixed width, including width four. Applying its theorem to the new instance yields the stated transfer, and successive prefix pinning recovers a witness on (C) within polynomially many calls. The bound (2^{o(R)}) is subexponential in (R). [The Exponential Time Hypothesis is False, Theorem 1.1](https://github.com/openai/math/blob/main/preprints/The-Exponential-Time-Hypothesis-is-False-October-25-2026/paper.pdf)

The radical method gives, for example, polynomial decision, search and counting on any uniformly quadratized class with \(R=O(\log \text{size})\). The rank formula identifies where the private-variable encoding has this property without solving a symbolic pencil. On coordinate-edge systems \(x_i x_j=0\) the preprocessing specializes to selecting a maximal matching and removing its endpoints. The simultaneous-isotropic codimension equals minimum vertex-cover size in that case. To see this, put a basis of an isotropic subspace in reduced column echelon form. Every pair of pivot coordinates projects surjectively if these are distinct pivot positions, so no two pivots are adjacent. Conversely an independent set gives a coordinate isotropic subspace. This also exhibits the usual factor-two approximation as a special case of the rank argument.

## Precise routes toward the root

The algorithm yields a decision result even when a suitable rank bound holds only on **unsatisfiable** inputs. Precisely, assume a polynomial-time reduction sends an arbitrary input CNF \(\phi\) to a Boolean quadratic system equisatisfiable with \(\phi\), with a logarithmic bound on the generic polar rank only when \(\phi\) is unsatisfiable. Compute the radical codimension \(k\). If it exceeds that explicit logarithmic bound, the input is satisfiable. Otherwise run the exact coset algorithm. Repeating this decision procedure after assigning successive input variables recovers an original SAT witness by self-reduction. Thus such a compiler would imply \(P=NP\). The one-sided hypothesis avoids any restriction on the number or geometry of witnesses of positive inputs. The proof supplies no such compiler for all CNFs.

A concrete open direction is to design one such compiler by extending a clause system with polynomially many verifiable local identities, so affine substitutions reveal small codimension on the negative instances. A proposed compiler must control the resulting generic polar pencil on every negative instance and must preserve satisfiability on both sides. Adding equations that contain nonlinear consequences without explaining how those equations are constructed is insufficient. A second exact question is whether changing the elementary radical-selection rule can guarantee \(k\le (3/2)b\) for any nontrivial syntactically recognizable non-graph family of quadratic pencils. The known graph subclass reduces this to better vertex-cover approximation there, so such a family must supply additional structure. These are research questions about specified interfaces. They do not assert the polynomial-time root result.

The results here are written proofs. Numerical generic ranks from random evaluations are only lower estimates. The algorithm, its certificate, and the exact structural rank formula do not use them.

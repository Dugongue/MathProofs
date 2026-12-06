# How many colors force an integral multiplicity?

A collision identity models what happens when two colors are put at the same point. In the connected-sum paper it forces a one-color reading to be the empirical average of exactly \(d\) labels, where \(d\) counts the components of a diagonalizable group. For a donor with at least two labels, the number of colors required by those identities is exactly \(d+3\) when the group has positive dimension, and exactly \(d+1\) when it is finite. Every allowed multiplicity vector occurs. Both lower bounds hold already with two labels.

## Statement

Let \(K\) be an algebraically closed field of characteristic zero. Let \(U\) be a diagonalizable algebraic group with finitely generated character group, let \(C=\pi_0(U)\), and write \(d=|C|\). Let \(D\) be a nonempty finite set and \(A=K^D\). A system through arity \(N\) consists of multilinear maps \(F_n:A^n\to K[U^n]\) for \(0\le n\le N\), satisfying the following identities.

1. \(F_0=1\). Permuting colors and inputs together preserves the value.
2. Setting two color variables equal merges their inputs by pointwise multiplication in \(A\).
3. A unit input deletes its color variable.
4. If \(\operatorname{ct}\) takes the coefficient of the trivial character, then
   \[
   \operatorname{ct}F_n(f_1,\ldots,f_n)=\prod_i m(f_i),
   \qquad m(f)=\operatorname{ct} F_1(f).
   \]

**Sharp arity theorem.** At the threshold above, \(m(f)=d^{-1}\sum_{a\in D}j_a f(a)\) for nonnegative integers \(j_a\) of sum \(d\). Every such \(m\) occurs in a system of all arities. One arity below the threshold, for a prescribed \(p\in K\), there is a system on \(D=\{0,1\}\) with \(m(1_{\{1\}})=p\). For any fixed \(D\) with at least two elements, restriction of inputs to two chosen labels gives the same counterexamples. For a singleton \(D\), unitality already fixes \(m\) in arity one. The counterexamples can be chosen invariant under common translation of all color variables in \(U\), so all their Fourier terms have total charge zero.

The \(d+3\) sufficiency bound and its differential argument come from the lemma “Finite multiplicities from collisions.” The explicit counterexamples below determine the optimal threshold for its axioms. [Connected-sum manuscript, separation section](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/The-connected-sum-monoid-of-smooth-homotopy-four-spheres-December-4-2026/build/M-sep.tex)

## Why the threshold suffices

For a torus component, fix all variables except one in \(F_n\). Put an indicator \(e\) at that position and write \(H_j\) for the reading obtained by replacing the position by \(j\) copies of \(e\). At coinciding arguments, \(H_3(s,s,t)=H_2(s,t)\) and \(H_2(t,t)=H_1(t)\). At the full diagonal, differentiating the first identity in \(t\) identifies the last partials of \(H_3\) and \(H_2\). Symmetry identifies all partials within either function there. Hence \(dH_1=2\eta=3\eta\), so \(dH_1=0\). In characteristic zero a Laurent polynomial with zero differential is constant on a torus. Indicators span \(A\), so through arity \(N-2\) the readings depend only on the components. For finite \(U\) this holds in every available arity.

It now suffices to have component readings through arity \(d+1\). For any indicator \(e\) introduce commuting Boolean variables \(E_g\) for \(g\in C\). Define a linear functional \(L\) on the squarefree monomial basis of their function algebra by assigning \(\prod_{g\in S}E_g\) the reading of \(e\) on the distinct components of \(S\). Set \(L(1)=1\). The collision identity gives the same formula with repeated labels. For \(B=d^{-1}\sum_g E_g\), averaging over components and using the constant-coefficient identity yields \(L(B^n)=m(e)^n\) through \(n=d+1\). Pointwise \(\prod_{j=0}^d(B-j/d)=0\). Applying \(L\) forces \(m(e)\) to be one of these roots. Using singleton indicators and \(m(1)=1\) proves the assertion for every \(f\).

Conversely choose a labeling \(a:C\to D\) having the prescribed multiplicities. At component tuple \((g_i)\), use the average over \(h\in C\) of \(\prod_i f_i(a(hg_i))\). Each translated labeling respects collisions, deletions and permutations. Independent uniform \(g_i\) give the prescribed product of means for each \(h\). The extra average gives common-translation invariance in all arities.

## Counterexamples up to \(d\) colors

Set \(e=1_{\{1\}}\) and \(z=dp\). Write \((x)_s=x(x-1)\cdots(x-s+1)\), with \((x)_0=1\). On a tuple of \(n\) colors whose components use \(s\) distinct labels, set
\[
 B_n=\frac{(z)_s}{(d)_s}.
\]
This defines a baseline in every arity, invariant under permutations and common translation. Duplicating a point leaves its value unchanged. Its mean for \(n\le d\) is
\[
 d^{-n}\sum_{s=0}^n {n\brace s}(d)_s\,\frac{(z)_s}{(d)_s}
   =d^{-n}z^n=p^n .
\]
Here \({n\brace s}\) counts partitions into \(s\) nonempty blocks. This supplies all-e readings \(G_n=B_n\) through \(d\), for finite or infinite \(U\).

For each of the constructions, extend the all-e values \(G_n\) to arbitrary inputs by multilinearity in the basis \(1,e\). On a basis tuple delete all unit positions and use \(G\) on the rest. The four collision checks on basis pairs use \(1^2=1\), \(e1=1e=e\), and \(e^2=e\). Thus it suffices that \(G_0=1\), that duplicating an argument reduces to the preceding \(G\), and that the means are \(p^n\). This proves finite-group sharpness. For the trivial group (\(d=1\)), arity one only asks for a unital linear functional, so \(m(e)\) can be any \(p\). In arity two both points coincide, so the product-mean and collision identities give \(p^2=m(e^2)=p\). Both resulting values occur in every arity.

## Two further colors on a torus

If \(\dim U>0\), choose a splitting and project onto \(C\times\mathbb G_m\) by retaining one torus coordinate. Pullback preserves constants of Fourier expansions. Write \(g_i\in C\) and \(u_i\in\mathbb G_m\) for the two coordinates. Choose the symmetric regular function
\[
 h(u,v)=4-(u/v+v/u)^2 .
\]
It vanishes at \(u=v\), is invariant under common scaling, and has positive mean on the unit circles. On each component tuple use the following corrections. Distinct component tuples are open and closed, so these formulas define regular functions.

* In arity \(d+1\), set \(H=0\) unless every component occurs. If every component occurs, exactly one occurs twice, at \(i,j\). Put \(H=h(u_i,u_j)\).
* In arity \(d+2\), set \(J=V=0\) unless every component occurs. If one occurs three times at \(i,j,k\), put
  \[
  J=(h_{ij}+h_{ik}+h_{jk})/2,\qquad V=h_{ij}h_{ik}h_{jk},
  \quad h_{ij}=h(u_i,u_j).
  \]
  In the other full-support case, there are two doubletons with pairs \(i,j\) and \(k,l\). Put \(J=h_{ij}+h_{kl}\) and \(V=0\).

Restricting \(H\) to a collision gives zero. Restricting \(J\) gives the preceding \(H\). In a triple, two of the surviving terms agree. In a pair of doubletons, only the unmerged pair contributes. Restricting \(V\) always gives zero. In cases missing a component, merging equal points preserves the set of components. These exhaust the collision checks, including \(d=1\), where only the triple case occurs in arity three.

Write \(\langle\cdot\rangle\) for the constant coefficient, equivalently the component average of Laurent constant coefficients. Both \(\langle H\rangle\) and \(\langle V\rangle\) are nonzero rational numbers. Indeed on complex unit circles \(h(e^{i\alpha},e^{i\beta})=4\sin^2(\alpha-\beta)\); the relevant integrands are nonnegative everywhere and strictly positive on open subsets of the doubleton or triple components. One may also compute the coefficients over \(\mathbb Q\). On a doubleton the mean is \(2\). On a triple the mean of the product is \(6\): expand each factor as \(2-(u_i/u_j)^2-(u_i/u_j)^{-2}\). The three constant terms contribute \(8\), and the two directed cycles contribute \(-1\) each. No other exponent tuple sums to zero in every variable. Counting labeled tuples gives
\[
  \langle H\rangle=\frac{d(d+1)!}{d^{d+1}},\qquad
  \langle V\rangle=\frac{d(d+2)!}{d^{d+2}} .
\]
Both rational numbers remain nonzero in every characteristic-zero field.

Set
\[
 a=\frac{p^{d+1}-\langle B_{d+1}\rangle}{\langle H\rangle},
 \qquad
 b=\frac{p^{d+2}-\langle B_{d+2}+aJ\rangle}{\langle V\rangle}.
\]
Take \(G_{d+1}=B_{d+1}+aH\) and \(G_{d+2}=B_{d+2}+aJ+bV\), retaining the earlier \(G_n\). The restriction calculations give every collision, and the definitions give the exact product moments. Every expression is invariant under common translation. Choosing \(p=1/(d+1)\) gives an indicator reading outside the claimed grid at every \(d\). This proves sharpness.

## The cyclic-knot detector and realizable readings

For the knotting manuscript’s specific smooth 2-knot, let \(Y_n\) be the cyclic \(n\)-cover of its surgery manifold. In “Evaluation on the marked tori,” a \(\mathbb C\)-linear detector with values in a field extension of \(\mathbb C\) sends the configuration of \(m_i\) parallel pairs on each lifted marked torus to \(\prod_i q(u_i)^{m_i}\) for independent transcendentals \(u_i\), where \(q(u)=(u+u^{-1})^2\). Thus every polynomial with complex coefficients in the \(q(u_i)\) is the reading of an explicit linear combination of such configurations, and coefficients of that polynomial are unique. [Knotting manuscript, detector theorem](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/A-smoothly-knotted-two-sphere-with-infinite-cyclic-knot-group-December-4-2026/build/K-introduction.tex)

Replacing \(h(u,v)\) throughout by \((q(u)-q(v))^2\) preserves the diagonal, symmetry and positive-mean checks. Consequently, on taking \(K=\mathbb C\), every componentwise reading in this second optimal counterexample is a polynomial in precisely the separate squared traces detected in \(Y_n\). The abstract sharp arity theorem holds over all algebraically closed characteristic-zero fields. The geometric span realization here uses the complex-coefficient detector and takes place separately at each arity and component tuple. The common-translation assertion belongs to the first kernel, while the second is invariant under inversion in each separate variable. Neither construction identifies the whole system with the connected-sum paper’s geometric donor-to-recipient maps.

## Least degree of a correction at a single arity

Fix all lower arities in the squared-trace model and write \(x_i=q(u_i)\). A correction \(P\) to the all-\(e\) reading at arity \(n\) preserves the prescribed collision values exactly when its restriction to every admissible collision is zero. On each ordered tuple of components, take \(P\) polynomial in \(x_1,\ldots,x_n\), with the simultaneous permutation symmetry of the readings. Its degree is the largest total polynomial degree among the nonzero component restrictions. The constant-coefficient condition is imposed after choosing a correction, by scaling its mean to fill the remaining discrepancy.

**Proposition.** Write \(n=ad+r\) with \(0\le r<d\). The minimum degree of a nonzero correction with zero collision restrictions is
\[
 D(n,d)=d\,a(a-1)+2ra .
\]
A correction of this degree can be taken homogeneous on every nonzero component restriction, with strictly positive mean on complex unit circles. This degree concerns the added term at a fixed arity. The earlier readings and the full system can have their own degrees.

**Proof.** Fix a tuple with occupancy sizes \(s_1,\ldots,s_d\), including empty blocks. The polynomial \(P\) is symmetric within each block. For \(i,j\) in the same block, the collision \(u_i=u_j\) implies \(P=0\) on \(x_i=x_j\). Indeed \(q\colon \mathbb G_m\to\mathbb A^1\) is surjective over an algebraically closed field of characteristic zero, and all other coordinates may be chosen independently. Thus \(x_i-x_j\) divides \(P\). Dividing by this difference gives a polynomial antisymmetric under the transposition \(i,j\), so that polynomial also vanishes on \(x_i=x_j\). Each difference therefore divides \(P\) twice. The differences for distinct unordered pairs are nonassociate primes in the polynomial ring. Their joint contribution forces degree at least \(\sum_j s_j(s_j-1)\) on this tuple.

For fixed occupancies the collision kernel in the blockwise symmetric polynomial ring is the principal ideal generated by this product of squared Vandermondes. Its Hilbert series in total squared-trace degree is
\[
 z^{\sum_i s_i(s_i-1)}\prod_{i=1}^d\prod_{j=1}^{s_i}(1-z^j)^{-1}.
\]
Indeed the quotient after division by the generator remains symmetric within each block, whose elementary symmetric generators have degrees \(1,\ldots,s_i\). This series counts the local collision kernel before any additional translation, deletion or mean constraints.

Moving one index from a block of size \(s\) to one of size \(t\) decreases this sum by \(2(s-t-1)>0\) if \(s\ge t+2\). The minimum therefore occurs at the balanced occupancies, with \(r\) blocks of size \(a+1\) and the others of size \(a\), giving the formula above. On every balanced tuple take
\[
 P=\prod_{\text{blocks }B}\ \prod_{\{i,j\}\subset B,\ i<j}(x_i-x_j)^2 ,
\]
and take zero on all other tuples. This is permutation-equivariant and vanishes on every collision. The unit-circle values \(x_i=4\cos^2\theta_i\) are real, and on an open subset they are distinct inside each block. The integrand is nonnegative with positive mean. Its mean is rational by Laurent coefficient extraction and hence nonzero in every characteristic-zero field. ∎

For \(n=d+2\) and \(d\ge2\), a balanced tuple has two doubletons and all other blocks singleton. In the second kernel construction one can therefore replace \(V\) by the product of the squared differences on those two doubletons, extended by zero on the other tuples. It has degree four, zero collision restrictions and nonzero mean, so the same formula for \(b\) enforces the top moment. When \(d=1\), the balanced block is a triple and the squared Vandermonde has degree six. The first, common-translation-invariant kernel uses relative torus variables and is outside this separate-squared-trace polynomial model.

The falling-factorial moments are familiar from symmetric knapsack arguments. Here the two additional arities come from the triple and doubleton collision corrections. This is a written proof of the optimal arity for the abstract identities. The knotting manuscript supplies the spaces realizing the second kernel’s individual readings. [Grigoriev’s knapsack paper](https://logic.pdmi.ras.ru/~grigorev/pub/square_knapsack_journal.pdf)

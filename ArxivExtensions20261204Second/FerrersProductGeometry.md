# Geometric rank and point counts for iterated Ferrers multiplication

Let \(k\ge2\), let \(V_i=F^{n_i}\) for \(0\le i\le k\), and use ordered coordinate flags \(F_i(j)\subseteq V_i\), where \(F_i(j)\) is spanned by the first \(j\) basis vectors. For each factor \(i\), prescribe a nondecreasing list
\[
 0\le a_{i,1}\le\cdots\le a_{i,n_i}\le n_{i-1}.
\]
Let \(M_i\subseteq\operatorname{Hom}(V_i,V_{i-1})\) be the matrix space in which column \(j\) lies in \(F_{i-1}(a_{i,j})\). The lists can vary independently among factors. Write \(D=\sum_{i,j}a_{i,j}\) for the total input dimension, and let
\[
 Z=\{(X_1,\ldots,X_k)\in M_1\times\cdots\times M_k:X_1\cdots X_k=0\}.
\]
The associated tensor \(T\) represents the contraction \((X_1,\ldots,X_k,\ell)\mapsto \ell(X_1\cdots X_k)\), with \(\ell\in\operatorname{Hom}(V_k,V_0)^*\). We use geometric rank for the specified output leg, so \(\mathrm{GR}(T)=D-\dim_{\overline F} Z_{\overline F}\).

**Theorem.** The following profile rule gives the class of \(Z\) in the Grothendieck ring of varieties over \(F\), its geometric rank, its exact point counts over all finite fields, and its top-dimensional geometric components. Each top-dimensional geometric component is rational and is defined over \(F\).

For \(0\le i\le k\) let \(r_i\) be a list of prefix ranks with \(r_i(0)=0\) and increments in \(\{0,1\}\), except that \(r_0(j)=j\) is fixed, and require \(r_k(j)=0\) for all \(j\). At position \(i,j\) put
\[
 a=a_{i,j},\qquad b=r_{i-1}(a),\qquad s=r_i(j-1),\qquad \delta=r_i(j)-s.
\]
Discard a list tuple if \(s>b\), or if \(s=b\) and \(\delta=1\). For each tuple that remains, assign it the polynomial
\[
 f_{\boldsymbol r}(z)=\prod_{i,j}
  \begin{cases}
   z^{a-b+s}, &\delta=0,\\
   z^a-z^{a-b+s}, &\delta=1.
  \end{cases}                                                   \tag{1}
\]
Define \(P(z)=\sum_{\boldsymbol r}f_{\boldsymbol r}(z)\). Then
\[
 [Z]=P(\mathbb L),\qquad |Z(\mathbb F_q)|=P(q),\qquad
 \mathrm{GR}(T)=D-\deg P,                                       \tag{2}
\]
where \(\mathbb L\) is the affine-line class. The top components are exactly the closures of the profile strata attaining \(\deg P\). In particular their number is the leading coefficient of \(P\). The analytic rank over \(\mathbb F_q\) is exactly \(D-\log_q P(q)\).

Chang, Gesmundo and Zuiddam compute the geometric rank for unrestricted rectangular products and for the usual square upper triangular algebra. The profile rule covers both, allows arbitrary distinct nested column supports, and also gives the arithmetic counts and largest components. Numpaque-Roa uses related flag-rank strata in motivic calculations for quiver flag varieties. Here the flags prescribe the sparsity of the individual matrix factors, and the profiles used for the recurrence are those of their successive products. [Chang–Gesmundo–Zuiddam, Sections 4–5](https://arxiv.org/html/2604.19872v1) · [Numpaque-Roa, Section 5 and the appendix](https://arxiv.org/html/2607.17891v1)

## Strata and the transition

Put \(Y_0=1_{V_0}\) and \(Y_i=X_1\cdots X_i\), so \(Y_i:V_i\to V_0\). The profile of a point consists of
\[
 r_i(j)=\dim Y_i(F_i(j)).
\]
These are rank conditions on matrices with polynomial entries, and specifying all of them gives a locally closed subset by the rank-minor tests. The zero product condition is exactly the final zero profile.

Fix an admissible profile tuple, and build its stratum by choosing columns in factor order and from first to last within each factor. At step \(i,j\) the earlier factors and the earlier columns of \(X_i\) are fixed. The allowable column belongs to \(F_{i-1}(a)\), and its image under \(Y_{i-1}\) belongs to a space of dimension \(b\). The earlier columns of \(Y_i\) span a subspace \(U\) of dimension \(s\) in that image space, because their supports are contained in \(F_{i-1}(a)\). The preimage of \(U\) in \(F_{i-1}(a)\) has dimension \(a-b+s\). A step with \(\delta=0\) chooses a column in this preimage. A step with \(\delta=1\) chooses a column in its complement. The complement is nonempty exactly when \(s<b\). The rule enforces \(s\le b\) at every step, including when the preceding factor has rank zero on an allowed prefix.

In families over the earlier choices, the image of \(Y_{i-1}|_{F_{i-1}(a)}\) and the span of the preceding columns are subbundles of the constant bundle \(V_0\). Their ranks are constant on the stratum. To see the subbundle assertion directly, invert a maximal minor of the corresponding matrix, use it to select independent columns, and express every other column as their regular linear combination on that open set. The same argument for the map into the quotient by \(U\) gives a preimage subbundle of rank \(a-b+s\). An open cover trivializing this subbundle and a complement identifies the column choice with an affine space, or with an affine space minus a fixed linear subspace, times the base open set.

Starting from a point, this proves that every admissible tuple gives a nonempty smooth geometrically irreducible stratum. At every step there is a Zariski locally trivial fibration with a rational irreducible fiber, and it is trivial on a nonempty open subset of the base. Induction gives rationality over \(F\), as well as the fiber dimension and Grothendieck class in (1). The same step directly gives the number of choices over a finite field, including cases with \(a=0\) or equal consecutive heights. Summing over the profile strata proves the class and point-count identities.

Each factor in (1) is monic of degree equal to the fiber dimension, since at an admissible rising step \(a-b+s<a\). Thus \(\deg P\) is the maximum stratum dimension and its leading coefficient counts the strata of that dimension. Every such stratum has a closure that is a geometrically irreducible component of maximum dimension. Two distinct strata cannot have the same closure of maximum dimension, since each would contain a nonempty open subset of that irreducible closure and the strata are disjoint. Conversely, take the generic point of any maximal-dimensional geometric component. It lies in one of the finitely many profile strata; that stratum must have the component's dimension and must be dense in it. All of the strata and their closures are defined by the profile data over \(F\). For analytic rank, the average of any nontrivial additive character of \(\ell(Y_k)\) over uniform \(\ell\) is \(1\) if \(Y_k=0\) and \(0\) otherwise. The full bias is therefore \(P(q)/q^D\). This proves (2) and the component and analytic-rank claims.

## Grouping columns of the same height

The profile recurrence can avoid listing all column-by-column rank changes when there are few relevant flag levels. In factor \(i\), cut its columns into blocks of constant height, further cutting at every column index of the form \(a_{i+1,j}\) when \(i<k\). Keep only ranks at block ends, including the initial rank zero. All ranks inspected by the next factor are then available.

Consider a block of \(w\) columns of height \(a\), with \(b=r_{i-1}(a)\) and starting rank \(s\). Put \(e=b-s\), the dimension of the allowable image modulo the preceding columns' span. For an increase of \(\eta\) by the end of the block, the \(w\) columns in this quotient form a map \(F^w\to F^e\) of rank \(\eta\). Every such map lifts to the original \(w\) columns with a space of choices of dimension \(w(a-e)\). Hence the block class is
\[
 \mathbb L^{w(a-e)}
 [\mathrm{Gr}(\eta,e)]\prod_{j=0}^{\eta-1}(\mathbb L^w-\mathbb L^j)
 \qquad (0\le \eta\le \min(e,w)).
\]
Indeed, first choose the \(\eta\)-dimensional image in the quotient, then a surjection onto it. Over the standard Grassmannian charts the latter is a full-row-rank matrix, with successive rows chosen outside their predecessors' span. Over the earlier choices the quotient and lift spaces are vector bundles by the same rank-minor argument as above. This proves the grouped recurrence for the class, and the same construction gives the point counts by replacing \(\mathbb L\) by \(q\). Replacing the block class by its degree \(w(a-e)+\eta(w+e-\eta)\) and maximizing over paths computes \(\dim Z\). If the number of refined blocks per factor is fixed, the number of stored states per factor is polynomial in the matrix sizes, since each recorded rank is at most \(n_0\).

## A two-factor formula

For \(k=2\), write \(a_j=a_{1,j}\) and \(b_\ell=a_{2,\ell}\). Pick the subset \(S\) of positions where the first product increases prefix rank, and put \(r_j=|S\cap[j]|\). Its feasibility condition is \(r_{j-1}<a_j\) at \(j\in S\). The exact geometric rank is
\[
 \min_{S}\left\{
       \sum_{j\notin S}(a_j-r_{j-1})+\sum_\ell r_{b_\ell}
       \right\}.                                                \tag{3}
\]
The first term is the codimension contributed by nonincreasing columns of \(X_1\), and the second is the codimension for all columns of \(X_2\) to map to zero. This is a polynomial-time minimization even when both supports are input. After sorting and grouping the \(b_\ell\), let \(w_j=|\{\ell:b_\ell=j\}|\). Keeping the best cost for the current rank \(r\), a nonrising position adds \(a_j-r+w_jr\); a rising position with \(r<a_j\) adds \(w_j(r+1)\) and increments the rank. The zero-height columns of \(X_2\) contribute zero. For the point-count polynomial, replace the two first-factor choices by their weights from (1). At position \(j\), multiply each transition by \(z^{w_j(j-r_j)}\), where \(r_j\) is the post-transition rank. This is the contribution of the \(w_j\) individual second-factor columns of height \(j\). Adding the polynomial weights over transitions computes \(P(z)\).

For the standard square upper triangular pair, \(a_j=b_j=j\). For fixed \(r=|S|\), the objective in (3) becomes
\[
 \sum_{j\notin S}j+\frac{r(r+1)}2.
\]
It is minimized by taking the last \(r\) positions as \(S\), and then by balancing \(r\) and \(n-r\). Thus the geometric rank is \(\lfloor(n+1)^2/4\rfloor\), in agreement with Chang–Gesmundo–Zuiddam. For example, with \(n_0=n_1=n_2=3\) and first height list \((0,1,2)\), the second lists \((0,1,3)\) and \((0,2,2)\) give geometric ranks \(2\) and \(1\), respectively. The dimensions of the input spaces are \(3,4\) in both cases, and both spaces have maximum ordinary matrix rank \(2\).

For an exact example beyond the standard triangular shapes, take square \(2\times2\) factors with \(X_1\) unrestricted, \(X_2\) upper triangular and \(X_3\) unrestricted. The rule yields
\[
 P(z)=6z^8-z^7-11z^6+6z^5+4z^4-4z^3+z^2.
\]
Here \(D=11\), so the geometric rank is \(3\), there are six top-dimensional rational components, and the analytic rank over \(\mathbb F_2\) is \(\log_2(512/233)\). \(\square\)


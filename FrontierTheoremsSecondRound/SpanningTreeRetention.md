# How much does a random spanning tree remember?

Let \(T_n\) be a uniform spanning tree of \(K_n\), and let \(H_n\) be an arbitrary deterministic simple graph on the same vertices. Write \(m_n=|E(H_n)|\). A second experiment selects exactly \(\ell\) edges uniformly from the acyclic \(\ell\)-edge subsets of \(H_n\), then chooses a uniform spanning tree containing those edges. Write \(\pi_n\) for the uniform law and \(\nu_{n,\ell}\) for the second law. If \(H_n\) is a spanning tree, the second experiment is one down-up step that retains \(\ell\) of its edges.

## Theorem

Suppose \(m_n/n\to\gamma\in(0,\infty)\). Order the degrees of \(H_n\) decreasingly and suppose the \(i\)-th degree divided by \(n\) tends to \(p_i\) for every fixed \(i\). Set \(P=\sum_{i\ge1}p_i\) and \(q=\gamma-P\). Then \(0\le P\le\gamma\), and the following hold.

1. The stationary overlap \(|E(T_n)\cap E(H_n)|\) converges to a sum \(Z=\sum_{i\ge0}Z_i\) of independent variables
   \[
   Z_0\sim\operatorname{Pois}(2q),\qquad
   Z_i\sim\operatorname{Pois}(p_i)+\operatorname{Ber}(p_i)\quad(i\ge1),
   \]
   where the Poisson and Bernoulli variables on the right are independent. The distribution of \(Z\) determines \(\gamma\) and the entire sequence of positive \(p_i\), including multiplicities.
2. For every fixed nonnegative \(\ell\), the likelihood ratio \(d\nu_{n,\ell}/d\pi_n\), evaluated under \(\pi_n\), converges in distribution and in every finite positive moment to
   \[
   L_\ell=\frac1{\gamma^\ell}
      \sum_{\substack{r_0+r_1+\cdots=\ell\\r_i\ge0}}
      \binom{\ell}{r_0,r_1,\ldots}
      \frac{(Z_0)_{r_0}}{2^{r_0}}
      \prod_{i\ge1}\frac{(Z_i)_{r_i}}{r_i+1}.
   \tag{1}
   \]
   Here \((z)_r=z(z-1)\cdots(z-r+1)\) and \((z)_0=1\). The sum has almost surely only finitely many nonzero terms. In particular,
   \[
   \lim_n\|\nu_{n,\ell}-\pi_n\|_{\rm TV}=\mathbb E(1-L_\ell)_+ .
   \tag{2}
   \]
   The relative entropy \(D(\nu_{n,\ell}\Vert\pi_n)\) converges to \(\mathbb E[L_\ell\log L_\ell]\), with \(0\log0=0\). The scalar stationary overlap limit therefore determines the entire profile.
3. At finite \(n\), whenever the second experiment is defined and \(\ell!>(2m_n/n)^\ell\), its total-variation distance is exactly
   \[
   \|\nu_{n,\ell}-\pi_n\|_{\rm TV}
     =1-\mathbb P_{\pi_n}\bigl(|E(T_n)\cap E(H_n)|\ge\ell\bigr).
   \tag{3}
   \]
   In particular, as \(\ell\to\infty\) with \(m_n=O(n)\), the distance tends to one uniformly over \(H_n\) for which the experiment is defined.
4. Every nonincreasing sequence \(1\ge p_1\ge p_2\ge\cdots\ge0\) with \(\sum p_i\le\gamma\) is realized by a sequence of such graphs. When \(\gamma=1\), all these sequences can be realized by spanning trees.

For starting trees and \(\ell=1\), the possible limiting distances fill the sharp interval \([1/(2e),2/e^2]\). A single degree fraction of one is necessary and sufficient for the lower endpoint, and absence of positive degree fractions is necessary and sufficient for the upper endpoint. For starting trees and every fixed \(\ell\ge4\), the interval is instead
\[
\bigl[\mathbb P(\operatorname{Pois}(2)\le\ell-1),
      \mathbb P(\operatorname{Pois}(1)\le\ell-2)\bigr].
\tag{4}
\]
A diffuse tree such as a path attains the lower endpoint in (4), and the star attains the upper endpoint.

## Counting and the likelihood ratio

For a forest \(F\) of \(s\) edges with component sizes \(c_1,\ldots,c_{n-s}\), including the isolated vertices, let \(c(F)=\prod_i c_i\). Contracting its components leaves a complete multigraph with \(c_ic_j\) choices of a connecting edge between components \(i,j\). The weighted Prüfer formula gives \(c(F)n^{n-s-2}\) completions, so
\[
\mathbb P_{\pi_n}(F\subseteq T_n)=n^{-s}c(F)
\tag{5}
\]
also when the forest is itself spanning. In particular \(c(F)\le2^s\), because a component on \(k+1\) vertices uses \(k\) edges and \(k+1\le2^k\). Two prescribed adjacent edges have joint inclusion probability \(3/n^2\).

Let \(N_{n,\ell}\) be the number of \(\ell\)-edge forests in \(H_n\), and let \(I(T)=E(T)\cap E(H_n)\). Since \(T\) is a tree, all subsets of \(I(T)\) are acyclic. At every spanning tree \(T\) the likelihood ratio is
\[
 L_{n,\ell}(T)=\frac{n^\ell}{N_{n,\ell}}
            \sum_{\substack{F\subset I(T)\\ |F|=\ell}}\frac1{c(F)} .
\tag{6}
\]
This shows that the full overlap edge set is a sufficient statistic. If \(|I(T)|\ge\ell\), the ratio is at least \(n^\ell/(N_{n,\ell}2^\ell)\ge\ell!(n/(2m_n))^\ell\). Otherwise it is zero. This proves (3). For any integer \(s\ge0\), (5) bounds the stationary overlap factorial moment by
\[
\mathbb E_{\pi_n}(|I(T_n)|)_s\le (2m_n/n)^s.
\tag{7}
\]
The probability in (3) is thus at most \((2m_n/n)^\ell/\ell!\).

For fixed \(\ell\), \(N_{n,\ell}\sim (\gamma n)^\ell/\ell!\). To see this, a uniform \(\ell\)-edge subset fails to be a forest only if it contains a simple cycle with length \(3\le s\le\ell\). The number of such cycles is at most \(\operatorname{tr}(B^s)\le(2m_n)^{s/2}\), where \(B\) is the adjacency matrix of \(H_n\). The last estimate follows by taking absolute values of eigenvalues and using \(\operatorname{tr}(B^2)=2m_n\). A uniform subset contains each prescribed cycle with probability \((\ell)_s/(m_n)_s=O_\ell(m_n^{-s})\), so the total failure probability tends to zero. Combining (6) and (7) gives a uniform bound on every fixed positive moment of \(L_{n,\ell}\) for fixed \(\ell\).

## The overlap around large-degree vertices

For any set of \(J\) vertices, the degree sum is at most \(m_n+\binom J2\). Taking limits on the \(J\) highest-degree vertices proves \(\sum_{i=1}^J p_i\le\gamma\), hence \(P\le\gamma\).

Fix these \(J\) vertices as distinguished vertices and give every edge of \(H_n\) with exactly one distinguished endpoint \(i\) class \(i\). Edges with neither endpoint distinguished are in class \(0\). Leave the at most \(\binom J2\) edges between distinguished vertices unmarked. Let \(X_{n,i}\) count overlap edges in class \(i\). Put \(q_J=\gamma-\sum_{i=1}^Jp_i\). The class edge counts divided by \(n\) converge to \(q_J,p_1,\ldots,p_J\).

To compute the joint probability generating function at \(z_i\in(0,1]\), give each edge of class \(i\) weight \(z_i\) and all other edges of \(K_n\) weight one. Let \(W\) be the symmetric adjacency matrix with entry \(1-z_i\) on each edge of class \(i\) and zero elsewhere. Let \(D\) be its diagonal matrix of weighted degrees. The weighted matrix-tree theorem, or Cauchy–Binet on an incidence matrix with one row removed, represents the generating function as
\[
\mathbb E_{\pi_n}\prod_{i=0}^J z_i^{X_{n,i}}
  = \det\bigl(I-(D-W)/n\bigr).
\tag{8}
\]
Indeed, the Laplacian of \(K_n\) is \(nI\) on the space perpendicular to the constant vector, and the determinant on that space divided by \(n^{n-1}\) is the ratio of weighted to unweighted tree counts. The extra eigenvalue in (8) is one.

Put \(S=I-D/n\) and \(\delta=\min_i z_i>0\). Then \(S\succeq\delta I\). The matrix \(S^{-1/2}(W/n)S^{-1/2}\) is off-diagonal and has squared Frobenius norm at most \(2m_n/(n^2\delta^2)=O(n^{-1})\). Since its trace is zero, \(\log\det(I+S^{-1/2}(W/n)S^{-1/2})=O(n^{-1})\) by the Taylor bound for \(\log(1+x)-x\). Thus the logarithm of (8) is
\[
   \sum_v\log(1-D_{vv}/n)+o(1).
\tag{9}
\]
For a distinguished vertex \(i\), \(D_{ii}/n\to p_i(1-z_i)\). For any fixed nondistinguished vertex of degree rank \(i>J\), \(D_{ii}/n\to p_i(1-z_0)\), since at most \(J\) of its edges meet distinguished vertices. The sum of all weighted degrees divided by \(n\) tends to \(2\sum_{i=1}^J p_i(1-z_i)+2q_J(1-z_0)\). To pass the remainder of (9) to the limit, use \(|\log(1-x)+x|\le C_\delta x^2\) for \(0\le x\le1-\delta\). For vertices outside the first \(K\) degree ranks the sum of their squared weighted degree fractions is at most \((d_{K+1}/n)(2m_n/n)\). This vanishes upon taking \(n\to\infty\) followed by \(K\to\infty\). Consequently (8) tends to
\[
 \exp\left(\sum_{i=1}^J p_i(z_i-1)
              +(2q+\textstyle\sum_{i>J}p_i)(z_0-1)\right)
 \prod_{i=1}^J(1+p_i(z_i-1))
 \prod_{i>J}(1+p_i(z_0-1)).
\tag{10}
\]
This identifies the limiting vector as \((Z_0+\sum_{i>J}Z_i,Z_1,\ldots,Z_J)\). To justify the distributional inference, (7) gives tightness, and any subsequential distributional limit has generating function (10) on \((0,1)^{J+1}\), where generating functions determine laws on nonnegative integer vectors. At most \(O(J^2/n)\) stationary probability is lost by ignoring edges between the distinguished vertices, using the one-edge probability \(2/n\).

Taking just the total count yields
\[
  \mathbb E z^Z=e^{(2\gamma-P)(z-1)}\prod_{i\ge1}(1+p_i(z-1)).
\tag{11}
\]
The product converges uniformly on compact sets because \(\sum p_i<\infty\). Away from the roots of its factors its sum of logarithms converges in the tail, so there are no other zeros. Therefore the zeros \(1-1/p_i\) recover the positive \(p_i\) with multiplicity, and the mean \(2\gamma\) recovers \(\gamma\).

## The full limiting experiment

The probability that two overlap edges meet at a nondistinguished vertex is at most
\[
  \sum_{v\ {\rm nondistinguished}}\binom{d_v}{2}\frac3{n^2}
   \le \frac{3d_{J+1}m_n}{n^2}.
\tag{12}
\]
Outside this event and the event of picking up an unmarked edge, the overlap is a disjoint union of stars centered at distinguished vertices and isolated edges. If a forest in (6) selects \(r_i\) overlap edges from class \(i\), then \(c(F)=2^{r_0}\prod_{i=1}^J(r_i+1)\). Thus for fixed \(J\) and fixed \(\ell\) the likelihood, outside the exceptional event, is
\[
 \frac{n^\ell}{N_{n,\ell}}
 \sum_{\substack{r_0+\cdots+r_J=\ell\\ r_i\ge0}}
 \frac{\binom{X_{n,0}}{r_0}}{2^{r_0}}
       \prod_{i=1}^J\frac{\binom{X_{n,i}}{r_i}}{r_i+1}.
\tag{13}
\]
The right-hand side has a limit in distribution given by (10) and \(n^\ell/N_{n,\ell}\to\ell!/\gamma^\ell\). The exceptional probability has \(\limsup\) at most \(3\gamma p_{J+1}\). In the limiting variables, \(\sum_{i>J}Z_i\to0\) almost surely since \(\sum_i\mathbb E Z_i<\infty\). Letting \(J\to\infty\) in bounded continuous tests proves convergence in distribution to (1). Uniform bounds on moments of arbitrary fixed order from (6) and (7) then give moment convergence and convergence of the relative entropy, because \(t\log t\) grows slower than any power \(t^{1+\epsilon}\) at infinity and extends continuously to zero. The identity \(\|\nu-\pi\|_{\rm TV}=\mathbb E_\pi(1-d\nu/d\pi)_+\) proves (2).

For an equivalent description of the alternative limit, draw \((R_0,R_1,\ldots)\) from the multinomial law with \(\ell\) draws and class probabilities \((q,p_1,p_2,\ldots)/\gamma\). Under this draw, independently take the counts
\[
 Y_0=R_0+\operatorname{Pois}(2q),\qquad
 Y_i=R_i+\operatorname{Pois}(p_i)+\operatorname{Ber}\bigl(p_i/(R_i+1)\bigr).
\tag{14}
\]
The law of \(Y\) has density \(L_\ell\) with respect to the law of \(Z\). Indeed, conditioning on \(R\) tilts each marginal by its falling factorial of order \(R_i\). Taking \(r\) derivatives of \(e^{p(z-1)}(1+p(z-1))\) shows that this tilt gives \(r+\operatorname{Pois}(p)+\operatorname{Ber}(p/(r+1))\), since the normalizing factorial moment is \((r+1)p^r\). For the Poisson variable normalization is \((2q)^r\) and the tilt simply adds \(r\). Multiplying the tilts by the multinomial probabilities gives (1). Classes of zero probability are never selected. In (2), the limit is equivalently the total-variation distance between the two count laws in (14) and part 1.

## Realizing the degree data

Choose \(J(n)\to\infty\) with \(J(n)=o(n)\). For general \(\gamma\), designate \(J(n)\) vertices as distinguished and give vertex \(i\) exactly \(\lfloor p_i(n-J(n))\rfloor\) neighbors among the other vertices, with no edges between distinguished vertices. Different distinguished vertices may use the same neighbors. Add edges among nondistinguished vertices to reach \(\lfloor\gamma n\rfloor\) total edges. There is enough room to do this at bounded additional maximum degree by selecting from the edges of a fixed number of cyclic offsets on those vertices. Their initial degree at most \(J(n)\) also satisfies \(J(n)=o(n)\). For every fixed \(i\) the ordered degree fractions therefore converge to \(p_i\).

For spanning trees at \(\gamma=1\), use a Prüfer word of length \(n-2\). Give distinguished vertex \(i\) exactly \(\lfloor(n-2)p_i\rfloor\) appearances, and distribute the remaining appearances as equally as possible among the other vertices. Since \(J(n)=o(n)\), each other vertex appears at most twice for all sufficiently large \(n\). The degree of any vertex is one plus its multiplicity, which establishes the claim.

## Sharp tree comparisons

For \(\ell=1\) and \(\gamma=1\), \(L_1=Z/2\). Write \(Z=\operatorname{Pois}(2-P)+\sum_i\operatorname{Ber}(p_i)\). In convex order,
\[
 1+\operatorname{Pois}(1)\ \preceq_{\rm cx}\ Z\ \preceq_{\rm cx}\ \operatorname{Pois}(2).
\tag{15}
\]
For the upper bound replace each \(\operatorname{Ber}(p_i)\) by an independent \(\operatorname{Pois}(p_i)\). A Bernoulli variable has the smallest expectation of every convex function among integer-valued variables with the same mean in \([0,1]\), by the line through function values at zero and one. For the lower bound, merge the Bernoulli variables into one \(\operatorname{Ber}(P)\) in convex order by the same fact. The sum of \(\operatorname{Pois}(1-P)\) and \(\operatorname{Ber}(P)\) has mean one, so it dominates the constant one by Jensen.

Apply (15) to \((1-z/2)_+\). In the upper comparison, if some \(p_i>0\), the independent remainder is one with positive probability because it includes a Poisson variable of mean \(2-P\ge1\) and all remaining Bernoulli variables can vanish simultaneously. The comparison is strict on that event because the Poisson replacement has positive mass at two and the convex function of the replacement takes a strict turn at one. In the lower comparison, write \(Z=\operatorname{Pois}(1)+U\), where \(U=\operatorname{Pois}(1-P)+\sum_i\operatorname{Ber}(p_i)\) has mean one. Unless \(P=1\) with one positive \(p_i=1\), \(\mathbb P(U=0)>0\). Conditioning on the first Poisson variable being one makes Jensen strict. At the endpoints, direct evaluation gives \(1/(2e)\) and \(2/e^2\).

For \(\ell\ge4\), \(\ell!>2^\ell\), so (3) makes the distance converge to \(\mathbb P(Z\le\ell-1)\). For any integer \(k\ge3\), splitting a Bernoulli variable of parameter \(a+b\le1\) into independent Bernoulli variables of parameters \(a,b\) decreases the probability that their sum with an independent remainder \(U\) is at most \(k\), provided the overall mean is two and \(U\) is a sum of independent Poisson and Bernoulli variables. The change is exactly \(ab(\mathbb P(U=k)-\mathbb P(U=k-1))\). Here \(\mathbb E U=2-a-b<2\) for a nontrivial split. Darroch's mode theorem and unimodality for sums of finite independent Bernoulli variables imply \(\mathbb P(U=k)\le\mathbb P(U=k-1)\) for \(k\ge 3\). The same conclusion for countably many summands or Poisson summands follows by approximation with finite Bernoulli sums of mean at most \(\mathbb E U\) and pointwise convergence of the mass functions. [Darroch](https://doi.org/10.1214/aoms/1177703287)

Starting from \(1+\operatorname{Pois}(1)\), split the parameter one into the parameters \(p_i\) and infinitesimal pieces of total mass \(1-P\). This gives \(Z\) in the limit. Further split each \(p_i\) into infinitesimal pieces to obtain \(\operatorname{Pois}(2)\). For the latter limit, retain finitely many \(p_i\) first and then let their unretained total mass tend to zero. These comparisons give (4). The single distinguished fraction \(p\in[0,1]\) realizes a continuous path of overlap laws, with \(Z=\operatorname{Pois}(2-p)+\operatorname{Ber}(p)\). It also realizes a continuous path of distances for the cases in (4) and for \(\ell=1\), so every intermediate value is attained.

## Comparison with earlier results

The fixed-graph Poisson overlap theorem of Tomescu and its Bender–Canfield extension treat diffuse graphs, with Bender and Canfield allowing maximum degree \(O(n\log\log n/\log n)\). The present stationary formula covers every sublinear maximum degree and classifies all non-Poisson limits when some degrees are linear. Moon's overlap law for independent uniform trees, revisited by Bóna, Burghart and Wagner, gives the Poisson-\(2\) limit for a distinct random-pair model. Their forest-counting lemma is the elementary identity used in (5). [Bender and Canfield](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v6i1r36) · [Bóna, Burghart and Wagner](https://arxiv.org/abs/2501.18570)

The distribution after retaining \(\ell\) edges is a single block down-up transition from a deterministic spanning tree when \(H_n\) is already a tree. The exact formulas here concern that transition and an extension to arbitrary sparse edge sets. The existing \(O(r\log r)\) theorem for iterating single-edge exchange on rank-\(r\) matroids is a different mixing result. [Anari, Liu, Oveis Gharan, Vinzant and Vuong](https://arxiv.org/abs/2004.07220)

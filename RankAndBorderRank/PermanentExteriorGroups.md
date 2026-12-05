# Exterior groups for the geometric Segre border rank of the permanent

Let \(P_n\) have coefficient one on permutations and zero elsewhere, with \(n\) independent row factors \(V=K^n\). Write \(\beta_n\) for its geometric Segre border rank. Work over an algebraic closure. An exterior flattening groups \(a_i\) rows by wedging \(a_i\) images of their row vectors in a space \(W_i\). Exterior multiplication on \(\Lambda^{p_i}W_i\) has rank at most \(d_i=\binom{\dim W_i-a_i}{p_i}\) on a simple product. The \(b\) ordinary input rows and \(c\) ordinary output rows contribute a matrix of rank at most one on the same product. The special matrix rank divided by \(\prod_i d_i\) lower-bounds \(\beta_n\). These bounds hold for arbitrary Segre degenerations by closedness of the matrix rank conditions. Exterior flattening methods for permanent tensors include the recursive Koszul flattenings of Han, Ju and Kim. [Han, Ju and Kim](https://arxiv.org/abs/2503.12032)

## An exact coefficient bound from disjoint label blocks

Partition the column labels into blocks of sizes \(m_1,\ldots,m_g>0\). Designate one exterior group of \(a_i\) rows for each block, where \(0\le a_i\le m_i\). Within block \(i\) use an auxiliary space of dimension \(m_i\), with distinct scalars \(z_j\) for the labels of that block. Exterior row \(h\) in group \(i\) sends label \(j\) to \(z_j^{h-1}e_j\) inside its block and sends all other labels to zero. Set \(M_i=m_i-a_i\), \(0\le p_i\le M_i\), and \(b+c=n-\sum_i a_i\).

For each \(i\), let \(K_i\) be an independent \(\operatorname{Bin}(m_i,1/2)\) variable. Independently sample a uniform permutation of \(M_i\) cards, \(p_i\) of which are marked. Write \(X_i(k)\) for the number of marked cards in the first \(k\), defined for \(k\le M_i\). Define
\[
\mu_i(e)=\Pr\bigl(K_i\le M_i,\ p_i+K_i-2X_i(K_i)=e\bigr).
\]
Then in every characteristic,
\[
\boxed{\displaystyle\beta_n\ge
     \left\lceil 2^n(\mu_1*\cdots*\mu_g)(b)\right\rceil.}
\]
The right side comes from the exact rank quotient of this matrix. Over all these choices, including arbitrarily many blocks, its best order of growth is \(\Theta(2^n/n^{1/4})\).

To prove the identity, compress the ordinary source and target by using one representative word per subset, indexing the target by complements. Within each label block, the number \(b_i\) of ordinary input labels increases by \(a_i\) on output. Different vectors \((b_i)\) therefore use disjoint source and target spaces. On a fixed vector the matrix is a tensor product of the local matrices. The coefficients factor because the Vandermonde minors of each exterior group depend only on the subset of labels it uses, and no labels are shared between groups. Each subset of ordinary labels has an increasing representative even in positive characteristic. For each \(i\) the local matrix has rank quotient
\[
 L_m(a,e,p)=\frac{1}{\binom{m-a}p}
   \sum_j\binom m{p-j}\binom{m-p+j}{e-j}\binom{m-p-e+2j-a}{j}.
\]
Here \(m,a,e,p\) are the local \(m_i,a_i,b_i,p_i\). Indeed the two differences between the input exterior subset and the ordinary input subset are preserved. If their intersection has size \(j\), the complement of the two differences has \(m-p-e+2j\) labels. In that block the map is wedge multiplication by the projected Vandermonde \(a\)-vector from degree \(j\). The rank is the third binomial, by choosing a basis containing the span of that decomposable vector. Impossible binomials are zero. The same description covers \(a=0\), using the scalar unit in degree zero. Reindex with \(k=(p-j)+(e-j)\) and \(x=p-j\) to get
\[
 2^{-m}L_m(a,e,p)
 =\sum_{\substack{k\le m-a\\p+k-2x=e}}
 2^{-m}\binom mk
    \frac{\binom kx\binom{m-a-k}{p-x}}{\binom{m-a}p}.
\]
Summing the products over \(\sum b_i=b\) proves the claim.

For completeness, the uniform local atom bound is \(\|\mu_i\|_\infty\le\min(1/2,Cm_i^{-1/4})\). The first bound follows from \(K_i\) having fair parity. For the second, omit subscripts and suppose first that \(M/4\le p\le3M/4\). The largest atom in a hypergeometric sample of size \(k\) is at most \(C(1+\min(k,M-k))^{-1/2}\). To see this, replace the sample by its complement when necessary so that its size \(\ell\) is at most \(M/2\). Successive atom ratios put a mode at \(\lfloor(\ell+1)(p+1)/(M+2)\rfloor\). For \(\ell\ge16\) the sample proportions at the mode stay away from zero and one. Stirling's estimates at the mode give \(C\sqrt{M/(\ell(M-\ell))}\), with the exponential part at most one by concavity of binary entropy. Bounded \(\ell\) gives an absolute bound. The binomial range \(K<m/4\) has exponentially small mass. On \(K\ge m/4\) with \(M-K>\sqrt m\), each conditional atom is \(O(m^{-1/4})\). For \(0\le M-K\le\sqrt m\), multiply the corresponding atom bounds by the largest binomial mass \(O(m^{-1/2})\) and sum.

If \(p<M/4\), then \(S_k=k-2X(k)\) is a uniform simple walk bridge from zero to \(D=M-2p\). The expected number of visits to any level is at most the expected number of visits to zero. Let \(G_d(z)\) count walks from zero to \(d\) by length and \(H(z)\) count first passages to one. Successive first passages give \(G_d=H^{|d|}G_0\). The number of length-\(M\) bridges with a marked visit to level \(y\) is the degree-\(M\) coefficient of \(G_yG_{D-y}=G_0G_{|y|+|D-y|}\). This is bounded by the corresponding coefficient of \(G_0G_D\) by monotonicity of binomial coefficients for endpoints of the same parity. Also, expanding the product of marked-card indicators gives \(\mathbb E[3^{X(2u)}]\le(1+2p/M)^{2u}\). Thus the probability of a visit to zero at time \(2u\) is at most \((3/4)^u\). The expected visit count is bounded by four. Weighting by the largest binomial mass gives \(O(m^{-1/2})\). Reflection treats \(p>3M/4\). The case \(M=0\) has mass \(2^{-m}\).

Enlarge each subprobability \(\mu_i\) to a probability \(\nu_i\) by adding atoms on fresh integers, each no larger than \(\|\mu_i\|_\infty\). The min-entropy power inequality for independent integer variables gives
\[
\|\nu_1*\cdots*\nu_g\|_\infty^{-2}-1
\ge \frac1{22}\sum_i\bigl(\|\nu_i\|_\infty^{-2}-1\bigr)
\ge c_0\sum_i\sqrt{m_i}\ge c_0\sqrt n
\]
for an absolute \(c_0>0\), by the two local atom bounds. The coefficient of the original convolution can only be smaller. A single block attains the stated order, for example with \(e=p=\lceil n/4\rceil\) and \(a=n-2e\). In the local sum write \(u=e-j\) and take \(u\) between \(n/4-\sqrt n\) and \(n/4-\sqrt n/2\). The summands after dividing by \(2^n\) are \(\Theta(n^{-3/4})\) uniformly there by Stirling, and there are \(\Theta(\sqrt n)\) of them. [Madiman, Melbourne and Roberto, Theorem 4.9](https://arxiv.org/pdf/2103.00896#page=12)

## A dimension comparison for general rectangular groups

The quotient of any such matrix is at most \(2^A\binom n{\lfloor n/2\rfloor}\), where \(A=\sum_i a_i\). To see this, write the special matrix as the product of the group multiplications on the square-zero commutative ordinary-label algebra tensored with the auxiliary exterior spaces. Group \(i\) uses its own exterior space and raises the ordinary subset degree by \(a_i\). The orders of different group multiplications give the same matrix up to a global sign. Do the groups with smaller auxiliary dimension on the output side first. At the intermediate stage, the ordinary space has dimension at most \(\binom n{\lfloor n/2\rfloor}\), and each auxiliary space is on its smaller side. For \(p_i\le(\dim W_i-a_i)/2\),
\[
\frac{\binom{\dim W_i}{p_i}}{\binom{\dim W_i-a_i}{p_i}}
=\prod_{j=1}^{a_i}\frac{\dim W_i-a_i+j}{\dim W_i-a_i+j-p_i}\le 2^{a_i}.
\]
Otherwise exchange with the complementary degree. Multiplying gives the comparison. It applies to groups with shared labels, arbitrary auxiliary dimensions and arbitrary row maps.

A second width-independent comparison is
\[
 \frac{R}{\prod_i d_i}\ \le\ \binom n{\lfloor n/2\rfloor}
       \prod_i C\sqrt{a_i+1}
\]
for an absolute constant \(C\), where \(R\) is the special matrix rank. To prove it, regard the auxiliary exterior spaces as one graded exterior space and use the usual exterior signs between groups. Each exterior row acts by multiplication by a degree-one exterior element with coefficients in the ordinary square-zero algebra. These operators therefore define an action of an abstract exterior algebra with \(A\) generators, one per exterior row. The rank \(R\) is the rank of its top monomial on the chosen source space. Choose \(R\) source vectors whose top monomial images are independent. They freely generate an exterior module. In fact, in a proposed nontrivial relation choose a generator monomial of smallest degree occurring with a nonzero coefficient vector. Multiply the relation by its complementary monomial. All other terms die and the chosen coefficients give a nontrivial relation among the top images.

In the component using exactly \(k_i\) generators in exterior group \(i\), freeness gives
\[
 R\prod_i\binom{a_i}{k_i}
 \ \le\ \binom n{b+\sum_i k_i}\prod_i\binom{\dim W_i}{p_i+k_i}.
\]
For a single group write \(w=\dim W_i,\ a=a_i,\ p=p_i,\ M=w-a\). The reciprocals of the local ratios \(\binom w{p+k}/[\binom ak\binom Mp]\) sum to \((w+1)/(M+1)\). Indeed use \(1/\binom w{p+k}=(w+1)\int_0^1t^{p+k}(1-t)^{w-p-k}dt\) and the binomial theorem. After normalization these reciprocals are the law of \(X\) obtained by first taking \(T\sim\operatorname{Beta}(p+1,M-p+1)\) and then \(X\mid T\sim\operatorname{Bin}(a,T)\). The law of total variance gives \(\operatorname{Var}(X)\le a(w+2)/(4(M+3))\). Chebyshev's inequality gives an atom of size at least \(c/(1+\sqrt{\operatorname{Var}(X)})\). Undoing the normalization shows that some \(k\) has local ratio at most \(C\sqrt{a+1}\), uniformly in \(w,p\). Choose such \(k_i\) separately and use the central binomial upper bound to finish. In particular a single rectangular group with \(a=O(\sqrt n)\) gives a quotient of at most order \(2^n/n^{1/4}\), with no bound on its auxiliary width.

## Fourier pairing formula for shared labels

This section uses characteristic different from two and allows all exterior groups to use the same label space \(V\). Let \(a_i>0\), \(M_i=n-a_i\), \(0\le p_i\le M_i\), \(b+c=n-\sum_i a_i\). Exterior group \(i\) has \(W_i=V\) and uses diagonal maps; let \(D_{ih}\) be its map on exterior row \(h\). Assume the \(a_i\) vectors \(D_{ih}\mathbf 1\) are independent, where \(\mathbf 1=\sum_j e_j\), and put \(q_i:V\to Q_i=V/\langle D_{ih}\mathbf 1\rangle_h\). Every quotient of dimension \(M_i\) is realized by such diagonal maps.

For \(w\subseteq[n]\), define \(E_w\subseteq\bigotimes_i\Lambda^{p_i}Q_i\) as the span of
\[
\bigotimes_i(\Lambda^{p_i}q_i)e_{S_i},
\qquad |S_i|=p_i,\qquad
\bigl|w\mathbin\triangle S_1\mathbin\triangle\cdots\mathbin\triangle S_g\bigr|=b.
\]
Define \(E'_v\subseteq\bigotimes_i\Lambda^{M_i-p_i}Q_i\) by the same rule with degrees \(M_i-p_i\) and \(c\) in place of \(b\). Put \(w^\dagger=w\) for odd \(g\) and \(w^\dagger=[n]\setminus w\) for even \(g\). Then
\[
\beta_n\ \ge\
\left\lceil\frac{\displaystyle\sum_{w\subseteq[n]}
       \operatorname{rank}\langle E_w,E'_{w^\dagger}\rangle}
      {\displaystyle\prod_i\binom{M_i}{p_i}}\right\rceil ,
\]
where \(\langle-,-\rangle\) is the product of the top wedge pairings of the \(Q_i\). The numerator is exactly the flattening rank. One may maximize each pairing rank separately over the quotients, and the resulting finite sum of maxima still equals the generic numerator. One may therefore compute one maximum per subset size, with binomial multiplicity.

For the proof use the full sign expansion
\[
P_n=2^{-n}\sum_{\epsilon\in\{\pm1\}^n}
       \Bigl(\prod_j\epsilon_j\Bigr)v_\epsilon^{\otimes n},
\qquad v_\epsilon=\sum_j\epsilon_j e_j .
\]
The expansion holds because only words with all multiplicities odd survive. Apply top wedge pairings to identify the exterior targets with duals of degrees \(M_i-p_i\). A source \(S_i\) and a complementary-degree test subset \(S'_i\) then contribute the ordinary quotient pairing multiplied by the sign character on \([n]\triangle S_i\triangle S'_i\). This follows by pulling the common diagonal sign through the wedge and taking its determinant on the top exterior power. The ordinary subsets on the input and output contribute their own subset characters. Summing signs gives zero except when the source and target weights satisfy \(v=w^\dagger\), in which case it gives the stated product pairing. The images of the corresponding basis sets span \(E_w,E'_v\). Each prescribed rank maximum holds on a nonempty open in the parameter space of quotient kernels, and this irreducible parameter space has a common point in the intersection of finitely many such opens. Relabeling columns permutes weights of a fixed cardinality and induces isomorphic pairing problems.

### A comparison with one main group

Designate group \(0\) as the main group, with \(M=n-a_0\), \(p=p_0\) and \(k=\sum_{i>0}a_i=M-b-c\). The exact rank quotient above is at most
\[
 L_n(a_0,b,p)\prod_{i>0}\frac{\binom n{p_i}}{\binom{n-a_i}{p_i}}.
\]
The analogous comparison holds with all source and target degrees exchanged. In particular a single extra exterior row can multiply the maximum single-group diagonal quotient by at most two, uniformly in its degree. A bounded number of added rows with balanced degrees also cannot improve the exponent.

Fix the source subsets \(S_i\) for the auxiliary groups and a source weight \(w\). Let \(A=w\triangle\bigtriangleup_{i>0}S_i\), and set \(j=(p+|A|-b)/2\). In the main group each source in this slice uses \(j\) factors from \(U_A=q_0(K^A)\). For any paired target that can be nonzero, \(S_i'\) must be disjoint from \(S_i\) for all auxiliary groups. Their omitted sets have sizes \(a_i\). Consequently \(A'=w^\dagger\triangle\bigtriangleup_{i>0}S_i'\) differs from \(A\) by the symmetric difference of the omitted sets, of size at most \(k\). Put \(d_+=|A'\setminus A|\), \(d_-=|A\setminus A'|\), and \(j'=(M-p+|A'|-c)/2\). The main target has at least \(j'-d_+\) factors in \(U_A\), in the sense of the filtration by exterior powers of that subspace. The equality \(j+j'-d_+=|A|+(k-d_+-d_-)/2\) implies that any source with at least \(j+1\) such factors pairs to zero with every target. If \(\dim U_A<|A|\), the whole slice pairs to zero. Otherwise its contribution is at most \(\binom{|A|}{j}\binom{M-|A|}{p-j}\), by splitting \(Q_0\) over \(U_A\). Summing over \(w\) for fixed auxiliary subsets gives exactly the unnormalized diagonal binomial sum, using \(|A|=p+b-2(p-j)\) and the reindexing above. Sum over the auxiliary subsets and divide by the term cost to get the comparison. For one extra row the auxiliary factor in either choice of orientation is \(n/(n-p_1)\) or \(n/(p_1+1)\). Their minimum is at most two. The comparison also holds in characteristic two. Use independent integral indeterminates for the diagonal entries. The relevant minors vanish over \(\mathbb Q\) as polynomials, so their coefficients are zero over \(\mathbb Z\).

## A cohomological lower bound for a rectangular polynomial pencil

The following bound holds in characteristics zero and two. Fix \(a\ge 2\), \(b,c\ge0\), \(n=a+b+c\), \(w=n+a-1\), and \(0\le p\le n-1\). Put \(h=p-b\), \(m=a-1\), and define
\[
\begin{aligned}
U_i&=\binom{m+b-i}{m}\binom ni\binom w{i+h},\\
u_r&=2r+h-n,\\
B_r&=\binom nr\binom{n-p-1+u_r}{u_r}\binom{p+m-u_r}{m-u_r}
       \qquad(0\le u_r\le m),\\
R_0&=\sum_{i=0}^{b}(-1)^{b-i}U_i
       -\sum_{r=n-p}^{n}(-1)^{r+p-n}B_r .
\end{aligned}
\]
Set \(B_r=0\) outside the indicated range of \(u_r\). Then
\[
\boxed{\displaystyle\beta_n\ge\left\lceil R_0/\binom{n-1}{p}\right\rceil.}
\]
More precisely, over characteristic two the matrix rank of this pencil is \(R_0\) plus the rank of a single boundary map between two cohomology groups described below.

Use \(W=K^w\) and the maps \(D_i e_j=f_{j+i-1}\) with both sets of indices starting at one. Over characteristic two write \(x_1,\ldots,x_n,y_1,\ldots,y_w\) for square-zero commuting exterior generators, and \(g_i=\sum_j x_j y_{j+i-1}\). Exterior multiplication by \(g_1\cdots g_a\) from bidegree \((b,p)\) gives the special flattening. Indeed each monomial in the product uses distinct ordinary labels and encodes the same row-to-label orderings as \(P_n\). When the coefficient is multiplied into the ordinary input subset, the resulting subset indexes the ordinary output by its complement. Matrix rank in characteristic zero is at least the binary rank because the same integral tensor and exterior maps reduce to these binary matrices.

On \(\mathbb P^m\) with homogeneous coordinates \(s_1,\ldots,s_a\), let \(E=K^n\otimes\mathcal O(-1)\) embed into \(W\otimes\mathcal O\) by \(D(s)=\sum_i s_iD_i\), and let \(Q\) be its cokernel. This is multiplication by a nonzero binary form of degree \(m\) at every geometric point, so \(Q\) is a vector bundle. Let \(\mathcal C^i\) be the complex with terms \((\Lambda^i K^n\otimes\Lambda^{i+h}W)\otimes\mathcal O(i-a-b)\), with differential multiplication by \(\sum s_i g_i\). Work in characteristic two throughout the complex. After dualizing the first exterior degree by a fixed volume form this becomes \((\Lambda^{n-i}E\otimes\Lambda^{i+h}W)\otimes\mathcal O(c)\). Its differential replaces a vector in \(E\) by its image in \(W\).

Locally split \(W\otimes\mathcal O=E\oplus Q\). Each pair consisting of a generator \(e\in E\) and its image \(D(e)\) has homology generated by \(1\) and \(e\wedge D(e)\). The class \(e\mapsto[e\wedge D(e)]\) is Frobenius-linear, since the cross term for \(e+e'\) is the boundary of \(e\wedge e'\). Exterior products of these classes and of lifts of \(Q\) give the local basis in homology and a global isomorphism. Changing a lift by \(D(e)\) changes its product with any cycle by a boundary. Hence \(\mathcal H^r(\mathcal C)\) is \(\binom nr\) copies of \(\Lambda^{u_r}Q(u_r-p-a)\). The twist is \(c-2(n-r)=u_r-p-a\) from the Frobenius pullback of \(E\). The bundle vanishes unless \(0\le u_r\le m\).

The Schwarzenberger bundle formula identifies \(\Lambda^u Q\) with the pushforward of \(\mathcal O(w-u,0)\) on \(\mathbb P^u\times\mathbb P^{m-u}\) along the finite multiplication morphism. After the twist, the two degrees are \(n-p-1\) and \(u-p-a\). Thus the only possible sheaf cohomology is in degree \(q=m-u\), where it has dimension \(B_r\) including the multiplicity. [Raicu and Sam, Theorem 3.1](https://arxiv.org/html/2106.04495#S3)

The two spectral sequences for hypercohomology give the claimed rank identity. Taking cohomology of line bundles first leaves only the top row \(q=m,\ i\le b\) with dimensions \(U_i\), and the bottom row with \(q=0,\ i\ge b+a\). The unique possible cross differential is \(d_a\) from \((b,m)\) to \((b+a,0)\). This map is induced by the product \(g_1\cdots g_a\). On the Čech cover \(s_i\ne0\), start with \(v/(s_1\cdots s_a)\), and on an intersection indexed by \(I\) use \(v\prod_{j\notin I}g_j/\prod_{i\in I}s_i\) for the successive lifts. The differential of each lift cancels with the restrictions from the preceding faces since \(g_i^2=0\). At the final step it yields \(vg_1\cdots g_a\). Thus if \(R\) is the matrix rank, the alternating hypercohomology sum up to total degree \(b+a-1\), with positive sign at the last degree, is \(\sum_{i\le b}(-1)^{b-i}U_i-R\).

Taking cohomology sheaves first places each nonzero entry in \(E_2^{q,r}\) on the line \(q=m-u_r\). The differential \(d_j\) shifts the pair by \((j,1-j)\), so only \(d_2\) can be nonzero. The entries of total degree at most \(b+a-1\) have \(r\ge n-p\). A differential entirely inside this range cancels in its alternating sum. The only outgoing differential runs from \(r=n-p\) to \(r=n-p-1\) and reduces the truncated sum by its rank \(\delta\), where \(\delta=0\) if either entry is absent. Equating the sums gives \(R=R_0+\delta\). The per-term cost is \(\binom{w-a}{p}=\binom{n-1}{p}\), proving the bound.

In particular \(R=R_0\) if \(n-p-b<2\) or \(n-p-b>a-1\), since a nonzero differential requires both \(u_{n-p}\) and \(u_{n-p}-2\) in the allowed range. For \(n=7,a=3,b=2,p=3\) the matrix has binary rank \(852\) by direct elimination, while \(R_0=712\). The differential thus has rank \(140\) in this example. A second example is \(n=8,a=4,b=2,p=3\), where \(R=2410\), \(R_0=1010\), and the differential has rank \(1400\).

## A sufficient estimate in the full exterior algebra

In characteristic two, put \(f=\sum_{\sigma\in S_n}\prod_i z_{i,\sigma(i)}\) in the exterior algebra \(B=\Lambda(K^{n\times n})\) on all \(n^2\) square-zero variables. Let \(m_f\) be multiplication by \(f\) on the full algebra. Independently wedging in every row, with all source degrees allowed, gives
\[
\beta_n\ \ge\ 2^n\,\frac{\operatorname{rank}m_f}{2^{n^2}}.
\]
Indeed on a simple tensor wedging by a vector in each of the \(n\) rows has total rank at most \(2^{n(n-1)}\), by taking a basis with the vector first in each exterior algebra. On the permanent the map is \(m_f\). The full rank is the sum over source multidegrees, while the per-term rank budget is the corresponding sum of per-degree budgets. Thus at least one fixed multidegree achieves the displayed quotient. The integer matrix also gives a characteristic-zero lower bound. Since \(f^2=0\), one can equivalently write the normalized rank as \(\frac12(1-\dim H(B,m_f)/2^{n^2})\), where the homology is \(\ker m_f/\operatorname{im}m_f\). An unconditional estimate of order \(n^{-\alpha}\) for that normalized rank would give the desired bound in characteristics zero and two. The bounds here do not establish such an estimate for \(\alpha<1/4\).

## Verification scope

The rank and asymptotic comparisons are written proofs. Enumeration checked 1,313 subset coefficient identities. Exact binary elimination checked the rectangular inequality on 97 parameter choices, with independent direct elimination confirming both displayed nonzero corrections. Lean independently checks the binomial dimension inequality in the first rectangular comparison.

```lean
import Mathlib.Data.Nat.Choose.Basic
import Lean.Elab.Tactic.Omega

namespace PermanentExteriorGroups

/-- At a degree on the first half of the row, adding auxiliary labels costs at most two each. -/
theorem chooseWidthBound (m a p : ℕ) (h : 2 * p ≤ m) :
    (m + a).choose p ≤ 2 ^ a * m.choose p := by
  induction a with
  | zero => simp
  | succ a ih =>
    cases p with
    | zero =>
      simpa only [Nat.choose_zero_right, Nat.mul_one] using
        (Nat.one_le_two_pow : 1 ≤ 2 ^ (a + 1))
    | succ p =>
      have hh : p < (m + a) / 2 := by omega
      have hp := Nat.choose_le_succ_of_lt_half_left hh
      rw [Nat.add_succ, Nat.choose_succ_succ, Nat.pow_succ]
      calc
        _ ≤ (m + a).choose (p + 1) + (m + a).choose (p + 1) :=
          Nat.add_le_add_right hp _
        _ = 2 * (m + a).choose (p + 1) := (Nat.two_mul _).symm
        _ ≤ 2 * (2 ^ a * m.choose (p + 1)) := Nat.mul_le_mul_left 2 ih
        _ = _ := by rw [← Nat.mul_assoc, Nat.mul_comm 2]

end PermanentExteriorGroups
```

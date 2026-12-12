# Dense cubes with uniform slices and a hidden orbit of planes

Let $k=\mathbb F_q$ be fixed and let $E=\mathbb F_{q^n}$. Take two independent uniform $k$-linear operators $A,B:E\to E$. Consider the cube over $k$
$$
 T(x,y,z)=\operatorname{Tr}_{E/k}
        \big(z\,(xA(y)+B(x)y)\big).
 \tag{1}
$$
Apply arbitrary independent basis changes on all three modes. The algorithm is given just the resulting entries and the field, with an arbitrary target of the same format. It is not given the field structure on the modes, the operators, or the basis changes.

**Theorem.** There is a deterministic polynomial-time algorithm **without a TI oracle** which, with probability $1-q^{-\Omega_q(n)}$ over (1), succeeds for every target. It tests isomorphism, returns all attainable determinant triples together with witnesses and exact counts, and thus tests special-linear isomorphism. The algorithm has explicit checks and can decline outside its sufficient conditions. It never declares a wrong answer.

The following statements hold in the same model.

* Before basis changes, the matrix at any fixed nonzero $k$-rational argument on any one of the three modes is **uniform in $M_n(k)$**. This remains true under any fixed basis changes independent of the sample.
* Except with probability $q^{-\Omega_q(n)}$, every nonzero rational contraction on every mode has rank at least $n-\lceil\sqrt{2n}\rceil$. Analytic rank is at least $n-\lceil\sqrt{2n}\rceil-\log_q 2$.
* With the same high probability, the rational automorphisms and the geometric infinitesimal automorphisms are only the usual scalars. If $n$ is a prime power, all automorphisms over the algebraic closure are also scalar with this high probability.

The distribution has correlations between different slices. In the original coordinates it uses only $2n^2$ random field elements. Over the splitting field it has a hidden basis of rank-two contractions. The proof uses those contractions precisely because there need not be **any** such rational direction. These are claims for (1), not for a cube with independent uniform entries.

## 1. Relation to average-case work

[Li, Li, Qiao, Tao and Wang, Theorems 1.1–1.4 and discussion](https://arxiv.org/pdf/2604.00591#page=8) treat random algebras, matrix code conjugacy, four-tensors and orthogonal three-tensors over finite fields. They single out ordinary three-tensor isomorphism under the three independent general linear groups as an outstanding average-case question. [Chizewer, Everett, Mithal and Qiao](https://arxiv.org/abs/2603.27128) use singular-value methods for orthogonal and unitary actions. The comparison here allows three independent general linear maps. The equivariant operator used to find the relevant eigenspaces is the **space of linear changes preserving the cubic minors infinitesimally**. In (1) this space is a field, and Frobenius controls the possible matches. The argument supplies a sufficient class for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5).

## 2. Algorithm and deterministic sufficient condition

For an arbitrary cube $T$ on $X,Y,Z$ write $M(z)=T(-,-,z)$. Compute the span $I$ of the formal three-row, three-column minors as a subspace of $S^3 Z^*$, and the linear space
$$
 \mathcal D=\{d\in\operatorname{End}_k Z:
              [t]P(z+t d z)\in I\ \text{for all }P\in I\}.
 \tag{2}
$$
Compute these by ordinary linear algebra. For a comparison $T'(fx,gy,hz)=T(x,y,z)$ the minor spaces correspond by substitution with $h$, by the minor expansion. Hence (2) is transported by conjugation with $h$. All these calculations commute with extension of the field. In particular they work with formal cubics also over $\mathbb F_2$.

Use the following sufficient conditions on the source.

1. The tensor is concise and $\mathcal D$ is a field of dimension $n$ over $k$ under composition.
2. On each of the $n$ simultaneous eigenlines of $\mathcal D$ over $E$ the corresponding matrix has rank two.
3. For the list of column planes in $X^*\otimes_k E$ the space of linear endomorphisms preserving every individual plane consists only of scalars. The analogous condition holds on the row planes in $Y^*\otimes_k E$.

These tests take polynomial time. For example test closure, then use [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18) to recognize the field and obtain explicit coordinates. One may take this field itself as the common extension for both inputs. A faithful action of a field of degree $n$ on dimension $n$ is its regular action. Over $E$ this splits into the $n$ distinct embeddings, with one-dimensional eigenspaces forming a single Frobenius orbit. Compute them by successively decomposing common eigenspaces for a basis of the algebra. Splitting polynomials which have all roots in the field is deterministic in polynomial time at fixed characteristic, for instance by the absolute trace splitting of [Residue, Section 1](Residue.md) with repeated roots removed by the gcd with $t^{q^n}-t$. The last test uses linear equations.

Decline on a failed source test, and reject a target failing a transported test. Any rational comparison must match the two cyclic lists of lines by a bijection commuting with Frobenius. There are exactly $n$ such candidates. For each one solve for an inverse transpose $f^{-t}$ mapping each column plane into its designated target plane. Use unknowns over $k$ and expand the equations over $E$ in a $k$-basis. Do the same for $g^{-t}$ on the row planes. If an invertible solution exists the corresponding solution space is a line, since composition with the inverse identifies it with the space preserving the individual planes. Require lines with invertible generators and take such generators. This inference uses the scalar test over $E$, so the rational space of preserving maps is exactly $k I$.

Compute $h$ by linear equations on the original tensors, requiring invertibility, the candidate matching and the comparison equality. Concision gives uniqueness if it exists. Any independent rescalings of $f,g$ can be absorbed in $h$, so failure with the chosen representatives excludes the candidate. On success every comparison for this candidate is uniquely
$$
            (\alpha f,\ \beta g,\ (\alpha\beta)^{-1}h),
             \qquad \alpha,\beta\in k^\times.
$$
Enumerate these choices and combine counts over the disjoint successful candidates. In particular the algorithm is sound and complete on every pair passing the sufficient tests. No probabilistic step or unknown operator from (1) enters the algorithm.

## 3. Splitting into an orbit

Index coordinates by $\mathbb Z/n$. The covectors $e_i(x)=x^{q^i}$ on the $k$-space $E$ form a basis of its dual after extension to $E$. Indeed a nonzero polynomial $\sum_i c_i x^{q^i}$ with $0\le i<n$ cannot vanish on $E$ by its degree. Consequently
$$
           A(y)=\sum_i a_i y^{q^i},\qquad
           B(x)=\sum_i b_i x^{q^i}
$$
with all $2n$ coefficients independent uniform elements of $E$, by dimension and uniqueness.

After extension, taking the trace in (1) gives
$$
  T=\sum_i e_i(z)\big( u_{0i}(x)v_{0i}(y)+u_{1i}(x)v_{1i}(y)\big),
$$
where, using the respective coordinate covectors on each side,
$$
 \begin{aligned}
 u_{0i}&=e_i, & u_{1i}&=\sum_j b_{j-i}^{q^i} e_j,\\
 v_{0i}&=\sum_j a_{j-i}^{q^i} e_j, & v_{1i}&=e_i .
 \end{aligned}
 \tag{3}
$$
These identities hold as multilinear forms since they hold on all original basis triples. All $e_i$ are cycled by coefficient Frobenius. The $2n$ pairs in (3) are highly dependent across $i$, so independence estimates for independent planes in [Equivariants](Equivariants.md) do not apply here.

## 4. Separating cubic exterior products with correlated coefficients

For each triple $S$ of distinct indices of the form $(0,i),(1,i)$ in (3), take
$$
                 w_S=\left(\bigwedge_{a\in S}u_a\right)
                          \otimes
                       \left(\bigwedge_{a\in S}v_a\right)
 \tag{4}
$$
in the same order on both sides. With failure probability $O(n^6 q^{-n})$ all these vectors are independent over $E$.

To see this, choose three indices $H_0$ for type zero and three $H_1$ for type one and let $H$ be the corresponding six tagged indices. We will separate all twenty triples in $H$ using twenty tests killing every triple outside $H$.

For test $j$ take additional triples $P_j,Q_j$ of coordinate indices, disjoint from $H_0\cup H_1$ and from all previously chosen additional indices. Write
$$
             R_j=H_0\cup P_j,\qquad C_j=H_1\cup Q_j .
$$
Choose them so every difference $r-c$ with $(r,c)\in R_j\times C_j$ outside $H_0\times H_1$ is distinct across all these new pairs and avoids every difference on $H_0\times H_1$. This is possible for all sufficiently large $n$. Choose the members of $P_j$ and then $Q_j$ one at a time. When introducing an endpoint, its new differences are distinct since the opposite endpoints are distinct. Equating any one with a previously used difference forbids just one residue. The total number of forbidden residues is bounded by an absolute constant. No coprimality property of $n$ is required.

For a triple $S$, evaluate the two determinants and multiply,
$$
 d_{jS}=
   \det\left[\,u_S\ \ u_{1,Q_j}\,\right]_{R_j}
      \det\left[\,v_S\ \ v_{0,P_j}\,\right]_{C_j}.
 \tag{5}
$$
Here each block lists columns of coefficients, with subscripts outside brackets specifying the six retained rows. Fix orders on all triples. This is the value of a linear functional on (4) by exterior multiplication with the three fixed columns on each side. If a type-zero index lies outside $H_0$, either its $u$ column vanishes on $R_j$ or its $v$ column is repeated. A type-one index outside $H_1$ is killed by the analogous test. Thus (5) vanishes for all $S$ not contained in $H$.

Condition on the coefficients of the two random blocks between $H_0$ and $H_1$, more precisely on $b_{r-c},a_{c-r}$ for those pairs. In (5) the new entries of the restricted matrices $u_{1,C_j}$ on $R_j$ and $v_{0,R_j}$ on $C_j$ are independent uniform field elements across both matrices and all trials. Indeed each uses its own fresh coefficient by the difference condition. Applying the indicated Frobenius power to an individual coefficient is bijective, so these **entries themselves** can be the polynomial variables.

The determinant of the twenty-by-twenty array of $d_{jS}$ with rows indexed by trials and columns by triples in $H$ is a nonzero polynomial in the fresh entries, of degree at most $240$. For a proof, assign a different triple $S_j\subset H$ to each row. First make the six restricted columns $u_H$ a basis in row $j$. The three type-zero columns are the first three standard vectors and the fresh lower three-by-three block of the type-one columns can be identity. The fixed entries never interfere. Likewise make $v_H$ a basis using its free block. Now set the three entirely fresh columns $u_{1,Q_j}$ equal to the restricted columns on $H\setminus S_j$, and do the same with $v_{0,P_j}$. Both determinants are nonzero on $S_j$ and vanish on all other triples of $H$. These assignments are simultaneous since the entries are independent. This proves nonvanishing.

By the elementary polynomial zero bound over $E$, the probability of singularity is at most $240q^{-n}$ even conditionally. The bound follows by induction on the number of variables, exposing all but the last and using the leading coefficient and the univariate root bound. Union bound over at most $n^6$ choices of $H_0,H_1$. Every triple of tagged indices lies in some $H$, and for each $H$ its individual coefficients in any dependence of (4) vanish by the invertible test matrix. This proves the assertion.

As in [Equivariants, Section 3](Equivariants.md), the minor expansion now shows that $I$ over $E$ is the span of all cubic monomials in the $e_i(z)$ involving at least two distinct indices. Indeed the vector of minors is the sum over triples of the associated monomial times (4), and independence lets one extract each appearing monomial. There are two columns of each label index, so exactly the pure cubes are absent. In (2) the derivative of $e_i^2 e_j$ detects the $(j,i)$ entry of $d$ by its pure $e_i^3$ term. Therefore $\mathcal D$ over $E$ is the full diagonal algebra. Its rational part is the field $E$ since Frobenius permutes these coordinates cyclically and applies the scalar Frobenius. Also each coordinate contraction has rank two by (4) and there are no label-kernel directions. Concision on the other modes follows from the full coordinate lists $u_{0i},v_{1i}$.

## 5. A random graph of a linear map has few semilinear symmetries

Use $\sigma$ for the $q$-power Frobenius on $E$ and apply it componentwise on $E^2$. With failure probability $q^{-n^2/2+O_q(n)}$, the graph
$$
              W=\{(x,B(x)):x\in E\}\ \le_k E^2
$$
has both properties below.

* The only $M\in M_2(E)$ carrying $W$ into itself are the $k$-scalar matrices.
* No $M\sigma^j$ with $M\in\mathrm{GL}_2(E)$ and $0<j<n$ preserves $W$.

The same claims hold after exchanging the two coordinates, and apply to $A$ as well. We prove a counting estimate.

Let $C$ be a $k$-linear endomorphism of a $2n$-space, all of whose eigenspaces over the algebraic closure have dimension at most $n$. The probability that a uniform $n$-space is $C$-invariant is at most $q^{-n^2/2+O_q(n)}$. Use a uniform $2n$-by-$n$ matrix $U$ conditioned to have full column rank, an event of probability bounded below by $\prod_{i\ge1}(1-q^{-i})>0$. Invariance requires $CU=UH$ for some $H\in M_n(k)$.

Over the algebraic closure write $m_{\lambda i}$ for the number of Jordan blocks of $C$ at $\lambda$ of size at least $i$. Write $h_{\lambda i}$ for the corresponding data of $H$. The dimension of the solution space for $U$ is $\sum m_{\lambda i} h_{\lambda i}$. Indeed two Jordan blocks at different eigenvalues have no intertwiner, and a pair at the same eigenvalue has intertwiner dimension the lesser size, by the cyclic generator description. Linear equation ranks do not change under extension. The same calculation gives the dimension $D_H=\sum h_{\lambda i}^2$ of the centralizer algebra of $H$.

There are at most $q^{O_q(n)}$ similarity types of $H$, by recording the degrees and coefficients of the monic invariant factors, whose degrees sum to $n$. Each type has at most $q^{n^2-D_H+O_q(n)}$ members. To see this, the proportion of units in the centralizer algebra equals that in its semisimple quotient, since the radical is nilpotent. Each matrix-algebra factor contributes a fraction at least $\prod_{i\ge1}(1-q^{-i})$. There are at most $n$ factors, since a faithful module of dimension $n$ contains all simple types among its radical layers. For the last assertion, a factor idempotent missing on every layer would lift to a nonzero idempotent acting nilpotently, impossible. Idempotents lift by iterating $x\mapsto3x^2-2x^3$ from any lift. The orbit formula for similarity now gives the bound.

For each type, summing the unconditioned probabilities over its members gives an exponent at most
$$
 \begin{aligned}
      -2n^2+n^2+\sum(m_{\lambda i}h_{\lambda i}-h_{\lambda i}^2)
           +O_q(n)
      &\le -n^2+\tfrac14\sum m_{\lambda i}^2+O_q(n)\\
      &\le -n^2/2+O_q(n).
 \end{aligned}
$$
The last inequality uses $m_{\lambda i}\le n$ and $\sum m_{\lambda i}=2n$. This proves the estimate after the count of types and conditioning. A uniform graph is a uniform $n$-space conditioned on projection to the first coordinate being invertible. This event again has probability bounded below by a positive constant, by counting the $q^{n^2}$ graphs among the Gaussian binomial number of spaces.

For $C=M$ with $M$ an $E$-linear two-by-two matrix other than a $k$-scalar, the eigenspace bound holds. Over the algebraic closure the $n$ embeddings give $n$ two-dimensional blocks. If $M$ is nonscalar over $E$, each contributes at most one per eigenvalue. For a scalar of field degree $a>1$ any one eigenvalue occurs with multiplicity at most $2n/a$. For $C=M\sigma^j$ with $M$ invertible and $0<j<n$, Frobenius permutes the two-dimensional blocks with cycles of length at least two. An eigenvector on each cycle is determined by its component in one block since the transition maps are invertible. Hence the bound holds there too. There are at most $n q^{4n}$ candidate operators. A union bound proves the two properties.

### Consequences for the planes

The column plane of index zero in (3) is spanned by the maps $x\mapsto x$ and $x\mapsto B(x)$ as $E$-valued covectors. If a rational endomorphism of $X^*$ preserves every column plane, let $F$ be its dual on $X$. Preservation of the zeroth plane gives
$$
                 (F(x),B(F(x)))^t=M(x,B(x))^t
$$
for an $E$-linear matrix $M$. The graph property forces $M$ to be $k$-scalar, hence $F$ is scalar. The endomorphism space over the extension or algebraic closure is also scalar. Indeed its defining space is stable under Frobenius, which permutes the planes. A reduced row echelon basis of any Frobenius-stable subspace of a rational coordinate space is fixed by Frobenius by uniqueness, hence rational. The same argument applies on the row side. This verifies the last algorithmic test.

Likewise an invertible rational map taking the zeroth plane to the $j$-th would give the same equation with $\sigma^j$ applied to the right-hand column before $M$. Here $M$ is invertible since both planes have dimension two and the map is invertible. The second graph property therefore forbids nonzero cyclic shifts. Every rational self comparison has scalar first and second modes and then by concision the compensating scalar on the third.

An infinitesimal symmetry on the third mode lies in (2) by minor expansion over the dual numbers. Thus it is diagonal over the splitting field. Each coordinate contraction consequently satisfies $P^t M_i+M_i Q=c_iM_i$ for the infinitesimal maps $P,Q$ on the other modes. This forces individual column and row plane preservation by $P^t,Q^t$ respectively. Both are scalar, and all $c_i$ agree. In particular each pair adjoint consists of scalar pairs.

For the geometric assertion when $n$ is a prime power $\ell^a$, consider the subgroup $H$ of permutations of the column planes induced by geometric linear isomorphisms. They are distinct planes on the event (4), since any three tagged columns are independent. Frobenius normalizes $H$ as the cycle $\tau$ of length $n$. If $H$ is nontrivial, all its orbits have the same size greater than one by transitivity of $\tau$ on the indices. Their size divides $n$ and divides $|H|$. Thus $\ell$ divides $|H|$. Conjugation by $\tau$ has orbits of $\ell$-power size on $H$, so the number of commuting elements is divisible by $\ell$ and includes the identity. A nonidentity one must be a cyclic shift, because the centralizer of an $n$-cycle is the group it generates. For this proposed shift the linear space of maps carrying each plane into the prescribed image is a line, by composition with a geometric solution and individual scalar preservation. It is Frobenius-stable, thus has a rational invertible generator. This contradicts exclusion of nonzero rational shifts. So $H$ is trivial. Every geometric tensor automorphism must match the label lines by (2), and therefore induces such a column permutation. It fixes all of them and is scalar by the two individual plane tests and concision.

## 6. Uniform rational slices

For fixed $x\ne0$, the map $y\mapsto x A(y)+B(x)y$ is a uniform $k$-linear map because the first term is uniform even after conditioning on $B$. Nondegeneracy of the trace pairing gives a uniform matrix on $Y,Z$. Similarly for any fixed nonzero $y$. For fixed $z\ne0$, conditional on $B$, the map $A\mapsto ((x,y)\mapsto\operatorname{Tr}(zxA(y)))$ is a linear bijection onto the space of bilinear forms. This proves the third uniformity assertion.

For a uniform square matrix the probability of nullity at least $r$ is at most $C_q q^{-r^2}$, by a union bound over the $r$-spaces in the kernel with $C_q=\prod_{i\ge1}(1-q^{-i})^{-1}$. Take $r=\lceil\sqrt{2n}\rceil$ and sum over the at most $3q^n$ rational slices in all modes. Except with probability $O_q(q^{-n})$ they have the asserted minimum rank. For independent uniform $x,y$, conditioning on $x$ now gives
$$
       \Pr[T(x,y,-)=0]\le q^{-n}+q^{-(n-r)} .
$$
Taking the negative logarithm to base $q$ gives the analytic rank bound. Combining the three probability estimates proves the theorem.

The distinction between the marginal distribution and the joint distribution is essential. The detector (2) looks across all slices at once. Even though every individual nonzero rational slice in (1) has the uniform law, the cubic span remembers a single Frobenius orbit of low-rank directions over the extension. We have no reason to expect this orbit for independent uniform entries, and the unrestricted reduction remains open.

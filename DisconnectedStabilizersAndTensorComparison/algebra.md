# Components over different fields and comparison with a disconnected stabilizer

## 1. Statements

Work with the dense systems and simultaneous determinant equations of the [full-order certificate](../UnambiguousTensorComparison/counting.md). This includes general and special linear comparison over any explicitly presented finite field $k=\mathbb F_q$ of characteristic $p$. Use the original integer determinant exponents on every field extension. Write $\mathbf H$ for the reduced geometric source stabilizer, $\mathbf C=\mathbf H^\circ$, $A=\mathbf H/\mathbf C$, $b=|A|$, $d=\dim\mathbf C$ and $n$ for the total dimension of the named spaces. Write $F$ for $q$-power Frobenius. We distinguish $b$ from the rational component count $|A^F|$.

Here and below we use the full-order theorem and the [span recovery procedure, Section 1](counting.md) with their hypotheses. In particular every accepted record gives a divisor of the actual order. At the full order the record is unique and the span procedure is exact. We will not rely on its answer below full order.

**Theorem 1.** Suppose that on positive instances the following conditions hold.

1. We have $d$, for example from smoothness of the original stabilizer scheme and linearization at identity. More generally a unique procedure for $d$ suffices.
2. A fixed polynomial bounds $b$. We have the binary length of $b$ or, more generally, a polynomial-time test on positive integers that accepts $b$ and rejects its proper divisors.
3. There is a prescribed representation $\rho$ of the ambient product on $W$ given by a polynomial-size explicit direct sum of tensor products of named spaces and duals, allowing a trivial summand. It satisfies
$$
   R=\operatorname{span}_{\bar k}\rho(\mathbf C),\qquad
   \{g\in\mathbf H : \rho(g)\in R\}=\mathbf C.                         \tag{1}
$$

Then comparison has a UP verifier. In fact, one recovers the entire multiplication table of $A$ with its Frobenius permutation, in one specified labeling with a unique certificate. There is no need for a prior description of the Frobenius action, a bound on the number of generators of $A$, a common field splitting all components, or the value of $|A^F|$. The order test in item 2 can be replaced by the following structural test. On finite groups with a distinguished automorphism it is isomorphism invariant, accepts $(A,F)$, and rejects every proper subquotient formed by an $F$-stable subgroup and an $F$-stable normal subgroup of it, with induced automorphism. Here proper means of order less than $b$. The test may also use the input. An order interval containing $b$ with ratio strictly below two or a known value of $\Omega(b)$ is sufficient by Lagrange's theorem. All auxiliary data used on positive instances must be prescribed, determined by a fixed procedure, or uniquely certified.

**Theorem 2.** There is a separate method for unbounded component counts. Let $H=\mathbf H(k)$ and suppose we know $|P|$ for a normal Sylow $p$-subgroup $P$ of $H$ on positives. In particular this holds when $\mathbf C$ is unipotent with known dimension and $p\nmid |A^F|$. Form on each named space the ascending flag of successive common fixed spaces for $P$, and let $G$ be the image of $H$ on their grades. Either of the following conditions on positives suffices for UP.

* $G$ is abelian and its action over the algebraic closure is multiplicity-free **on each individual grade**.
* The field size is bounded. For a fixed $c\ge 1$ suppose $G$ has nilpotence class at most $c$. For the $c$th lower central subgroup $\gamma_c(G)$ beginning with $\gamma_1(G)=G$, require that each of its isotypic spaces over $k$ on each individual grade have bounded dimension over $k$.

There is no supplied order of $G$, geometric component size bound or bound on the number of grades. The second assertion allows nonabelian $G$. Its proof admits other subgroup constructions spelled out in Section 6.

These are promise results whenever the conditions are promises. They give ordinary UP inclusions on languages for which the conditions are guaranteed on all positive inputs. No unique recognition of the promises themselves is asserted.

## 2. Three elementary tools

**Point counts.** For an extension field of size $Q\ge 8\max(1,n)$ put
$$
 I(Q)=\left[Q^d(1-Q^{-1})^n,\
          Q^d(1+Q^{-1})^n/(1-n/Q)\right].
$$
The interval contains $|\mathbf C(\mathbb F_Q)|$ and has upper-to-lower ratio strictly below two by [the connected-group estimate, Section 7](../UnambiguousTensorComparison/counting.md). Each geometric component stable under the corresponding Frobenius contains a rational point by [Lang's theorem](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf) applied to $\mathbf C$. Thus
$$
             |\mathbf H(\mathbb F_{q^j})|
                  = |A^{F^j}|\, |\mathbf C(\mathbb F_{q^j})| .       \tag{2}
$$

**Degree bounds.** Work in affine coordinates for the matrices and their inverses, imposing the inverse equations. All defining conditions are polynomial in these coordinates. Determinants with negative powers use inverse matrices. A common bound $D$ on the degrees of all equations and all entries of $\rho$, increased to at least two, has polynomial bit length. The number $s$ of scalar defining equations of the original stabilizer is polynomial. In particular $D$ can be bounded without expanding binary determinant powers. Let $\Delta=D^s$.

The sum of the degrees of the irreducible geometric components of $\mathbf H$ is at most $\Delta$. Cutting any one of them by a polynomial of degree at most $D$ which does not vanish identically produces degree sum at most $D$ times its degree and dimension at most $d-1$. We use the affine Bézout inequality and the affine point bound for varieties over an extension field, as in [Lachaud and Rolland, Section 2](https://arxiv.org/pdf/1405.3027#page=3). The latter bounds the number of $\mathbb F_Q$-points of an irreducible variety of dimension $e$ by its degree times $Q^e$, even if it is not defined over that field. The components here are irreducible since they are translates of a connected smooth algebraic group over the algebraic closure.

In what follows take
$$
                  Q\ge 8\max(1,n),\qquad Q>4 D\Delta.                \tag{3}
$$
The field degree required for (3) is polynomial. Two consequences will be useful.

* The $\mathbb F_Q$-linear span of $\rho(\mathbf C(\mathbb F_Q))$ is the form of $R$ over that field. Otherwise a linear form vanishing on the rational matrices but not identically on the geometric image would cut out at most $D\Delta Q^{d-1}$ points on $\mathbf C$, below the lower end of $I(Q)$. The space $R$ is defined over $k$ since its unique reduced echelon coordinates are Frobenius invariant.
* For a proposed unital subalgebra $R'$ of $\operatorname{End}(W)$ defined over $k$, let $\mathbf K$ be the subgroup of $\mathbf H$ with $\rho(g)\in R'_{\bar k}$. This is a subgroup since inverses of invertible elements of a unital matrix subalgebra belong to the subalgebra. If $|\mathbf K(\mathbb F_Q)|$ reaches the lower end of $I(Q)$, then $\mathbf C\le \mathbf K$. Otherwise $\mathbf K$ cannot contain any entire component of $\mathbf H$, since products of the inverse of a point in a component with that component give $\mathbf C$. On each component at least one of the linear membership equations pulled back along $\rho$ cuts its dimension. Summing the point bounds gives at most $D\Delta Q^{d-1}$ points. For $d=0$ an actual dimension drop gives the empty set, and both conclusions also follow directly.

**Marking a subspace.** A comparison can enforce
$$
                          \rho(g)R'=U
$$
for a given subspace $U$ of the same dimension, using left multiplication on matrices. Indeed identify matrices with a tuple of columns in copies of $W$. Give $R'$ a named coordinate space and use its basis inclusion into this column tuple as a list of tensors. On the other side use the basis inclusion of $U$. The new general linear factor is uniquely prescribed by the transport equation, because the target inclusion is injective. Leave this factor out of determinant tests. The arrays have polynomial size. On self-comparison this marking gives precisely $\mathbf K$, with unchanged order. The construction works without a choice of a basis for a geometric component. All subspace bases use fixed echelon rules.

## 3. Certifying the correct span using component labels

Let $B$ be the polynomial bound on $b$ and take $T>B$ a prime such that $q^T$ satisfies (3). This is possible in polynomial degree by the prime number theorem, using a fixed first choice. Write $k_j=\mathbb F_{q^{Tj}}$ for $1\le j\le B$.

First guess $R'$ over $k$ in unique coordinates and check the unital algebra condition. Over $k_1$, use the one-sided full-order verifier on the system marked by $R'$, requiring its reported integer in $I(q^T)$. Require also that its span output for the representation $\rho$ on the original factors agree with $R'_{k_1}$. This output is used as an equality test only. For any passing record the actual marked order reaches the lower end of the interval, so
$$
                               \mathbf C\le\mathbf K .
$$
The inclusion could still be strict. In particular the marked record might be below full order. The next step rules this out independently of the span output.

Require a list of at most $B$ distinct labels. A label consists of $j$ and a subspace $U$ over $k_j$ in reduced echelon coordinates of dimension $\dim R'$. Its following properties must be verified.

1. Its least positive period under $F^T$ on subspaces is $j$. This is tested on the echelon entries. Sort by $j$ and that encoding.
2. A marked comparison from $R'$ to $U$ over $k_j$ on the original self-system succeeds, with a reported order in $I(q^{Tj})$.
3. $R'U=U=UR'$, with products of subspaces meaning the span of all matrix products. Use the appropriate scalar extensions of the spaces.

Require the identity label $R'$, closure under multiplication of subspaces, and closure under $F$. Check the specified order test on the list length, or the structural test on the resulting multiplication table and Frobenius permutation.

For the field bookkeeping use the [uniquely verified field models](../FiniteFieldTensorEPAudit/circuits.md). For each prime power in the degrees take one compatible tower over $k$ along that prime. Form each composite field by tensoring over $k$ in fixed order the fields of the maximal prime-power degrees dividing that degree. Factors have pairwise coprime degrees and the tensor product is a field. One can choose compatible embeddings of all these towers in an algebraic closure, so the comparisons are coherent. To check a product against a candidate label it suffices to form the field of degree $T\operatorname{lcm}(i,j,l)$ over $k$ for their three indices, at most $TB^3$. Inclusions use the fixed towers. Different indices cannot label an identical subspace because of the least-period test. Products and Frobenius images are compared after echelon reduction. These calculations do not require a field of degree divisible by every label period at once.

**Soundness of this step.** Work on geometric points. Let $\mathbf N$ be the normalizer of $R'$ inside $\mathbf H$ under conjugation by $\rho$. The subgroup $\mathbf K$ lies in $\mathbf N$ and is normal in it. Condition 2 gives some $g\in\mathbf H$ with $U=\rho(g)R'$. Condition 3 implies
$$
                R'\rho(g)\ \subseteq\ \rho(g)R',
$$
because the algebra is unital. Dimension gives equality, so $g\in\mathbf N$. Two such subspaces coincide exactly for the same coset modulo $\mathbf K$. Moreover for $g,h\in\mathbf N$ one has
$$
                  (\rho(g)R')(\rho(h)R')=\rho(gh)R' .
$$
The set of labels is therefore an $F$-stable subgroup of $\mathbf N/\mathbf K$. This quotient is an $F$-stable subquotient of $A$ because $\mathbf C\le \mathbf K$. Its size divides $b$. The list length likewise divides $b$. Either version of the test forces equality to $b$, and hence
$$
                       \mathbf K=\mathbf C,\qquad \mathbf N=\mathbf H.
$$
In particular the record on $k_1$ now has full order. Indeed its actual order belongs to $I(q^T)$, and a proper divisor cannot also belong to the interval. Consequently its span output is correct. By Section 2 it equals the form of $R$, forcing $R'=R$. This use of the component list before assuming equality of the span is essential.

**Existence and uniqueness.** At $R'=R$, normality of $\mathbf C$ in $\mathbf H$ makes $\mathbf N=\mathbf H$ and (1) gives $\mathbf K=\mathbf C$. For each component $g\mathbf C$ take $\rho(g)R$. These subspaces are distinct and Frobenius acts precisely by its permutation of $A$. Every period under $F^T$ is at most $b$ and equals the period under $F$, since $T$ is prime and larger than $b$. A component of period $j$ has a $k_j$-point by Lang, so condition 2 succeeds. The marked stabilizer has order $|\mathbf C(k_j)|$ in $I(q^{Tj})$, forcing exactly one word per comparison. The ordered list of all labels is intrinsic. This proves unique recovery of $A$ and $F$, with its full table even if the action of $F$ is nontrivial.

## 4. From the table to the base order

Count $a=|A^F|$ from the permutation. For every prime $j>B$ the fixed sets of $F$ and $F^j$ on $A$ are equal. Choose distinct such primes with $q^j$ satisfying (3), taking one more than the binary length of the order of the base ambient group. They have polynomial size. For each $j$ apply the original one-sided order verifier over $\mathbb F_{q^j}$ requiring its reported order to lie in
$$
                                  a I(q^j).
$$
By (2) this forces the exact order and one word. The action of $F$ on $\mathbf H(\mathbb F_{q^j})$ has all nonfixed orbits of size $j$, so
$$
           |\mathbf H(\mathbb F_{q^j})|\equiv |H| \pmod j .
$$
The Chinese remainder theorem determines $|H|$ uniquely within the base ambient order bound. Use the base comparison verifier at this order. On positives all auxiliary records and the base record are unique. On negatives an actual base comparison would still be necessary, regardless of what the preceding records say. This proves Theorem 1.

**Examples of the geometric hypothesis.**

* Every finite reduced stabilizer satisfies (1) using the natural direct sum with a trivial line. Then $R$ consists of scalar matrices, and the trivial line forces the scalar to be one.
* Suppose $\mathbf C$ is unipotent and $p\nmid b$. Take the same representation. Over the closure $\mathbf C$ is simultaneously upper unitriangular. In its span every matrix has constant diagonal, with that constant read on the trivial line. Hence any element of $\mathbf H$ whose image belongs to the span is unipotent and has $p$-power order. Its component must be trivial.
* Take the stabilizer of the multiplication tensor of a product of identical full matrix algebras under algebra isomorphism, with the natural algebra space and a trivial line. The connected group of inner automorphisms is block diagonal on the factors. The other components permute factors nontrivially, so their matrices are outside the span. The component group is symmetric, including in characteristics dividing its order. Twisting the product by field descent can change Frobenius on the factors. The polynomial bound on $b$ must still be respected for Theorem 1.

The component test remains a genuine restriction. For coordinatewise multiplication together with graph adjacency, the geometric group on points is the graph automorphism group and Frobenius acts trivially. Condition (1) holds in that example. An order bound alone supplies no certificate that an arbitrary listed subgroup is the full one.

### One large prime degree suffices after the label step

There is also a direct way to read the order over $k$ from just one further field. The same argument recovers a point-count polynomial. On the reductive quotient of $\mathbf C$ take a rational Borel pair, with torus of absolute rank $r\le n$, Weyl group $W_0$, and $l$ positive roots. Write $u$ for the dimension of the unipotent radical of $\mathbf C$. Frobenius on the torus character lattice is $q\theta$, with $\theta$ an integral automorphism of finite order. Its action on the roots induces the diagram action on $W_0$. Every prime divisor $v$ of the order of $\theta$ satisfies $v-1\le r$, since a power of $\theta$ has order $v$ and requires the prime cyclotomic polynomial in its rational characteristic polynomial. For any prime $j>n+1$ the Weyl fixed sets for $F$ and $F^j$ are therefore identical. Also $\theta^{-j}$ and $\theta^{-1}$ have identical characteristic polynomials by Galois conjugacy of roots of unity.

The torus and Bruhat count in the connected-group estimate consequently gives
$$
    P(t)=t^{u+l}\det(tI-\theta^{-1})
                \sum_{w\in W_0^F}t^{\ell(w)},\qquad
    |\mathbf C(k)|=P(q),\qquad |\mathbf C(\mathbb F_{q^j})|=P(q^j).
$$
This polynomial has integral coefficients of absolute value at most $2^n(n^2)!$. Indeed the determinant has coefficient absolute sum at most $2^r$ by its unit-modulus roots. The Weyl group acts faithfully on the roots, whose number is at most $n^2$ by the ambient dimension. Choose one prime $j>\max(B,n+1)$ with $Q=q^j$ satisfying (3) and exceeding twice that coefficient bound. This still has polynomial degree. From the full order selected in $aI(Q)$ divide by $a$ and read off $P$ by successively taking the centered residue modulo $Q$, subtracting it and dividing by $Q$. The size bound forces each coefficient. The base order is $aP(q)$. This procedure does not require constructing the rational Borel pair.

### Additional separating representations

The representation in (1) may be specified by a polynomial-size sequence of tensor constructions and prescribed invariant subquotients, provided every intermediate table has polynomial explicit size. Introduce a named space for each step, with an additional general linear factor and tensors marking the maps defining the step. For a tensor product or direct sum mark the standard identification or the summand inclusions. For a dual use the perfect pairing. For a subspace use its injection, and for a quotient use its projection. The action on the additional space is forced uniquely by the earlier ones. In this assertion any subspace used must be invariant under all geometric elements of the original stabilizer. A one-dimensional space can also realize any product of integer determinant powers by a determinant equation equating its scalar to that product.

These are constructions on the one-sided source system only. On the reduced geometric group the projection from the expanded stabilizer is an isomorphism. The inverse is regular since the operations use tensor and dual actions and restrictions or quotients via fixed linear splittings. Thus $d$ and the Frobenius group on components stay the same. Use the dimension from the original system, with the ambient size and degree bounds for the expanded one. Use the final designated named spaces as the direct sum for span recovery. For example, in fixed characteristic $p$ take the symmetric power as a quotient of the tensor power of order $p$, then the subspace spanned by the $p$th powers of basis vectors. Its action raises matrix entries to the $p$th power. Iteration implements polynomially many Frobenius twists without tensoring all slots simultaneously.

The structural test can sometimes require just one nonidentity label. Suppose $(A,F)$ has no proper nontrivial $F$-stable subgroup. Then its only smaller $F$-stable subquotient is trivial. This applies in particular to a nontrivial cyclic component group of unknown prime order within the polynomial bound. More generally the test may require nonsolvability when $A$ is a nonabelian simple group all of whose proper subgroups are solvable. In that case every proper subquotient is solvable. On the polynomial-size explicit table the derived series is computed by repeated subgroup generation.

## 5. An abelian quotient with unknown order

We now prove the first assertion of Theorem 2 in a stronger form. On each grade $V_i$ one may prescribe any efficiently decidable condition on the multiset of multiplicities of distinct geometric characters, satisfied by the true multiset and by **no proper coarsening** of it. Coarsening means partitioning the entries into nonempty parts and replacing each part by its sum. For example, for a specified positive integer $m_i$, all multiplicities on grade $i$ may belong to
$$
                               [m_i,2m_i).
$$
A merge of even two entries then violates the upper bound. There is no restriction on the size of $m_i$. The multiplicity-free case uses $m_i=1$. A known number of distinct characters on each grade works as well.

First guess the intrinsic $p$-group code of $P\le H$, check membership of its generators and the prescribed order by the [prime-group procedures](../FiniteFieldTensorEPAudit/structure.md). A normal Sylow subgroup is unique. If the ambient group has order one use direct comparison, and omit any zero spaces throughout. If $\mathbf C$ is unipotent with known $d$ and $p\nmid |A^F|$, the order is $q^d$ by (2) and the split series of a connected unipotent group over a perfect field. The common fixed space flags of $P$ are invariant under $H$. The kernel in $H$ on their grades contains $P$ and is a $p$-group, hence equals $P$. This gives a faithful representation of $G=H/P$ on the direct sum of grades. In particular $G$ has order prime to $p$.

On each grade guess a reduced commutative unital algebra $E_i\subseteq\operatorname{End}_k(V_i)$ by an echelon basis. Put $E=\prod E_i$ acting grade by grade. On the specified flags consider
$$
                                K=G\cap E^\times .
$$
By the [graded section lemma](../FiniteFieldTensorEPAudit/circuits.md) we have $|K|$ with one transcript. Require
$$
                            E_i=k[\operatorname{pr}_i K]              \tag{4}
$$
on every grade. One can test (4) without generators of $K$. For each maximal proper unital subalgebra of $E_i$, replace that one factor by the subalgebra and require a strict drop of the section count. These maximal inclusions are covered by restricting one field factor to a maximal proper subfield or identifying two isomorphic field factors through an isomorphism. Indeed a subalgebra of a product of fields is reduced. Each projection to an original field uses a single field factor of the subalgebra. If it is not onto there is a subfield restriction. If all are onto and use different factors, the subalgebra is full. A repeated factor forces an identification. The list is polynomial by finite-field theory. The trivial one-dimensional algebra needs no proper subalgebra check.

The multiplicities of $E_i$ are read over $k$ itself. For each primitive field idempotent $e$ include $\dim_k(eV_i)/[eE_i : k]$ with $[eE_i : k]$ repetitions. Over the closure these are exactly the dimensions of the simultaneous character spaces of $\operatorname{pr}_i K$ by (4). Require the prescribed condition on this multiset.

Since $K\le G$ and $G$ is abelian of order prime to $p$, its character spaces refine those of $K$. Each $K$-space is precisely a sum over a fiber of character restriction. Hence the coarsening test forces equality of the two decompositions. A commuting diagonalizable group spans the full independent scalar algebra on its distinct character spaces after extension. Indeed its span is a unital algebra separating those characters, and the coordinate idempotents follow by products of linear interpolation factors separating a fixed character from each of the others. Equality of the spans descends by linear rank. Thus $E_i=k[\operatorname{pr}_iG]$ for every $i$. Conversely these choices give $K=G$ and pass. This forces a unique tuple of algebras and gives $|H|=|P||K|$. Finish with the base full-order comparison. Observe that independent scalar groups on the grades served merely as the ambient section. The actual $G$ may correlate the scalars across arbitrarily many grades.

## 6. Central subgroups of nonabelian grade images

Keep the same $P$ and grade construction and suppose $q$ is bounded. Let $\nu$ be a fixed subgroup construction such that
$$
           K\le G\ \Longrightarrow\ \nu(K)\le\nu(G),\qquad
           \nu(G)\le Z(G).
$$
Assume $\nu(K)$ can be generated from generators of $K$ in polynomial time for the groups encountered below, with fixed choices or unique transcripts. Only centrality of the true $\nu(G)$ is assumed. Suppose that each isotypic space of $\nu(G)$ over $k$ on every grade has dimension bounded by a fixed $D_0$. Here $\nu(G)$ is abelian of order prime to $p$.

Guess reduced commutative unital $E_i$ as in Section 5, requiring each primitive field summand $eV_i$ to have dimension at most $D_0$ over $k$. Now compute the whole group
$$
               K=G\cap\prod_i C_{\mathrm{GL}(V_i)}(E_i).
$$
We explain the bounded-block computation. In each grade the centralizer of $E_i$ is the product of the invertible $eE_i$-linear groups on $eV_i$. In the original flags allow all strict upper blocks and exactly these block diagonal groups. A basis adapted to the flag and these direct summands is obtained by echelon rules. Refine the flags by ordering the summands within each grade, retaining zero off-diagonal entries between different summands of the same old grade. Each allowed diagonal group has bounded order and can be listed. The strict kernel remains the one for the old flags.

Use [the bounded-width argument, Lemma 3](../UnambiguousTensorComparison/structure.md) with these diagonal groups. For clarity, its chain strips one bounded diagonal image at a time, then strips allowed upper entries by increasing distance above the diagonal. The prohibited entries within old grades stay zero. The same bounded-index stripping and closure checks compress all generating sets. The data levels come from the refined ordered summands. The strict kernel raises levels and diagonal actions preserve each summand. The diagonal action on any tensor summand has polynomial image size even for variable arity, since $j$ factors of dimension at least two cost at least $2^j$ entries and contribute at most a fixed constant to the power $j$ possible actions, while all line factors contribute only one combined scalar. The displacement on each summand is an additive homomorphism on the kernel of this small image once the preceding summands have been fixed. The kernel and its zero-displacement generators are therefore obtained as in that lemma. Determinant equations use the same bounded scalar images. This gives generators and order of the preimage of $K$ in $H$. Projecting gives generators of $K$.

Require
$$
                          E_i=k[\operatorname{pr}_i\nu(K)]
$$
by ordinary linear span closure. This check uses the computed whole centralizer section. In particular it prevents a proper subgroup with the same centralizer from certifying its own order. Monotonicity shows that $\nu(K)\le\nu(G)$ centralizes $G$, so the verified $E_i$ commute with all of $G$ on their grades. It follows that $K=G$. This forces all the $E_i$ and the order. Conversely taking the algebras of $\nu(G)$ works, since the field summands are exactly the isotypic spaces. The full-order verifier finishes as before.

For the second assertion of Theorem 2 take $\nu(K)=\gamma_c(K)$. Subgroups preserve inclusion at every step of the lower central series. With generators of $K$ and $\gamma_i(K)$, form commutators of generating pairs and take normal closure in $K$. This generates $\gamma_{i+1}(K)$ since those relations force the two subgroups to commute in the quotient. Normal closure uses adjunction of conjugates and compression in the bounded diagonal product. Strict growth doubles order, giving polynomial cost. The proof applies also to a prescribed polynomially bounded series depth. This proves Theorem 2.

The two approaches have different limitations. Section 3 selects connected data by checking enough distinct component labels. It cannot certify a complete list from an upper bound on their number alone. Sections 5 and 6 allow exponentially many components but require specific information about the normal Sylow subgroup and its grade action. None of the tests in this note forces the unrestricted full order.

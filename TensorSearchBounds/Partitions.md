# From polynomial observations to coset partitions in tensor isomorphism

Let $k=\mathbb F_q$ be fixed. For two three-tensors, let $X$ denote the set of ordinary comparisons, with three independent invertible changes of basis, and let $D$ be their joint determinant map. The problem is to determine the exact number of comparisons over each value of $D$. The all-one entry tests special-linear tensor isomorphism.

**Informal results.** The procedure here uses ordinary tensor isomorphism (TI) for decision. It allows scalar tests on a comparison without enumerating the possible images of a whole vector. It has three parts.

1. A matrix space bounding the possible comparisons in a cell of a test gives one subspace constraint. This is the strongest such constraint verified by the forward and inverse inclusions in Section 1, even allowing arbitrary multiplicities of the representation. Iteratively merging cells whose constraints intersect gives the finest disjoint partition certified in this model.
2. Successive partitions can have cells of **different sizes with different stabilizers**. A deterministic algorithm still finds witnesses, obtains generators, and counts exactly using only polynomially many TI queries if the certified searches of Section 3 succeed. The number $r$ of cells at any node may satisfy $r\log(r+1)=O(\log N)$ for input size $N$. The success test requires no knowledge of the comparison group or of the sizes of the cells.
3. In a restricted model with an unknown matrix and only coset queries defined by equations of degree at most $d$ in its entries and inverse entries, the threshold for detecting the determinant by one query is $\lceil n/2\rceil$. Below that threshold even adaptive randomized tests require exponentially many queries. This is a limitation on that access model. It leaves arbitrary use of the input tensors and unrestricted TI reductions open.

Every strict refinement halves the current comparison count or better. The test may stall if no observation in the menu yields a strict split. In particular the result does not settle [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135).

## 1. The strongest subspace constraint verified by a matrix space

At any stage let $X$ be the current set of comparisons, possibly with earlier isomorphism constraints. If nonempty, $X=xG$ for the current source automorphism group $G$. A **pin** prescribes the image of a vector or subspace. Take a representation $\rho$ on a space $W$ formed from direct sums of tensor words on the original spaces and their duals. Include the empty word. Use coordinates at both ends. Require a linear operation $m\mapsto m^\sharp$ on the word matrices with
$$
 \rho(x)^\sharp=\rho(x)^{-1}.
$$
One can include all words of length at most a fixed $d$, transposing blocks after interchanging the letters with their dual letters. Any matrix of interest is then block diagonal. For a matrix space $M$ write $M^\sharp$ for its image. Products of spaces mean linear spans of products.

Suppose a subset $Y\subseteq X$ of interest satisfies $\rho(Y)\subseteq M$. No exactness is assumed. Compute the unital matrix algebras and modules
$$
 A=\operatorname{alg}(1,M^\sharp M),\quad C=M A,\qquad B=\operatorname{alg}(1,MM^\sharp),\quad E=M^\sharp B.
$$
These are found by repeated span and multiplication in dimension at most $(\dim W)^2$. Define
$$
 P_X(M)=\{x\in X \mid \rho(x)A=C,\ \rho(x)E=B\}.
$$
Bundle these as one subspace pin on the ordered direct sum using left multiplication on lists of columns, i.e. a direct sum of copies of $W$. If either pair of dimensions differs, take the empty set.

**Lemma.** The pin contains every $x\in X$ with $\rho(x)\in M$. It implies every subspace pin
$$
 \rho(x)^{\oplus s} U=V
$$
with $\dim U=\dim V$ verified by the two linear tests
$$
 m^{\oplus s} U\subseteq V,\qquad (m^\sharp)^{\oplus s} V\subseteq U\qquad(m\in M).
 \tag{1}
$$
Moreover the defining two inclusions for each of our pins hold on $M$.

**Proof.** The latter inclusions are $MA\subseteq C$, $M^\sharp C\subseteq A$, $ME\subseteq B$ and $M^\sharp B\subseteq E$. For $m=\rho(x)\in M$, these give $mA\subseteq C$ and $m^{-1}C\subseteq A$, proving equality. The second pin follows the same way. For any pin satisfying (1), $A$ acts on $U$ by the repeated action since $M^\sharp M$ preserves $U$. Consequently $C$ sends $U$ into $V$. If $x\in P_X(M)$ then $\rho(x)\in C$ by applying the pin to the identity matrix in $A$. Invertibility and equality of dimensions now give the claimed pin. This also handles any conjunction of pins satisfying (1). $\square$

The construction is monotone even with the dimension checks. If $M\subseteq M'$ then $C\subseteq C'$ and $E\subseteq E'$. Every $x\in P_X(M)$ satisfies $\rho(x)\in C$ and $\rho(x)^{-1}\in E$ by the two pins applied to the respective identity matrices. The forward and backward inclusions (1) for the pins associated to $M'$ therefore hold on $x$, since $C'$ implements forward inclusions and $E'$ backward ones by the same multiplication argument. This gives equality on both pairs of spaces and proves $P_X(M)\subseteq P_X(M')$.

### Realizing the tests by TI

Pins are imposed on the original comparison. The empty word is a fixed line, duals are forced by evaluation pairings into it and words by the canonical bilinear tensor product maps, whose images span. Use inclusions for sums and subspaces. A vector can be fixed by an arrow from the fixed line. Only polynomially many extra spaces are needed for bounded word length. To make the number of tensors constant, give each space and each occurrence of a space in an arrow or vector a separate summand in a common direct sum. Use a coordinate space on the summand indices, fixed by marking its first basis vector and its forward shift. A bilinear map lets the coordinate basis act by the summand projections. One linear map gives the identity links from spaces to occurrences. Another collects unary arrows, a bilinear map collects the binary arrows on their distinct occurrences with zero mixed terms, and a single vector collects all vector pins. This gives a fixed number of tensors of order at most three. Apply [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). In particular one can test nonemptiness of any intersection of polynomially many specified pins with the original comparison set. One can translate a pin on the target by a known automorphism by applying its word matrices to the specified target subspaces.

## 2. Computing a disjoint partition

Choose a list of observations of bounded total degree in entries of the three comparisons and their inverses. For example one may choose a single row of linear tests on an unknown matrix, or several entries tested together. Enumerate the possible output strings $i$, say at most $r$ strings. An observation partitions $X$ into subsets $Y_i$. Its individual equations need not themselves be pins.

Compute a matrix space $M_i$ for each string as follows. Use independent entries for the comparisons and inverses. Use the mutual inverse equations, the pencil equations $h A(v)=B(fv)g$ on basis vectors of the label space, earlier pin equations, the observation equations at $i$ and the field equations when within the degree bound. For a pin use inclusion in the prescribed subspace in bases of the two spaces of equal dimension. Use the original variables and express all word entries as monomials. Fix a constant $d$ bounding these degrees and the degrees of observations. The auxiliary spaces for TI packing are never new variables here.

Take the span of these relations to degree $d$, closing under multiplication by a variable whenever the polynomial being multiplied has degree below $d$, including after cancellation. This is a polynomial-size linear space $J_i$, by direct linear algebra, as in the approach of [Derksen](https://arxiv.org/abs/1012.2081). Use all words of length at most $d$ for $\rho$. Apply each linear functional annihilating $J_i$ to the word matrix entrywise. Their images form $M_i$, containing every $\rho(x)$ for $x\in Y_i$ by evaluation. The empty word gives the constant entry, so affine equations on real points become homogeneous linear tests on these matrices. The representation and this same degree bound suffice for arbitrarily many successive steps because each new pin is on copies of the same word representation.

For a set $S$ of strings let $M_S=\sum_{i\in S} M_i$. Begin with singleton parts and use the following rule until it stops.

* If $P_X(M_S)$ and $P_X(M_T)$ intersect for two different current parts, replace them by $S\cup T$ and compute the new pin from $M_{S\cup T}$.

The intersection test is ordinary TI. At most $r-1$ merges occur. At termination the pins are disjoint and each is **exactly** the union of the original $Y_i$ in its part. Indeed these unions are contained in the respective pins, and exhaust $X$. Empty final cells can be discarded.

The resulting partition of the strings is the unique finest partition for which the parts admit disjoint pin tests verified by (1) on all their constituent $M_i$. Include the automatic empty answer of Section 1 as an allowed test when a dimension check fails. To see this, suppose the current parts refine any such partition. A current pin is contained in the corresponding larger part's pin by monotonicity and the lemma. Hence an overlap forces the two current parts into the same larger part. Induction proves the claim. The comparison is with tests on the fixed original matrix spaces for the individual strings. Recomputing new consequences on a union, changing the degree, or using different observations are separate methods.

One exactness case is useful. Suppose $M_i$ equals the span of the actual word matrices in $Y_i$, and $Y_i$ is empty or a coset. Then the initial pin for $i$ is already exact. In the nonempty case $Y_i$ is closed under $(x,y,z)\mapsto xy^{-1}z$. Therefore $M_i M_i^\sharp M_i\subseteq M_i$ by trilinearity, giving $C=M_i$. Any comparison satisfying the pin has word matrix in $M_i$, hence the specified observation by linearity on word entries. The empty case has $M_i=0$ and fails the dimension check. More generally the trilinear inclusion itself suffices whenever the defining cell equations hold on $M_i$ as linear tests. The partition algorithm requires neither exactness of the initial spans nor this inclusion.

## 3. From unequal cells to full counts

We give a general procedure for any certified partition of the current coset into at most $r$ nonempty subspace-pin cells. The cells need not be translates of one subgroup. In particular the product of successive numbers of cells along an arbitrary branch need not give the order. For terminology on disjoint coset partitions see [the recent work on the Herzog–Schönheim conjecture](https://arxiv.org/abs/2611.11002). The argument here needs only a size average.

Use an adaptive search routine that works on a prefix $X$ of such a partition tree. It can try a specified polynomial menu of observations at each node and choose any successful strict split. One possible stopping test is that the current relations fix every entry of the original comparison against the constant word. In a feasible node this recovers its unique comparison by linear algebra. At a strict split the next cell is chosen by a TI feasibility query. Every proper nonempty child is a coset of a proper subgroup of the current group, so it contains at most half the current comparisons. Thus with mode dimensions $n_1,n_2,n_3$ the depth is automatically at most $(n_1^2+n_2^2+n_3^2)\log_2 q$. If neither a strict split nor a singleton can be certified the result is inconclusive. Other exact ways to certify and recover a singleton are equally usable.

The routine may be asked for a point of $X$ satisfying extra pins. First test their conjunction with $X$ by TI. If empty, stop immediately. Otherwise **retain** the extra pins in choosing a feasible child throughout the search. Splitting the underlying node $X$ without the extra pins is sufficient, since the certified partition covers all of $X$. The same depth bound holds for these searches. Only the paths actually used need to pass the checks. Extra pins are kept as separate restrictions and need no higher-degree variables.

First use this search to find a comparison on the original cross problem, testing emptiness first. The rest computes generators and order on the source self problem. Start at its root and maintain a current prefix $X=xG$, allowing $x$ to be nonidentity. Here $G$ is the right stabilizer of the prefix. A singleton prefix has trivial $G$. Otherwise write the nonempty children as
$$
 X_i=x_i H_i,\qquad H_i\le G,
$$
with each $x_i$ found by the search routine. For the argument, $H_i$ is defined by the identity versions of all the pins of that child. We need not know any generators for it. Since $\sum_i 1/[G:H_i]=1$, there is an $i$ with $[G:H_i]\le r$.

For each candidate $i$ try to enumerate all the sets $yH_i$ inside $X$ up to a limit of $r+1$ distinct ones. Start with $x_i$. If $y$ is a known representative, left multiplication by $yx_i^{-1}$ preserves $X$ and carries $X_i$ to $yH_i$. Consequently
$$
 X\setminus yH_i
 = \bigcup_{j\ne i} (yx_i^{-1})X_j.
$$
The right-hand sets are given by translated pins. For $s$ known representatives $y$, distribute the intersection of the $s$ complements into at most $r^s$ conjunctions of pins. This is an external loop over ordinary TI queries. No pin is claimed to implement an arbitrary disjunction. Test the conjunctions with $X$. Any feasible one allows the search routine to produce one more representative. If all are empty the list is complete. Discard a candidate upon reaching $r+1$ representatives. At least one candidate gives a complete list by the size average, provided the required searches succeed.

Keep that $i$ and continue down **only** $X_i$. On return the list $x_i^{-1}y$ represents the cosets of $H_i$ in $G$. Together with the recursively obtained generators of $H_i$ it generates $G$. Multiply the order of $H_i$ by the list length to obtain $|G|$. There is no recursive counting at sibling nodes. The work per level is $r^{O(r)}$ times the cost of polynomially many TI tests and single-point searches. Hence $r\log(r+1)=O(\log N)$ suffices. All assertions are conditional only on successful, directly checked runs of the search and partition steps. Thus even a run ending inconclusively takes polynomial time.

If $G_*$ is the full source group and $x_*$ the cross representative, the possible determinant triples are exactly $D(x_*)D(G_*)$. Enumerate the group generated by the determinant images of the returned generators. Store their products as actual comparisons for witnesses. Each attainable triple has count $|G_*|/|D(G_*)|$ by equal fiber sizes. This takes polynomial time over the fixed field.

One may also stop on the label map alone whenever all pins used in that run depend only on this map. In this version the search returns a label map and the recursion operates in the image of the label action. The tests still retain the full tensor. Translation by a label map uses only its action on the word spaces in the pins. Computing the other two determinants and the kernel size then requires the separate two-mode calculation below. When using this option the pin representation must use words on the labels only, even if the auxiliary polynomial calculations also use the two other modes.


### Finishing from label maps alone

Suppose $A_j=A(v_j)$ and $B_j=B(fv_j)$ in a basis $v_j$ of labels for a feasible map $f$. The space of pairs $(g,h)$ with $hA_j=B_jg$ is $P_0R$ for an invertible solution $P_0$, where $R$ is the unital algebra of pairs $(s,t)$ with $tA_j=A_js$. Compute the radical $I$ and the quotient $\prod_l\operatorname{Mat}_{d_l}(E_l)$ by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495), deterministic in fixed characteristic. For $M=P_0R$, in the regular right module $M/MI$ take an $E_l$-basis $u_1,\ldots,u_{d_l}$ on the part cut out by each factor's $e_{11}$. Sum $u_i e_{1i}$ over indices and factors and lift to $P\in M$. Matrix units show this element generates modulo $MI$. Then $M/PR=(M/PR)I$ is zero by nilpotence. Hence $P=P_0r$ for a unit $r$, giving a lift of the label map.

Lift the source label generators and a base comparison. The additional kernel has order
$$
 q^{\dim I}\prod_l |\mathrm{GL}_{d_l}(E_l)|,
$$
since units lift through the nilpotent ideal with $|I|$ choices and the group orders count ordered bases. Multiply by the label image order. Its additional determinant subgroup is generated by $(1,z^{a_l},z^{b_l})$ for each $z\in k^\times$ and factor $l$, where $a_l,b_l$ are the multiplicities of its simple column module on the other two spaces. Indeed determinants multiply on the filtration by powers of $I$ and the multiplicities on each graded piece are the dimensions over $E_l$ cut out by $e_{11}$. The determinant on a column module is the field norm of the field determinant by splitting into embeddings. Norms are onto by cyclicity. To obtain witnesses, for each prime $\ell$ dividing $q-1$ construct an element of maximal $\ell$-power order in $E_l^\times$ by successive $\ell$th roots starting with a nontrivial $\ell$th root of unity, for exactly the valuation of $|E_l^\times|$ steps including the first. This uses fixed-degree polynomial factorization in fixed characteristic. The norms generate $k^\times$ by cyclicity. Try powers in this fixed group, use diagonal matrices in the factors and lift as above. In this version the generator calculation produces generators of the label action and of the joint determinant image. Full generators on all three modes were obtained in the version searching all entries.

## 4. A test with exponentially many possible vector images

Consider a residual comparison over $\mathbb F_3$ with labels $k\oplus k^n$ whose label maps are
$$
 f_z(s,x)=(s,x+s z),\qquad z\in k^n.
$$
For example take $A(s,x)=sI$ in a self-comparison with the kernel $0\oplus k^n$ fixed pointwise and the quotient by it fixed. These constraints are subspace and vector pins and supply the displayed linear restrictions directly. Each indicated map is realized with identity on the matrix spaces. Every nonfixed label vector has $3^n$ images.

Let $a,b$ be the next two undetermined entries of $z$. Observe
$$
 \left(a,\ (1-(a+1)^2)b\right).
$$
The cells with $a=0$ and $a=1$ have relative size $1/3$ each. For $a=-1$ the three values of $b$ give cells of relative size $1/9$ each. In particular the five cells have different stabilizers and no common index. They are certified by the degree-three calculation. For a fixed value of $a$, substitution in the second polynomial is justified by multiplying $a$ minus its value by polynomials of degree at most two. Impossible strings thus give an inconsistency, and when $a=-1$ the value of $b$ is fixed linearly. The resulting restrictions on each specified coordinate of $z$ prescribe the image of the corresponding dual basis vector under $f_z^{-\mathsf T}$, namely that basis vector minus the specified multiple of the first dual basis vector. Indeed the inverse equations give $f_z^{-1}=f_{-z}$ at degree at most three by multiplying the identity $f_z f_{-z}=1$ by the formal inverse, using the known linear restrictions. These pins satisfy both tests (1), since the inverse dual actions use $f_z^{\mathsf T}$, and a vector pin can be written as a graph line with an extra fixed coordinate one. Hence the respective computed pins are disjoint. For later steps retain the preceding cell's original equalities for the specified coordinates as well, now proved equivalent. Iterate on the remaining coordinates, using a single coordinate at the end if necessary. This gives all label maps by generators, with order $3^n$, in polynomial time.

The example illustrates the distinction between branching on vector images and branching on cosets. It also admits direct solution by linear algebra. The partition method allows other relations on the entries and only relies on the inclusions and disjointness it verifies.

## 5. An exact degree threshold in a restricted query model

Fix $q>2$ and $n\ge3$. The unknown input is a matrix $x\in\mathrm{GL}_n(k)$ accessible only through queries. Each query tests membership in a coset defined by any conjunction of polynomial equations of degree at most $d$ in entries of $x,x^{-1}$. The empty and full answers are allowed. The cost of a union counts its individual cosets. No limitation is placed on the computation between queries. This model includes vector and subspace pins on arbitrary direct sums of tensor words of length at most $d$. It also includes the final class pins of Section 1 on such a representation. The restrictions in this model apply to the entire dependence of each query on the hidden matrix.

**Theorem.** If $2d<n$, every proper nonempty query has index at least $q^{n-1}$, referring to the index of its subgroup. Deciding whether $\det x=1$ with error at most $1/3$ on every input then requires at least $q^{n-1}/3$ queries in the worst case. For $d=\lceil n/2\rceil$ the test itself is one permitted query.

**Proof of the degree bound.** A polynomial of the indicated degree vanishing on $\mathrm{SL}_n(k)$ vanishes on the whole group. For any $u\in\mathrm{SL}_n(k)$ substitute $x=t u$ with $t$ diagonal invertible. The resulting characters of $t$ have exponent vectors in $(\mathbb Z/(q-1))^n$ supported on at most $d$ positions. This is true also for inverse entries since $x^{-1}=u^{-1}t^{-1}$. Two such characters with equal restrictions to the determinant-one diagonal subgroup differ by a constant exponent vector, by varying any two coordinates reciprocally. Their supports have union of size below $n$, so the difference must be zero. Distinct restricted characters are linearly independent over $k$ by summing against inverse characters, since the diagonal group order is prime to the field characteristic. Thus the polynomial vanishes on all $tu$. These exhaust the group. Translating by a constant matrix preserves the degree in the indicated variables. Consequently a proper query's subgroup cannot contain the special-linear group.

For the converse let $a=\lfloor n/2\rfloor$ and use the perfect pairing between $\bigwedge^a k^n$ and $\bigwedge^{n-a} k^n$ obtained by taking the coordinate of the top exterior product. Require for every pair of basis vectors $v,w$ of the respective exterior spaces
$$
 \langle(\bigwedge^a x)v,w\rangle
 =\langle v,(\bigwedge^{n-a}x^{-1})w\rangle .
$$
The left side equals the right side multiplied by $\det x$ by functoriality of exterior multiplication. Some pairing on the right is nonzero by invertibility. The equations therefore specify exactly $\mathrm{SL}_n(k)$ and have degree at most $\lceil n/2\rceil$. Their number can be exponential.

**Proof of the index bound.** Let the subgroup be $H$ and act on the set of its left cosets by left multiplication. Restrict to the elementary abelian subgroup $U$ of matrices $1+e_1\varphi$ with $\varphi(e_1)=0$. If $U$ acts trivially then all its conjugates act trivially, forcing $H$ to contain every elementary addition and hence $\mathrm{SL}_n(k)$. Thus $U$ acts nontrivially. In the complex permutation representation at least one nontrivial character of $U$ occurs, by simultaneous diagonalization. The block subgroup $\operatorname{diag}(1,\mathrm{GL}_{n-1}(k))$ normalizes $U$ and acts transitively on its nontrivial characters. Indeed write each such character as $\psi(\varphi(v))$ for one fixed nontrivial additive character $\psi$ of $k$ and nonzero $v\in k^{n-1}$. These are distinct by surjectivity of a nonzero linear functional and exhaust the characters by counting. All $q^{n-1}-1$ nontrivial characters must occur. The constant vectors contribute another dimension. This proves the index bound without a minimal-index classification.

**Proof of the query bound.** Choose the determinant uniformly between $1$ and one fixed different nonzero value and select $x$ uniformly in its fiber. On the path answering no to every proper query, the two determinant classes can only be distinguished by leaving that path. Within either determinant fiber the fraction of a proper query is at most $1/q^{n-1}$ by applying the same index proof to $H\cap\mathrm{SL}_n(k)$ inside $\mathrm{SL}_n(k)$. In that proof use the normalizing subgroup $\operatorname{diag}(1,\mathrm{SL}_{n-1}(k))$, still transitive since $n-1\ge2$. Conjugation within the special-linear group gives every elementary addition by signed permutations. For each fixed random tape the probability of ever leaving the path in $s$ queries is therefore at most $s/q^{n-1}$ in either fiber. If the path output favors one determinant, success on the other is bounded by that probability. Average success is at most $(1+s/q^{n-1})/2$, giving the assertion on averaging over random tapes. $\square$

Thus bounded-degree coset tests alone do not furnish a general way to read a hidden determinant. The positive procedure first reads the tensor equations to construct specific comparison sets, and on those sets a useful pin can have very small index. The threshold theorem gives no lower bound for that use of the coefficients, for general auxiliary tensor systems, or for the unrestricted TI reduction.



### A sharp obstruction to starting a bounded-branch search on actual tensors

For a concrete example let $n,m\ge3$ and take the concise pencil
$$
 A(v)x=v\otimes x,\qquad v\in k^n,\qquad x\in k^m,
$$
with output $k^n\otimes k^m$. In the self-comparison every pair $(f,g)$ occurs, and $h=f\otimes g$ is forced because pure tensors span. Thus the source group is $\mathrm{GL}_n(k)\times\mathrm{GL}_m(k)$. For the same $q>2$ suppose $2d<\min(n,m)$. In any pin on sums of words of length at most $d$, every equation after substituting the forced $h$ has degree at most $d$ in $f,f^{-1}$ with $g$ held fixed, and likewise in $g,g^{-1}$ with $f$ held fixed. This follows since each letter contributes at most one entry from each of the two matrix families. A conjunction of pins retains these bounds.

If a nonempty pin cell is proper, translate by one of its members to obtain a proper subgroup of the product subject to the same separate degree bounds. Some coordinate factor is not contained in that subgroup. Its intersection with that factor consequently has index at least $q^{\min(n,m)-1}$ within the factor by Section 5. Distinct cosets for this intersection give distinct cosets of the subgroup in the product. It follows by counting that no disjoint partition into fewer than $q^{\min(n,m)-1}$ such pin cells can give a strict first split. This applies to the partition routine regardless of the linear relaxation used to produce these pins. Even a menu chosen after reading all entries cannot give a smaller strict split by these operations alone.

The determinant computation on this family is nevertheless elementary. It gives every triple
$$
 (a,b,a^m b^n),\qquad a,b\in k^\times,
$$
each with multiplicity $|\mathrm{SL}_n(k)|\,|\mathrm{SL}_m(k)|$. This follows from the determinant of a tensor product and the independent choices of the first two matrices. Thus the search obstruction calls for separate ways to finish a large unsplit group. It does not imply a corresponding obstruction to determining its determinant image.

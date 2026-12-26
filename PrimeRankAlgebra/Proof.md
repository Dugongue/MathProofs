# Hyperfinite module limits have prime amenable regular models

Let $k$ be a finite field and $R$ a finite-dimensional unital $k$-algebra. A finite nonzero left module $M$ gives the ranks of all rectangular matrices over $R$ acting on powers of $M$, normalized by $|M|=\dim_k M$. A limit means pointwise convergence of these profiles. Call it **hyperfinite** if it comes from a sequence in which, for every $\epsilon>0$, all modules have a submodule of relative dimension at least $1-\epsilon$ splitting into summands of dimension bounded in terms of $\epsilon$ alone.

We prove the converse proposed immediately after Conjecture 2 in [Elek, *Infinite dimensional representations of finite dimensional algebras and amenability*, version 2, p. 6](https://arxiv.org/pdf/1512.03959v2#page=6), and separate the two directions even for prime targets. We use his [algebraic amenability definition, p. 19](https://arxiv.org/pdf/1512.03959v2#page=19). A countable-dimensional algebra $S$ is amenable if it has nonzero finite-dimensional linear subspaces $W_i$ with $\dim(W_i+aW_i)/\dim W_i\to1$ for each $a\in S$.

**Theorem.** Every hyperfinite limit is the profile induced by a unital homomorphism $R\to S$ into an amenable von Neumann regular $k$-algebra with a faithful normalized Sylvester matrix rank. One can simultaneously require that

* $S$ is countable-dimensional, prime, has center $k$ and admits no nonzero finite-dimensional representations,
* the specified rank is extreme among normalized matrix ranks on $S$,
* $S$ admits an increasing exhausting Følner sequence, and
* its rank completion is simple and nonamenable.

There also exists a **nonhyperfinite** limit with a realization having all these properties, even with just one nonzero proper two-sided ideal in $S$. Here $R$ can be the path algebra of a connected quiver with two vertices. Thus Conjecture 2 fails with these restrictions. The example leaves open the effect of requiring all nonzero corners to be amenable.

Regularity means that each $x$ has an inner inverse $y$, so $xyx=x$. We first control the full cost of adjoining inner inverses to a module action on an approximately decomposed space. We then put the resulting finite tests in disjoint corners and join them inside one prime algebra.

## 1. A bound for inner inverses

Fix a decomposition
$$
 V=C\oplus\bigoplus_b H_b
$$
of a finite-dimensional vector space. For $X\in\operatorname{End}(V)$ write
$$
 \ell_b(X)=\dim((XH_b+H_b)/H_b),\qquad
 \ell(X)=\sum_b \ell_b(X).
$$
The quantity $\ell$ is subadditive under both sums and products. For products use $YH_b\subseteq H_b+L_b$ with $\dim L_b=\ell_b(Y)$ and then apply $X$.

**Lemma.** One can choose an inner inverse $Y$ of $X$ with $\ell(Y)\le\dim C+\ell(X)$.

Indeed the spaces $H_b\cap X^{-1}(H_b)$ have codimensions $\ell_b(X)$ in $H_b$. Their images $D_b$ lie in their respective blocks. Choose sections on each $D_b$ with values in the same block. Extend $\bigoplus D_b$ to $\operatorname{im} X$ by at most $\dim C+\ell(X)$ vectors and choose arbitrary preimages there. Complete to a basis of $V$ using single-block vectors, allowing also vectors in $C$, and send the added vectors to zero.

To verify the bound, take the quotient by $\bigoplus D_b$ and the span of the last basis vectors sent to zero. This quotient still splits by blocks because the subspace removed splits by blocks. Its dimension is the number of extra vectors chosen inside $\operatorname{im} X$. On each $H_b$ the composite of $Y$ with reduction modulo $H_b$ factors through its block of this quotient. Summing proves the claim.

Consider now expressions in a fixed basis of $R$ using algebra operations and a formal inner inverse operation. Enumerate them with proper subexpressions first. Interpret the basis on a module $V$. If $\bigoplus H_b$ is a submodule splitting as indicated, the basis actions have $\ell=0$. For the first $j$ expressions $X_1,\ldots,X_j$ one can therefore choose the inverse operations in order so that
$$
 \sum_{h\le j}\ell(X_h)\le c_j\dim C
 \tag{1}
$$
with an integer $c_j\ge1$ depending only on the expression list. One adds bounds for sums or products and adds one unit to a bound when taking an inner inverse. Equal formal subexpressions receive the same choice. Distinct expressions evaluating to the same matrix may use different inverses.

## 2. Positive-rank spaces of columns

Take a hyperfinite sequence $V_n$ with the given limit. For fixed $j\ge1$ choose $\epsilon<1/2$ with $2jc_j\epsilon<1/2$. Use decompositions as in Section 1 with $\dim C\le\epsilon |V_n|$ and $1\le\dim H_b\le D_j$. All inverse choices may depend on $j,n$. After the first $j$ expressions make any further choices.

Call a block good if $\sum_{h\le j}\ell_b(X_h)\le \dim H_b/j$. The total dimension of bad blocks is at most $jc_j\epsilon |V_n|$. In particular good blocks cover at least $|V_n|/4$. Identify each block with $k^d$ in some basis. Record its dimension and for each $h\le j$ record the subspace
$$
 K_{b,h}=\{v\in H_b:X_hv\in H_b\}
$$
and the map on this subspace with values in $H_b$. Only finitely many records occur, since $k$ is finite. A single good record occurs on $m\ge a_j|V_n|$ blocks with some $a_j>0$ independent of $n$.

For $v\in k^d$ form an endomorphism $F_v$ of $V_n$ by taking $m$ designated distinct basis vectors of the domain to the copies of $v$ in these blocks, one per block, and killing the other basis vectors. For $v\ne0$ its rank is exactly $m$. For $v\in K_{b,h}$ the product $X_h F_v$ is $F_{w}$ with $w$ given by the recorded map. Thus the $d$-dimensional linear space of these columns has relative dimension increase at most $1/j$ under any of the first $j$ left multipliers. The positive lower bound on rank will keep the entire space in a quotient by negligible rank.

## 3. An ambient algebra and its finite corners

Use a nonprincipal ultrafilter on the positive integers. For $N_n$ divisible by $2^n$, let $T$ be the product of the $M_{N_n}(k)$ modulo sequences of normalized rank tending to zero along the ultrafilter. Normalized ranks of block matrices, dividing ordinary rank by $N_n$, pass to ultralimits. Indeed an entry error of negligible rank changes a block rank negligibly by subadditivity. The Sylvester axioms pass directly, and the rank is faithful since the block rank bounds each entry rank. Matrix inner inverses can be taken coordinatewise.

We use the rank metric $d(x,y)=\operatorname{rk}(x-y)$. The quotient is complete. For a Cauchy subsequence with consecutive distances strictly below $2^{-i}$ at step $i$, choose representatives and at coordinate $n$ go as far as the first $n$ terms while all preceding step bounds hold there. The number of terms reached tends to infinity along the ultrafilter. The geometric tail estimate gives the limit. This also works for fixed matrix sizes.

Let $p_j$ be disjoint diagonal projections of rank $2^{-j}$, using exactly $2^{-j}N_n$ slots for $j\le n$ and zero otherwise. Write $P_j=\sum_{i\le j}p_i$ and $r_j=1-P_j$. For any prescribed countable subset of $T$ we can choose a countable unital subalgebra $A$ containing it and these projections, with the following properties.

1. Matrices over $A$ have inner inverses over $A$.
2. If matrices $X,Y$ have $\operatorname{rk}X\le\operatorname{rk}Y$, then $X=BYC$ for suitable rectangular matrices over $A$.
3. The center is $k$.

For the second property, factor coordinatewise through $Y$ up to rank error at most the positive part of the difference of ordinary ranks. This suffices in $T$. For the third, a nonscalar $x\in T$ has positive distance from $k$. At a finite coordinate choose a maximal independent list of pairs $v_i,xv_i$, so all $2s$ listed vectors are independent. If their span has codimension at least two, every vector outside it is carried to a scalar multiple of itself modulo the span. Comparing two independent cosets and their sum gives the same scalar for both. Using an auxiliary independent coset gives the same scalar for every outside vector. Outside vectors span the domain, so $\min_{\lambda\in k}\operatorname{rank}(x-\lambda I)\le2s$ there, with the bound $2s+1$ valid also in the other cases. Since $k$ is finite, the normalized minimum has positive ultralimit. An operator sending $xv_i$ to $v_i$ and killing $v_i$ has commutator of rank at least $s$. Thus a commutator witness exists in $T$. Iteratively adjoining all these countably many witnesses, inverse and factorization matrices, and taking the union gives $A$.

Put
$$
 J=\bigcup_j P_j A P_j .
$$
Each corner $P_j A P_j$ is simple by property 2, since enough copies of any nonzero element have rank at least that of $P_j$ and factors may be cut down. The union $J$ is simple as a ring without unit by the same argument in every larger corner. We shall use countable unital subalgebras
$$
 J\subset S\subseteq A
$$
in which $J$ is an ideal. They are prime. Indeed $P_j xP_j$ tends to $x$ in rank, so every nonzero ideal intersects $J$ nontrivially and contains it. Also $J^2=J$. The center is $k$ since commuting with $J$ implies commuting with $A$ by density. In our applications no nonzero finite-dimensional representations will exist.

The inherited rank on $S$ is extreme. To see this, suppose it is $t\mu+(1-t)\nu$ for normalized Sylvester ranks and $0<t<1$. Then $\mu(r_j),\nu(r_j)\to0$. In each $P_j A P_j$, property 2 holds for matrices with factors cut down to the corner. Comparing arbitrary repeated copies of a matrix there with repeated copies of $P_j$ shows by rational approximation that
$$
 \mu(X)\operatorname{rk}P_j=\operatorname{rk}X\,\mu(P_j).
$$
The comparison uses rank monotonicity under factorization and additivity on block sums. Thus applying this to the entrywise truncations $P_j X P_j$ gives $\mu(X)=\operatorname{rk}X$ for every matrix over $S$. Indeed the truncation errors for $\mu$ are bounded by the sum of the two matrix sizes times $\mu(r_j)$, and complementary idempotent ranks add to one by the direct sum identity. The same holds for $\nu$.

## 4. The completion

The completion of $S$ is the closure of $A$ in $T$ by truncation. It is regular. Indeed for $x_i\to x$ with $x_i\in A$ and summable successive distances, choose inner inverses $y_i$ recursively. With $b=x_{i+1}$ and any inner inverse $w$ for $b$ in $A$, set
$$
 y_{i+1}=y_i+w(b-by_i b)w .
$$
This has $b y_{i+1}b=b$, and the correction has rank at most $3d(x_i,b)$ by expanding the difference from $x_i-x_i y_i x_i=0$. Hence $y_i$ converges to an inner inverse of $x$. This argument also applies to square matrices.

In any matrix algebra over this closure, if idempotents $e,f$ have $\operatorname{rk}e\le\operatorname{rk}f$, there are elements $u=fue$, $v=evf$ with $vu=e$. In fact, approximants $e',f'$ over $A$ allow a matrix $z$ over $A$ with
$$
 \operatorname{rk}(f' z e')=\min(\operatorname{rk}e',\operatorname{rk}f').
$$
For example, when $e'=B f' C$ take $z=Cw$ for an inner inverse $w$ of $e'$, giving $B f' z e'=e'$. If $f'=B e'C$, take $z=w B$ for an inner inverse of $f'$, giving $f'z e'C=f'$. Thus $u_1=fze$ has rank arbitrarily close to that of $e$. Take an inner inverse $w$ in the opposite corner by cutting down, and set $v_1=w u_1 w$. Now $v_1u_1$ and $u_1v_1$ are subidempotents of $e,f$, both of rank $\operatorname{rk}v_1=\operatorname{rk}u_1$. Repeat in the remainders, each time removing at least half the residual source rank. Cross products between different steps vanish in the inverse equations. The two series converge by summability of the ranks and give $vu=e$.

Every nonzero element in the closure generates a nonzero idempotent in its ideal by regularity. Enough diagonal copies of that idempotent dominate a matrix unit by the preceding comparison. Taking entries gives the unit in the original ideal. This proves simplicity.

To ensure nonamenability, always include among the prescribed generators of $A$ eight elements $T_i$ whose coordinate maps on $k^N$ for $N=N_n$ satisfy
$$
 \dim\sum_i T_i U\ge 2\dim U\qquad(\dim U\le N/4).
 \tag{2}
$$
Indeed over $k=\mathbb F_q$ independent uniform maps carry a fixed $t$-space into a fixed $2t$-space with joint probability $q^{-8t(N-2t)}$. There are at most $q^{3tN}$ pairs. For $1\le t\le N/4$ sum the upper bounds $q^{-tN}$ to obtain less than one.

For every finite-dimensional linear $W\subset T$,
$$
 \dim\sum_i T_i W\ge 2\dim W .
 \tag{3}
$$
Lift a basis to matrix sequences and consider a basis of the linear relations on the finite list of products of these lifts by the eight maps in the quotient. Restrict the lifted matrices on the right to the common kernel of the errors in those relations, of codimension $o(N)$ along the ultrafilter. The restricted basis lifts remain independent on an ultrafilter-large set since there are only finitely many nonzero linear combinations, each with positive limiting rank. Their product span has dimension at most the left side of (3).

Any space of maps into $k^N$ of dimension at most $N/4$ expands under the eight left multiplications by a factor at least two. Indeed filter by vanishing on successive initial columns in a domain basis. Each successive quotient identifies with the possible next columns, and the corresponding quotient in the product span contains all eight images of this subspace. Apply (2) and sum. Using this on the restricted lifts proves (3). It precludes Følner subspaces in the completion, since the sum of the eight individual dimension increases bounds the joint increase from above.

## 5. Construction for all hyperfinite limits

Use $N_n=2^n|V_n|\,2^n$ with factors of dimensions $2^n,|V_n|,2^n$. The $p_j$ select $2^{n-j}$ slots in the first factor for $j\le n$. The last factor carries the unital diagonal union $B$ of $M_{2^h}(k)$ under doubling, acting via the stage $n$ whenever $n\ge h$. The algebra $B$ is simple by passing to finite stages. It has no nonzero finite-dimensional representations since it contains arbitrarily large matrix rings.

For each expression in Section 1 prescribe a global block diagonal operator. On $p_j$ use its interpretation for task $j$ in Section 2 on $V_n$, repeated on the selected slots and tensored with the last identity. The remaining single slot in the first factor can use task 1. Thus the algebra $D$ of all those expressions contains a unital image of $R$ and is regular. Any entry or matrix over $R$ has exactly the original normalized rank at each coordinate, as the basis actions agree in every task. Every element of $D$ commutes with $B$.

Prescribe also the columns of Section 2 supported on $p_j$ for each $j$. More precisely choose the record that occurs for an ultrafilter-large set of indices among the selected records for this task. There use the corresponding $F_v$ repeated on those slots and tensored with the last identity, using zero elsewhere. Each nonzero $v$ gives normalized rank at least $2^{-j}a_j$ in $T$. Write $L_j$ for this copy of $k^d$. Include all the prescriptions in $A$ as above, together with $B$.

Put
$$
 S=J+DB
$$
where $DB$ denotes the span of products. Both algebras $D,B$ commute with the $P_j$, so $J$ is an ideal here. The algebra $DB$ is regular as a directed union of images of matrix rings over $D$. We recall why matrices over a regular ring are regular. Each finitely generated right ideal is generated by an idempotent, first by $xy$ for $x$ with $xyx=x$, and then inductively by adjoining the part of a new generator in the complementary summand and splitting that principal ideal there. Each finitely generated submodule of a finite free right module is a summand by induction on the number of coordinates. Its first projection splits as an ideal and is projective, so the kernel is finitely generated and splits in the remaining coordinates. Subtracting the graph of a section over the first projection gives the required direct sum decomposition. Splitting the image and a section onto it yields an inner inverse. Finally each element of $S$ is block diagonal at some $P_j$, with a regular finite corner $P_j A P_j$ and a complementary part in the homomorphic image $r_j DB$. This gives an inner inverse in $S$. The copy of $B$ excludes all nonzero finite-dimensional representations.

For amenability use the linear spaces
$$
 W_j=L_j M_{2^j}(k)
$$
in $p_j A p_j$, with the indicated matrix stage of $B$. They have dimension $d\,4^j$. Indeed a sum in this tensor description with some nonzero coefficient from $L_j$ has a block of positive limiting rank in that fixed matrix stage, so the tensor map is injective. For $h\le j$ the copy of the recorded $K_{b,h}$ in $L_j$, multiplied by the matrix stage, stays inside $W_j$ under $X_h$. Consequently $\dim(W_j+X_h W_j)\le(1+1/j)\dim W_j$. The matrix stage preserves $W_j$ by left multiplication. Each fixed element of $J$ kills all sufficiently late $W_j$ on the left. Thus for each fixed element of $S$ the relative increase tends to zero, by subadditivity for a finite sum of products.

To get an increasing exhaustion, use the sum of the first $m$ spaces $W_j$ and the span of the first $m$ elements in an enumeration of $S$. The spaces have disjoint supports and dimensions at least $4^j$. The increase for a fixed multiplier is bounded by the sum of the individual increases plus $m$, negligible compared with total dimension by the preceding limits. This proves the positive assertion.

## 6. A prime counterexample to the reverse implication

Let $R$ be the path algebra of the quiver of eight arrows from a source to a sink. Use modules $X_n$ with two spaces of dimension $n$ and eight arrow maps as in (2) with $N=n$. Let $Y_n$ have just a sink space of dimension $2n$. Use the ambient construction with factors of dimensions $2^n,2n,2^n$, retaining the last factor algebra $B$ and the projections on the first factor. Take $A$ to include the matrices for the action of $R$ by $X_n$ on the slots of $P_3$ and by $Y_n$ elsewhere, repeated in the last factor. The first two coordinates may be ignored in this prescription. Use
$$
 S=J+B .
$$
The action belongs to $S$ since outside $P_3$ it is scalar. As in Section 5, the algebra is regular and has an exhausting Følner sequence, now using $W_j=p_j M_{2^j}(k)$ from the last factor. It has all the properties in Sections 3 and 4. Since $B$ is simple and $1\notin J$, the quotient by $J$ is $B$. Every nonzero ideal contains $J$, so this is the unique nonzero proper ideal.

The induced profile $\theta$ is the ultralimit of the profiles of
$$
 Z_n=X_n^{\oplus7}\oplus Y_n .
$$
There are countably many rank coordinates, so diagonal selection gives an ordinary subsequential limit. The relative dimension at the sink is $9/16$.

We show that no hyperfinite sequence has this limit. Fix a dimension bound $D_0$. For a module $H$ of dimension at most $D_0$, let $x,y$ be its source and sink dimensions. If $y<2x$ then for every $n\ge4D_0$ there is a nonzero source vector $v\in H$ killed by **all** maps $H\to Z_n$. Otherwise a finite list of these maps gives an injection on the source into a sum of copies of the source of $X_n$. In a direct sum of copies of $X_n$ every source subspace of dimension at most $n/4$ has joint arrow image of dimension at least twice its own. This follows by filtering source and sink by vanishing on successive initial copies and applying (2) on the quotients. But the joint image of the injected source lies in the image of the sink of $H$, of dimension at most $y$.

By finiteness, for each such $H$ choose a single $v$ working on an ultrafilter-large set. For any module $M$ the normalized dimension of
$$
 \{f(v): f\in\operatorname{Hom}_R(H,M)\}
$$
is a difference of two normalized matrix ranks. Indeed the images of a basis of $H$ satisfy homogeneous equations $Au=0$ for compatibility with a basis of $R$, and evaluation at $v$ is a linear row $Cu$. Take the rank of the stacked rows of $A,C$ minus the rank of $A$. The difference is zero at $\theta$ and thus tends to zero in any approximating sequence.

In a direct sum of submodules of $M$ of type $H$ the images of this vector in the copies are independent. Consequently all summands of types with $y<2x$ in any such bounded decomposition take up a vanishing fraction of $M$ along an approximating sequence, since there are only finitely many types at this bound. For the remaining types $x+y\le3y/2$. Thus any submodule decomposing at the bound covers asymptotically at most
$$
 \frac32\cdot\frac9{16}=\frac{27}{32}
$$
of the total dimension. The estimate works for every fixed bound. This completes the separation.

For the role of dimension expansion in module nonhyperfiniteness see [Eckert, *Wild Kronecker quivers and amenability*](https://arxiv.org/abs/2011.02040). Here the evaluation ranks transfer the obstruction to every sequence with the same profile.

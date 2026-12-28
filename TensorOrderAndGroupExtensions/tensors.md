# Tensor isomorphism inside one simple matrix Lie algebra

## 1. The classification

**Theorem 1.** Over every field $k$ of fixed positive characteristic $p$, conjugacy of **simple** matrix Lie algebras is complete for ordinary three-tensor isomorphism over $k$, under polynomial-time many-one reductions. Hardness holds already for two copies of the same split $\mathfrak{sl}_n(k)$, with $p\nmid n$, given by faithful restricted representations. Their modules have filtrations of length at most two with semisimple factors. The abstract Lie algebra, a basis identifying each copy with it, and the composition factors can all be supplied.

This answers the positive-characteristic semisimple case of [Grochow, Open Question 6.2](https://arxiv.org/pdf/1112.2012#page=10) in terms of the TI class. In particular it applies to each algebraically closed field of positive characteristic and each finite field. We use the paper's definition of semisimple as a direct sum of simple Lie algebras. Complete reducibility of the **represented module** is a different restriction in positive characteristic. The hardness proof uses potentially nonsplit extensions. Section 7 gives a polynomial algorithm under complete reducibility in the marked split restricted case. The rank of the simple Lie algebra grows.

The upper reduction applies to all matrix spaces. Choose a basis and encode its evaluation map from a matrix label and a vector to a vector, with a shared basis change for the input and output vectors. Apply the tensor-system reduction of [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135#page=14). The known lower reduction for commutative, square-zero matrix Lie algebras in [Grochow and Qiao, Corollary 8.2 of the preprint](https://arxiv.org/pdf/1907.00309#page=37) concerns a different class. Here the Lie algebra has zero solvable radical. All input dependence lies in its representation.

Use exact field operations, or bit complexity for finite fields in polynomial bases. The construction is uniform over extensions of a fixed prime field. Its degree in the input size depends on $p$. This gives no single polynomial bound when the characteristic varies without bound.

## 2. A module with visible extension data

Take $V=k^n$ with $n\ge 5$ and $p\nmid n$, and let $\mathfrak g=\mathfrak{sl}(V)$. For completeness $\mathfrak g$ is absolutely simple. An ideal is stable under brackets with all matrices since every matrix is a sum of a trace-zero matrix and a scalar. For a nondiagonal member $X$ with $X_{ij}\ne0$, the double bracket with $E_{ii},E_{jj}$ isolates the two entries at $ij,ji$ up to a common sign. Bracketing with $E_{j\ell}$ for a third index isolates a nonzero multiple of $E_{i\ell}$. A nonzero diagonal member is nonscalar and gives a matrix unit by one bracket. Brackets of any off-diagonal unit with matrix units generate all off-diagonal units and all trace-zero diagonals, also at two.

Use the derivation action on $S=\operatorname{Sym}^p V$ with commuting variables $x_i$ for a basis of $V$. The subspace $P$ spanned by $x_i^p$ is trivial for the Lie algebra. The linear map $j:k^n\to P$ sending $e_i$ to $x_i^p$ is an isomorphism, and
$$
 (\operatorname{Sym}^p g)j=jg^{[p]}
 \qquad (g\in\mathrm{GL}(V)),
$$
where brackets on the exponent mean entrywise powering. Write $W=S/P$.

**Lemma.** $W$ is absolutely simple with endomorphism ring $k$, $\dim W>n$, and $\mathfrak g S=S$, where the last expression denotes the span of all action images.

**Proof.** The monomials surviving in $W$ have exponents between $0$ and $p-1$ summing to $p$. Their weights on trace-zero diagonals are distinct. Equal weights imply that the exponent differences are constant modulo $p$, and summing gives zero, so $p\nmid n$ forces the constant to vanish. The same argument excludes weight zero. Thus invariant subspaces split into monomial lines by simultaneous diagonal projections. One may project for each individual diagonal basis operator by interpolation and multiply the projections, even over the prime field.

The action $E_{ij}=x_i\partial_{x_j}$ moves one unit of exponent with nonzero coefficient whenever the donor exponent is positive and the receiver stays below $p$. Any two allowed exponent vectors are joined by moving from surplus coordinates to deficit coordinates. This proves simplicity and forces every commuting operator to be scalar, also after field extension. For $p=2$ the dimension is $\binom n2$, and for larger $p$ the monomials $x_i^{p-1}x_j$ alone give more than $n$ dimensions. In $S$ every mixed monomial belongs to the span of action images by its nonzero weight. The pure powers belong as well since $E_{ij}(x_i^{p-1}x_j)=x_i^p$. $\square$

In particular there is no nonzero module map from $S$ to any trivial module. The representations are restricted. Indeed the $p$th iterate of a derivation is a derivation in characteristic $p$, and on the algebra generators it acts by the matrix $p$th power. This property passes to subquotients, sums and direct sums of copies.

## 3. The tensor and the entire conjugator

Write the input tensor as a bilinear map $T:V\times U\to B$ by dualizing modes as necessary. Denote the linear map with entrywise powered coefficients by $t=T^{[p]}:k^n\otimes U\to B$. It is linear on the tensor product in the given bases. Give $U,B$ trivial actions. Define
$$
 E_t=\frac{(S\otimes U)\oplus B}
 {\langle(j(v)\otimes u,-t(v\otimes u)):v\in k^n,\ u\in U\rangle},
 \qquad
 M_t=V\oplus E_t .
$$
There is an exact sequence $0\to B\to E_t\to W\otimes U\to0$. Use the basis of mixed monomials times a basis of $U$, followed by a basis of $B$. Actions are obtained by replacing each resulting pure power times $u$ by the specified value of $t$. The natural summand makes the representation $\rho_t$ faithful. Output the span of $\rho_t(X)$ for the standard trace-zero basis.

We claim that conjugators from $\rho_t(\mathfrak g)$ to $\rho_{t'}(\mathfrak g)$ correspond bijectively to triples $(g,a,b)$ of invertible maps on $V,U,B$ satisfying
$$
                    b\,t=t'(g^{[p]}\otimes a).                 \tag{1}
$$
Such a triple acts by $g$ on the natural summand and by $\operatorname{Sym}^p g\otimes a$ and $b$ on the presentation of $E_t$. Equation (1) gives exactly the relation needed to descend to the quotient. This conjugates the represented action by the abstract automorphism $X\mapsto gXg^{-1}$.

Conversely any conjugator induces an abstract automorphism $\alpha$ of $\mathfrak g$ and intertwines the source action with the target twisted by $\alpha$. The natural summand is simple of dimension $n$. All composition factors of the other summand have dimension $1$ or $\dim W>n$, still true after twisting. Hence both off-diagonal blocks vanish, by considering the simple submodule or quotient that a nonzero block would give. Restriction to $V$ gives $g$, and the equality on this summand forces $\alpha(X)=gXg^{-1}$. The invariants of $E_t$ are exactly $B$, giving $b$. On the quotient, undoing the map induced by $\operatorname{Sym}^p g$ leaves a module isomorphism, hence $1_W\otimes a$ by the lemma.

Compare the two resulting maps from $S\otimes U$ to $E_{t'}$. One first projects to $E_t$ and uses the conjugator. The other uses $\operatorname{Sym}^p g\otimes a$ and projects to $E_{t'}$. Their difference is an intertwiner into $B$ with trivial target action and must vanish by $\mathfrak gS=S$. Evaluation on pure powers gives (1) and proves uniqueness on the whole module.

For perfect $k$ write $a=A^{[p]}$ and $b=C^{[p]}$. Thus (1) is precisely the entrywise $p$th power of
$$
                         C T=T'(g\otimes A).                  \tag{2}
$$
In particular the reduction gives a bijection on transporters in the displayed format, including stabilizers. For imperfect $k$, (2) still implies (1). Conversely fix $g$ from (1). The linear equations for $a,b$ have coefficients in $k^p$, and their solution space has a basis over that subfield by elimination. The polynomial $\det(a)\det(b)$ on this space is nonzero since a solution invertible over $k$ exists. The subfield $k^p$ is infinite, so a solution invertible over $k^p$ exists, proving (2) by taking roots. No root extraction is needed by the decision reduction.

To achieve the conditions on $n$, extend the first input by zero on at most a constant number of extra coordinates. Any original comparison extends. Every comparison of padded maps induces one on the quotients by their first-input radicals, the subspaces on which all products vanish. These are the same quotients as before padding. Equal original dimensions then allow lifting back by choosing any isomorphism between the original radicals. This proves equivalence without assuming conciseness. The transporter bijection above refers to the padded format if padding was used.

With $D=\binom{n+p-1}{p}-n$ the matrix size is $n+D\dim U+\dim B$. This completes Theorem 1. In particular a procedure for conjugacy even with just **one** simple summand in positive characteristic would solve ordinary TI over the same field at the indicated size cost.

## 4. One determinant on a simple Lie algebra

**Theorem 2.** Over every fixed finite field $k=\mathbb F_q$, special-linear three-tensor isomorphism and conjugacy of simple matrix Lie algebras by a single determinant-one ambient matrix are equivalent under deterministic polynomial-time reductions with a constant number of nonadaptive queries. The hardness holds with the same split simple type and module filtration as in Theorem 1. In the reverse direction a single query suffices even for arbitrary matrix spaces.

Consequently the containment in [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) over such a field, with polynomial-time Turing reductions, is equivalent to removing the ambient determinant constraint for these simple Lie algebra comparisons using ordinary conjugacy of simple matrix Lie algebras as oracle. We do not know how to remove that constraint.

We first realize a comparison with determinant one required only on the output $B$. Put $h=q-1$. Extend both input spaces by zero coordinates so that $m=\dim U$ is divisible by $h$ and $n\ge5$ is divisible by $h(p-1)!$ and prime to $p$. This is possible with bounded extra dimensions at fixed $q$. The quotient argument for padding works independently on each input and leaves the output map unchanged. We have $h\mid D$ since
$$
 p!\binom{n+p-1}{p}=n(n+1)\cdots(n+p-1)
$$
is divisible by $h(p-1)!$ and $p$ is prime to $h$.

Replace the natural summand by $V\otimes k^h$ with multiplicity $h$. Its comparison is $g\otimes d$ for some $d\in\mathrm{GL}_h(k)$. Indeed one nonzero block between natural modules is invertible by simplicity, determines $g$ and the abstract automorphism, and all other blocks are scalar multiples by the scalar commutant of the natural action. The previous proof on $E_t$ is unchanged. Writing $W(g)$ for the map induced on $W$, the full conjugator has determinant
$$
 (\det g)^h(\det d)^n(\det W(g))^m(\det a)^D\det b=\det b.
$$
Since $b=C^{[p]}$, this equals one exactly when $\det C=1$. This proves the required single-query reduction from an output determinant condition.

## 5. Combining characters by a local algebra

We include the details of a generalization of the ternary construction in *One residue field and one constrained mode suffice over the ternary field*. The two changes are to use marker spaces of dimension $q-2$ and to add labels with no associated input when adjusting the algebra dimension. This also handles arbitrary matrix-space conjugacy in the reverse direction.

Suppose $q>2$. Let $D_1,\ldots,D_s$ be a fixed number of named spaces, $D_0=0$, and $F$ a symmetric bilinear map on $D_*=\bigoplus_{j=1}^s D_j$ with values spanning $Z$ and zero radical. Compare with $F'$ of the same format by maps $f_j$ on the named spaces and $z$ on $Z$. Given residues $c_j$ modulo $h$, we will realize exactly the determinant values
$$
                       \det z\prod_{j=1}^s(\det f_j)^{c_j}    \tag{3}
$$
as determinants of isomorphisms between two commutative unital local algebras of dimensions divisible by $h$. The construction is linear in total dimension for fixed $q,s$.

Use $k_j\in\{1,\ldots,h\}$ labels of type $j$ for each $j>0$, with $1-k_j\equiv c_j\bmod h$. For each label $i$ of type $j=j(i)$ put $d_i=\dim D_j$, give it a marker space $X_i$ of dimension $r=h-1$, and a pad $Y_i$ of dimension $y_i$. Set
$$
 S_0=D_*\oplus\bigoplus_iY_i,\qquad
 M=S_0\oplus\bigoplus_iX_i,\qquad
 N=Z\oplus\bigoplus_i (D_{j(i)}\oplus Y_i)\otimes X_i .
$$
The algebra is $k\oplus M\oplus N$ with unit in the first summand and $N$ killing $M\oplus N$. The product on $S_0$ is $F$ via projection to $D_*$. For $s_0\in S_0$ and $x\in X_i$ set $s_0 x=p_i(s_0)\otimes x$ with $p_i$ the projection to $D_{j(i)}\oplus Y_i$. Products of two markers vanish. Extend by commutativity. Triple products in the radical vanish, and all of $N$ is spanned by products, so the algebra is associative and $M,N$ identify with the radical modulo its square and the square.

Each label contributes $y_i+r+r(d_i+y_i)\equiv-1-d_i\bmod h$ to the dimension. Add between zero and $h-1$ labels of type zero to achieve divisibility by $h$. Let $l$ be the final label count. In label order choose the least $y_i$ with
$$
 y_i>\dim Z+lr+\sum_{a<i} y_a,\qquad 1+d_i+y_i\equiv0\bmod h.
$$
The bounded label count gives the dimension bound.

Any algebra isomorphism respects the induced multiplication $M\times M\to N$. The subspace $S_0$ consists precisely of the elements of multiplication rank at most $\dim Z+lr$. Indeed a fixed element of $S_0$ has image in $Z$ plus at most $r$ dimensions per marker, and a nonzero marker component contributes rank at least $y_i$ on its pad. The span of $S_0 S_0$ recovers $Z$, and the radical of this restricted product is $R=\bigoplus_iY_i$. The product $R\times(M/S_0)\to N$ has rank on $R$ equal to the sum of the $y_i$ at nonzero marker components. Distinct subset sums recover each $X_i$ in $M/S_0$. Annihilating all other marker spaces in $R$ recovers $Y_i$. The induced product $S_0\times(M/S_0)\to N/Z$ recovers $\ker p_i$ as the annihilator of $X_i$. Their images modulo $R$ recover all named summands, by intersecting the kernels of projections to the other named spaces. Thus we obtain $f_j,z$ comparing $F,F'$.

Write $B_i,C_i$ for the actions on $Y_i,X_i$. The action on the $i$th output in $N/Z$ is the tensor product of the induced map on $S_0/\ker p_i$ and $C_i$. The former has determinant $\det B_i\det f_{j(i)}$ with $\det f_0=1$. Consequently the full determinant contains each $\det B_i$ to power $1+r=h$ and each $\det C_i$ to power $1+d_i+y_i$. These contributions are one. The remaining powers of $\det f_j$ are $1+rk_j$, giving (3). Every original comparison lifts by the identity on markers and pads and the indicated maps on products.

Finally compare the unital multiplication tables by independent input and output maps $a,b,c$. From $c(xy)=a(x)b(y)$ the elements $a(1),b(1)$ are units by surjectivity, and dividing $c$ by their product gives an algebra isomorphism. All three maps differ from that isomorphism by unit multiplications. Any unit acts on each radical layer by its residue scalar, so its determinant is one by the dimension choice. Thus **each** of the three determinants equals (3). In particular imposing only output determinant one, or imposing all three, gives the same test.

## 6. Applying the construction

**From three determinants to one.** For a nonzero tensor first restrict to its minimal supporting subspaces, obtained as flattening images in each of the three original modes. Unequal support dimensions exclude comparison. Every support comparison extends. A mode having a nonempty complement allows arbitrary determinant on extension, independently of the other modes. Keep original bases on all full modes. It suffices to test the determinant coset of the concise comparison on the full modes. The case of two zero tensors is immediate, and the case of just one zero tensor fails.

For a nonempty comparison the attainable determinant tuples form a coset of a subgroup in $(k^\times)^3$. Its projection on the full modes contains the identity if and only if every character supported there with **some exponent one** attains one. Indeed identify $k^\times$ abstractly with $\mathbb Z/h$. If zero is excluded, some prime-power component of the projected coset excludes zero because every subgroup splits into primary parts. By the cyclic decomposition of the quotient by the subgroup, a linear functional to $\mathbb Z/\ell^e$ for $\ell^e\Vert h$ separates that component from zero. Divide the coefficients by their common maximal power of $\ell$. A zero of the divided functional would be a zero before division. Scale by a unit to make one coefficient one and lift the others arbitrarily modulo $h$. This still excludes zero. No discrete logarithms are required.

For each such character take a mode of exponent one as output $Z$ and dualize the other two, reversing their determinant exponents. Write the resulting map as $T:D_1\times D_2\to Z$. Use the symmetric product on $D_1\oplus D_2$ with cross term $T$ and same-side products zero. Conciseness gives zero radical and spanning output, and named comparisons are precisely those of $T$. Section 5 realizes the desired character, so Section 4 gives one simple Lie comparison per character. There are at most $3h^2$ tests. If there are no full modes only ordinary comparison is needed. In that case use Section 4 with an extra zero output coordinate on the concise map. An ordinary comparison extends by a scalar on this line to adjust the output determinant freely, and any comparison of the enlarged maps restricts on the span of their products. Over $\mathbb F_2$ all determinant conditions are automatic and Theorem 1 suffices.

**From one conjugator to three determinants.** Let $L\le\operatorname{End}(V)$ be an arbitrary matrix space. Take named inputs $V,k,L,k$, output $Z=V\oplus k$, and symmetric cross products
$$
 (v,s)\longmapsto(sv,0),\qquad
 (v,X)\longmapsto(Xv,0),\qquad
 (s,u)\longmapsto(0,su),
$$
where $s,u$ belong to the second and fourth inputs respectively. Set all other products to zero. The output is spanned, and testing against the fourth, second and first inputs in turn shows the radical is zero. For a comparison with input maps $g,\lambda,A,\mu$ the output map is $(\lambda g)\oplus(\lambda\mu)$ and $A(X)=\lambda gXg^{-1}$. Conversely every conjugator with any nonzero $\lambda,\mu$ gives a comparison. Choose
$$
            (c_1,c_2,c_3,c_4)=(0,-\dim V-1,0,-1).
$$
Then (3) is exactly $\det g$. The multiplication tables of Section 5 give the promised single special-linear tensor query. Over $\mathbb F_2$ use the ordinary upper reduction. This proves Theorem 2.

## 7. What happens under complete reducibility

**Proposition.** Suppose the two inputs are given with explicit Lie isomorphisms from $\mathfrak{sl}_n(k)$, $n\ge5$ and $p\nmid n$, and the modules are restricted and completely reducible. Ordinary conjugacy with a witness then takes deterministic polynomial time, using just two module-isomorphism tests. The bound is uniform in the characteristic in the field-operation model.

The given identifications do not have to be respected by the conjugator. For context, [Brooksbank, Maglione and Wilson, Theorem 1.3](https://arxiv.org/pdf/2005.04046) study pseudo-isomorphism on simple modules. Here multiplicities, the number of constituents and the rank can all grow.

First, every automorphism of the Lie algebra is conjugation by a matrix, possibly composed with $X\mapsto-X^{\rm t}$. We recall a direct proof for these parameters. The $p$th matrix power is intrinsic since $\operatorname{ad}(X^p)=\operatorname{ad}(X)^p$ and the center is zero. The images of $E_{ii}-E_{nn}$ commute and satisfy $X^p=X$, so after a basis change they span the trace-zero diagonals. Opposite nonzero weight spaces together give the planes $\langle E_{ij},E_{ji}\rangle$, using a single weight space at two. Distinct ordered roots cannot coincide on the diagonal algebra except for reversal at two, since their differences sum to zero and $p\nmid n$. In characteristic two the two matrix-unit lines in each plane are precisely the square-zero lines. In all characteristics an automorphism preserving the diagonals thus permutes the planes and the lines within them.

Two different planes have nonzero bracket precisely when their index pairs meet. Stars of indices are recovered as the maximal pairwise intersecting families of size at least four, since an intersecting family without a common index lies in a triangle. Undo the resulting index permutation. The identity $[E_{ij},E_{j\ell}]=E_{i\ell}$ for distinct indices forces the same reversal choice on all pairs. After undoing a possible negative transpose, the scalars on the lines satisfy $c_{ij}c_{j\ell}=c_{i\ell}$, so $c_{ij}=d_i/d_j$ for nonzero $d_i$. This leaves only diagonal conjugation, since the off-diagonal units generate.

Next every completely reducible restricted module is unchanged up to isomorphism by all conjugation twists. Over an infinite field consider the restricted enveloping algebra. It is finite dimensional since reordering words using the bracket and reducing $p$th powers leaves spanning monomials with exponents less than $p$. Conjugation induces an action on this algebra with entries polynomial in the matrix and its inverse, hence also on its quotient by the Jacobson radical. The finite set of primitive central idempotents of that quotient is fixed pointwise. Indeed each orbit map has finite image and is regular on $\mathrm{GL}_n$, whose rational points over an infinite field are Zariski dense in this irreducible variety. Each simple factor has just one simple module up to isomorphism, giving the assertion by additivity.

Over a finite field extend to the algebraic closure. Complete reducibility persists since the associative image on the module, with identity adjoined, is semisimple, hence a product of matrix algebras over finite separable fields. The twist is therefore isomorphic after some finite extension of degree $e$. Restricting scalars gives an isomorphism of the respective $e$-fold direct sums, so multiplicities agree already over $k$.

It remains to compare the given actions directly and after negative transpose on the Lie algebra argument. Use [Brooksbank and Luks, *Testing isomorphism of modules*](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) on the generator matrices. A successful intertwiner is the required conjugator. The enveloping algebra is only used in the proof. This proposition does not cover unmarked Lie bases or arbitrary nonrestricted representations.

## 8. Counting consequence and scope

Assume the uniform finite-field signed decision theorem in *Exact signed counting for tensor and solvable group isomorphism*. It immediately gives the SPP bound for ordinary and special-linear conjugacy of arbitrary matrix spaces, uniformly even when $p$ varies. Encode the evaluation map using the same vector space for its input and output and impose the determinant on that space alone. In contrast the classifications above use no signed-counting assumption. They identify a restricted family already carrying the entire TI problem and a single ambient determinant already carrying its special-linear variant at fixed $q$. They make no claim about the characteristic-zero semisimple cases, the complexity of recognizing the simple-algebra promise, or a separation between TI and graph isomorphism.

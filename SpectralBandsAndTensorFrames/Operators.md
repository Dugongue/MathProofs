# Stabilizer counts from two bounded matrix groups

This note separates a group order identity from an algorithmic application of earlier informal results. Let $k=\mathbb F_q$ and use reduced geometric groups over $\bar k$ with their $k$-structures. Write $\#_k G$ for the number of rational points and $G^\circ$ for the geometric identity component.

## 1. A bounded quotient

**Lemma 1.** If a unital subalgebra $U$ of a finite-dimensional unital $k$-algebra $D$ has the same identity and codimension $b$, the largest two-sided ideal of $D$ contained in $U$ is
$$
 I=\{x\in D:DxD\subseteq U\},\qquad \dim_k D/I\le b(b+1)^2.
$$
It is computable by linear equations compatibly with extension of the field.

**Proof.** The displayed space is an ideal and contains every such ideal. Write $D=U\oplus W$. Use the list consisting of $1$ and a basis of $W$. Impose $axb'\in U$ for all multipliers $a,b'$ in this list. Indeed $x\in U$, $Wx,xW\subseteq U$ and $WxW\subseteq U$ imply the full condition by multiplication in $U$. Each test has codimension at most $b$. $\square$

For any finite-dimensional algebra $B$ and ideal $J$, the unit map $B^\times\to(B/J)^\times$ is surjective over the ground field and over extensions. Modulo the radical, the image of $J$ in the semisimple algebra is a product of whole simple factors. Adjust a representative by an element of $J$ to be a unit on the discarded factors and use the radical criterion for invertibility. The kernel is the nonempty open unit locus in $1+J$, hence geometrically connected. Use the trivial group for the units of a zero quotient.

## 2. Connected orders

For a homomorphism $\phi:G\to L$ onto its geometric image over $k$,
$$
 \#_k G^\circ=\#_k(\ker\phi)^\circ\cdot\#_k L^\circ.
$$
Indeed $G^\circ$ maps onto $L^\circ$ since its image is closed and of finite index. First quotient by the reduced connected kernel. [Lang's theorem](https://math.stanford.edu/~conrad/249CS13Page/handouts/langunirat.pdf) gives surjectivity on rational points for this step. The remaining map $B\to L^\circ$ has finite geometric kernel $Z$. For each $z\in Z$ the equation $x^{-1}F(x)=z$ has exactly $\#_k B$ solutions over the closure by Lang, with $F$ Frobenius. Together they form the preimage of $L^\circ(k)$, with exactly $|Z|$ distinct points over each rational point. Cancel $|Z|$. This works also for inseparable maps.

## 3. The two images

Let $T$ be a nonzero concise three-tensor with covariant actions on three named slots. Denote its ordinary geometric stabilizer by $H$. Write $E_{ij}$ for the algebra of pairs of endomorphisms giving equal insertions on sites $i,j$, with opposite multiplication on the second factor. Conciseness makes both projections injective. Units act by the first matrix and the inverse of the second. Let $A$ be the first image of $E_{12}$.

Use the hypotheses of [Operators](../TensorIsomorphismByComponentProfiles/Operators.md). In particular $S$ is an intrinsic subspace of first-site endomorphisms carried by conjugation, also over extensions. Put
$$
 D=\operatorname{Cent}(S),\qquad U=A\cap D.
$$
Bound both $\dim S$ and $\operatorname{codim}_D U$ by a fixed constant. Form $I$ by Lemma 1.

1. Let $P$ be the geometric image of $H$ in $\mathrm{GL}(S)$ by conjugation, and $H_1$ the kernel.
2. For $g\in H_1$ the first coordinate $g_1$ belongs to $D^\times$. Let $R$ be the geometric image of $H_1$ under $g\mapsto g_1\bmod I$ in $(D/I)^\times$, represented by left multiplication.

Both groups have bounded matrix degree. The second action only has to be defined on $H_1$.

**Theorem 2.** One has
$$
 \#_k H^\circ =
 (\#_k P^\circ)(\#_k R^\circ)
 |E_{23}(k)^\times|
 \frac{|U(k)^\times|}{|(U/I)(k)^\times|}.
$$

**Proof.** In the second kernel a first matrix is a unit congruent to the identity modulo $I$, hence belongs to $U^\times$. Its inverse is in $U$ by Cayley–Hamilton. Every such unit occurs through its paired action on sites $1,2$. Removing it leaves exactly the paired units on sites $2,3$, since with the first matrix the identity the stabilizing equation is the transfer equation with one matrix inverted. Extracting the first matrix and removing its paired action gives a product decomposition as varieties over $k$. Both factors are connected by the open unit description. The ratio in the formula counts the first factor by Section 1. Apply Section 2 twice. $\square$

## 4. Effective presentations of the bounded groups

We use the charts in [Operators](../TensorIsomorphismByComponentProfiles/Operators.md) and the algorithm for connected orders in bounded matrix size in [Counts, Sections 1–4](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). The following reduction supplies the latter with equations in bounded dimension.

Use the ordinary self-comparison chart. It exposes the linear change $\alpha$ on $S$ and a selected first matrix $\widehat P$. For every geometric comparison some parameters work. For working parameters the first matrix of a lifted comparison is $\widehat P u$ with $u\in U^\times$. The other lift has first matrix the identity. These facts follow from the factorization in the cited construction. With no determinant restrictions all $u$ are allowed.

Project to $\alpha$ to get $P$. To get $R$ set $\alpha=1$, so that $\widehat P\in D^\times$. Adjoin $v\in(U/I)^\times$ and impose
$$
 \beta=(\widehat P\bmod I)v.
$$
Use the linear embedding $U/I\subseteq D/I$. Every $v$ lifts to a unit of $U$ by Section 1, so the projection to $\beta$ is exactly $R$. Only boundedly many new variables are needed. Trivial images need no presentation.

Include determinant inverse coordinates in the output. Replace inequations by inverting their product. In fixed dimension the [Gröbner basis degree bound of Dubé](https://epubs.siam.org/doi/abs/10.1137/0219053) for an elimination order is polynomial in the input degree bound. The elements of the elimination ideal up to that degree can be spanned by linear algebra using the [Hermann membership bound](https://www.mat.univie.ac.at/~maschenbrenner/pdf/ideal2.pdf) with unknown coefficients on the output monomials. They include generators by elimination. Thus their common zeros give the closure of the projected chart. If there are several pieces, take their closures separately and form the union using products of the equation spaces, reducing to a basis after each multiplication. Polynomially many pieces still give polynomial total degree and dimension of the coefficient space in fixed output dimension. The union equals the group since the full image is a closed algebraic subgroup. All operations are over $k$.

Apply the connected-order calculation to these presentations. Unit orders in Theorem 2 use the radical and the matrix factors of the semisimple quotient as in [Counts, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). For radical dimension $j$ and factors $M_{r_i}(\mathbb F_{q^{e_i}})$ the order is $q^j\prod_i|\mathrm{GL}_{r_i}(\mathbb F_{q^{e_i}})|$.

## 5. Prescribed determinants

**Corollary 3, using the stated algorithmic inputs.** On the concise operator domain above with any fixed bound, the ordinary and prescribed-determinant comparison counts against arbitrary targets have total unambiguous polynomial-time procedures, returning zero on failed source tests. They run deterministically in polynomial time if the characteristic is polynomially bounded. These are counts over the specified field, including zero. There is no unique-maximum hypothesis.

**Proof.** Reject incompatible target formats or ranks with count zero. Let $C$ be the comparison variety with the chosen prescriptions, and $J$ the homogeneous stabilizer with one imposed at each prescribed coordinate. Take $J=H$ for ordinary comparison. Let $s$ be the dimension of the geometric image of $H$ under the selected determinants. Compute it by projecting the ordinary self-comparison chart to the **actual** determinant values including its torus variables. Use Section 4 and the fixed-dimensional dimension test in [Counts, Section 2](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). This avoids counting any auxiliary parameters as group dimensions.

The determinant image of $H^\circ$ is a connected subtorus of a split torus, hence split, and has dimension $s$. By Section 2,
$$
 \#_k J^\circ=\#_k H^\circ/(q-1)^s.
$$
By the component correspondence of the constrained charts in [Profiles](../TensorIsomorphismByComponentProfiles/Profiles.md) and the [fixed-variable component algebra](../TensorIsomorphismBySmallCommutants/Components.md), obtain the number $f$ of Frobenius-fixed geometric components of $C$. On the finite étale algebra of functions on the components, quotient by the ideal generated by $x^q-x$ for basis elements $x$ and take dimension. This counts fixed components. Taking only the fixed subspace would count orbits. Empty comparison gives zero. Every fixed component is a translate of $J^\circ$ with a rational point by Lang. The requested answer is exactly
$$
 f\,\#_k H^\circ/(q-1)^s .
$$

Fix the first successful ordering and operator test deterministically. The earlier connected-order and unit algorithms use unique sorted finite-field polynomial factorization transcripts, with deterministic implementations at polynomially bounded characteristic. The additional operations are deterministic. Total unambiguous procedures compose by uniqueness of the first transcript and then of each successive transcript. All integers have polynomial bit length. This proves the corollary relative to the cited inputs. $\square$

This application concerns a single qualifying operator comparison. It does not assert exact counting on the entire recursive profile domain or a reduction for unrestricted special-linear isomorphism.

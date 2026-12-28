# What a full-order certificate reveals

Let $X$ be the comparisons of two dense tensor systems with named spaces over $k=\mathbb F_q$, possibly with repeated and dual slots and simultaneous prescribed products of determinant powers. Write $H$ for the homogeneous source stabilizer. When nonempty, $X=gH$. We use the [unique optimal certificate](../UnambiguousTensorComparison/counting.md) as a prior research result, including its [classical](../UnambiguousTensorComparison/algebra.md) and [bounded-rank](../UnambiguousTensorComparison/lang.md) frame procedures. Its conclusion gives one accepted certificate at order $h=|H|$, possibly many at smaller divisors, and none on negative comparisons. This note uses the **contents** of the full certificate.

A choice with one verified transcript means a deterministic polynomial-time test of a polynomial-length auxiliary string with exactly one valid string for the intended operation. Use fixed echelon coordinates, sorted complete factorizations, the [finite arithmetic conventions](../FiniteFieldTensorEPAudit/circuits.md) and canonical padding. All resource bounds are polynomial in the explicit input and requested output dimensions. Use a common bound and consistent field choices across a comparison. Trivial ambient groups can be tested directly.

## 1. The span of all transports

Take $\rho$ to be a polynomial-size direct sum of tensor products of named natural modules and their duals. Allow specified Frobenius twists on individual factors and one-dimensional factors given by determinant characters with binary integer exponents. Use explicit bases at source and target. When products are required jointly put them in a **single** direct sum, so the same group element acts throughout.

**Theorem 1.** From the full one-sided certificate one obtains with one verified transcript the matrix algebra
$$
                 R_\rho(H)=\operatorname{span}_k\{\rho(a):a\in H\}.
$$
From the full comparison certificate one similarly obtains the entire linear space
$$
                 W_\rho(X)=\operatorname{span}_k\{\rho(g):g\in X\}.
$$
No enumeration of $H$ or separately certified choice of an element of $X$ is needed. Supplied compatible invariant subquotients are allowed by restricting and projecting the resulting span. These assertions concern linear images of the entire span. In particular one cannot replace $R_{\rho\otimes\rho}(H)$ by $R_\rho(H)\otimes R_\rho(H)$.

### One scalar section

Use the refined flags of the certificate. A specified feasible graded translate is a space $rA$ with $A$ a commutative reduced graded algebra and $r$ the fixed representative. In the notation of [graded sections, Section 3](../FiniteFieldTensorEPAudit/circuits.md), choose adapted bases $S,T$ and use the source and pulled-back target tables $x=S^{-1}x_{\rm src}$ and $y=r^{-1}T^{-1}x_{\rm tgt}$ with the indicated tensor actions. The section proof computes strict triangular changes $u_x,u_y$ such that, at the end, precisely the feasible graded parameters $t\in A^\times$ satisfy
$$
                   t u_x x = u_y y
$$
together with the scalar determinant equations. These parameters form a nonempty monomial fiber $C$. The construction stores the cumulative changes on both sides. They are independent of the final choice of $t$. Thus one actual lift at each parameter is
$$
                 T r u_y^{-1} t u_x S^{-1}.                 \tag{1}
$$
The determinant equation for character $\theta$ of value $\delta$ uses $\theta(t)=\delta/\theta(T r S^{-1})$. All lifts above a fixed parameter differ by the homogeneous strict triangular kernel on the right. This kernel is the coded subgroup $P$ in the full certificate. Its generators are available.

It suffices to compute the span of $\rho(t)$ on $C$. Write $C=t_*B$ in the proof only. On each field summand of the representation restricted to $A^\times$, the action is multiplication by a monomial $\lambda(t)$ in a finite extension, with appropriate embeddings, norms, powers and signs. This follows by distributing tensor products over the field factors, identifying the dual through trace, and splitting the resulting tensor products of finite fields. For an entrywise twist by the power $p^a$, one may model the new field basis by the $p^a$-th powers of the old basis elements. The new multiplier is the $p^a$-th power of the old multiplier, so only field embeddings and the coefficient bases change. For a determinant factor use its product of norm powers directly. The degrees of individual fields and the number of summands are polynomial by the explicit tensor dimension bound.

Let $E$ be the product of these fields, retaining repeated coordinates. We need the $k$-span of the tuples of multipliers in $E$. Over the algebraic closure each coordinate splits into its embeddings over $k$, giving a polynomial list of geometric characters $\lambda_i$. Two such characters have proportional restrictions to $C$ precisely when $\lambda_i/\lambda_j$ is constant there. In that case the proportionality constant $c_{ij}$ is its value. The [monomial constancy procedure, Section 2](../FiniteFieldTensorEPAudit/circuits.md) decides this and computes the value in a pairwise compositum. Impose equations for all embeddings of each pair in their common compositum with the prescribed restriction on $k$. Each such pair occurs over the algebraic closure. No global splitting field is required.

The equations on an unknown $v\in E$ are
$$
                        v_i=c_{ij}v_j
$$
on every proportional pair, with subscripts denoting the embedded coordinates. Expand them in the pairwise field bases over $k$. They cut out exactly the desired span. Indeed after extending scalars, the expanded equations are equivalent to the equations along all simultaneous embeddings of each pairwise field, by separability. Distinct restricted characters on $B$ are linearly independent as functions on $B$. To see this, translate a shortest dependence by an element distinguishing two of its terms and subtract a scalar multiple of the original dependence. Translation by $t_*$ just scales each function by a nonzero value. Hence there is one independent coordinate per proportionality class and there are no further equations. Linear ranks descend. Applying the field multiplication matrices yields the desired matrix span.

Apply the two outside factors in (1) to the span, then take its product span with the algebra of $\rho(P)$ on the right. That algebra is obtained by adjoining identity and closing the generator span under multiplication. This gives the span of all lifts in the section. For a single prescribed graded generator, the strict triangular procedure gives one fixed lift and the same kernel rule applies.

### From sections to the whole stabilizer

Denote the label action of [Sections 2–5 of the order theorem](../UnambiguousTensorComparison/counting.md) by $\sigma$ to distinguish it from $\rho$. At full order the graded group $G_0=H/P$ satisfies
$$
         \Pi=\sigma(G_0),\qquad
         \sigma^{-1}(\Lambda)=KYL,\qquad
         L=G_0\cap A^\times,\qquad\Lambda=\sigma(KY).
$$
Use the following sets of lifts.

* Take generators of $P$, and one lift for every displayed graded generator of $K$ and $Y$.
* Use the entire identity translate $A^\times$ restricted to feasible parameters. Its lifts cover $L$.
* For each canonical generator $\tau$ of $\Pi$ use its recorded graded translate. Its attainable label coset is $\beta\Lambda$ containing $\tau$.

The resulting sets generate $H$. Their label images generate $\Pi$ because $\Lambda$ is already present. The generated subgroup on the grades contains $KYL$ and therefore the full kernel of $\sigma$, and the strict triangular kernel is present upstairs. Compute their matrix spans as above, adjoin identity and close under multiplication. Finite groups have inverses among positive powers, so the resulting algebra equals $R_\rho(H)$. Closure needs at most the square of the representation dimension in strict span enlargements.

Finally the comparison record supplies a nonempty graded section. Its lift span multiplied on the right by $R_\rho(H)$ is exactly $W_\rho(X)$ because even one comparison multiplied by $H$ covers $X$. All operations use just uniquely verified data from the certificate and fixed linear calculations. This proves Theorem 1.

If $h$ is available, require the full score at the start. If one has only a divisor selector such as the binary length of $h$, first recover $h$ by the one-sided theorem. On an input family where the guarantees hold only on positives, a final comparison section in the original problem must still be imposed. A purported score below the true order may fail to generate the stabilizer.

## 2. Successive determinant conditions at no further order cost

**Theorem 2.** Suppose the **ordinary** source stabilizer order is available with a unique transcript on positive instances of the final problem. Then comparison with any polynomial list of prescribed determinant products belongs to UP on that family. In particular the ordinary and special-linear problems both have this upper bound when the *ordinary* source stabilizer scheme is smooth and geometrically connected. The determinant kernel may be disconnected or nonsmooth. No connectedness or smoothness of any intermediate kernel is required.

**Proof.** Suppress the right sides temporarily. Begin with $H_0=H$ and its known order, and put $H_i=H_{i-1}\cap\ker\theta_i$. Given the order of $H_{i-1}$ use the unique full certificate on the source with the homogeneous first $i-1$ conditions. For a positive integer $a$ test
$$
                       \theta_i(u)^a=1\quad(u\in H_{i-1}).
$$
Use Theorem 1 on the direct sum of the trivial representation and $\theta_i^a$. The test is that the two diagonal entries agree throughout the resulting two-coordinate span. Using just the span of a single nonzero character would lose this information.

The image in $k^\times$ is cyclic. Its order $d_i$ is the least positive exponent passing the test. Start with $q-1$, and for each prime in its uniquely certified factorization remove copies of that prime as long as the smaller integer still passes. This recovers $d_i$ in polynomially many tests. Set
$$
                       |H_i|=|H_{i-1}|/d_i .
$$
After the last condition use the full comparison certificate for the actual prescribed right sides at this final order. If the comparison exists, all preceding orders are exact and every step is unique. Otherwise the final comparison section rejects independently of any prior order claims.

For the connected case apply [the prime-extension order procedure](../UnambiguousTensorComparison/counting.md) only to $H_0$. More explicitly, obtain the tangent dimension from the ordinary equations, use the narrow point-count interval and a full one-sided certificate over each indicated extension, then recover the base order by Frobenius congruences. The final comparison here handles negatives even when the geometric guarantees apply only on positives. $\square$

The index computation itself gives more. For any polynomial list of requested characters one obtains the order of the joint image, as the product of the successive indices. One can also decide a **prescribed image membership query** unambiguously on both outcomes when the starting order and the full source certificate are known. Maintain the transporter cut out by the previous right sides. It is initially $H$. At a nonempty step, $\theta_i^{d_i}$ is constant on this transporter, and Theorem 1 on its full comparison certificate recovers that constant using the trivial summand. Keep the next right side precisely if its $d_i$-th power equals that constant. Indeed the image is one coset of the unique subgroup of order $d_i$. A failure proves emptiness, and after success the next full comparison certificate exists with the already computed order. This also works for filtering any initially nonempty $X$ with its full certificate.

As a simple example, on independent lines in odd characteristic impose the squares of all line scalars. The ordinary group is a connected torus and the kernels already have exponentially many geometric components. In characteristic $p$ a $p$-th power equation may have zero derivative and still induce an automorphism on rational units. The order calculation treats both effects on rational points directly. This argument gives a conditional transfer of unambiguity. A decision oracle for ordinary tensor isomorphism alone does not supply the starting order.

## 3. Adding data of small orbit

**Theorem 3.** Suppose the full order of a starting homogeneous system is available. Add a sequence of prescribed tensor markings, each with polynomially many distinct images under the homogeneous stabilizer left at that step. The final order and the lists of attainable images at every source step have unique transcripts. No individual orbit sizes need to be supplied. The product of those sizes can be exponential. This procedure can be interleaved with Theorem 2.

**Proof.** Let $a$ be the next marking, $J$ the current stabilizer and $s=|J|$. For each value $b$ the fiber $\{u\in J:u a=b\}$ is an ordinary comparison with the additional marking. Guess a strictly sorted polynomial list of distinct values, with one comparison certificate at each value reporting $M_b$. Require
$$
                              \sum_b M_b=s .
$$
The fibers are disjoint and every reported order is positive and at most its actual fiber size. Therefore the sum forces the full list and full order in every fiber. The uniquely optimal certificates now give exactly one transcript. Conversely the list of all nonempty fibers with their full records passes. The fiber at $a$ gives the next stabilizer order. Store each step once and pass the order forward, without nesting copies of the earlier transcripts. At the end require the actual final comparison. This proves the same positive-only guarantee as before. $\square$

The proof also handles any polynomially supported partition into tensor comparison problems with one-to-one lifts and canonical labels. The markings here must be realizable by polynomial-size tensor systems with uniquely forced auxiliary actions. For example a subspace of an explicit untwisted tensor module can be marked by its inclusion from a new space with a fixed chosen basis. The comparison on that space is forced by injectivity. Use echelon bases for candidate images. No extra factor for changes of basis is appropriate. If the action is restricted to a quotient with invariant kernel, use the quotient projection and then the inclusion. The same rule handles flags. For a nonempty comparison coset of known size one can list its possible target images by the identical sum test.

There is also a useful larger-orbit variant. Let $J$ act on the possible images and suppose an explicitly given subgroup $D\le J$ has polynomially many orbits on $Ja$. Assume canonical representatives, exact orbit sizes and tests of distinctness for these $D$-orbits with unique transcripts, all on the supplied representation. Then use one record per represented orbit, at its canonical representative $b$, with mass $|Db|M_b$. Every fiber over that orbit is equipotent by left multiplication by $D$. The same sum test forces every orbit and every full record. Divide $s$ by the sum of the represented orbit sizes to obtain the next stabilizer order. This includes actions by known translations on an affine space where the orbit representatives and sizes follow by echelon reduction.

## 4. Limits of the method

A verifier for the already constrained problem does not follow just by discarding all but the largest reported score on each guessed list. The exact starting mass, or an independent way to force completeness, is what rules out omitted parts. The [large-orbit examples](../AdaptiveRecoveryBeyondSmallPermutationOrbits/eleven-geometry.md) also caution against assuming polynomial support for the orbit of an arbitrary marking. A general graph adjacency tensor can have exponentially many images under the symmetric group. Counts preserved by a [parsimonious encoding](../UniversalEngineReductions/README.md) give neither a new total nor a way to recognize that a partition is exhaustive.

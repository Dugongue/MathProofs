# Complete mappings count local–global genera of smooth forms

The genus of a rational object consists of all rational isomorphism classes isomorphic to it over every completion of $\mathbb Q$, including the real place. Similarity allows a linear change and a nonzero scalar. These are proofs for review.

## Theorem A. Exact genera and sharp growth

Let $q=2^r$ with $r\ge2$ and $n=4q$. There is a product $R$ of $q$ totally real biquadratic fields for which each of the following full genera is indexed, after fixing the construction data, by complete mappings of $U=\mathbb F_2^r$, i.e. permutations $f$ for which $x\mapsto x+f(x)$ is also a permutation.

* The finite étale algebra $R$.
* The smooth form $F_{R,d}(x)=\operatorname{Tr}_{R/\mathbb Q}(x^d)$ for every odd prime $d$, both for similarity and for linear equivalence.
* The smooth projective hypersurface $F_{R,d}=0$ up to abstract isomorphism for these degrees, Fano for $d<n$ and of general type for $d>n$.
* The order-$s$ tensor $T_{R,s}(x_1,\ldots,x_s)=\operatorname{Tr}(x_1\cdots x_s)$ under independent linear changes for every $s\ge3$.

The common cardinality is
$$
C(q)=(e^{-1/2}+o(1))\,q\,(q!)^2/q^q.
$$
For each problem let $M(n)$ be the maximum full genus size for objects of that kind arising from degree-$n$ étale algebras split by multiquadratic extensions. Then along **all** integers tending to infinity
$$
\log M(n)=\tfrac14 n\log n+O(n).
$$

## 1. Arithmetic construction

Write $V=U\oplus\mathbb F_2^2$ and $G=V^\vee$. Choose a multiquadratic extension $E/\mathbb Q$ with group identified with $G$ and cyclic decomposition groups everywhere. Take square roots of $r+2$ distinct primes each congruent to 1 modulo 8 and all earlier primes, using Dirichlet's theorem. Square classes are independent by valuations. Quadratic reciprocity and Hensel's lemma make all other generators split at each chosen prime. At 2 and infinity everything splits, and elsewhere the extension is unramified.

In the geometric embedding set of an étale algebra an orbit $G/H$ corresponds to the field $E^H$. Its complex permutation representation contains once each character of $H^\perp\subset V$, with $v$ interpreted as $g\mapsto(-1)^{v(g)}$. Thus the set up to isomorphism records a multiset of subspaces, whereas its character records only the sum of their indicator functions in $V$.

The full genus consists precisely of multisets with this same sum. Indeed in a common finite Galois extension local agreement implies equal characters by Chebotarev. Elements acting trivially on one set fix all points of the other, so the second action also factors through $G$. Conversely on a cyclic group the fixed counts of powers determine all cycle lengths. This suffices at every place by construction. For arbitrary multiquadratic $E$ the necessity still holds. Compare the six-point Gassmann example in [Lin, Shinder and Zimmermann, Example 2.7](https://content.algebraicgeometry.nl/2023-6/2023-6-024.pdf).

Prescribe multiplicity $q$ at zero, zero on the rest of $U$, and one outside $U$. Every contributing subspace injects into $V/U$, so has size at most four. There are $q$ subspaces and total size $4q$. All are planes. With $a,b$ the standard basis of the last summand, each plane has nonzero points
$$
(x,a),\quad(f(x),b),\quad(x+f(x),a+b).
$$
The three cosets are covered simply exactly when $f$ is a complete mapping. There is no quotient by automorphisms of $G$, since the absolute Galois action is fixed. Multiplication by any field element other than 0 and 1 in $\mathbb F_q$ gives a starting example. The asymptotic follows from [Eberhard, Manners and Mrazović, An asymptotic for the Hall–Paige conjecture](https://arxiv.org/abs/2003.01798).

## 2. Optimality

The upper estimate for étale algebras holds with **any finite abelian splitting group**. Orbit contributions in its character group are still indicators of subgroups. Order the support of size at most $n$. Take the first nonidentity character still present. Choose a contributing subgroup of order $m$ containing it. Starting with that character one needs at most $\lfloor\log_2 m\rfloor-1$ additional generators from the support, since each addition at least doubles the subgroup size. Subtract the indicator and repeat. The residual trivial subgroups are forced.

Record successive subgroup orders (sum at most $n$, at most $2^n$ possible lists), padding each generator list to the stated length with the identity. These data reconstruct the multiset. Since $\lfloor\log_2 m\rfloor-1\le m/4$ for $m\ge2$, there are at most $2^n n^{n/4}$ possibilities.

For the lower bound take the distinct powers of two $n_i\ge16$ in the binary expansion of $n$. Use the construction in independent summands of one character space, and pad with fewer than 16 rational factors. Each plane lies in its designated summand so different choices stay distinct. This gives at least $\prod_i C(n_i/4)$ classes. Apply Stirling and $\sum_i n_i\log(n/n_i)=O(n)$ by comparison with $n\sum_{j\ge0}(j+1)2^{-j}$.

## 3. No additional twists of the forms

Over a splitting field the trace form is a sum of pure powers, hence smooth. Its Hessian determinant is a nonzero constant times $(\prod x_i)^{d-2}$. Similarities permute the coordinate hyperplanes. Their Galois set determines the underlying étale algebra.

Any rational form locally similar to this one is geometrically similar by the Nullstellensatz applied to the matrix equations. Its hyperplanes give an algebra $S$ in the genus of $R$. Choosing an equation for each hyperplane over its field of definition and transporting along each orbit gives Galois-compatible coordinates. These independent linear forms identify the rational vector space with $S$, and the polynomial becomes $\operatorname{Tr}_{S/\mathbb Q}(c x^d)$ for $c\in S^\times$. Over each completion monomiality shows that $c$ is a scalar times a $d$th power in $S_v^\times$ (a pure power in the linear case).

Over the multiquadratic splitting field $E$, every ratio of two geometric entries of $c$ is thus a $d$th power at every place. It is a $d$th power in $E$. Indeed over $E(\mu_d)$ a nontrivial Kummer extension would have a nonsplit prime by Chebotarev, and restriction on power classes is injective by the norm since the extension degree divides $d-1$. In the linear case the same applies to entries themselves. In the similarity case the common class in $E^\times/E^{\times d}$ is invariant, so is represented by a rational scalar by taking the norm of a representative and raising it to an inverse of $[E : \mathbb Q]$ modulo $d$. After dividing by that scalar the entries descend as powers to their own fields by the same coprime-degree argument. Only finite places were needed since our constructed fields are totally real and equality of characters fixes the action of complex conjugation.

For hypersurfaces in at least five variables, geometric Picard is generated by the hyperplane bundle by Grothendieck–Lefschetz. Every geometric isomorphism respects it and hence is projective linear by completeness of the linear system. A locally isomorphic variety is geometrically isomorphic by specialization over the algebraic closure of a finitely generated coefficient algebra for the isomorphism and inverse. The unique ample generator descends over each completion. Its obstruction in $\operatorname{Br}(\mathbb Q)$ thus vanishes by Brauer–Hasse–Noether and the Picard–Brauer exact sequence. Its descended sections give an embedding by base change, so the form classification applies. Adjunction gives the stated degree ranges.

## 4. Independent tensor factors

Over the algebraic closure the tensor is diagonal. Contracting all but the first two legs spans the diagonal matrices, whose only rank-one lines are the coordinate lines. Applying this to each pair shows that isomorphisms are monomial with the same permutation on all legs. For a rational tensor in the genus the intrinsic lines in the dual legs therefore descend as matched Galois sets. Choose compatible linear coordinates independently on the legs. The tensor becomes a trace of a product weighted by a unit of the resulting étale algebra, absorbed in one leg. This proves the genus assertion. The reconstruction works over every characteristic-zero field.

## Theorem B. Rank after every base change and failure of cancellation

Fix $s\ge3$. Take any $j\ge1$ members of the tensor genus, allowing repetitions. Over any extension $K/\mathbb Q$ their grouped Kronecker product has ordinary tensor rank
$$
(s-1)n^j-(s-2)\frac1{|H|}\sum_{g\in H}\chi(g)^j,
$$
where $H$ is the image of the absolute Galois group of $K$ on $E$ for a chosen embedding into an algebraic closure of $K$, and $\chi$ is the common permutation character. Indeed the tensor is the trace tensor of the tensor product algebra, by multiplicativity of trace. Its number of field factors equals the orbit count in the formula by Burnside. Identify the last slot by the trace pairing and apply the [multilinear Alder–Strassen bound of Bläser, Mayer and Shringi, Theorem 19](https://doi.org/10.4230/LIPIcs.STACS.2023.12) to multiplication of $s-1$ inputs. Equality follows on a degree-$b$ field by representing inputs as polynomials of degree below $b$ in a primitive element, interpolating the product at $(s-1)(b-1)+1$ points before reduction, and adding over factors.

In particular all choices have identical rank profiles, even after tensoring with any common additional étale trace tensor (use the common splitting group and multiply characters). For $j=1$ the global rank exceeds the maximum local rank by $(s-2)q$. Indeed every local group has order at most two, hence at least $2q$ orbits, and a nonzero element annihilating $U$ fixes no point since each plane projects onto $V/U$. Chebotarev realizes it locally.

Nevertheless all pure $j$th powers stay pairwise inequivalent. An isomorphism would identify the Cartesian powers of the embedding sets by Section 4. The fixed counts for every subgroup are $j$th powers, so one recovers the original counts. These determine the set by descending subgroup size, subtracting contributions from larger stabilizers and dividing by the orbit size for each remaining stabilizer since $G$ is abelian.


### Exact simultaneous splitting threshold

The least degree of a number field over which **all** these classes coincide is $q/2$. This also equals the smallest positive dimension of a finite étale algebra whose trace tensor, tensored with each member, makes all products isomorphic.

For the upper bound take a hyperplane $W\subset U$ and let $H=W^\perp$ in $G$. Over the fixed field of $H$, of degree $q/2$, each orbit remains transitive since its plane meets $W$ trivially. The orbit type is its plane projected into $V/W$, determined by the two bits $x\bmod W,f(x)\bmod W$. Each bit and their sum are balanced, so each pair occurs $q/4$ times. This gives identical restrictions. Multiplication of the embedding set by $G/H$ gives induction of this restriction by considering the fiber over the identity coset. Thus the trace tensor of the same field also works.

Conversely, for an extension of degree below $q/2$, the image $H$ of its absolute Galois group has index below $q/2$. Hence $H$ contains two independent functionals $\alpha,\beta$ supported on $U$, by intersecting with the codimension-two subspace $U^\vee$. Put $D=\langle\alpha,\beta\rangle$. The number of points fixed by $D$ is four times the number of $x$ for which both $x,f(x)$ lie in $\ker\alpha\cap\ker\beta$. Choose an invertible linear $A$ with $I+A$ invertible and $\beta A=\alpha$. Indeed start with multiplication by a field element other than 0 and 1, and conjugate using transitivity on ordered independent pairs in the dual. For $f(x)=Ax$ zero contributes, whereas translating the output by any vector with $\beta$-value one removes all solutions. The restrictions differ. For an étale multiplier of smaller dimension choose any field factor and the corresponding $H,D$. Its embedding set has a $D$-fixed point, so multiplication preserves the discrepancy in fixed counts. This proves both minima. The field threshold applies equally to the algebras, forms and hypersurfaces by coordinate recovery.

## Further results

* [Cubic genera and profinite lattices](algebra.md) gives exact transfers to indecomposable Lie algebras, alternating forms, symplectic actions and lattice commensurability classes.
* [Profinite twins in dimension six](topology.md) gives an elementary complex construction and a proposed smooth realization. The adelic homotopy comparison and framed surgery argument in the smooth case warrant specialist verification.
* [Fano genera and motivic classes](pencils.md) uses the eighth-power obstruction to prescribe Fano genus sizes and produce algebraically independent surface differences invisible over every completion.

The arguments do not assume a general universality theorem for cubic stabilizers.

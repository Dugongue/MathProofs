# From a maximal torus to one class on a power

Let $A$ be an abelian variety of dimension $g>0$, $n=2g$. Set
$$
 B=\max_{1\le r\le g+1}\max\left(1,\left\lceil
 \frac{(n-r)(r+1)}{2}\frac{(r+1)^{(r+1)/2}}{2^r}
 \right\rceil\right),\qquad
 D=(1+n^2(n-1))B .
$$

**Theorem.** In the [single-class criterion](../SingleTests/PowerTest.md) for all powers, the connected bound $(4g^2)!$ can be replaced by $D$. In particular the logarithm of a sufficient exponent of the power is at most
$$
 \tfrac12 g\log g+O(g).
$$
This is for rational Hodge classes over the complex numbers, or for potential Tate classes at a given prime over a number field. For Tate classes fixed over the given number field, multiply $D$ by the number of components of the algebraic monodromy group, at most $3^{n^2}$. In each case a **single** class in codimension $D+2$ on $A^{2D+4}$, with $D$ so adjusted, suffices. Its algebraicity remains a separate question.

The reason for the smaller exponent is that only relations on a torus need large degrees. We explain how to turn a torus relation into a group invariant without losing its sensitivity to the center.

## Detecting the connected group

Work over an algebraically closed field of characteristic zero. Let $G\subset\mathrm{GL}(V)$ be connected reductive, faithful on the $n$-space $V$, containing scalars, and generated as an algebraic group by cocharacters with weights in $\{0,1\}$. Let $T$ be a maximal torus of rank $r$. In the application $G$ lies in a symplectic similitude group, so $r\le g+1$. Use just the term at $r$ in $B$ if the rank is known.

Write $E_j=\operatorname{End}(V)^{\otimes j}$ with the conjugation action. We claim that the pointwise stabilizer of $E_D^G$ is $G$. Tensoring with identities makes all lower degrees available. In particular a stabilizing $x$ commutes with every $G$-endomorphism of $V$. It normalizes the derived Lie algebra $\mathfrak s$ since a $G$-equivariant projection onto it in $\operatorname{End}(V)$ is an invariant in $E_2$ via the trace pairing.

### Diagram symmetries

Multiply $x$ by an element of the derived group so its action preserves a Cartan and a positive system in $\mathfrak s$. Let $N$ be the number of positive roots. For each simple root $\alpha$, wedge one vector from every positive root space except $\alpha$. This nonzero vector in $\bigwedge^{N-1}\mathfrak s$ has weight $2\rho-\alpha$, where $2\rho$ is the sum of positive roots. Every positive root operator kills it, since raising any occupied root either gives zero or repeats an occupied root. It is thus a highest weight vector.

Each isotypic projection for $\mathfrak s$ on this exterior power, extended by zero on an invariant complement in $E_{N-1}$, gives a $G$-invariant tensor in $E_{2(N-1)}$. The center acts trivially on $\mathfrak s$. A permutation moving $\alpha$ moves its displayed highest weight, contradicting preservation of the projection. This includes permutations of simple factors. With at most one simple root there is nothing to exclude. As $2N\le n^2$, these degrees suffice.

An automorphism fixing the simple roots acts by scalars on their root lines. Conjugation by a torus element cancels them, since the simple roots are independent and the field is algebraically closed. The brackets then fix the negative simple generators too. Thus after a further multiplication in $G$ we have $x$ centralizing $\mathfrak s$. It also centralizes the connected center of $G$ by the degree-one test. Hence it commutes with $G$. Commuting also with $\operatorname{End}_G V$ makes it scalar on each isotypic block, including its multiplicity space.

### Short relations with integral generation

In a weight basis adapted to the blocks, identify $T$ with a subtorus of the diagonal torus. Its cocharacter space has a basis over $\mathbb Q$ consisting of zero-one rows. Indeed conjugate the generating cocharacters into $T$ and take all Weyl translates. Their rational span contains the full central quotient by generation. On every simple factor some projection is nonzero, and differences under that factor's Weyl group span its coroot space by irreducibility. This proves the assertion.

Use the resulting $r$ by $n$ matrix $M$. Its integral kernel consists of the characters trivial on $T$. Each relation has coordinate sum zero by the scalars. Every maximal minor has absolute value at most
$$
 \Delta=(r+1)^{(r+1)/2}/2^r
$$
by bordering a zero-one matrix by a row and column of ones and converting its interior to signs for Hadamard's inequality.

Fix an invertible column block. For each free column use Cramer's rule to form a relation with that free coordinate equal to the absolute determinant of the block, other free coordinates zero. The remaining entries are signed maximal minors. To generate the **whole** lattice include the integral points in the half-open parallelepiped of these relations. Indeed subtract the integer parts of the coordinates in this real basis. All the resulting generators have $\ell^1$ norm at most $(n-r)(r+1)\Delta$ when $r<n$. For $r=n$ there are no relations. In particular their positive and negative masses are each at most $B$.

### Promoting weight zero to an invariant

For a generator of positive mass $d$, take the tensor of the designated positive basis vectors and negative dual vectors with repetitions. Let $U\subset E_d$ be the tensor product of their respective isotypic blocks and dual blocks, reordered. Then $U$ has a nonzero zero-weight space, the connected center acts trivially, and $x$ acts on $U$ by the value of the relation at $x$.

If $\mathfrak s=0$ the relation is already detected. Otherwise put $k=d(n-1)$, $\lambda=2k\rho$. There is an irreducible module $L_\lambda$ in $E_{kN}$ on which $x$ acts trivially. Take the $k$th tensor power of the wedge of all positive root lines and generate from this highest weight vector. The vector and its entire module lie in tensor powers of $\mathfrak s$.

We have
$$
 \dim\operatorname{Hom}_{\mathfrak s}(L_\lambda,L_\lambda\otimes U)
 =\dim U_0>0 .
$$
In fact multiply the Weyl numerator for $\lambda$ by the character of $U$ and take the coefficient at $\lambda+\rho$. Each nonidentity Weyl element $w$ would require the weight $(2k+1)(\rho-w\rho)$ in $U$. Some simple coroot pairs nontrivially with $\rho-w\rho$, with integral value. But every simple coroot pairs with weights of $V$ in absolute value at most $n-1$ by restriction to its $\mathfrak{sl}_2$, so on $U$ the bound is $2k$. Only the identity contributes. Zero weight for the derived torus is zero weight for $T$ here by central triviality.

This produces a nonzero $G$-invariant in $U\otimes L_\lambda\otimes L_\lambda^\vee$, embedded by complete reducibility and trace duality in $E_{d+2kN}$. On it $x$ acts by exactly the desired scalar. As $d+2kN\le D$, this scalar must be one. All relations hold, so $x\in T$ by the character description of subtori. This proves the claim after undoing the multiplications in $G$.

## Components, cycles and moments

For a possibly disconnected group $H$ with identity component $G$, write $c=[H:G]$. The pointwise stabilizer of $E_{cD}^H$ is $H$. For each $u\in E_D^G$ the elementary symmetric tensors of the indexed multiset $(hu)_{hG\in H/G}$ are invariant, using symmetrization and padding by identities. A stabilizer therefore preserves the product of the linear factors $t-hu$ in the symmetric algebra with variable $t$. Unique factorization gives $xu=hu$ for some coset, where the action here is conjugation on tensors. One coset works for all $u$, since a vector space over an infinite field cannot be a finite union of proper linear subspaces. The connected claim applied to $h^{-1}x$ finishes the proof.

For $H^1$ use the Mumford–Tate group or algebraic monodromy with the conventions of [the earlier proof](../SingleTests/PowerTest.md). The generation hypothesis comes from Hodge cocharacters or [Pink, Theorem 5.10](https://people.math.ethz.ch/~pink/ftp/AMT-v3.pdf). The component estimate follows by adjoining three-torsion as recalled by [Silverberg and Zarhin](https://arxiv.org/abs/alg-geom/9603002). The remaining argument of that proof uses only the pointwise stabilizer identity. In brief, the invariant endomorphisms in that degree generate all mixed invariants under contraction, permutation and tensor product by compact form and [Schrijver's theorem](https://arxiv.org/abs/math/0604240). Two algebra generators of this semisimple commutant can be tagged by the symmetric and alternating projections on two extra copies of $V$. Partial traces recover both. Polarization realizes the operations by algebraic correspondences, and exterior multiplication recovers the classes on every power. For potential classes use cycles over the algebraic closure, for fixed classes cycles over the base and their $\mathbb Q_\ell$-span.

There is also an exact comparison test. Suppose $J\subseteq H$ satisfies the hypotheses of the tensor bound, with its own sufficient degree $d_J$. If the two groups have the same dimension of invariant endomorphisms in degree $d_J$, then they coincide. Equality of the nested spaces forces $H\subseteq J$. Equivalently one can compare the even trace moments of the compact forms of order twice the bound for the smaller group, using absolute values of traces. Haar averaging computes precisely those dimensions. Under the equidistribution hypothesis of [Frobenius moments](../RestrictionLaws/Frobenius.md), the same comparison can use the normalized counts there for a monodromy group, since scalars act trivially on endomorphisms. No distributional hypothesis enters the degree bound.

# A large classical projection on a largest tensor mode

Let $k=\mathbf F_q$ with $q>2$, and let
$$
 0\ne T\in X\otimes Y\otimes Z,\qquad
 n=\dim X\ge\max(\dim Y,\dim Z).
$$
Use independent invertible actions. Suppose the projection of the stabilizer to $X$ contains one of the following natural groups in some basis.

* The special linear or symplectic group.
* The special orthogonal group of a nonsingular quadratic form in odd characteristic, or the commutator subgroup of the orthogonal group of a quadratic form with perfect polar form in characteristic two.
* The special unitary group for an order-two field involution.

**Theorem.** For all sufficiently large $n$, up to interchanging $Y,Z$, one has $\dim Y=n$ and
$$
 T=M\otimes z,\qquad M\in X\otimes Y\ \text{invertible},\qquad
 0\ne z\in Z .
$$
In particular no such tensor is concise on three growing modes. Over a fixed finite field, on raw inputs with this source promise the full simultaneous special-linear comparison reduces in deterministic polynomial time to one ordinary tensor comparison. No hidden form or lift is required as input.

The hypothesis about the largest mode is important. A large group can act on a smaller factor of an invariant tensor with much bigger auxiliary factors. The proof first bounds all slice ranks, then constructs an intrinsic pair of small spaces from those ranks.

## 1. A uniform bound on slice ranks

For the special linear case use $\mathrm{SL}_r(k)$ with $r=n$. In the other cases use a Witt decomposition into paired maximal singular halves of dimension $r$ and a residual space of dimension at most two. Indeed finite-field quadratic forms in at least three variables are isotropic by summing $1-Q(x)^{q-1}$ over the field, and the Hermitian assertion follows by orthogonalization and surjectivity of the norm. In each case $\mathrm{SL}_r(k)$ on the first half together with the reciprocal transpose on the second, conjugated in unitary type, and identity elsewhere lies in the prescribed group. For the commutator subgroup this uses perfectness of $\mathrm{SL}_r(k)$ at large rank.

Use the lifting lemma in Section 1 of *Exact largest dimension for finite-field determinant attachments*, on the inverse image of this copy of $\mathrm{SL}_r(k)$. The role here can be the first half with the decomposition marked, since all special linear actions on it lift. We may restrict to the indicated inverse image before taking a minimal surjecting subgroup. To recall the precise input, the lemma uses a perfect minimal preimage with nilpotent kernel, trivial prime-to-characteristic kernel by the Frattini quotient estimate and central closure of the special linear group, and a complement over the determinant-one diagonal group. Permutations of the diagonal coordinates act on that complement by conjugation after correcting the lifts by kernel elements. Its size hypothesis holds since every space has dimension at most $2r+2$.

Thus on $Y,Z$ the weights for the lifted diagonal group belong to
$$
 (\mathbf Z/(q-1))^r/\langle\mathbf1\rangle
$$
and their multiplicities are permutation invariant. Each weight is zero or has a representative supported at a single coordinate. In fact, using the weight count of Section 2 of the same lemma gives representatives of support $<\lceil r/3\rceil$. If the support size is $j\ge2$, its strict majority of zeros makes it uniquely normalized. Hence the orbit contains at least $\binom rj>2r+2$ elements. Every singleton orbit for a fixed nonzero value has $r$ elements. It follows that for any index $i$ the sum of all weight spaces with singleton support $i$ has dimension at most two in each of $Y,Z$.

Contract $T$ by a coordinate functional of the first half indexed by $i$. Every nonzero weight component of this slice must have at least one of its two remaining weights supported on $i$. Indeed, the three representatives must sum to a constant vector, and their total support has size at most three. The constant is zero and the other two weights must cancel the nonzero entry at $i$. Thus the slice lies in a sum of a two-row and a two-column space, and has rank at most four.

In the special linear case we can use every coordinate system. In the other cases every nonzero singular functional in $X^*$ can be used by changing Witt basis. Here the dual geometry is transported from $X$ by the nondegenerate pairing, allowing the semilinear identification in unitary type. In quadratic type use the quadratic form as well as its polar identification. Every functional is a sum of at most two singular functionals. Indeed the singular vectors span, since any value on a remaining core vector can be cancelled by adding a vector in a hyperbolic plane. Given a nonsingular vector choose a singular vector pairing nontrivially with it, then subtract a multiple to reach value zero. This uses trace surjectivity in the Hermitian case. Consequently
$$
 \operatorname{rank} T(x)\le8\qquad (x\in X^*).
$$

## 2. Small intrinsic compression spaces

The generic rank $b$ of the matrix of linear forms $T(x)$ over the algebraic closure is at most $8q/(q-1)\le12$. To see this, take a nonzero minor of order $b$, a polynomial of degree $b$. At every point of $k^n$ its vanishing order is at least $b-8$ by multilinearity in the rows. A nonzero degree-$b$ polynomial has sum of vanishing orders on the grid at most $b q^{n-1}$. Here is the induction. With last-variable degree $j$, let the leading coefficient have order $s$ at a base point in $k^{n-1}$. In the expansion about that point in the first variables, a suitable degree-$s$ coefficient is a univariate polynomial of degree $j$. The orders above the base point sum to at most $qs+j$ by using this coefficient and the univariate root bound. The leading coefficient has degree at most $b-j$, giving the claim.

Over the algebraic closure there exist $U\le Y$, $W\le Z$ with
$$
 T\in X\otimes (U\otimes Z+Y\otimes W),\qquad
 \dim U+\dim W\le 24 .
 \tag{1}
$$
Take the column and row spaces of a rank-$b$ slice. In coordinates making its nonsingular block identity and the rest zero, perturb by any other slice with a formal scalar. The coefficient of degree one in each bordering minor of size $b+1$ is the corresponding remaining corner entry of that slice, hence vanishes. This proves (1).

Minimize the sum of dimensions over all pairs satisfying the containment. If two pairs achieve the minimum, then the pairs obtained by taking intersection on one side and sum on the other, in either order, do too. For example after projection modulo $W_1+W_2$, the $Y$ support belongs to $U_1\cap U_2$. The sums of dimensions of the two new pairs add to twice the minimum. Therefore minimizing additionally $\dim U$ gives a unique pair. It is invariant under the whole stabilizer, and defined over $k$ by Frobenius invariance, for instance by uniqueness of reduced echelon bases. Use this pair from now on.

## 3. The large group on the residual tensor

Let $N$ be the kernel of the action of the stabilizer on the two small spaces $U,W$. Its projection $P$ on $X$ is normal in the full projection and has index at most $q^{24^2}$. It contains every copy of $\mathrm{SL}_r(k)$ used in Section 1 once $r-1>24^2$. Indeed the subgroup adding arbitrary multiples of the last $r-1$ rows to the first has order $q^{r-1}$. Some nonidentity such transvection dies in the quotient by $P$. Conjugation by $\mathrm{SL}_{r-1}(k)$ gives the entire row subgroup, whose conjugates generate $\mathrm{SL}_r(k)$.

It follows that $P$ acts absolutely irreducibly on $X$. This is immediate for the special linear case. For the other cases, in any Witt frame the group algebra contains all off-diagonal matrix units on either half separately. In fact, on the first half the product of the differences from identity
$$
 (g_{ij}-I)(g_{jl}-I),\qquad i,j,l\text{ distinct},
$$
is the matrix unit $E_{il}$ for elementary transvections of parameter one, and on the second half the product of the reversed units is zero. Interchange halves for the other assertion. Since singular vectors span, a nonzero invariant subspace over the algebraic closure has nonzero projection on a half in some frame. It then contains that entire half and in particular a nonzero singular vector over $k$. All such vectors lie in one orbit of the subgroup generated by the displayed copies. Two independent orthogonal singular vectors extend to the same singular half, and two nonorthogonal singular vectors have a common independent orthogonal singular vector by intersecting a large singular space with two hyperplanes. This proves the assertion.

Project (1) modulo $W$. The result belongs to $X\otimes U\otimes (Z/W)$. If nonzero, some contraction by a functional on $U$ gives a nonzero $N$-map
$$
 X^*\longrightarrow Z/W .
$$
It is injective by irreducibility. Since $\dim Z\le n$, we get $\dim Z=n$, $W=0$, and the map is an isomorphism. Every such contraction is proportional to it by absolute irreducibility. Thus the tensor is the product of that invertible matrix and a single vector in $U$. The same argument applies after interchanging the two sides. If both projections vanish, the tensor belongs to $X\otimes U\otimes W$, which has no nonzero fixed vectors for $N$. This proves the structure theorem.

## 4. Consequence for all three determinants

Test the target flattenings for the same ranks. In the order of the theorem write $T=M\otimes z$ and $T'=M'\otimes z'$ by linear algebra. If the rank-one mode has dimension greater than one, any nonzero scalar $t$ in the equation $g_Z z=t z'$ extends to a determinant-one map by adjusting a complementary vector. If that mode has dimension one, the scalar is fixed by this equation with $g_Z=1$. The exact remaining criterion is
$$
 \det M'=t^n\det M.
$$
Indeed $M'=t\,g_X M g_Y^t$ and one can set $g_Y=I$ to realize the equality when it holds. Over the fixed field test the possible scalars, and for dimensions below the constant threshold use exhaustive comparison. This decides the promised problem in polynomial time, hence gives a many-one reduction by outputting fixed positive or negative pairs.

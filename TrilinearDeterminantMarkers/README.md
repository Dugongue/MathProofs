# The exact dimension of a trilinear determinant marker

Let $k=\mathbf F_q$, $V=k^n$ with $n\ge1$, and set

$$
 r=\lceil n/3\rceil,\qquad D_n=\binom nr.
$$

A **marker** consists of finitely many named vector spaces $E_i$ and specified tensors in products of at most three factors chosen from those spaces and their duals. Repetitions are allowed. Automorphisms are tuples of linear isomorphisms preserving the tensors, acting on duals by inverse transpose. The marker realizes $\mathrm{SL}(V)$ if its automorphisms preserve a designated copy of $V$ as a space or subquotient and induce exactly $\mathrm{SL}(V)$ there. The size measure is the largest dimension of any $E_i$.

For $q>2$ and every $n\ge1$, the minimum size is **exactly $D_n$**, uniformly in $q$. The lower bound allows arbitrary numbers of spaces and constraints. The lifts of special linear maps need only exist individually. For $q=2$ the general and special linear groups already coincide.

We first prove the lower bound for $n\ge20$ and then remove the cutoff. The final section determines the leading term for the sum of the space dimensions. [Finite checks](MarkerChecks.md) accompany the arguments.

We also give an explicit transformation of special linear three-tensor isomorphism into ordinary isomorphism of a single pair of cubes of side $O(D_n)$ over the same field. The transformation uses a constant number of blocks to encode all exterior grades. Its size is exponential in $n$. [Open Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/pdf/2306.03135#page=10) asks about polynomial reductions. That question allows algorithms beyond fixed determinant markers and remains open here.

## A marker attaining the bound

Take $E_j=\bigwedge^j V$ for $1\le j\le r$, identifying $E_1$ with $V$. Mark the bilinear maps

$$
 V\times E_{j-1}\longrightarrow E_j,\qquad (x,u)\longmapsto x\wedge u
 \qquad (2\le j\le r).
$$

Their values span each successive grade. Therefore a map $g$ on $V$ forces $\bigwedge^j g$ on $E_j$ by induction. Choose three nonnegative integers $a,b,c$ summing to $n$ and differing by at most one. Mark also

$$
 (u,v,w)\longmapsto \operatorname{vol}(u\wedge v\wedge w),
 \qquad (u,v,w)\in E_a\times E_b\times E_c,
$$

where a zero grade means substituting $1$ and omitting the argument. Here $\operatorname{vol}$ takes the top coordinate wedge to $1$. This nonzero form is multiplied by $\det g$ on applying the forced maps to its arguments. Thus exactly the desired maps extend. No factorial needs to be inverted.

The largest dimension is $D_n$. Moreover the sum of the dimensions is $O(D_n)$ because the ratio of consecutive binomial coefficients in the downward direction is at most $r/(n-r+1)$, which tends to $1/2$.

## A single ordinary three-tensor

**Proposition.** There is a deterministic map $A\mapsto C(A)$ on trilinear forms of side $n$ over $k$, computable in time polynomial in $D_n$ and $\log q$, such that $C(A)$ is a cube of side $O(D_n)$ and

$$
 A\cong_{\mathrm{SL}_n(k)^3} B
 \quad\Longleftrightarrow\quad
 C(A)\cong_{\mathrm{GL}^3} C(B).
$$

Only a block of $n^3$ entries depends on $A$.

**Proof.** Start with three copies $V_i$ of $V$. Write
$$
 R=\bigoplus_{i=1}^3\bigoplus_{j=2}^r\bigwedge^j V_i,
 \qquad U=V_1\oplus V_2\oplus V_3\oplus R,\qquad
 L=k1\oplus U\oplus U^*.
$$

Define a bilinear multiplication on $L$. In each of its two arguments and its output impose the same partition into the at most six named blocks $k1,V_1,V_2,V_3,R,U^*$. Omit empty blocks. Declare $1$ a two-sided identity. On the remaining pairs of blocks add the following components, setting unlisted components to zero.

* The scalar component on $U\times U^*$ is evaluation.
* The $R$ component on $U\times U$ is the sum of the exterior multiplications above, extended by zero from their specified inputs.
* For $n\ge3$, let $F_A$ be the trilinear form on $U$ obtained by adding the three volume forms and $A$ on $V_1\times V_2\times V_3$, extending each by zero from its indicated grades and modes. The $U^*$ component on $U\times U$ is $F_A(u,v,-)$.
* For $n\le2$, use just $A$ in $F_A$ and include the same $U^*$ component. For $n=2$ add the alternating volume on each $V_i\times V_i$ as scalar component. For $n=1$ add $e_i e_i=e_i$ in the $V_i$ component for its coordinate basis vector $e_i$.

Partitioned tensor equivalence amounts to invertible block-preserving maps $P,Q,H$ satisfying

$$
 H(x\cdot_A y)=P(x)\cdot_B Q(y).
$$

Indeed the output uses the dual convention if all three tensor indices are treated alike. If $P(1)=s1$ and $Q(1)=t1$, then $H=tP=sQ$ by substitution. Consequently $P/s=Q/t=H/(st)$ is a single block-preserving unital algebra isomorphism. Conversely any such isomorphism supplies all three maps. Associativity is unnecessary.

Evaluation forces the inverse dual on $U^*$. Although $R$ is only one block, induction on exterior multiplication forces every grade inside $R$ separately, starting from the three distinguished $V_i$. Thus preservation of $F_A$ enforces the volume equations and the input equation separately, since their mode triples are distinct. The stated low-dimensional components likewise impose determinant one. Every special linear input witness extends by these very maps.

Finally [Grochow and Qiao, Theorem 5.1](https://arxiv.org/pdf/2306.16317#page=26) convert a partitioned tensor with a constant number of blocks in each index into an ordinary tensor with linear growth of the side lengths. Their construction retains the input entries and appends fixed blocks. Here $\dim L=O(D_n)$, so the three new sides are $O(D_n)$. Equalize them by zero padding. Indeed an isomorphism of padded forms identifies the quotients by the three flattening kernels. The original dimensions agree on the two sides of the comparison, so the quotient isomorphisms lift by arbitrary isomorphisms of the original kernels. The reverse implication follows by extending by identities. All displayed operations use time polynomial in the output dimension and $\log q$. $\square$

## The largest space is necessary

**Theorem.** Let $k=\mathbf F_q$ with $q>2$, $n\ge20$, $r=\lceil n/3\rceil$, and $D_n=\binom nr$. Take finitely many spaces $E_i$ and fixed tensors of order at most three in the spaces and their duals. Let $H$ be the group of tuples of invertible maps preserving these tensors. Suppose $V=k^n$ is a designated space or a subquotient of one space by an $H$-invariant flag. If the induced action on $V$ contains $\mathrm{SL}(V)$ and every $\dim E_i<D_n$, the action contains **all** of $\mathrm{GL}(V)$.

There is no bound on the number of spaces or tensors. We do not assume a homomorphism lifting the special linear action to the auxiliary spaces. The proof uses the Frattini subgroup to lift the diagonal torus, with a separate dimension estimate on each space. Counting permutation orbits of its characters then gives the exact binomial threshold without any factor depending on the field size.

### Lifting the torus

Put $p=\operatorname{char} k$ and $S=\mathrm{SL}(V)$. Choose a subgroup $J\le H$ minimal among those inducing exactly $S$ on $V$, and let $K$ be its kernel on $V$. Since $S$ is perfect, the commutator subgroup of $J$ still maps onto $S$, so $J$ is perfect. Every maximal subgroup of $J$ contains $K$, since otherwise it would map onto $S$. In particular $K$ lies in the Frattini subgroup. Each Sylow subgroup $L$ of $K$ is normal in $J$. Indeed Sylow conjugacy inside $K$ gives $J=K N_J(L)$, so the normalizer lies in no maximal subgroup. Thus the Sylow factors of $K$ commute with each other.

Fix a prime $\ell\ne p$ dividing $|K|$, let $L$ be its Sylow subgroup, and consider the image $P$ of $L$ on just one space $E_i$, of dimension $d$. We claim

$$
 \dim_{\mathbf F_\ell} P/\Phi(P)\le 2d ,
$$

where $\Phi(P)$ is the Frattini subgroup of $P$. The quotient is elementary abelian since every maximal subgroup of a finite $\ell$-group is normal of index $\ell$.

To see the bound, over an algebraic closure every representation of an $\ell$-group in characteristic $p$ has a basis in which all its elements are monomial. By semisimplicity it suffices to treat a faithful irreducible representation of the image. The abelian case is immediate. Otherwise take a noncentral element central modulo the center, which exists since the quotient by the center is a nontrivial $\ell$-group. That element and the center generate an abelian normal subgroup. Its simultaneous eigenspaces form a transitive family by irreducibility, with at least two members by faithfulness. Apply induction in smaller dimension to one eigenspace under its stabilizer and transport that basis to the others.

The diagonal kernel in this basis is a subgroup of a product of $d$ cyclic $\ell$-groups and needs at most $d$ generators. The permutation quotient has order dividing $\ell^{v_\ell(d!)}$ and $v_\ell(d!)\le d$. This proves the claim.

The conjugation action of $J$ on $P/\Phi(P)$ factors through $S$, since $L$ acts by inner automorphisms and the other Sylow factors of $K$ commute with $L$. Any nontrivial linear representation of $S$ in characteristic $\ell$ has dimension at least $q^{n-1}-1$. Indeed, the subgroup of matrices differing from the identity only strictly above the diagonal in the first row is elementary abelian of order $q^{n-1}$ and its conjugates generate $S$. After extending scalars, some nontrivial character of this subgroup must occur. The lower-right copy of $\mathrm{SL}_{n-1}(k)$ acts transitively on all its nontrivial characters, by the field trace pairing. Thus all of them occur.

Here $2d<2^{n+1}<q^{n-1}-1$. The action on $P/\Phi(P)$ is therefore trivial. Automorphisms of $P$ trivial on this quotient form an $\ell$-group. They act freely on the set of lifts of an ordered basis of the quotient since each such lift generates $P$ by the definition of $\Phi(P)$. The size of that set is a power of $\ell$. As $J$ is perfect, its image in this automorphism group is trivial.

Applying this argument on every $E_i$ shows that all Sylow factors of $K$ away from $p$ are central in $J$. Modulo the Sylow $p$-subgroup of $K$, the group $J$ is a perfect central extension of $S$. It equals $S$ via the projection by [Steinberg, *Lectures on Chevalley Groups*, §7, Corollary 2 after Theorem 14](https://math.soimeme.org/~arunram/Resources/LOCGS7CentralExtensions.html), since $n\ge5$. Hence $K$ is a $p$-group.

Let $T$ be the determinant-one diagonal torus of $S$. By Schur–Zassenhaus, the preimage of $T$ in $J$ contains a complement $\widetilde T$ to $K$, and all such complements are conjugate by $K$. Every coordinate permutation acts by conjugation on $T$ through a monomial matrix in $S$, using a diagonal correction to its determinant. Lift that matrix to $J$ and adjust the lift by $K$ to normalize $\widetilde T$. Thus all coordinate permutations act on the set of $\widetilde T$-weights of each space.

### Counting diagonal characters

The torus acts diagonally over $k$, since its exponent divides $q-1$. Write $m=q-1$. A weight of $\widetilde T$ is a vector in $(\mathbf Z/m)^n$ modulo adding a constant to all coordinates. We claim that every occurring weight has a unique representative supported on fewer than $r$ coordinates.

Let $u$ be a representative and let $M$ be the largest multiplicity of a value among its entries. If $M>n/2$, the most frequent value is unique. Moving it to zero by a common translation normalizes $u$ uniquely, compatibly with all permutations. The orbit of the weight has at least $\binom n{n-M}$ elements by the possible zero sets. This forces $n-M<r$ since the orbit fits inside a space of dimension less than $D_n$.

Suppose instead $M\le n/2$. Put $h=\lfloor n/2\rfloor$, $s=n-h$. If the multiplicities are $m_j$, the full vector orbit has size $n!/\prod_j m_j!$. A common shift identifying two vectors in this orbit must preserve their multiset of entries. There are at most $n/M$ such shifts, by the possible destinations of a fixed most frequent value. Moreover

$$
 \prod_j m_j! \le M!\,h!\,(s-M)! .
$$

Indeed, reserve a part of size $M$ and merge the remaining parts up to the cap $h$. Transferring a unit from a smaller positive part to a larger part below the cap never decreases the factorial product, and the remaining total is $n-M\le2h$. Hence the orbit of the weight has size at least

$$
 \frac{M}{n}\binom nh\binom sM
 \ \ge\ \frac12\binom nh
 \ \ge\ \binom nr.
$$

The first inequality uses $M\binom sM=s\binom{s-1}{M-1}$. For the last inequality one can check $20\le n<40$ directly by factorials. For $n\ge40$ put $a=h-r\ge(n-7)/6$. Then

$$
 \log\frac{\binom nh}{\binom nr}
 = \sum_{j=1}^a \log\frac{s+j}{h-j+1}
 \ \ge\ \sum_{j=1}^a\frac{2j-1}{n}
 =\frac{a^2}{n}>\log 2 .
$$

This contradicts the dimension bound. The claim follows.

### Extending the diagonal action

For $z\in(k^\times)^n$ act on each weight space by the scalar $\prod_{i=1}^n z_i^{u_i}$ given by the unique sparse representative $u$ just obtained. On a dual factor the representative is negated. Every fixed tensor has nonzero components only in tuples of weights summing to zero modulo constant vectors. The corresponding sum of sparse representatives is therefore constant. It vanishes somewhere since its support has size at most $3(r-1)<n$. Hence it vanishes everywhere. The new diagonal action preserves every fixed tensor.

Every $\widetilde T$-invariant subspace is preserved by these maps since they are scalar on weight spaces. On the designated space or subquotient the sparse representatives are the standard coordinate vectors. Thus the induced action on $V$ contains the full diagonal group. Together with $S$ this generates $\mathrm{GL}(V)$, proving the theorem.

**Several determinant conditions.** The same bound applies if one tries to enforce special linear groups on $b$ designated $n$-spaces using fewer than $b$ extra determinant-one tests on spaces or invariant subquotients. Suppose the action after imposing those tests contains the full product of special linear groups. In the original group $H$, take preimages of just one special linear factor at a time, requiring identity on the other designated spaces. The proof gives arbitrary diagonal actions in that factor while fixing all the others, whose weights are zero. Thus the simultaneous determinant image of $H$ has size $(q-1)^b$. Imposing $c<b$ tests passes to a subgroup of index at most $(q-1)^c$, so its simultaneous determinant image cannot be trivial.

This lower bound concerns fixed tensor constraints. It leaves open reductions that inspect the input tensors and construct auxiliary data depending on their entries.

## Removing the dimension cutoff

The exact minimum $D_n$ in the marker model holds for **every** $n\ge1$ and $q>2$. For $n\le3$ the bound is immediate because $D_n=n$ and $V$ is a subquotient of a marker space. For $n\ge4$ we refine the counting argument above. This also removes the cutoff for the several-determinant conclusion when $n\ge4$.

The argument lifting the torus works without change for $n\ge5$, since $2^{n+1}<3^{n-1}-1$ there. For $n=4$ we have $2d\le10<q^3-1$ for every space dimension $d<D_4=6$. The central closure assertion still holds since the only exception in dimension four is $\mathrm{SL}_4(2)$, as recorded in [Steinberg, §7, Remark (a) following Corollary 2 to Theorem 14](https://math.soimeme.org/~arunram/Resources/LOCGS7CentralExtensions.html). Thus the kernel $K$ is a $p$-group in every case under consideration.

Every occurring $\widetilde T$-weight occurs on some simple $J$-module among the composition factors of that space, since restriction to $\widetilde T$ is semisimple. The normal $p$-group $K$ acts trivially on every such factor. Indeed the number of vectors fixed by $K$ is divisible by $p$ by orbit counting, so the fixed space is nonzero, and normality makes it a $J$-submodule. We may therefore study the weight on an actual $kS$-module $Y$ of dimension less than $D_n$, where $S=\mathrm{SL}_n(k)$. No lifting of $S$ back to $J$ is required.

Retain $h=\lfloor n/2\rfloor$, $s=n-h$ and $m=q-1$. Suppose a weight has maximal multiplicity $M\le n/2$ among the coordinate values of a representative. For $M=1$ the weight orbit has at least $(n-1)!\ge\binom nh$ elements, since $h!s!\ge hs\ge n$. For $2\le M<s$, the earlier multinomial bound gives at least $\binom nh$ elements, because
$$
 M\binom{s}{M}=s\binom{s-1}{M-1}\ge s(s-1)\ge n .
$$
This range requires $s\ge3$. The only remaining possibility is $M=s=h$. The full vector orbit has size at least $\binom nh$, so a nonzero common shift must preserve the multiset. This requires two values of multiplicity $h$ interchanged by the shift. Hence $m$ is even, and after translation the values are $0$ and $m/2$. The resulting orbit has size exactly $\binom nh/2$. Each of its weight spaces must be a line, since they have equal dimensions and $\dim Y<D_n\le\binom nh$.

Choose positions $i,j$ of opposite values in such a weight $\chi$. Let $\psi$ be the distinct weight interchanging just these positions. We claim the two weight lines span a space stable under the copy of $\mathrm{SL}_2(k)$ acting on $i,j$. This group centralizes the subgroup of $T$ defined by $t_i=t_j$. Two weights with the same restriction there differ by $a(e_i-e_j)$ modulo common shifts, since $t\mapsto t_i/t_j$ is onto. Starting from $\chi$, any $a$ other than $0$ or $m/2$ introduces a third value while leaving $h-1$ copies of each original value in the other positions. No multiplicity exceeds $h$ because $h\ge2$. The counting argument just given excludes every such weight. The common eigenspace of the subgroup is therefore exactly the indicated two-space.

On this two-space the root group $U_{ij}=\{I+aE_{ij}\mid a\in k\}$ has a nonzero fixed space by the same $p$-group argument. That space is $T$-stable, so contains one of the two lines. A permutation swapping $i,j$ and matching every other position with one of opposite value by disjoint transpositions exchanges the two values everywhere in each weight. Thus it fixes each weight modulo common shifts. A monomial lift in $S$ preserves both lines and conjugates $U_{ij}$ to $U_{ji}$. Both root groups must fix the same line pointwise. They generate the indicated $\mathrm{SL}_2(k)$, yet its diagonal with entries $u,u^{-1}$ on $i,j$ acts on both lines by $u^{m/2}$, which is nontrivial for a generator $u$ of $k^\times$. This is a contradiction.

Consequently every weight has a strict majority value. The majority case and the diagonal extension argument now apply in every dimension $n\ge4$, as required.

## The leading term for the sum of the dimensions

For one designated space let $s_q(n)$ be the minimum **sum** of the dimensions of the named spaces in a marker inducing exactly $\mathrm{SL}_n(k)$. Count a space only once, even if the constraints use it or its dual repeatedly. Put $r=\lceil n/3\rceil$ and $D=\binom nr$. Define
$$
 L(n)=
 \begin{cases}
 D & n=3r,\\
 D+\binom n{r-1}& n=3r-1,\\
 D+\binom n{r-2}& n=3r-2.
 \end{cases}
$$
Then, uniformly over finite fields of size $q>2$, for sufficiently large $n$,
$$
               L(n)\le s_q(n)\le L(n)+O\left(n\binom n{\lceil r/2\rceil}\right).
$$
In particular the three leading constants relative to $D$ are $1,3/2,5/4$ in the displayed order.

### Construction

Use the three exterior degrees $r,r,n-2r$ for the final volume. To realize an exterior degree $j>1$, use exterior multiplication from degrees $\lfloor j/2\rfloor$ and $\lceil j/2\rceil$, proceeding recursively and sharing each degree. The multiplication is surjective as a linear map from the tensor product, so every map is forced by the first degree. All further distinct degrees are at most $\lceil r/2\rceil$. Their total dimension satisfies the claimed error bound.

### Counting costs

Suppose the total dimension is less than $L(n)$. We may assume $n=3r-1$ or $3r-2$ by the largest-space theorem. Use the groups $J,K$ and lifted torus constructed there. Their construction still works because every dimension is below $2D$ and $4D<q^{n-1}-1$ for large $n$. Every torus weight has a unique representative of support at most $r$. Indeed the no-majority bound $\frac12\binom n{\lfloor n/2\rfloor}$ and the cost $\binom n{r+1}$ both exceed $L(n)$ for large $n$, by the binomial ratios. The orbit of a weight of support $j$ costs at least $\binom nj$ dimensions, with disjoint orbits charged separately.

Act on the weight spaces using the sparse representatives as in the preceding proof. If this full diagonal action fails to preserve some tensor, a nonzero component has sparse weights summing to a nonzero constant vector. Their supports cover all $n$ coordinates. Thus three factors occur and some support has size $r$. After paying $D$, the remaining budget is strictly smaller than $\binom n{n-2r}$. So no **other** orbit of support between $n-2r$ and $r$ is available. In fact every support in the component has size $r$, and the one available orbit of that size occurs with multiplicity one in a single named space, up to taking duals. Its nonzero entries are all equal, since two different nonzero values would give at least $rD$ permutations after normalization.

Each support has private coordinates because the excess $3r-n$ is at most two. Its nonzero entries, including signs for duals, therefore equal the same nonzero constant $c$ modulo $q-1$. A coordinate occurring twice would force $2c=c$, impossible. This eliminates $n=3r-1$. For $n=3r-2$ a single coordinate occurs three times and $2c=0$. All such components are preserved by any diagonal matrix of square determinant since their character is $\det^c$. If $q>3$ this includes a determinant different from one, a contradiction.

### The ternary field

It remains to rule out the triple occurrence when $q=3$ and $n=3r-2$. Among the three factors choose two of the same variance, both primal or both dual. Call them $B,C$ and call the remaining factor $A$. All three use the same named space or its dual. Let $i$ be the common coordinate and $j$ a private coordinate of $A$. In $B,C$ each support meets the pair $\{i,j\}$ in $i$ alone.

Write $T_0$ for the determinant-one diagonal torus on the outside $n-2$ coordinates, lifted inside $\widetilde T$. Restrict each factor to the $T_0$-weight determined by its outside support. These restrictions uniquely determine the outside subsets, since they have size at most $r<(n-2)/2$ and the two representatives of an outside character are complements. The resulting spaces have dimensions $1,2,2$ respectively. Indeed the outside supports have sizes $r-2,r-1,r-1$ and no full weight has size $r-2$ or $r-1$. All $r$-subsets occur once. In the last two spaces let the two lines be indexed by $i,j$ according to the inside coordinate.

Let $M$ consist of lifts in $J$ of the coordinate $\mathrm{SL}_2(3)$ on $i,j$ that centralize $T_0$. It maps onto this group. Any lift normalizes the preimage of the outside torus, and Schur–Zassenhaus lets us adjust it by $K$ to normalize its chosen complement. The induced action on that complement is trivial. The kernel $P=M\cap K$ is a $3$-group. The group $M$ preserves the three restricted spaces and acts trivially on the one-dimensional space since the quotient is generated by elements of order three and $P$ has odd order. It acts irreducibly on each two-dimensional space. An invariant line would have trivial character by the same argument, whereas the lifted diagonal with minus signs on $i,j$ acts as $-I$. Thus $P$ acts trivially there as well, since a finite $3$-group in characteristic three has a nonzero fixed vector and its fixed space is $M$-stable.

Identify the two restricted spaces in $B,C$ by a signed permutation of the outside coordinates carrying the first outside support to the second. Use determinant one on the outside and lift to normalize $\widetilde T$ as above. This lift respects the $i,j$ lines separately and normalizes $M$. Its conjugation on $M/P$ is trivial, so the identification intertwines the two actions. Here it matters that these factors have the same variance.

The image of $M$ on this common two-space is all of $\mathrm{SL}_2(3)$. Indeed the determinant is trivial. A nonidentity image of a generator of order three is a transvection, and by irreducibility some conjugate has a different fixed line. Taking the two lines as basis gives both elementary subgroups, since the field is prime. Their only fixed tensors in the tensor square are multiples of the alternating tensor, directly by the two shears.

Finally, projection onto the three chosen outside weight spaces commutes with $M$. The projected fixed tensor must therefore be alternating in the identified two-spaces, so its coefficient at $i,i$ vanishes. This contradicts the chosen component and completes the lower bound. $\square$

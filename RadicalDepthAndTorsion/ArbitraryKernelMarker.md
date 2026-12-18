# Sharp dimension bounds for a determinant marker with arbitrary auxiliary kernel

*Research note with an informal proof*

Let $k=\mathbb F_q$ with $q>2$. A system has named finite-dimensional spaces, including a visible space $U=k^n$, and fixed tensors of order at most $r$ on the spaces and their duals. An automorphism is a simultaneous change of basis preserving the tensors. Put $M$ equal to the sum of the space dimensions, counting each named space once. The image on $U$ is the group of visible changes which admit some lift. There is no restriction on the group of lifts of the identity.

**Theorem.** Fix $q$ and $r\ge3$. For all sufficiently large $n$, if the visible image contains $\mathrm{SL}_n(k)$ and is smaller than $\mathrm{GL}_n(k)$, then
$$
 M\ \ge\ \frac{1}{q-1}\binom n{\lceil n/r\rceil}.
$$
Conversely an image exactly $\mathrm{SL}_n(k)$ is achievable with total dimension $O_r(\binom n{\lceil n/r\rceil})$. Thus the minimum dimension is determined up to constant factors. For order three its exponential rate in base two is $H_2(1/3)$, where $H_2$ is binary entropy. This is a statement about dimensions, not the storage cost of dense tables.

The earlier translation argument in *The characteristic cost of enforcing a global determinant condition* required a lift with kernel of order coprime to the translation prime. The key additional hypothesis here is the full visible special linear group. It lets us **derive** the needed coprimality from a dimension bound. The argument does not eliminate arbitrary kernels for the smaller translation group alone.

## 1. Removing torsion of the wrong characteristic

Put $p=\operatorname{char}k$ and $S=\mathrm{SL}_n(k)$. Choose a subgroup $E$ minimal by inclusion among subgroups of the inverse image of $S$ mapping onto $S$. Write $K$ for its kernel. This is an existence argument and requires no group computation.

For $n\ge5$ the group $S$ is perfect, for example by elementary matrix commutators. Hence $[E,E]=E$ by minimality. Also $K$ lies in the intersection of all maximal subgroups of $E$, since otherwise some maximal subgroup multiplied by $K$ would equal $E$. In particular every Sylow subgroup $L$ of $K$ is normal in $E$: by Sylow conjugacy $E=K N_E(L)$, forcing $N_E(L)=E$. The Sylow factors of $K$ commute with one another.

Suppose $\ell\ne p$ and let $L$ be the Sylow $\ell$-factor of $K$. The elementary abelian quotient
$$
 W=L/\Phi(L),\qquad \Phi(L)=L^\ell[L,L],
$$
is a genuine $\mathbb F_\ell S$-module. Indeed conjugation by $K$ on it is trivial. The direct sum of the named spaces is faithful for $E$, so
$$
 \dim_{\mathbb F_\ell} W\le\log_\ell |L|
 \le v_\ell(|\mathrm{GL}_M(k)|)
 =\sum_{i=1}^M v_\ell(q^i-1)\le C_q M .
$$
For odd $\ell$ only multiples of $f=\operatorname{ord}_\ell(q)$ contribute, with valuation $v_\ell(q^f-1)+v_\ell(i/f)$ there. The sum of the variable terms is at most $M/(f(\ell-1))$. To make the constant uniform when $f$ varies, use $v_\ell(q^f-1)\le f\log_2 q$. For $\ell=2$ and odd $q$, odd indices contribute $v_2(q-1)$ and even ones contribute $v_2(q^2-1)+v_2(i)-1$. These valuation identities follow by binomial expansion for successive prime powers.

Every nontrivial action of $S$ on a vector space in characteristic $\ell\ne p$ has dimension at least $q^{n-1}-1$. Indeed the first-row unipotent subgroup $P\simeq(k^{n-1},+)$ must act nontrivially since its conjugates generate $S$. Over a splitting field the action of $P$ diagonalizes. The lower-right $\mathrm{SL}_{n-1}(k)$ acts transitively on nonzero additive characters of $P$, identifying them with the nonzero dual vectors by any fixed nontrivial additive character of $k$. All these weights must occur.

Consequently when $C_qM<q^{n-1}-1$, the action on $W$ is trivial. The automorphisms of an $\ell$-group acting trivially on its Frattini quotient form an $\ell$-group. To see this, fix an ordered basis of the quotient. Every tuple of lifts generates $L$, since a proper subgroup would lie in a maximal subgroup of index $\ell$ containing $\Phi(L)$. The automorphisms in question act freely on the set of such tuples, of cardinality $|\Phi(L)|^{\dim W}$. Perfection of $E$ now forces its conjugation action on $L$ to be trivial.

Factor out the product of the other Sylow factors of $K$. The resulting group is a perfect central extension of $S$ with kernel $L$. By [Steinberg, Lectures on Chevalley Groups, Corollary 2 on central closure](https://www.math.utah.edu/~ptrapa/math-library/steinberg/steinberg-yale-notes.pdf#page=102), $\mathrm{SL}_n$ over a finite field is centrally closed for $n\ge5$. This extension splits, and perfection forces $L=1$. This works for each $\ell\ne p$. Thus the minimal lift has a $p$-group kernel, even if the full automorphism group had large auxiliary factors of other orders.

## 2. Restoring all diagonal changes

Suppose the displayed lower bound fails. Since $q\ge3$ and $\binom n{\lceil n/r\rceil}\le2^n$, §1 applies for large $n$. Fix any prime power $h=\ell^a$ exactly dividing $q-1$, and an element of order $h$ in $k^\times$. Use exponents to identify the associated diagonal subgroup with $D=(\mathbb Z/h)^n$. Its determinant-one subgroup is $A=\ker(\sum:D\to\mathbb Z/h)$.

A Sylow $\ell$-subgroup $P_h$ of the preimage of $A$ in $E$ projects isomorphically onto $A$. Every coordinate permutation has a monomial lift in $S$ by correcting its determinant with one diagonal entry. Lift this to $E$ and correct by an element over $A$ using Sylow conjugacy, so it normalizes $P_h$. The correction has no effect on the induced permutation of $A$ since $A$ is abelian. This gives the full symmetric group on weights, with no need for a chosen homomorphic lift of the permutations.

Each space decomposes over $k$ into weight spaces for $P_h$, since $h$ divides $q-1$. Weights are vectors in $(\mathbb Z/h)^n$ modulo constant vectors. Write $b=\lceil n/r\rceil$. If no symbol in a weight vector occurs more than $n-b$ times, its permutation orbit has size at least $\binom nb$ before passage to classes. Indeed the product of the symbol factorials is largest at counts $n-b,b$, by shifting units into the largest counts up to the cap. Passage to classes loses a factor of at most $h$. This orbit cannot fit in any named space under the assumed dimension bound.

Every occurring weight thus has a unique representative supported on fewer than $b$ coordinates, obtained by subtracting the strict majority symbol. Extend the action to $D$ on each weight space by that representative. The visible action is the original diagonal action of $D$ because the coordinate weights already have support one.

A nonzero weight component of an invariant tensor has signed sum zero modulo constant vectors, with negative signs for dual slots. The sum of the lifted representatives is supported on at most $r(b-1)<n$ positions. A constant vector with such support is zero. Hence the entire extended action preserves every tensor. The visible group contains $D$.

Doing this separately for each full prime power dividing $q-1$ gives all visible diagonal matrices. The lifts for different primes need not commute. The visible image contains $S$ and has full determinant image, so it is $\mathrm{GL}_n(k)$, a contradiction. Retaining full prime powers matters: a proper subgroup of a cyclic group can already contain every prime-order element.

## 3. Matching upper bound

Use spaces $\bigwedge^j U$ for $1\le j\le b$. Include the bilinear wedge maps $U\times\bigwedge^{j-1}U\to\bigwedge^j U$ for $2\le j\le b$, each a tensor of order three. They force the induced exterior actions since decomposable wedges span. Partition $n$ into $r$ positive parts of sizes at most $b$. Include the $r$-linear form wedging these exterior powers and evaluating a fixed volume form. It transforms by the determinant and imposes exactly determinant one, also in characteristic two. For $r\ge3$, $\sum_{j=1}^b\binom nj=O_r(\binom nb)$ by the geometric bound on successive reverse ratios for large $n$.

## 4. Scope

A named visible space may also be presented by a specified subspace or quotient using inclusions and projections, with the corresponding dimensions charged. The theorem concerns fixed auxiliary systems in which every special-linear map on this space must lift. It does not require a unique lift, a split kernel, or a supplied generating set. It places no restriction on an input-dependent decision transformation which only preserves yes and no answers. In particular, it does not separate the two decision problems.

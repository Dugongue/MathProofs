# Metabelian groups and growing nilpotency class

**Theorem.** Abstract isomorphism of finite metabelian groups in the uniquely encoded black-box model belongs to promise $\mathrm{SPP}$. No order, factorization, normal series or Sylow generating lists are required. In particular the statement applies to consistent compact presentations with polynomial-time unique normal forms and operations. There is no restriction on shared primes, ranks, exponents, or the action of the abelianization on the derived subgroup.

**Second theorem.** In the same model, isomorphism of finite $p$-groups of class strictly less than $p$ belongs to promise $\mathrm{SPP}$ uniformly in the class. For products of Sylow groups one can also mix this condition with a fixed derived length bound at the polynomially bounded primes and use the bounded derived length result there.

Both claims are relative to the supplied group operations with polynomial encoding lengths and the group promise. A promise test here means one integer gap agreeing with the characteristic bit on promised inputs. All black-box groups in the proof have unique encodings. We use [signed solvable coordinates](groupy.md), [comparison cosets in bounded derived length](solvable.md), [finite abelian diagrams](rings.md) and the [fixed-quotient and character arguments](extensions.md). The proof handles groups outside the trivial-primary-action case of the last reference.

## 1. Extracting the two Lie operations with shared words

Handle trivial groups directly. Let $K$ have class at most $c<p$. In the [Lazard correspondence](https://www.sciencedirect.com/science/article/pii/S0021869311007009), write $X,Y$ for the elements of the Lie ring corresponding to $x,y$. We use only that multiplication is the truncated Baker–Campbell–Hausdorff law, powers are scalar multiples, and the correspondence respects morphisms. We do not expand Lie polynomials into lists of monomials. Let $p^b$ kill the additive group, for example $|K|$. Coefficients in the law through degree $c$ have denominators prime to $p$ by the truncated exponential and logarithm formulas.

For $c=1$ the operations are group multiplication and zero. Otherwise take a unit $\lambda$ modulo $p$ of order at least $c$. This requires testing at most $1+\sum_{j=1}^{c-1} j$ consecutive nonzero residues, or all $p-1$ if fewer, since the forbidden elements are roots of the polynomials $z^j-1$ for $1\le j<c$ and a generator exists.

Start the sum calculation at $d=1$ with $w_d(t)=x^ty^t$ and the bracket calculation at $d=2$ with $w_d(t)=[x^t,y^t]$, using $[a,b]=a^{-1}b^{-1}ab$. Their leading logarithmic terms are $t^d A$ for $A=X+Y$ and $A=[X,Y]$ respectively. Suppose $w_{j-1}(t)$ has logarithm $t^d A$ plus terms of degrees at least $j$ in $t$, where $d<j\le c$. Choose integers $u_j,v_j$ solving
$$
 u_j+\lambda^d v_j=1,\qquad u_j+\lambda^j v_j=0\pmod {p^b}.
$$
The coefficient difference is a unit. Set
$$
 w_j(t)=w_{j-1}(t)^{u_j} w_{j-1}(\lambda t)^{v_j}.
$$
The degree $j$ terms cancel. In the product formula every bracket using only the leading terms vanishes, and one involving an error has degree at least $j+d$. The degree in $t$ is the homogeneous Lie degree in $X,Y$, so terms beyond $c$ vanish. Consequently $w_c(1)$ gives precisely the required operation. This reasoning uses formal homogeneous expansions and remains valid over torsion groups.

The essential size point is that only $w_j(\lambda^i)$ with $0\le i\le c-j$ are needed. Store each once as a straight-line word with shared earlier entries. There are quadratically many entries and binary powering has polynomial cost. The class bound can be taken to be the smaller of $p-1$ and the encoding length on the promise, since a finite $p$-group has class at most its order bit length.

Start with generators of $K$. Enlarge their additive span by bracketing pairs from the current list, retaining only elements outside that span, until stable. Each insertion at least doubles the additive order. Membership in a generated additive subgroup uses [signed coordinates](groupy.md) on that list, with straight-line provenance for subgroup generators. At termination the span is a Lie subring closed under all the required prime-to-$p$ divisions by scalar multiplication. It is therefore a subgroup for the product law containing the original generators. It is the whole ring. Smith coordinates and the bracket table give a finite abelian diagram. All maps induced by group automorphisms act as Lie automorphisms by the two word formulas. Conversely Lie isomorphisms preserve the group law. This proves the second theorem for one prime, including simultaneous markings of homomorphisms and invariant abelian sections.

For nilpotent input take the primary parts of the given generators by coprime powers after the signed order calculation. At small primes test the derived lengths before using the fixed bound, rejecting mismatches and using the class promise if the fixed bound fails. Direct product uniqueness gives the mixed assertion using the [bounded derived length theorem](solvable.md) at small primes. In particular class-two groups at two can also use the separate power correction in the [ring proof](rings.md).

## 2. A polynomial list of character constraints

Write $N=[G,G]$, $B=G/N$, and compare with the corresponding data on the target, denoted by primes. First check the abelian types. The [coordinate proof](groupy.md) gives all this data. Conjugation gives an action of $B$ on $N$. Let $s$ be the maximum of two and the two injectively padded encoding lengths. Split $B=Q\times C$ into the primes at most $s$ and those greater than $s$. For each $p$ dividing $|N|$, let $C^{(p)}$ be the product of factors of $C$ other than its $p$-part. Use the geometric character construction of [the extension proof](extensions.md) on
$$
                    C^{(p)}\ \text{acting on}\ N_p/pN_p .
$$
Inflate these characters to $C$ by making them trivial on $C_p$. Tag them by $p$ and their field degree and take the disjoint union $\Omega$. Each local action is coprime. Equality on these characters detects the action on all of $N_p$ of the corresponding prime-to-$p$ part, by the reduction kernel argument there. No claim about the action of $C_p$ on $N_p$ is made.

For a proposed comparison $\alpha:Q\to Q'$ and tag-preserving permutation comparison $\sigma: \Omega\to\Omega'$, test whether some $a:C\to C'$ induces the proposed character matching. Apply the two-direction homomorphism and stable-image argument in [the extension proof](extensions.md). Choose one such $a$ by signed coordinates. As in its last section, convert the entire system of character constraints into a single equality $j'a=j$ of maps into a common abelian group $W$. These coordinates require only values of the listed characters, and the equality splits over the primary components of $C$. In particular the allowed choices for different $a_p:C_p\to C'_p$ are independent once the matching is fixed.

The extension group $G$ is the fibre product over $B$ of the groups $E_p=G/N_{p'}$ with kernel $N_p$, where $N_{p'}$ is the product of the other primary factors of $N$. Hence for a common quotient map it suffices to compare these extensions separately. If $N=1$, simply compare the abelian groups. At $p\le s$ use the fixed-quotient marked cokernel test of [the extension proof](extensions.md) for $\alpha\times a$. Its answer is independent of the chosen $a$ by the complement argument there, since $C$ has order prime to $p$ and the action on $N'_p$ is unchanged.

## 3. Large primary actions

Fix $p>s$ dividing $|N|$ and write $E=E_p$, $M=N_p$, $P=B_p$, $D=B_{p'}$. Put $K=\pi^{-1}(P)$ in $E$, where $\pi:E\to B$. This is a normal Sylow $p$-subgroup, generated by generators of $M$ together with lifts of generators of $P$. The preimage of $D$ has a complement $L$ to $M$ by Schur–Zassenhaus. Thus
$$
                        E=K\rtimes L,\qquad L\simeq D.
$$
To obtain such a complement take an abelian presentation of $D$ and arbitrary lifts of its generators. Solve the linear correction equations of the marked cokernel argument for all relation values to be zero. A section exists by the complement theorem. Use the preferred solution of the additive coset problem. The lifts are part of the fixed input coordinates for subsequent tests. Any two complements above $D$ are conjugate by $M$. An extension comparison may therefore be adjusted by inner conjugation on the target to map the chosen complements onto one another without changing the quotient comparison or its character action.

Take $\delta:D\to D'$ induced by $\alpha$ and the trial $a$ on the other prime factors. The action of $\delta(d)$ on $K'$ is independent of the trial $a$. Indeed two choices differ pointwise by elements acting trivially on $M'$ by the character constraints. They also act trivially on $K'/M'=P'$ by commutativity of $B'$. The kernel in $\operatorname{Aut}(K')$ of these two simultaneous actions, within the stabilizer of $M'$, is a $p$-group. For such an automorphism $f$ the differences $f(x)x^{-1}$ lie in $M'$. On composition these functions add pointwise because each automorphism fixes $M'$ pointwise and $M'$ is abelian. This embeds the kernel in a product of copies of $M'$. Its intersection with the image of $D'$ is trivial. This argument requires no triviality of the $P'$-action.

As $p>s$ the class of both $K$ and $K'$ is strictly less than $p$. Use Section 1 to pass to their Lie rings. Form the following diagrams.

- The additive group of the Lie ring with its bracket.
- The quotient arrow $K\to P$ and its target, now an additive homomorphism by functoriality. Its kernel is exactly $M$.
- The automorphisms of the Lie ring from generators of $D$, paired with their images by $\delta$.
- The map $j_p:P\to W_p$ and a marked generating list fixing $W_p$ pointwise, paired with the corresponding target map.

The [diagram theorem](rings.md) tests isomorphism of these data. It is necessary by complement conjugacy. It is sufficient because the resulting comparison of $K$ intertwines the chosen actions and therefore extends to the semidirect products with the prescribed map on $D$. The map on $P$ may differ from the trial $a_p$. It satisfies the entire $p$-primary constraint $j'_p a_p=j_p$. At a large prime of $C$ absent from $|N|$ retain the trial map.

## 4. Combining the choices

Choose the local maps on all primary parts of $C$ as just proved possible. They still realize $\sigma$. Changing them does not disturb the small-prime tests and does not change any other large-prime action on a chosen normal Sylow group by Section 3. Use the new maps on all complements and the successful local comparisons on the Sylow groups. This gives extension comparisons above one quotient map and hence a comparison of the fibre products.

Conversely every isomorphism induces such a pair $(\alpha,\sigma)$ by functoriality of the derived subgroup, primary decomposition and pullback of characters by the inverse quotient map. Thus the accepting pairs are exactly the image of the comparison set. They are empty or a coset under the projected automorphism group. For fixed $\alpha$ test the permutation fibre by the permutation coset procedure of [the coordinate proof](groupy.md). The projection to comparisons of $Q$ is then an empty set or a coset, amenable to [the bounded derived length theorem](solvable.md) since $Q$ is abelian with polynomially bounded prime divisors. This proves the first theorem.

All direct sums, generating lists and quotient maps use polynomial-length encodings. The class and prime cutoffs refer to the original encoding length bounding the logarithms of all group orders. There are polynomially many independent primary tests. Their product uses fresh witnesses and the number of nested signed constructions is bounded by a constant. The class-dependent grid in Section 1 consists of ordinary group operations. Its growth does not increase the nesting of gap constructions.

These arguments do not give a polynomial-time deterministic algorithm for metabelian isomorphism. The [general proof](general.md) extends the signed bound to all finite solvable groups.

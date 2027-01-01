# Selecting the next partition from a proposed group

Let $\Omega$ be the current set of $m>1$ parts of the original graph. We use faithful permutation groups
$$
                J\le L\le\operatorname{Sym}(\Omega),
       \qquad F=\operatorname{Fitt}(L),\qquad T=\operatorname{Fitt}(J).
$$
Here $L$ is the true induced group and $J$ is a proposal. Both have transitive solvable radical. Except in the last section assume that $F\le J$. Then $F\le T$ because $F$ is nilpotent and normal in $J$. The selection procedure uses $J$ and the current parts. Its sufficient conditions are on $L$ and the data at the true stage.

For a nilpotent group $B$ write $B_p$ for its Sylow $p$-subgroup, allowing the trivial group. Put
$$
                  E_B(p)=\{z\in Z(B_p):z^p=1\}.
$$
This is an elementary abelian group. We will recover an orbit partition and its **local translation groups**, meaning the permutation images on individual cells. The two global groups producing these data can differ. They may have nontrivial point stabilizers and may couple different cells.

## 1. The centralizer and the fixed subspace

**Lemma 1.** Under the assumptions above,
$$
          C_L(F)=Z(F),\qquad
          E_T(p)=C_{E_F(p)}(T_p)\le E_F(p).
$$
In particular $F$ and $T$ have the same prime divisors.

**Proof.** Put $R=\operatorname{Rad}L$. Then $F=\operatorname{Fitt}(R)$ by characteristicity of the Fitting subgroup and solvability of nilpotent groups. First $C_R(F)=Z(F)$. Otherwise in $C_R(F)/Z(F)$ take a nonidentity minimal normal subgroup of $R/Z(F)$ contained there. It is abelian by solvability. Its preimage centralizes $Z(F)$ and has commutators in $Z(F)$, so it is nilpotent and normal in $R$. It therefore lies in $F$, a contradiction.

Let $C=C_L(F)$. We have $[C,R]\le C\cap R=Z(F)$. Since $C$ centralizes this subgroup, for each $r\in R$ the commutator map $c\mapsto[c,r]$ on $C$ is a homomorphism to $Z(F)$. Thus $C'$ centralizes $R$. The centralizer in the symmetric group of the transitive solvable group $R$ is solvable. Indeed, on the coset space $R/R_x$ the commuting permutations are right multiplications by elements of $N_R(R_x)$ modulo $R_x$, as follows by choosing the image of $x$. This proves that $C$ is solvable. Being normal in $L$ it lies in $R$, proving the first equality.

Elements of $E_T(p)$ centralize $T$ and hence $F$. By the first equality they lie in $E_F(p)$. Conversely $E_F(p)\le F_p\le T_p$, so any element of $E_F(p)$ fixed by conjugation by $T_p$ lies in $E_T(p)$. Every nontrivial finite $p$-group has a nontrivial center containing an element of order $p$. This proves the last assertion. $\square$

The following observation also applies when the fixed subspace is much smaller than the original space. If $1\ne A\le E_F(p)$ is normal in $L$, then
$$
             A\cap E_T(p)=C_A(T_p)\ne1.
             \tag{1}
$$
The nonidentity fixed point exists by orbit counting for the $p$-group $T_p$ acting on $A$. The intersection is normal in $J$, since $A$ is normal in $L$ and $E_T(p)$ is characteristic in $T$. Consequently it moves every point in the sense that **each point has an orbit of size greater than one**. This uses transitivity of $J$ and faithfulness on the current set.

## 2. An ordered family of tests

Fix a deterministic polynomial-time rule giving an ordered list of polynomially many pairs
$$
                         (p,\mathcal B).
$$
The prime $p$ divides $m$. Each $\mathcal B$ is a polynomial-size family of explicit relations of bounded arity on $\Omega$. The arity bound is fixed independently of the input. An automorphism in $L$ must carry each family to itself as a family, with individual relations allowed to permute. A graph comparison carrying the current parts to their counterparts must transport the list in order, including the families at corresponding positions. The rule may use the original graph with the current parts. In particular it need not define a quotient graph with automorphism group $L$.

One choice is to use all cells of an invariant partition as unary relations. Another uses one relation for each parameter tuple in an equivariant construction, for example all sets of parts having a specified cross-edge count to a parameter part. An empty family imposes no constraints.

For $B=F$ or $T$ form
$$
       D_B(p,\mathcal B)=
       \{z\in E_B(p): zU=U\text{ for each }U\in\mathcal B\}.
$$
Thus the test fixes the relations **individually**. Select the first pair with nonidentity $D_B$ and fail if none exists. The proposal uses $B=T$. The true selection uses $B=F$.

**Lemma 2.** The two selections agree, including failure. At the selected pair write $D=D_F(p,\mathcal B)$ and $D'=D_T(p,\mathcal B)$. Then
$$
                    D'=D\cap E_T(p)=C_D(T_p).
                    \tag{2}
$$

**Proof.** At every test the intersection formula follows from Lemma 1. Its true subgroup is normal in $L$ because $L$ transports the tested relations as a family. Hence (1) applies whenever the true subgroup is nontrivial. No earlier false positive or false negative is possible. $\square$

If desired, include the empty family at each prime after all other tests. Since $R$ is nontrivial and solvable, it contains a nontrivial elementary abelian subgroup normal in $L$, by taking a minimal nonidentity $L$-normal subgroup inside $R$. Its prime divides $m$ by uniformity of orbit sizes under $L$. Thus at least one of the added tests succeeds. The conditions below must still hold at the first success.

### Computing the tests

For groups given by generators use [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282) for permutation group operations and [Kantor and Luks, P6(i), P16(i) and Section 9](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for normal $p$-cores. The Fitting subgroup is the product of these cores over primes at most $m$. For the center of a core use P6(i) with both groups equal to that core. Within an abelian $p$-group the map $z\mapsto z^p$ is a homomorphism, so its kernel gives the elementary subgroup. For example use the group on two disjoint copies of the domain generated by $(z,z^p)$ on the abelian generators and take the kernel on the second copy.

Here is a direct way to impose every relation without enumerating a possibly very large center. Use a vector space basis of the elementary abelian group $E=E_T(p)$, obtained by successive membership tests on its generators. For each arity $s$ in use, take the orbits of $E$ on $\Omega^s$. The induced abelian group on each orbit is regular, since a point stabilizer in a transitive abelian group fixes the whole orbit. Thus its order is at most $m^s$. List this image by generator traversal and retain the subgroup preserving the restrictions of every tested $s$-ary relation. This subgroup is a subspace. Record the linear projection from $E$ to the image using the generator actions. Coordinates in the small image can be tabulated by adding basis elements. Pull back the retained subspace and intersect these linear conditions for all orbits and arities.

There are at most $m^s$ orbit points in total at arity $s$. With polynomially many tests and relations this takes polynomial time. It imposes the conditions simultaneously in the original vector space and keeps all constraints between different orbits.

## 3. Recovering the orbits and translations

**Theorem 3.** For the first successful true test, any one of the following hypotheses suffices to give identical partitions and local translation groups for $D$ and $D'$.

* $D$ is generated by subgroups $A\le D$ normal in $L$ with all orbits of size $p$.
* For some Sylow $p$-subgroup $P$ of $L$, the subgroup $C_D(P)$ is transitive on one $D$-orbit.
* More generally, $D$ is generated by subgroups $A\le D$ normal in $L$, each satisfying either the size-$p$ condition or the condition that $C_A(P)$ be transitive on one $A$-orbit for some Sylow $p$-subgroup $P$ of $L$.

These are conditions on the true group. No generating family, Sylow subgroup, auxiliary orbit, or choice of case is part of a certificate.

**Proof.** For a subgroup $A$ of the first kind, $A\cap E_T(p)$ is transitive on every $A$-orbit by (1), since these orbits have prime size. For a subgroup of the second kind conjugate its witnessing Sylow subgroup in $L$ so that the conjugate contains $T_p$. The one orbit witnessing transitivity moves along with it, since $A$ is normal. On that orbit $C_A(T_p)$ is transitive too. This group is normal in $J$ by (1), and $J$ permutes the $A$-orbits transitively. Hence $C_A(T_p)$ is transitive on every $A$-orbit.

In the generating version, the orbit equivalence of $D$ is the equivalence generated by those of all the $A$. Each of these equivalences is contained in the orbit equivalence of $D'$, and $D'\le D$. This proves equality, including the special case of a single subgroup $A=D$.

On each common cell $B$ the permutation image $D^B$ is regular elementary abelian, by transitivity and commutativity. Its transitive subgroup $(D')^B$ must therefore equal it. $\square$

The first condition permits arbitrary local dimensions and global ranks. For instance it holds for a product of invariant order-$p$ directions, and it also allows a generating piece of large order whose images on its own orbits have order $p$. The argument does not identify a local image with the global group. A single element may fix a whole cell pointwise.

The true selection is equivariant under every comparison transporting the current parts and conjugating the true induced groups. Such a comparison carries $F$ and its elementary centers to the corresponding groups and transports the relation tests. It therefore carries the next partition and conjugates the local translations. The theorem gives these same local data from every proposal satisfying the inclusions. The actual partition word and all local coordinate choices can be computed deterministically from that proposal.

## 4. A variant using an initial segment of colors

An alternative uses a fixed polynomial-time equivariant coloring of ordered pairs of parts, with a specified common order of colors. For example take cross-edge counts. Select a prime by a fixed rule depending on the current size and the set of prime divisors of the Fitting subgroup. This agrees for the two groups by Lemma 1. Require the selected prime to divide the Fitting order.

For $E=E_F(p)$, each orbit $Ex$ carries the structure of an affine space with translation group $E^{Ex}$. Use $x$ as origin. Take the first $h$ distinct colors attained on $(x,y)$ for $y\in Ex\setminus\{x\}$ and span the corresponding vectors. Require that these colors exist. Here $h\ge1$ can be a fixed function of the current size and prime. Use the resulting affine span through $x$ as a cell $B_x$. Since the coloring is invariant under the translations on $Ex$, changing the origin translates this construction. The cells are cosets of one subspace on each orbit, defining an $L$-invariant partition.

Put
$$
               D=\{z\in E:z x\in B_x\text{ for all }x\}.
$$
This is the subgroup fixing each cell setwise. It is normal in $L$. Suppose its orbits are exactly the cells and it meets any of the hypotheses of Theorem 3. Then performing the same color selection in $E_T(p)x$ gives the identical cells. Indeed the proof of Theorem 3 applies to $D\cap E_T(p)$, so $B_x\subseteq E_T(p)x\subseteq Ex$. Every vector of the selected colors survives, and no new earlier color appears. The smaller orbit is an affine subspace of the larger one with the induced addition, since its translations are a subgroup. Hence all the selected spans agree. Taking the subgroup of $E_T(p)$ fixing the resulting cells individually also gives the same local translations as on the true side.

In the line case $|B_x|=p$ it suffices to require $D\ne1$. Its orbits then have common size greater than one and contained in a cell of size $p$, so they equal those cells. This argument allows other directions in the same elementary center, including ones absent from the proposed elementary center.

## 5. An independent inclusion test for a transitive Fitting subgroup

Here drop the assumption $F\le J$. Suppose $FT$ is nilpotent and
$$
                              N_L(T)\le J .
$$
Then $F\le T$. Indeed if $T<FT$ the normalizer of $T$ in $FT$ is strictly larger than $T$, by the normalizer condition for finite nilpotent groups. This follows in a $p$-group by counting the fixed cosets of the subgroup acting by left multiplication and in a nilpotent group by applying the result in a Sylow factor with a proper inclusion. Write a normalizing element outside $T$ as $ft$ with $f\in F$, $t\in T$. Then $f\notin T$ and $f\in N_L(T)\le J$. But $F\cap J$ is nilpotent normal in $J$ and hence contained in $T$, a contradiction.

**If both $F$ and $T$ are transitive, $FT$ is automatically nilpotent.** To see this, choose a point $x$ and use the product coordinates
$$
               \Omega\simeq F/F_x\simeq
               \prod_{p\mid m} F_p/(F_p\cap F_x).
$$
These are coset sets. The second identification holds because any subgroup of a finite nilpotent group is the product of its intersections with the Sylow factors. Each nontrivial factor acts transitively on its own coordinate of size the $p$-part of $m$ and trivially on the other coordinates. No further prime occurs by faithfulness. Equality in coordinate $p$ is the orbit partition of $\prod_{q\ne p}F_q$, hence is preserved by $L$ by characteristicity in $F$. Thus $L$ acts by separate permutations on these coordinates.

On the $p$-coordinate the image of $T$ is transitive. For $q\ne p$ the image of $T_q$ is a normal $q$-subgroup there, so its equal orbit sizes divide a power of $p$ and a power of $q$. It acts trivially. Therefore $T_q$ commutes with $F_p$ for distinct primes. Each $F_p T_p$ is a $p$-group by normality of $F_p$ in $L$, and these groups commute across primes. Their product $FT$ is nilpotent as claimed.

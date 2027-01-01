# Chief factors and irreducible images in arbitrary characteristic

Let $K$ be a finite group with a permutation cover of degree $n\ge1$. Fix an integer $t\ge5$. Suppose $K\in\widehat\Gamma_t$ and the conjugation image on every chief factor of $K$ has order at most $2^{t^2}$. Write
$$
          t'\ge \max(1,\lceil\log_2 n\rceil),\qquad c=2^{t^2}.
$$
These hypotheses apply, in particular, to sections of products of copies of $S_t$ by [Index, Section 1](Index.md). The degree charge is for the actual cover being used. All logarithms below are binary.

The chief bound passes to all subgroups and quotients. Intersect a chief series with a subgroup and refine to a chief series there. A subgroup element acting trivially on an original factor acts trivially on every corresponding refined factor, by the commutator criterion. The bound on the resulting series therefore holds on every chief series by the Jordan–Hölder theorem with conjugation operators, as in [Automorphisms, Section 2](Automorphisms.md). For quotients take a series through the kernel.

Every prime divisor of $|K|$ is at most $t$. At each prime $q$, the $q$-part of an element order divides the largest $q$-power at most $n$, by lifting to a permutation and considering its cycles. Thus
$$
                           \log\exp(K)\le t t'.
$$
This exponent bound also passes to all sections.

The next two statements extend [Rational, Lemmas 2–3](Rational.md) to modular representations. The characteristic can divide the group order. No semisimplicity of the full group algebra is assumed.

## 1. Primitive linear images

**Lemma 1.** Let $J$ be a section of $K$ acting faithfully, irreducibly and linearly primitively in dimension $d$ over an algebraically closed field $k$. Then
$$
                  \log |J|\le t t'+2\log d+3t^2\log d .
$$

**Proof.** On restriction to a normal subgroup choose one simple submodule. Its translates span the whole space by irreducibility. These translates are themselves simple, so their sum is semisimple. The isotypic components are permuted by $J$ and primitivity leaves only one. In particular abelian normal subgroups act by scalars. The center $Z$ is cyclic scalar and has order at most $2^{tt'}$.

Let $\bar A$ be the product of the abelian minimal normal subgroups of $R=J/Z$, and $A$ its preimage. Then $\bar A$ is abelian and $Z(A)=Z$, since $Z(A)$ is abelian and normal in $J$. Commutators give the same nondegenerate pairing $\bar A\times\bar A\to k^\times$ as in [Rational, Lemma 2](Rational.md). In positive characteristic $p$ this also proves that $p\nmid|\bar A|$, since any element of order $p$ would pair trivially with everything. Consequently the pairing realizes every character by counting on cyclic factors. Representatives of distinct central cosets in $A$ are linearly independent simultaneous eigenvectors under conjugation with distinct characters, in any characteristic. Hence $|\bar A|\le d^2$. As in Rational, correcting a scalar commutator character by a member of $A$ gives
$$
                C_R(\bar A)=\bar A\times(C_J(A)/Z).
$$

Let $B_1,\ldots,B_s$ be the nonabelian minimal normal subgroups of $R$. Their preimages commute with each other and with $A$, since any resulting commutator character factors through a perfect group $B_i$. On restriction to the product of the preimages of the $B_i$, all irreducible constituents are equivalent by the first paragraph. Pull one back to the external direct product. It is a tensor product of irreducibles of the factors. Indeed its restriction to the first factor is semisimple by the translate argument, with a single isotypic component since the others commute with it. The remaining factors act on the multiplicity space by Schur's lemma, and induction applies.

None of these component dimensions can equal one since the corresponding preimage would act by scalars. Thus $s\le\log d$. The subgroup $C_J(A)/Z$ meets $\bar A$ trivially. Its intersection with all $C_R(B_i)$ is a normal subgroup containing no minimal normal subgroup of $R$ and hence is trivial. The common centralizer of $\bar A,B_1,\ldots,B_s$ is therefore $\bar A$. Choose at most $\log|\bar A|$ abelian minimal normals generating $\bar A$ by strict increases of the product. All the chosen minimal normal subgroups and the $B_i$ are chief factors with conjugation image bounded by $c$. Consequently $[R : \bar A]\le c^{3\log d}$. Multiplying the bounds proves Lemma 1. $\square$

## 2. Imprimitive linear images

**Lemma 2.** Suppose a section $H$ of $K$ has a faithful irreducible representation of dimension $d\le D$ over an algebraically closed field. Put $u=\lceil\log(2D)\rceil$. Then
$$
           \log[H:F_2(H)]
            \le b=t^2\left(tt'+2u+3u t^2+\frac{u(u+1)}2\right).
$$

**Proof.** Take a decomposition into summands of minimal dimension permuted by $H$, allowing one. The action on their names is transitive by irreducibility. Its kernel $L$ acts on a chosen summand through a subgroup of the induced group $J$ of the summand stabilizer. That group is irreducible and primitive since a subspace or decomposition would transport over the other summands. Thus Lemma 1 bounds $\log|J|$. The quotient $H/L$ is transitive of degree at most $D$ with chief conjugation bound $c$, so [Index, Theorem 1](Index.md) gives a Fitting index there of at most $c^{u(u+1)/2}$.

Take a chief series of $H$ through $L$. Mark each step up to $L$ where the projection on the chosen summand strictly increases. Their number is at most $\log|J|$. The joint centralizer $C$ in $H$ of the original factors at those steps has index at most $c^{\log|J|}$. On the chosen summand the image of $C\cap L$ centralizes every factor of the projected series. This image is nilpotent by intersecting that series with it. Normality gives the same result on every summand, so $C\cap L\le F(H)$. The intersection of $C$ with the preimage of $F(H/L)$ therefore has nilpotent image modulo $F(H)$, proving Lemma 2. $\square$

## 3. Isotypic components over the prime field

**Lemma 3.** Let $K\trianglelefteq G$ act on a module over $\mathbb F_p$ of dimension at most $D$ by restriction of a given $G$-action. One can compute a $G$-invariant filtration with semisimple $K$-layers and the $K$-isotypic components on each layer in deterministic polynomial time with $p$ charged at value. The components of each layer are permuted by $G$, and the image of $K$ on each component satisfies Lemma 2. In the $K$-semisimple case the whole module can be taken as one layer.

**Proof.** Work with left modules for this proof. Generate the unital matrix algebra $\mathcal A$ of the $K$-action by closing a basis under multiplication by the given matrices. Its dimension is at most $D^2$. With $\mathcal J$ the Jacobson radical, the successive $\mathcal J^i V$ give the filtration, omitting repeats. Conjugation preserves $\mathcal A$ and $\mathcal J$. The radical is nilpotent and its annihilation of each layer makes the layer semisimple. We include the algorithmic details in the spirit of [Rónyai, Computing the structure of finite algebras](https://doi.org/10.1016/S0747-7171(08)80017-X).

For clarity, write the semisimple quotient abstractly as
$$
               \mathcal A/\mathcal J=\prod_i M_{r_i}(E_i)
$$
over finite extension fields $E_i$, by Artin–Wedderburn and the finite division ring theorem. Denote the multiplicities of the simple modules $E_i^{r_i}$ in the left regular module by $m_i\ge1$. These are for the proof only. Write $L_z$ for left multiplication by $z$ on $\mathcal A$. Starting with $T_0=\mathcal A$, form
$$
 T_{j+1}=\{ x\in T_j :
             [s^{p^j}]\det(1+s L_{xy})=0
                       \text{ for all } y\in\mathcal A\}.
$$
Then $T_j$ consists of elements vanishing on components with $v_p(m_i)<j$. Indeed the determinant is the product of the determinants on simple factors with multiplicities. When $x\in T_j$, the coefficient tested is
$$
         \sum_{v_p(m_i)=j}
           (m_i/p^j)\operatorname{Tr}_{E_i/\mathbb F_p}
                                \big(\operatorname{tr}(x_i y_i)\big)
$$
by Frobenius, writing $x_i,y_i$ for the respective component matrices. The matrix and field trace pairings are nondegenerate since finite fields are separable. This proves the assertion inductively, and shows that evaluations on pairs of basis elements and linear equations suffice at each step. Once $p^j>\dim\mathcal A$ the result $T_j$ is $\mathcal J$.

Compute the center of this quotient by linear equations. The Frobenius fixed space in the center is precisely one copy of $\mathbb F_p$ per simple matrix factor. Its basis acts on a layer by commuting operators with eigenvalues in $\mathbb F_p$. Split simultaneously by these operators, using lifts in $\mathcal A$ whose choice is immaterial. They distinguish all present components, since their span contains all the primitive central idempotents. This gives exactly the isotypic decomposition, permuted by $G$ by normality. All operations have polynomial size, and only nonzero eigenspaces need be retained.

Finally a nonzero component is a sum of copies of the natural simple module over one $E_i$. Its image group is faithfully represented after any embedding of $E_i$ in the algebraic closure and is irreducible on the resulting $r_i$-dimensional space, since its matrices span the full matrix algebra there. Indeed the original algebra projects onto $M_{r_i}(E_i)$. Hence this image satisfies Lemma 2. Neither multiplicity nor extension degree forces any increase in $D$. $\square$

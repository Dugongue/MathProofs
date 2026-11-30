# Coherent finite-group actions on tensor Postnikov spaces

Let $p\ge 7$ be prime, $F=\mathbb F_p$, and $T:A\times B\to C$ be a bilinear operation on finite-dimensional $F$-vector spaces. Write $\operatorname{Aut}(T)$ for the group of triples of invertible linear maps $(\alpha,\beta,\gamma)$ satisfying $T(\alpha a,\beta b)=\gamma T(a,b)$. Use the tensor Postnikov space
\[
P_T=K(A,8)\times K(B,12),\qquad
W_T=\operatorname{hofib}\bigl(k_T:P_T\longrightarrow K(C,20)\bigr),
\]
where the class of $k_T$ is the cup product of the two fundamental coefficient classes followed by $T$.

**Theorem.** For every finite group $G$ with $p\nmid |G|$, every homomorphism $\rho:G\to\operatorname{Aut}(T)$ has exactly one equivalence class of based homotopy-coherent realizations on $W_T$ with this prescribed action on homotopy groups. It has a strict realization in an explicit simplicial model. The conclusion can fail when $p\mid |G|$. For $G=C_p$ and $W=K(F,8)\times K(F,12)$ the trivial action on homotopy groups has exactly $p^2$ based coherent realizations up to equivalence.

Here a coherent realization of the prescribed $\rho$ means a based lift of $B\rho$ along $B\operatorname{hAut}_*(W_T)\to B\operatorname{Aut}(T)$ after fibration replacement. Equivalence means homotopy of lifts over the fixed map $B\rho$, relative to the basepoint. Thus the acting group, the homotopy-group action, and the identification at the basepoint are fixed. The earlier tensor–Postnikov comparison identifies homotopy classes of maps with linear tensor transporters. These results compute higher homotopy in the same construction and use it to classify coherent actions. The existing coherent-extension results study extension into specified diagrams. Here the target actions themselves are classified. [Lens tensor crossovers](https://github.com/Dugongue/MathProofs/blob/68d215b59271641f486032e9dcd79bfd164c7d26/ComplexityLensTensorCrossovers/README.md) · [Lens coherent extension](https://github.com/Dugongue/MathProofs/blob/68d215b59271641f486032e9dcd79bfd164c7d26/TheoremTCoherentExtension/README.md) · [May's classification of fibrations](https://www.math.uchicago.edu/~may/BOOKS/Classifying.pdf)

## Exact mapping spaces

Let $T':A'\times B'\to C'$ be a second bilinear operation and let $f:W_T\to W_{T'}$ be any based map inducing $\alpha:A\to A'$ on $\pi_8$. Put $U=\operatorname{Hom}_F(A,B')$. Use the Bockstein to identify $H^9(K(A,8);F)$ with a second copy of $A^*$. Define two $F$-linear maps
\[
\begin{split}
m_3:U&\longrightarrow (A^*\otimes A^*)\otimes C',
& m_3(Q)(a_1,a_2)&=T'(\alpha(a_1),Q(a_2)),\\
m_4:U&\longrightarrow \operatorname{Sym}^2(A^*)\otimes C',
& m_4(Q)(a)&=T'(\alpha(a),Q(a)).
\end{split}
\]
The second expression denotes the quadratic polynomial with the indicated diagonal coefficients and with cross coefficient $T'(\alpha e_i,Qe_j)+T'(\alpha e_j,Qe_i)$ for $i<j$ in a basis $(e_i)$. There is no restriction on the ranks of $T$, $T'$, or $\alpha$.

The component of $f$ in $\operatorname{Map}_*(W_T,W_{T'})$ has the weak homotopy type of the finite product of $K(\Pi_i,i)$ for the following groups. The description as a product and the splitting in degree $3$ need not be canonical.

| $i$ | $\Pi_i$ |
| --- | --- |
| $1$ | $\bigwedge^2 A^*\otimes C'$ |
| $2$ | $\operatorname{coker}m_3$ |
| $3$ | $\operatorname{coker}m_4\oplus\ker m_3$ |
| $4$ | $\ker m_4$ |
| $6,7$ | $B^*\otimes C'$ in each degree |
| $10,11$ | $A^*\otimes C'$ in each degree |

All other positive homotopy groups vanish. At fixed $p$, these dimensions are computable in polynomial time from the tensor tables and $\alpha$ by Gaussian elimination. For example, for a perfect scalar pairing $T:A\times A\to F$ with $\dim A=n$, $\pi_4$ at the identity has dimension $n(n-1)/2$. The condition $T(a,Qa)=0$ says that $(a_1,a_2)\mapsto T(a_1,Qa_2)$ is alternating. In contrast, for a unital multiplication tensor $T(a,b)=ab$ with the same algebra in all three slots, $\pi_4$ at the identity vanishes. The equality $aQ(a)=0$ first gives $Q(1)=0$. Applying it to $a+1$ then gives $Q(a)=0$.

### Proof

Use the simplicial model $K(M,r)_q=Z^r(\Delta^q;M)$ of normalized cocycles and the Alexander–Whitney cup product. The map $k_T$ acts in simplicial degree $q$ by $(x,y)\mapsto T_*(x\smile y)$. Use the based path object of $K(C,20)$ consisting of paths with endpoint $0$, with projection given by the other endpoint. This projection is a Kan fibration and the path object is contractible. Its pullback along $k_T$ is an explicit Kan model of $W_T$. Each linear coefficient map acts strictly on cocycles and paths. In particular the path model sends a compatible triple $(\alpha,\beta,\gamma)$ to $(x,y,\lambda)\mapsto(\alpha x,\beta y,\gamma\lambda)$, because the Alexander–Whitney cup product is natural under pullbacks and bilinear in the coefficient variables. This equality holds in every simplicial degree, so the triple construction respects composition before passage to homotopy classes. [Cartan's construction of Eilenberg–MacLane spaces](https://pmc.ncbi.nlm.nih.gov/articles/PMC534072/)

Put $X=W_T$ and $D_n(M)=\operatorname{Map}_*(X,K(M,n))$. It is a simplicial $F$-vector space. Its homotopy groups satisfy $\pi_i D_n(M)=\widetilde H^{n-i}(X;M)$ for $i\ge 0$, with negative degrees interpreted as zero. For positive $i$, this follows by adjunction from the cohomology of $S^i\wedge X$. The degree zero version is representability of ordinary reduced cohomology. Applying the pointed mapping functor to the path model identifies $\operatorname{Map}_*(X,W_{T'})$ with the homotopy fibre of the map
\[
D_8(A')\times D_{12}(B')\longrightarrow D_{20}(C')
\]
induced by the cup product and $T'$. The space $X$ is $7$-connected, so each component of $D_8(A')$ is weakly contractible. On the component determined by $\alpha$, choose one cocycle representative $x$ and restrict to it. This does not change the homotopy fibre over that component because the inclusion of the chosen point is a weak equivalence onto the component. Pulling $x$ back across each parameter simplex makes the remaining map $y\mapsto T'_*(x\smile y)$ a strict linear map of simplicial $F$-vector spaces. At a chosen point of the homotopy fibre, translation identifies its component with the zero component of this linear homotopy fibre.

A simplicial $F$-vector space corresponds by normalization to a nonnegative chain complex of $F$-vector spaces. Its complex splits up to quasi-isomorphism as its homology with zero differentials, by choosing vector-space complements to cycles and boundaries degree by degree. Thus the component is the product of its Eilenberg–MacLane factors. The long exact sequence gives, for $i\ge 1$,
\[
0\longrightarrow \operatorname{coker}d_{i+1}
 \longrightarrow \Pi_i
 \longrightarrow \ker d_i\longrightarrow 0,\qquad
d_i: \widetilde H^{12-i}(X;B')\longrightarrow\widetilde H^{20-i}(X;C').
\]
On these groups $d_i$ cups with the fixed class $x$ and applies $T'$. Indeed a parameterized cocycle representing an element of $\pi_i D_{12}(B')$ has suspension cohomology class given by the product of the $S^i$ generator and its coefficient in $\widetilde H^{12-i}(X;B')$. The class $x$ pulls back from $X$. Taking the product and applying the suspension isomorphism gives the stated formula with positive sign since $x$ has even degree. [Dold, normalization and its inverse, Theorem 1.9](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/dold6.pdf)

The projection $X\to P_T$ induces a cohomology ring isomorphism in degrees below $19$ by the Serre spectral sequence of the fibre $K(C,19)$. In positive degrees below $19$, Cartan's computation and Künneth give the following classes. The two fundamental factors contribute respectively $A^*$ in degrees $8,9$ and $B^*$ in degrees $12,13$, with the higher class in each pair supplied by the Bockstein. The products on the first factor contribute $\operatorname{Sym}^2(A^*)$, $A^*\otimes A^*$, and $\bigwedge^2 A^*$ in degrees $16,17,18$. The degree $9$ generators are odd, and $p$ is odd, so their squares vanish. All other products have degree at least $20$. Every positive reduced power raises degree by at least $2(p-1)\ge 12$, so there are no further generators before degree $20$. This reasoning also gives $H^{19}(P_T;F)=0$. Consequently only $d_3$ and $d_4$ have potentially nonzero sources for positive $i$. Their cohomological products are exactly $m_3$ and $m_4$ in the displayed table. The cokernel of $d_2$ is $H^{18}(X;C')$, independently of any contribution to $H^{19}(X;C')$. This verifies the table even for $T=0$ or nonsurjective $T$. [Cartan's odd-prime computation](https://www.numdam.org/item/SHC_1954-1955__7_1_A9_0/)

## Lifting a tensor automorphism action

For clarity, the degree-zero comparison can be recovered from the same path model. The lower maps are classified by $\alpha$ and $\beta$ because $H^8(X;F)=A^*$, $H^{12}(X;F)=B^*$, and $H^7(X;F)=H^{11}(X;F)=0$. Naturality of the principal Postnikov class for a based map inducing $\gamma:C\to C'$ makes the obstruction equality $k_{T'}\circ(K(\alpha,8)\times K(\beta,12))=\gamma_*k_T$ in cohomology. The tensor equation follows by extracting the $H^8(K(A,8);F)\otimes H^{12}(K(B,12);F)$ Künneth summand. Conversely a compatible triple realizes the map by the strict path construction. To check uniqueness for a given triple, homotope the two lower maps to the same representative. The principal fibre acts on lifts by $H^{19}(X;C')$. In the low-degree Serre sequence the restriction from this group to $\operatorname{Hom}_F(C,C')$ is injective because $H^{19}(P_T;C')=0$. The two lifts have identical effect on $\pi_{19}$, so their difference restricts to zero and is zero. Changing the chosen lower homotopy introduces no ambiguity because the lower mapping spaces have trivial $\pi_1$. The Whitehead theorem then identifies $\pi_0\operatorname{hAut}_*(W_T)$ with $\operatorname{Aut}(T)$.

The strict path construction gives a section of simplicial monoids
\[
\operatorname{Aut}(T)\longrightarrow \operatorname{hAut}_*(W_T)
 \longrightarrow \operatorname{Aut}(T).
\]
Here $\operatorname{hAut}_*$ is the union of the components of the pointed mapping space consisting of self-equivalences, with composition, and the first map uses the cocycle formula above. The second map takes the homotopy class. For any simplex of $\operatorname{hAut}_*$, right composition by the strict inverse representative of its homotopy class puts it in the identity component $\operatorname{hAut}_{*,1}$. This gives the semidirect product decomposition of simplicial monoids. Conjugation by the section represents the action on the identity component. For instance its action on the group $\pi_4=\ker m_4$ is $Q\mapsto\beta Q\alpha^{-1}$, directly from the cocycle variables.

After applying classifying spaces, the homotopy fibre of the projection onto $B\operatorname{Aut}(T)$ is $B\operatorname{hAut}_{*,1}(W_T)$. Equivalently, the grouplike monoids are their classifying-space loop spaces up to equivalence, the projection induces an isomorphism on $\pi_1$, and the identity component includes into the fibre on looping and induces all its positive homotopy groups. This fibre is simply connected, and its homotopy groups above degree $1$ are those in the table shifted up by one with $T'=T$ and $\alpha=\operatorname{id}$. In particular it is a finite Postnikov type with elementary abelian $p$-group homotopy groups. Each carries the conjugation action pulled back through $\rho$. [May, bar constructions for grouplike monoids](https://www.math.uchicago.edu/~may/BOOKS/Classifying.pdf)

The section produces a based lift of $B\rho$ and hence a coherent realization. For uniqueness compare lifts stage by stage in the relative Postnikov tower of the homotopy fibre above $BG$. Its first possible fibre homotopy group is in degree $2$. At a stage with group $M$ in degree $n\ge 2$, lifts of a specified preceding lift, when they exist, form a torsor under $H^n(BG,*;M)$ with the induced local coefficients. This is the usual classification of lifts against a $K(M,n)$ Postnikov fibre. In degrees $n\ge 2$ the group is $H^n(G;M)$. Exactness of the invariants functor when $|G|$ is invertible in $F$ follows by averaging a preimage over $G$. Hence all positive group cohomology with these coefficients vanishes. To compare two lifts, first homotope their images at the preceding stage and lift that homotopy, then use the vanishing torsor to compare them over the same preceding lift. Induction up the finite tower proves that all lifts of the fixed $B\rho$ are equivalent. This rules out any ambiguity from higher Postnikov operations even though the displayed product splitting of individual mapping-space components is only a statement about spaces.

## A group-cohomology formula for split targets

Suppose $C=0$. Let $G$ be any discrete group and suppose that the image $H$ of $\rho:G\to\operatorname{GL}(A)\times\operatorname{GL}(B)$ has order prime to $p$. Set $M=\operatorname{Hom}_F(A,B)$ with $G$-action $g\cdot Q=\beta_g Q\alpha_g^{-1}$ for $\rho(g)=(\alpha_g,\beta_g)$. The set of coherent realization classes of this $\rho$, based at its strict realization, is in bijection with
\[
H^4(G;M)\times H^5(G;M).
\]

Indeed $W=K(A,8)\times K(B,12)$. The pointed mapping space $\operatorname{Map}_*(K(A,8),K(B,12))$ is a simplicial $F$-vector space acting additively through the shears
\[
(x,y)\longmapsto(x,y+c(x)).
\]
At the level of parameterized maps this is a strict monoid homomorphism, since shear composition adds $c$. The mapping space of shears is connected because $H^{12}(K(A,8);F)=0$. Its inclusion into $\operatorname{hAut}_{*,1}(W)$ is a weak equivalence of simplicial monoids. On positive homotopy groups, the degree-$8$ component of the target adds nothing, and the degree-$12$ component gives $H^{12-i}(W;B)$ in positive $i$. The projection $W\to K(A,8)$ induces an isomorphism in those degrees. The shear space has homotopy $M$ in degrees $3$ and $4$ and zero otherwise. Conjugation by the strict image of $(\alpha,\beta)$ sends $c$ to $\beta c\alpha^{-1}$, so this weak equivalence is equivariant for $H$, and the actions on both homotopy groups are those on $M$. For the degree-$3$ group this uses the naturality and linearity of the Bockstein.

Averaging projections over $H$ gives $H$-equivariant complements in the normalized chain complex of the shear space. Dold–Kan therefore supplies an $H$-equivariant zigzag of weak equivalences of simplicial vector spaces to the product of Eilenberg–MacLane objects with $M$ in degrees $3,4$. Delooping gives $K(M,4)\times K(M,5)$ with the indicated action. The semidirect product description identifies the relevant pullback over $BG$ with the homotopy quotient of this fibre by the action through $\rho$. Its sections are pairs of sections of the two twisted Eilenberg–MacLane bundles. In degrees $4,5$ the based section classes are the corresponding group cohomology groups with local coefficients, proving the formula.

In particular, take $A=B=F$, $G=C_p$, and $\rho$ trivial. With trivial coefficients the cyclic-group resolution reduces to zero differentials after applying $\operatorname{Hom}_{F[C_p]}(-,F)$. Its alternating maps are the norm and generator minus identity, both acting as zero on $F$. The two groups are each isomorphic to $F$, giving exactly $p^2$ classes.

## Verification scope

The theorem and the mapping-space calculation are written proofs. The homotopy-coherent classification and the simplicial model have not been mechanically formalized here. The new statement concerns based actions with a fixed representation and the stated characteristic range.

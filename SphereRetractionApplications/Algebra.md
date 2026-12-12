# The exact covering degrees that split a nilmanifold bundle

**Theorem.** For each $r\ge1$ there are two fixed compact connected nilmanifolds $E,B$, with $\dim B=4r+2$, and a computable family of smooth bundle projections $f_{e,t}:E\to B$ with connected fibres. Write $S$ for the positive integers $n$ such that some connected $n$-sheeted cover of $B$ makes the pullback admit a section. Write $S_{\rm reg}$ for the corresponding set using connected regular covers.

For any standard effective enumeration $W_e$ of the computably enumerable sets the following table holds.

| Input | $S$ | $S_{\rm reg}$ |
|---|---|---|
| $t\in W_e$ | all positive integers | all positive integers |
| $t\notin W_e$ | multiples of $p^{2r+1}$ for some prime $p$ | multiples of $p^{4r+1}$ for some prime $p$ |

Continuous and smooth sections give the same two sets. In the second row **no connected abelian cover of finite degree suffices**. For $r=1$ the respective minimum degrees in that row are eight and thirty-two. The two rows are undecidable to distinguish even though all the induced group epimorphisms split over the rationals, over every ring $\mathbb Z_p$ and on profinite completions.

The [earlier nilmanifold retraction construction](../ComplexityLensSynthesis/NilmanifoldRetracts.md) considers left inverses of embeddings lifted to ambient covers. Here we consider right inverses of projections after changing the base. The prime powers come from an obstruction that applies to every finite-index subgroup, including subgroups unrelated to changes of coefficient ring.

## The ring from the marked sphere

Take $M$ and its oriented marked sphere $A_{e,t}$ from [Retraction onto one sphere in a fixed six-manifold](../DecemberTheoremsAndApplications/SphereRetractions.md). Put
$$
R=H^{\rm even}(M;\mathbb Z),\qquad D=\mathbb Z[\epsilon]/(\epsilon^2).
$$
These commutative rings are finite free over $\mathbb Z$ by the homology assumptions and Poincaré duality. Restriction to the marked sphere is the surjection
$$
\lambda:R\to D,\qquad c\longmapsto c_0+\langle c_2,[A_{e,t}]\rangle\epsilon ,
$$
where subscripts denote cohomological degrees. Primitivity gives surjectivity. In fixed bases its coefficients depend quadratically on $e,t$.

We use the precise identity
$$
\{\langle b,[A_{e,t}]\rangle:b\in H^2(M;\mathbb Z),\ b^2=0\}
=
\begin{cases}
\mathbb Z & t\in W_e,\\
\mathbb Z\setminus\{1,-1\} & t\notin W_e .
\end{cases} \tag{1}
$$
For the lower inclusion pull back a generator by the maps in the degree construction. For the other inclusion the square-zero condition alone suffices. In the two blocks $(x,z)$ of that construction, pairing $b^2$ with the extra basis classes gives $2Q_j(x)=0$ for all the defining quadratics. The class $(x,0)$ therefore comes from a sphere map and evaluates identically on the marking. This argument needs no recognition theorem for arbitrary spherical classes.

## A fixed pair of groups

For a commutative ring $T$ write $H_r(T)$ for the group of triples $(x,y,z)$ with $x,y\in T^r$ and $z\in T$, with law
$$
(x,y,z)(x',y',z')=(x+x',y+y',z+z'+x^{\mathsf T}y').
$$
Its commutator $[g,g']=gg'g^{-1}g'^{-1}$ has central coordinate $\omega(v,v')=v^{\mathsf T}Jv'$ for the standard symplectic matrix $J$ and horizontal columns $v=(x,y)$. Use the epimorphism
$$
q=H_r(\lambda):G=H_r(R)\longrightarrow \Gamma=H_r(D).
$$
Both groups are fixed finitely generated torsion-free nilpotent groups of class two. A section over $L\le\Gamma$ means any homomorphism $s:L\to G$ with $qs$ the inclusion.

For every positive $h$ in (1), choose $b$ witnessing it. Then the ring homomorphism
$$
D_h=\mathbb Z+h\epsilon\mathbb Z\longrightarrow R,\qquad h\epsilon\longmapsto b
$$
lifts the inclusion $D_h\subset D$. It gives a section over $H_r(D_h)$, of index $h^{2r+1}$. For $h=1$ this already settles the existence of a global section in the first row.

## What any section forces

Suppose $L$ has finite index and admits a section. Choose $N>0$ such that every $N$-th power in $\Gamma$ belongs to $L$, for example the order of the permutation group induced on cosets. Write $X_i,U_i$ for the elements with zero central coordinate and horizontal vectors $e_i,\epsilon e_i$ respectively, $1\le i\le2r$. Let $Z,W$ have central coordinates $1,\epsilon$ and zero horizontal part.

Work in $R_{\mathbb Q}=R\otimes\mathbb Q$. Let $P,Q$ be the matrices whose $i$-th columns are the horizontal parts of $s(X_i^N),s(U_i^N)$ divided by $N$. The elements $s(Z^N),s(W^N)$ are central in $G$. Indeed their $N$-th powers are commutators of the indicated images, and the horizontal group is torsion-free. Divide their central coordinates by $N$ and call the results $d,c$, respectively. The commutator equations give
$$
P^{\mathsf T}JP=dJ,\qquad P^{\mathsf T}JQ=cJ,\qquad Q^{\mathsf T}JQ=0.
$$
Restriction sends $P$ to the identity, $Q$ to $\epsilon I$, $d$ to $1$ and $c$ to $\epsilon$. Hence $P_0=I$ and $d_0=1$. The positive-degree ideal is nilpotent, so $P$ and $d$ are invertible. Comparing the first two equations and substituting into the third yields
$$
Q=aP,\qquad a=c/d,\qquad a^2=0,\qquad \lambda_{\mathbb Q}(a)=\epsilon.
$$
In particular $a_0=0$. The degree-two part $a_2$ squares to zero by taking the degree-four part of $a^2$, and it evaluates to one on the marked sphere.

Now suppose $t\notin W_e$. By (1) the least positive integer $m$ clearing the denominators of $a_2$ is greater than one. We will see this same denominator in several independent coordinates of the index.

Let $K$ be the kernel of reduction $\Gamma\to H_r(\mathbb Z)$ setting $\epsilon=0$. It is free abelian of rank $2r+1$ generated by the $U_i$ and $W$. If
$$
g=\prod_i U_i^{v_i} W^\ell\in L\cap K,
$$
apply $s$ to $g^N$. The horizontal coordinate of $s(g)$ is $Qv$, whose degree-two part is $a_2 v$ since $P_0=I$. It follows that every $v_i$ is divisible by $m$. For $W^\ell\in L$ the same power calculation gives central coordinate $\ell c$ for its image, with degree-two part $\ell a_2$ since $c=ad$. Thus $m\mid\ell$ for these pure central elements.

Projecting $L\cap K$ to the $2r$ horizontal coordinates and then considering the central kernel gives
$$
m^{2r+1}\mid [K:L\cap K]\mid [\Gamma:L].
$$
The last divisibility uses normality of $K$ and the index formula for $LK$. This argument does not require the central coordinate of a mixed element of $L\cap K$ to be divisible by $m$.

If $L$ is normal, commutators of every $g\in L$ with the $U_i$ belong to $L$. They are powers of $W$ with exponents the signed constant horizontal coordinates of $g$. All $2r$ such coordinates are therefore divisible by $m$. The image of $L$ in $\Gamma/K=H_r(\mathbb Z)$ has index divisible by $m^{2r}$. Multiplying the two indices gives
$$
m^{4r+1}\mid [\Gamma:L].
$$
Finally if $\Gamma/L$ is an abelian group then $W\in L$ as a commutator, contradicting $m>1$.

## Attaining every multiple

In the second row choose any prime $p$. We already have a section over $H_r(D_p)$, of index $p^{2r+1}$. Within it require the first constant horizontal coordinate to belong to $k\mathbb Z$ for arbitrary $k\ge1$. This gives every multiple of that index.

For regular covers require all horizontal entries to lie in $pD$ and the central entry to lie in $D_p$. This subgroup is normal because commutation with arbitrary elements gives central entries in $pD\subset D_p$. It lies in $H_r(D_p)$ and has index $p^{4r+1}$ by counting the $4r$ horizontal integer coordinates and the central $\epsilon$ coordinate. Requiring the first constant horizontal coordinate to lie in $kp\mathbb Z$ multiplies its index by $k$ and preserves normality. In the first row a global section restricts to every subgroup, and the kernel of reduction of the first constant horizontal coordinate modulo $k$ has index $k$.

For any prime $p$, take $h\ge2$ prime to $p$ and use $\epsilon\mapsto b/h$ over $\mathbb Z_p$. The same construction works over $\mathbb Q$. The profinite completion of each of the two groups is the product of its groups over the $p$-adic coefficient rings. Indeed the coordinate congruence kernels are cofinal among finite-index normal subgroups. If a finite quotient has exponent $n$, all pure coordinate elements with entries divisible by $n$ die, and these generate the kernel of reduction modulo $n$ by the displayed group law. Now use the Chinese remainder theorem. The product of the local sections gives the profinite assertion.

## Passage to bundles

Use left lattice quotients $E=G\backslash H_r(R\otimes\mathbb R)$ and $B=\Gamma\backslash H_r(D\otimes\mathbb R)$. The real groups have Euclidean coordinates. The integer lattices act freely and properly discontinuously, and reducing horizontal coordinates first and then central coordinates gives compact fundamental domains. The real extension of $q$ induces a surjective submersion $f_{e,t}$. It is a smooth bundle by properness, with connected fibres since the real kernel is connected and $q$ is onto on lattices.

A connected finite cover corresponds to a finite-index subgroup $L\le\Gamma$, normal for a regular cover. A continuous pullback section gives a lift of the covering map to $E$ and hence a group section over $L$. To fix basepoints one can join the value of the lift to the identity coset inside the fibre over the identity. Conversely the sections used to attain each listed index come from real ring homomorphisms taking the chosen covering lattice into $G$, so they induce smooth lifts and smooth pullback sections. This proves the table. In particular testing for degree one, or for any fixed degree free of the indicated prime powers, recovers membership in $W_e$.

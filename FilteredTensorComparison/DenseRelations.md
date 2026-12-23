# Determinant witnesses from short relations and a dense quotient

Fix a finite field $k=\mathbb F_q$ and a constant integer $t\ge1$. Write a tensor as a pencil $A:W\to\operatorname{Hom}(V,U)$. Use the comparison convention
$$
                    B(gx)p=s A(x).
$$
The three determinants refer to $g,p,s$ in the original bases. We assume the pencil is injective, with no other rank assumption. Under ordinary isomorphism the target pencil must also be injective. The two endpoint dimensions need not agree.

**Theorem.** Three parameters $b,\lambda,h$ defined on the source give a deterministic algorithm for TI, TI_SL, witnesses and exact counts for every simultaneous determinant triple, against any target. Using the stated graph theorem of Ye, Chu and Zhang, its bit cost for dense input length $N$ is
$$
              2^{O_{q,t}((1+b^2+\lambda+h)^2)}(N+2)^{O_{q,t}(1)}.
$$
In particular $b^2+\lambda+h=O(\sqrt{\log(N+2)})$ suffices for polynomial time without an oracle. The short relations can have arbitrary dependencies and need not span the relation space. The additional $h$ dimensions may require relations meeting arbitrarily many blocks.

See also [the variant using a covering group](Refinements.md) for large lists of short relations.

## Parameters

Take the indecomposable decomposition of the pencil with its arrow labels fixed, viewing it as a representation with two vertices and $\dim W$ arrows. This uses finite-dimensional module algorithms. The vertex projections and the arrows acting on $V\oplus U$ encode the module. For every summand take the span in $W^\vee$ of its matrix entries as linear forms. Call each distinct such subspace a block $D$. Keep the multiset of strict summands on each block. Zero blocks are allowed. By Krull–Schmidt the decorated collection is independent of the decomposition up to strict isomorphism. Label change transports the collection by $g^{-\mathsf T}$, since strict basis changes preserve the entry span.

Set
$$
 E=\bigoplus_D D,\qquad C=\ker(E\xrightarrow{\ \mathrm{sum}\ }W^\vee).
$$
The sum is onto by injectivity. List all nonzero words $R\in C$ with at most $t$ nonzero block coordinates. Denote the list by $\mathcal R$ and its span by $C_0$. Define
$$
 b=\max_D\dim D,\qquad
 \lambda=\max_D|\{R\in\mathcal R:R_D\ne0\}|,\qquad
 h=\dim C/C_0
$$
with empty maxima zero. Listing the sparse words directly costs $q^{bt}\operatorname{poly}_t(N)$. This suffices to compute the parameters within the asserted time bound. In comparisons one can first check the block dimensions on the two sides and then enumerate. Any mismatch of the parameters rejects. The trivial all-zero format can also be handled directly.

Use the deterministic fixed-characteristic algorithms of [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf) for module decomposition and [Brooksbank and Luks](https://ix.cs.uoregon.edu/~luks/ModIso.pdf) for constructive strict isomorphism. Over fixed $k$ the distinction between field operations and bit costs here introduces at most polynomial overhead.

## Encoding the block actions

Build a vertex-colored graph. Throughout the construction a relation with ordered arguments may be implemented by an occurrence vertex and position-colored intermediate vertices to the arguments. Names of relation types are colors. No block index or choice of basis is a color.

Give each block a vertex and each of its vectors a separate vertex attached to its block. Include addition and multiplication by each named field scalar inside the block. For each ordered basis of $D$ include a tuple of its vectors colored by the multiset of strict isomorphism types of the corresponding summands written in that basis. In detail, write each summand as a list of coefficient matrices on the basis of $D$, comparing such lists by strict equivalence. Assign common color names by pairwise comparison on the two inputs pooled together, retaining multiplicities and endpoint dimensions. Include the block vertex in each basis tuple.

Thus the action on vector vertices is exactly a permutation of blocks with local linear isomorphisms preserving the decorated data. Write $L:E\to E'$ for its direct sum. Add one vertex for each $R\in\mathcal R$, adjacent to its nonzero block vector vertices. This forces $R\mapsto LR$ on the lists. It forces $LC_0=C'_0$.

To give a genuine label comparison we still need $LC=C'$. When this holds, descent through the two sum maps gives an invertible map $W^\vee\to (W')^\vee$ and hence the label map $g$. On each block this dual map agrees with its local linear map. The basis colors guarantee strict comparison of the resulting summand multisets and hence of the pencils at these labels. Conversely every genuine comparison induces the required block action with $LC=C'$. Thus no endpoint choices need to be represented in this graph.

## Encoding the residual cosets

Introduce one vertex for every point $x\in C/C_0$, with an arbitrary chosen representative $c(x)\in C$ used to construct edges. Give all these vertices one common color.

* For each pair $(x,R)$ create a fiber attached to its two indices, with points indexed by $a\in k$. Include the directed maps $a\mapsto a+u$ for each named scalar $u$, realized as binary relations. A fiber map must be a translation, with no constraint yet between different fibers.
* Fix $x,D$ and write $I_D=\{R:R_D\ne0\}$. For every tuple $(a_R)_{R\in I_D}$ add a new vertex adjacent to $x$, to the vector vertex in $D$ representing
$$
                c(x)_D+\sum_{R\in I_D} a_R R_D,
$$
and to the selected point $a_R$ of each fiber $(x,R)$ for $R\in I_D$. The latter neighbors form an unordered set. The empty set of indices contributes one tuple as well.

Use distinct types for the new vertices, fiber centers and fiber points. Their endpoints force each coordinate tuple to be compared on the transported block. Its selected points can be identified by their incident fibers. In particular all tuples over one $x$ use the **same** translation on any given fiber, even at different block coordinates.

Suppose a graph comparison takes $x$ to $x'$ and has translations $\delta_{x,R}$. Comparing the tuples with all coefficients zero gives the identity
$$
               Lc(x)=c'(x')+\sum_R\delta_{x,R} LR .
$$
Consequently it transports each residual coset correctly, and $LC=C'$. Conversely if $LC=C'$, map each $x$ by descent through $L$. The displayed difference belongs to $C'_0$, so choose any coefficients expressing it in the transported list. These translations give a bijection of all tuple vertices because every tuple satisfies the transported equation after translation. This proves the exact projected graph action independently of the arbitrary representatives and of all linear dependencies among short words.

## Graph bound and determinant recovery

The total size is $q^{O_t(1+b^2+\lambda+h)}\operatorname{poly}_t(N)$ by the basis, sparse word and coordinate tuple enumerations. Common color names can be compressed to integers. Apart from the $q^h$ residual coset vertices, degrees are bounded by
$$
                 D_* = q^{O_t(1+b^2+\lambda+h)} .
$$
Indeed a vector occurs in at most $\lambda$ sparse words and at most $q^{h+\lambda}$ coordinate tuples, in addition to local operations and local bases. A sparse word meets at most $t$ vectors and $q^h$ fibers. A fiber point enters at most $t q^\lambda$ coordinate tuples. Remaining local incidences satisfy the same bound, including the intermediate vertices for ordered relations.

For $H=\max(3,D_*+2,q^h+1)$ a subdivision of $K_H$ would require $H$ branch vertices of degree at least $H-1$. There are too few. Apply the [graph theorem and vertex-color extension of Ye, Chu and Zhang](https://github.com/xuda-ye-math/Graph-Isomorphism-Exclude/blob/658f655bf50b59c0182c1b73d475dd431c2e0389/Paper/sections/01-introduction.tex). Its bound $H^{O(\log H)}$ times a fixed polynomial in graph size gives the claimed time. The graph encoding and exact projected action do not depend on this running-time result.

A graph isomorphism, if any, gives a label map, and source graph automorphism generators project onto generators of all attainable self-label maps. The label group acts faithfully on the set of block vectors, since the blocks span and each local map is its restriction. Use the induced permutation generators to compute its order by a stabilizer chain. This removes the graph kernel, including redundant translation choices. Lift the comparison and each generator by constructive strict module isomorphism with the specified label map.

The remaining kernel consists of the units of the strict endomorphism algebra $F$ of the source representation. Compute $F$ by linear equations and its radical $J$ and semisimple factors $F/J=\prod_j M_{n_j}(k_j)$ by the finite algebra algorithms of [Rónyai](https://doi.org/10.1016/S0747-7171%2808%2980017-X) and [Chistov, Ivanyos and Karpinski, Section 4.1](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf#page=14). Invertibility lifts modulo a nilpotent ideal and every element of $1+J$ acts unipotently on both endpoints.

The following method computes the determinant image of the kernel using only polynomially many operations and **does not need a primitive element of a large field**. On each endpoint the determinant of a unit is a product over the factors of the field norm of the corresponding determinant, raised to the multiplicity of the simple module in the endpoint. This follows by passing to the layers of the radical filtration and then taking a composition series. The multiplicities are computable from the dimensions of the first matrix idempotent images on the layers. For each $k_j$ find a norm preimage of a fixed generator of $k^\times$ as follows. Write $e=[k_j:k]$. For each prime $\ell$ dividing $q-1$, start with an element in $k$ of exact order $\ell^{v_\ell(q-1)}$. Extract successive $\ell$-th roots in $k_j$ until its order is $\ell^{v_\ell(q^e-1)}$. Cyclicity guarantees the roots, and constant-degree factorization over finite fields of fixed characteristic is deterministic polynomial time. The norm raises to $(q^e-1)/(q-1)$, so the image generates the $\ell$-part of $k^\times$. Combining the parts and testing the constant number of powers gives the desired preimage. If $q=2$ use one. Lift a diagonal matrix with this entry in the indicated factor. The resulting units generate the entire determinant image, even when they do not generate all units.

Multiply the projected label group order by
$$
                 |J|\prod_j|\mathrm{GL}_{n_j}(k_j)|
$$
to obtain the source stabilizer order. Generate its determinant image using the lifted label generators and the indicated kernel units. Keep witness products while enumerating this constant-size image. Translate by the initial comparison. Each attained triple has count equal to the stabilizer order divided by the determinant image size, and multiplying witnesses gives the required maps.

## Long relations really occur

Take $n>\max(t,3)$ triples of formal basis vectors $(e_i,f_i,g_i)$, and quotient their span by the $n$ relations $e_i+f_i+g_i$ and one further relation $\sum_i e_i$. Use the images of all $3n$ vectors as diagonal linear forms on the dual of this quotient. Each gives a one-dimensional strict summand. The lines are distinct because there is no dependency on fewer than three coordinates. Every relation outside the span of the triples uses at least one coordinate of every triple. With $t=3$ the parameters are $b=1$, $\lambda=q-1$, $h=1$, while generation by relations of any fixed bounded length fails for sufficiently large $n$. The construction retains the dense coset by its local translations.

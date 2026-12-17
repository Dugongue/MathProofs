# Complete systems of graph packings by field translations

For two graphs on $n$ vertices, a packing is a bijection sending every red edge to a blue nonedge. A system of packings is pointwise distinct if each red vertex has different images in all its members. Such a system has size at most $n$.

We give a sufficient criterion for attaining this maximum. It applies to the sixteen-block example in *Packing graphs by eliminating blocks with a spectral test* and to a family with a connected graph of overlapping interfaces. In the latter family even the degree-product part of the spectral test exceeds the threshold at every block. Both examples attain $(\Delta_R+1)(\Delta_B+1)=n$. This is a structured case of the Bollobás–Eldridge–Catlin problem (ProofAtlas 442). The block and field hypotheses remain additional assumptions.

## A finite constraint criterion

Use the same $k$ block labels in both graphs. Each block is a copy of $V=\mathbb F_q^2$. Suppose we have $k$ block permutations $\pi$ such that for every block $i$, its images $\pi(i)$ exhaust the labels. Fix one such permutation. For each pair of distinct blocks orient the pair arbitrarily as $i\to j$, using the corresponding order $\pi(i)\to\pi(j)$ on the blue side. Let $R_{ij}$ and $B_{ij}$ be the sets of coordinate differences (target minus source) on red and corresponding blue edges. For $i=j$ use both orders of every internal edge.

Choose an invertible linear map $L$ on $V$ and a nonzero vector $e$, possibly depending on $\pi$. Require $L R_{ii}\cap B_{ii}=\varnothing$ for every $i$. Define the following finite obstruction sets for distinct blocks.

$$
D_{ij}=\{c\in\mathbb F_q:(L R_{ij}+ce)\cap B_{ij}\ne\varnothing\}.
$$

Reversing orientation negates this set. Delete any block whose sum of incident $|D_{ij}|$ over remaining neighbors is strictly below $q$, and continue until stuck.

**Theorem.** For the chosen $\pi,L,e$, an assignment of scalars $c_i$ with $c_j-c_i\notin D_{ij}$ exists exactly when one exists on the undeleted core. If this succeeds for each of the $k$ permutations, there are $kq^2=n$ pointwise distinct packings.

**Proof.** Restore the deleted blocks in reverse order. Each already assigned neighbor excludes at most $|D_{ij}|$ scalars, so at least one scalar remains available. Restriction gives the converse. Now use every $z\in V$ in the maps

$$
(i,p)\longmapsto (\pi(i),Lp+c_i e+z).
$$

These are bijections. On a red edge the common translation cancels, and the new difference lies outside the blue difference set by construction. The $q^2$ translations exhaust the target block pointwise. The block permutations then exhaust all blocks. ∎

A failed scalar test need not exclude packings outside the displayed construction. Even inside the construction, difference sets can discard information when the interfaces lack translation symmetry.

## Two families at equality

Take any prime $q\ge 11$. Label blocks by binary words, written as integers with bitwise addition $\oplus$. Use all permutations $\pi(i)=i\oplus h$. Call an interface common if both colors have edges on that block pair. In our examples each color uses a fixed list of masks $i\oplus j$, so the same masks are common after any such permutation. Orient common pairs from even to odd. On each such pair in each color take all edges of differences

$$
P_a=\{(u,u^2+a):u\in\mathbb F_q\setminus\{0\}\},
$$

where the offset $a$ can depend on the pair and color. Allow internal edges only at cyclic distances one and two under the numbering $qx+y$ using ordinary representatives.

Write $s=1$ for even $h$ and $s=-1$ for odd $h$. Take $L(x,y)=s(2x,4y)$ and $e=(0,1)$. Internal differences have second coordinates in $\{\pm1,\pm2\}$, including across carries. Their images have second coordinates in $\{\pm4,\pm8\}$, a disjoint set modulo $q$. For a common pair with red offset $a$ and corresponding blue offset $b$, we have $L P_a=sP_{4a}$ and the ordered blue differences are $sP_b$. Equality of first coordinates fixes the parameter, so the only forbidden scalar difference is $s(b-4a)$. All other pairs have empty obstruction sets. Consequently fewer than $q$ common neighbors per block suffice, regardless of offset choices.

**Sixteen blocks.** In the previous example the only common mask is $1$, with zero offsets. The extra masks are $2,4,8$ in red and $3,5,9$ in blue. Red has internal edges at cyclic distances one and two on blocks $0$ through $7$, and blue on the other blocks. Across each extra pair take the cyclic shifts $0,\ldots,d-1$ from lower to higher, with $d=q$ except that the first extra mask in each color uses $q-4$ when both blocks carry internal edges of that color. The degree is $4q-1$ in both graphs. The criterion gives all $16q^2$ pointwise distinct packings, improving the earlier order-$q$ guarantee. Here one may simply set $c_i$ equal to the parity of $i$.

**Sixty-four blocks.** Use the eight common masks

$$
1,3,5,7,9,11,17,33
$$

with arbitrary offsets as above. Use internal edges at cyclic distances one and two in red on blocks below $32$ and in blue on blocks at least $32$. Add just mask $2$ for red and mask $4$ for blue. On the extra pairs use cyclic shifts from lower to higher numbered block, from $0$ through $2$ if the blocks have internal edges in that color, and from $0$ through $6$ otherwise. These masks preserve the high bit. Thus both graphs have degree

$$
8(q-1)+7=8q-1,\qquad n=64q^2.
$$

Both contain triangles. The common masks span the six-bit space since they include $1$ and its sums with all other coordinate bits. Hence the common block graph is connected. Each color also connects consecutive positions inside each block by two-edge paths using extra shifts zero and one, so both graphs are connected.

Every common interface is regular of degree $q-1$ in both colors. Under every listed block permutation the sum of interface degree products at each block is $8(q-1)^2>q^2$, already exceeding the previous spectral deletion threshold before adding any norm terms. Yet the scalar deletion cost is only $8<q$, yielding the maximum $64q^2$ packings. More precisely, for each fixed block permutation one can normalize $c_0=0$ and choose the other scalars successively in any order, with at least $q-8$ choices each. Distinct normalized assignments give disjoint sets of maps since the image of $(0,0_V)$ determines $z$. This yields at least $64q^2(q-8)^{63}$ different individual packings. ∎

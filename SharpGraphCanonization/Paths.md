[Proof index](README.md) · [Sources](Sources.md)

# Canonical path data for simple matrix components

This is the path step of [YCL](Sources.md#ycl), Definitions 15.4 and 15.6 through Proposition 15.10, with fixed models at edges and leaves. We multiply maps in traversal order. Center fields are finite extensions of the ground field $`F`$. The characteristic is charged by value.

## Input and output

Use YCL Definition 14.25 with $`H\le S_s`$ and an invariant subspace $`V`$ of dimension $`m`$ over $`F`$. A move of label $`h`$ takes the current value $`x\in V`$ to

```math
x'=R_h^{-1}xP_h,\qquad P_h=a p_h,\qquad R_h=b r_h,
\qquad a\in A^\times,\qquad b\in B^\times .
```

The normalizing systems $`p,r`$ are given on generators. Take products on words and actual inverses on inverse steps. Discrepancies on the same label are absorbed by the units. The space $`V`$ is stable under right $`A`$ and left $`B`$. Vertices are the two lists of primitive central idempotents of $`A`$ and $`B`$. Write $`K_v`$ for the center field, $`P(v)`$ for the natural row space and $`C_v=\operatorname{End}_{K_v}P(v)`$ for the matrix algebra at $`v`$.

Assume full individual rectangle tests. The separate unit orbit of each rectangle in its current location is then constant throughout the input orbit, with a fixed model in those coordinates. Assume that both projections of the edge algebra at each nonzero rectangle are onto. We give one of three outputs.

1. All labels pass, with a canonical value modulo the correcting units and maps to it.
2. An equivariant proper restriction on labels from scalar data, colors or a table on one orbit of ordered vertex pairs.
3. A transitive set of leaves above a transitive set of centers as in the word version of YCL Definition 15.11. At leaf $`z`$ above $`v`$ the fixed data are a proper unital $`F`$-algebra $`C_z<C_v`$ and cosets $`C_z^\times U_{z,g}`$ for generator steps. The variable value is $`C_z^\times V_z(x)`$ with $`V_z(x)`$ invertible and $`K_v`$-linear. Every actual move from $`x`$ to $`x'`$ with word $`g`$ and induced physical maps $`S_v`$ satisfies

```math
             V_z(x) S_v\in C_z^\times U_{z,g} V_{zg}(x').
```

The same $`S_v`$ works at every leaf above $`v`$. Fixed data are identical on the whole input orbit. Identity words have simultaneous scalar witnesses. We use the [synchronization reduction](Synchronization.md) with these data. This is a relaxation of the actual movements, so a proper restriction for the data restricts the original problem.

## Absolute coordinates for edges

Write $`x_e=f_jxe_i`$ for the rectangle on an edge $`e`$ from a left vertex $`v=j`$ to a right vertex $`w=i`$. Use both orientations of nonzero edges. Zeros impose no equations. At a fixed model $`\bar x_e`$ the edge algebra is

```math
        \{(b,a)\in C_v\times C_w:b\bar x_e=\bar x_e a\}.
```

It is the graph of an isomorphism. The kernel of either projection is an ideal in the opposite simple algebra by surjectivity, and the entire opposite algebra would force $`\bar x_e=0`$. Hence the matrix size $`p`$ and center degree $`\ell`$ are constant on a component. Fix a semilinear implementer $`\bar U_e:P(v)\to P(w)`$ by YCL Lemma 14.26 after identifying fields by the map on centers. Thus $`b\bar U_e=\bar U_e a`$ on this graph. For $`x_e=b^{-1}\bar x_e a`$ define

```math
                          U_e(x)=b^{-1}\bar U_e a .
```

The map is independent of witnesses because they differ by a stabilizer pair of the fixed model. Put $`U_{e^{-1}}=U_e^{-1}`$ and let $`\theta_e`$ be the field map of $`U_e`$. Each unoriented edge contributes at least $`\ell p^2`$ to $`m`$, since $`b\mapsto b\bar x_e`$ is injective and the rectangles are in direct sum.

Fix semilinear maps $`s_{v,g}`$ implementing the block conjugations of the physical lifts for generator steps, as in YCL Lemma 15.5. Use products on words. Their field maps $`\sigma_{v,g}:K_v\to K_{vg}`$ compose on labels, since discrepancies act by inner automorphisms. Adding the correcting units replaces $`s_{v,g}`$ by $`S_v`$ obtained by preceding it by the corresponding block unit. These $`S_v`$ range over all invertible maps of the prescribed field type.

There are fixed scalars $`\lambda_{e,g}`$ in the output fields for which the equation on the edge is exactly

```math
             U_e(x) S_w=S_v U_{eg}(x')\lambda_{e,g}.
```

Indeed first use the bare generator to move the single model rectangle. Compare $`s_{v,g}^{-1}\bar U_e s_{w,g}`$ with the implementer of the moved rectangle calculated by the preceding formula in the destination model. These implement the same graph isomorphism and differ by a unique output scalar. This uses only fixed data. For an arbitrary rectangle in that unit orbit the endpoint units pass through the generator by conjugation, giving the same scalar. Preceding the generator by arbitrary correcting units then gives the formula. Conversely equality of the resulting implementers means equality of the rectangles, since the stabilizer of $`\bar U_e`$ in the two unit groups is exactly that of $`\bar x_e`$. Use the inverse equation for a reversed edge. Substitution gives

```math
 \theta_e\sigma_{w,g}=\sigma_{v,g}\theta_{eg},\qquad
 \lambda_{e,gh}=\lambda_{eg,h}\,\sigma_{wg,h}(\lambda_{e,g}).
```

On an identity word $`d`$ take correcting units canceling the accumulated physical lifts. The resulting maps are scalars $`c_{v,d}`$ because they centralize the full matrix algebras. They satisfy all edge equations simultaneously, with $`x'=x`$.

## Canonical ratios through the first exceptional length

For a walk $`Q`$ let $`U_Q`$ be its product of edge maps. For walks $`Q,R`$ with the same ordered endpoints define proportionality by $`U_Q=U_R c`$ for some output scalar $`c`$. This includes agreement of field types. Fix shortest walks $`D_{vw}`$ for connected ordered pairs, empty on the diagonal, using the given orders of the indices. These choices need not be preserved by $`H`$.

At stage $`k\ge1`$ suppose walks of length at most $`k-1`$ with the same ordered endpoints are proportional, with all ratios common to the input orbit. This is true initially. For each pair $`(v,w)`$ take the following options, indexed by their endpoints and an old-path marker or the last edge.

- Take $`D_{vw}`$ when its length is at most $`k-1`$.
- Take $`D_{vu}e`$ for every $`e:u\to w`$ with $`\operatorname{dist}(v,u)\le k-1`$.

Write $`M_l(x)`$ for the product at option $`l`$. The indices form a genuine $`H`$-set. There are fixed output weights such that every move gives

```math
  M_l(x)S_w=S_v M_{lg}(x')\mu_{l,g},\qquad
  \mu_{l,gh}=\mu_{lg,h}\,\sigma_{wg,h}(\mu_{l,g}).
```

To compute a weight, multiply the destination edge maps with the $`\lambda`$ factors in order, moving scalars to the output using the field maps. Replace the moved old walk or moved prefix by the chosen walk with its old ratio. If an old ratio $`c`$ is followed by $`e`$, its contribution at the output is $`\theta_e(c)`$. Every old ratio is available in the common data. One may also evaluate it directly from the input because it is invariant. Composition follows by applying two moves, canceling the invertible endpoint maps and using the same weights at the intermediate input. For an identity word $`d`$ we have

```math
                 M_l c_{w,d}=c_{v,d} M_l\mu_{l,d}.
```

Every walk of length at most $`k`$ is obtained from an option by changing its old part, hence by a known scalar. In particular it suffices to test proportionality and new ratios on the options.

If the options are proportional at every pair, use one mark $`(l,n,c)`$ for each ordered pair of options at the same endpoints with $`M_l=M_n c`$. The induced rule is

```math
         (l,n,c)^g=(lg,ng,\mu_{n,g}\sigma_{w,g}(c)\mu_{l,g}^{-1}).
```

It composes on words. The identity formula makes $`\mu_{n,d}=\mu_{l,d}`$ because the field types agree. Thus this is a genuine action on labels. The union of orbits of the marks is invariant under change of input, and it suffices to use this union in its fixed order. Each orbit has size at most the number of pairs of options times $`2^{2s}`$. On a pair stabilizer the field image is cyclic, and the kernel of that field action acts by an abelian multiplier group. Both orders are bounded by $`2^s`$ by YCL Lemma 14.22. There is no enumeration of the entire field.

Test the mark set on generators. If nonfixed, canonize its indicator in this explicit action by the [table lemma on regular fibers](../FixedParameterCanonization/Mixed.md#lem-fibertable) on $`s`$ letters with trivial local groups. This gives a proper label restriction. Otherwise all the new ratios are common to the orbit, and the induction continues.

Suppose this persists through the number of vertices. For any move label and any target in the orbit, choose an arbitrary root in each component and an arbitrary invertible root map of the prescribed type. Propagate along the chosen shortest walk from the root to each vertex using the product edge equation to determine its map uniquely. The scalar transfer rule makes the equation hold for any walk of the allowed length with those endpoints, since the chosen ratio is preserved with exactly its prescribed multiplier. Applying it to a shortest walk to a neighbor followed by a single edge proves that edge equation by cancellation. Thus every label works. In particular the orbit under the correcting units alone is constant on the whole input orbit. Canonize under these units by the [fixed two-unit procedure](Letters.md) based on [QS](Sources.md#qs), and use the propagated equations to recover physical lifts if needed. Isolated vertices require no constraint.

## The first nonproportional family

At the first exceptional length the endpoints of any nonproportional family have distance exactly $`k`$. Indeed if the last step is $`e:u\to w`$ on a length $`k`$ option from $`v`$, a smaller distance from $`v`$ to $`w`$ would be at most $`k-2`$ by bipartite parity. The two walks $`D_{vu}`$ and $`D_{vw}e^{-1}`$ would then have length at most $`k-1`$ and proportional products. Appending $`e`$ gives proportionality to the old path. Reversing walks and reducing the prefixes shows the same failure in the reverse orientation.

At every relevant ordered pair $`z=(v,w)`$ form the $`F`$-algebra of pairs

```math
        \{(a,b)\in C_v\times C_w:M_l b=a M_l
                            \text{ for all options }l\text{ at }z\}.
```

Its first projection is proper exactly at a nonproportional family. If the projection is full, every relative map $`M_l M_n^{-1}`$ commutes with all matrix units and with the center. It is therefore linear and scalar. Conversely proportionality allows every $`a`$ with the common $`b`$ found by conjugating along an option. The second coordinate is unique given the first, and invertible for an invertible first coordinate. Transport conjugates these algebras to the corresponding destination algebras since linear maps commute with the output scalars. Use the dimensions of the first projections as colors. A nonfixed coloring gives a proper restriction by local table canonization. Otherwise choose the first orbit of nonproportional pairs in fixed index order, orienting with $`|w^H|\ge|v^H|`$. This choice is common throughout the input orbit.

Write $`t`$ for the size of this orbit. At these pairs there is no old-path option and there are at most $`\deg(w)`$ options. Vertices in $`w^H`$ lie on one side and have disjoint incident edge sets. Thus

```math
         \ell p^2\le\deg(w)\ell p^2\le m/|w^H|
              \le m/\sqrt t .
```

Here $`t\le |v^H|\,|w^H|`$. The first endpoint algebra and the direct sum of all option spaces at one pair each have dimension at most $`m/\sqrt t`$ over $`F`$.

## A genuine table of orbit classes

At $`z=(v,w)`$ let the value be the tuple of all $`M_l`$ there, modulo simultaneous replacement by $`(a^{-1}M_l b)_l`$ with $`a\in C_v^\times,b\in C_w^\times`$. These are semilinear maps of prescribed types. For the label of a word $`g`$ send the tuple to the class represented at $`zg`$ by

```math
                N_{lg}=s_{v,g}^{-1} M_l s_{w,g}\mu_{l,g}^{-1}.
```

The field types are correct by the edge equations. The rule respects both unit orbits since conjugation by a semilinear map carries the linear group to the linear group. It composes on words by the multiplier identity. For an identity word $`d`$ the formula $`M_l c_{w,d}=c_{v,d} M_l\mu_{l,d}`$ implies that this action is trivial modulo the endpoint units. Indeed the two implementing maps can be replaced by the scalar witnesses without changing the class. The action is thus genuine on classes. The table of classes is an equivariant function of $`x`$, since actual moves use particular allowable endpoint maps.

At fixed labels, these classes admit deterministic polynomial-time models with witnesses. Represent each $`M_l`$ as an $`F`$-linear arrow on $`P(v)\oplus P(w)`$, zero outside the indicated rectangle. Include the two projections and the actions of fixed bases of both center fields in a fixed ordered tuple. A simultaneous intertwining isomorphism is exactly a pair of invertible linear endpoint maps over the respective fields matching the arrows. Apply QS simultaneous conjugation canonization over $`F`$, using deterministic field and algebra routines with the characteristic charged by value. Identify the projections and field actions in the canonical tuple with the original fixed system by a deterministic module isomorphism depending only on that tuple and the fixed system. This restores the canonical arrows in the required endpoint spaces. Every arrow has its original field type since the identifications intertwine the field actions. Witnesses can be found by module isomorphism for the whole tuple. In particular one can test fullness on generators with witnesses without a recursive label call.

If the table is not fixed, use the [fixed-row orbit table reduction](Letters.md) for these classes. We verify the recursive request precisely. Make the row movement to a reference pair by the displayed genuine rule first. On its stabilizer take the normalized subgroup trials of the orbit table reduction. In each trial the residual group $`G`$ fixes the endpoints and has a large alternating series. Its field motions there are trivial by perfection. Each option may still have its own semilinear type from $`K_v`$ to $`K_w`$.

For this residual request use the lift normalization of YCL Proposition 15.10. We recall why the same normalization works for canonical images. At the two fixed blocks independently precede every generator lift by a block unit to centralize the full matrix algebra, using YCL Lemma 14.26. This changes the endpoint variables by their inverse free corrections. Even when the two vertices are on the same side their distinct blocks can be corrected independently. Discrepancies on each fixed block now lie in its central field. Apply YCL Lemma 14.24 to each of these central extensions to choose lifts with only sign discrepancies. Use identity implementing maps at the two fixed vertices. Recompute the weights for these lifts from the fixed edge models and old ratios.

To check that this does not alter the table, preceding a physical lift by block units and preceding its implementers by the same units leaves the original edge weights unchanged. A further scalar change of an implementer multiplies each transported edge map on the left by the inverse scalar at its start and on the right by the scalar at its end. At interior vertices these changes cancel along the walk. Hence changing implementers and recomputing the weights leaves exactly the same induced rule on endpoint classes, including the old ratios. The new weights still compose on words. On an identity word $`d`$ the cancellation scalars at the two fixed vertices are now signs. Hence

```math
       \mu_{l,d}=c_{w,d}/\theta_l(c_{v,d})=c_{w,d}/c_{v,d}
```

is a common $`F`$-scalar for all options, even when their field types differ. Here $`\theta_l`$ is the field map of the product at $`l`$.

On the direct sum of the $`F`$-spaces of maps of these types, allowing singular maps, move each coordinate $`l`$ to $`lg`$ and multiply on output by $`\mu_{l,g}^{-1}`$. The resulting action is projective over $`F`$. It commutes with the two coefficient algebras of simultaneous left and right multiplications because endpoint field motions are trivial and output scalars commute with linear maps. Its two-unit orbits at fixed label are precisely the classes in the table. Thus a canonical image returned in these coordinates gives a canonical class by applying the fixed-label model procedure. All label transporters are preserved in both directions.

For $`t=1`$ the original label group is normalized and the nonfixed test permits just one recursive **restriction** request of dimension at most $`m`$. No complete recursive canonization is used at that charge. As in YCL Definition 15.26(a), this case is used only after the enclosing reduction has strictly lowered the dimension. The returned restriction pulls back to the original problem by equivariance. For $`t\ge2`$ use the orbit table requests of family (b) in YCL Definition 15.26, at most $`t^2`$ calls at dimension at most $`m/\sqrt t`$ on the pair stabilizer with its normalized trials. A returned class can always be compared in the same fixed-label coordinates. A nonfixed table gives a proper label restriction. These are exactly the two request sizes of the path reduction.

## Fixed leaf models for synchronization

It remains to handle a table fixed by every generator. In particular its entry at each location $`z`$ is the same class for all inputs in the original orbit. Use the fixed-label procedure to choose its literal model $`(\bar M_l)_{l\text{ at }z}`$, and use the projection algebra of this model as $`C_z`$. This is a proper unital $`F`$-subalgebra of $`C_v`$ by the choice of orbit. The centers are the first endpoints of the chosen ordered pairs, and the leaves are the pairs themselves. Both sets are transitive and the projection is equivariant. For $`u`$ centers and $`w_0`$ leaves per center, $`u w_0=t`$, so the preceding dimension bound gives $`\ell p^2\sqrt{u w_0}\le m`$ for synchronization.

Use the original coherent generator words here. For a step $`g`$ solve the simultaneous equations on the fixed models

```math
                  \bar M_l T_w=T_v\bar M_{lg}\mu_{l,g}.
```

An invertible pair of the prescribed field types exists by fullness. It can be found by first inserting the fixed semilinear implementers, then using the linear endpoint isomorphism test. The possible first maps form exactly $`C_z^\times U_{z,g}`$ for any one such first map $`U_{z,g}`$. In fact the quotients of two solutions satisfy the homogeneous equations at the source, and every unit in the first projection extends to a unit pair. Choose the identity on the empty word and use inverse steps at the moved leaves. Substitution gives

```math
        U_{z,g}^{-1}C_zU_{z,g}=C_{zg},\qquad
        U_{z,g}U_{zg,h}\in C_z^\times U_{z,gh}.
```

For an identity word $`d`$ the common scalars $`c_{v,d}`$ obtained earlier work on the fixed models as well. The formula for the weights at $`d`$ depends only on the field types of the options, which did not change. Thus $`c_{v,d}`$ lies in every $`C_z^\times U_{z,d}`$ over the same center $`v`$. This is the simultaneous requirement of YCL (15.28).

Finally choose maps from the fixed model to the current tuple by solving

```math
             \bar M_l B_z(x)=V_z(x) M_l(x)\qquad(l\text{ at }z).
```

If model witnesses were returned in the opposite direction, invert both of them. The first maps form exactly $`C_z^\times V_z(x)`$, independently of choices. For an actual movement from $`x`$ to $`x'`$ compose this solution, its actual endpoint maps and the inverse model-to-current solution at $`zg`$ for $`x'`$. This yields a solution on the fixed models for $`g`$, proving

```math
       V_z(x)S_v V_{zg}(x')^{-1}\in C_z^\times U_{z,g}.
```

In particular a true move uses a single first map at every occurrence of a center, whereas the fixed models of separate leaves required no agreement between their choices of coordinates. For an identity-label move the condition is also valid for singular intertwiners when written as membership in the corresponding linear space $`C_z V_z(x')`$ instead of its unit coset. This follows directly by substitution in the same equations with the invertible model identifications.

All chosen paths and families of options have polynomial total description length. At most the number of vertices many lengths are processed. Weights on words can be evaluated on straight-line programs by the composition rules. The only enlarged scalar domains are the marked orbits above. Thus outside the indicated recursive requests the cost is $`2^{O(s)}N^{O(1)}`$ for explicit input size $`N`$, with an absolute polynomial exponent. The synchronization data are obtained without recursive calls whenever the path table is fixed.

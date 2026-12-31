# Graphs, prefix completion and tensor search

## The graph collapse is asymmetric

Take simple finite graphs. We have
$$
      \mathsf{GI}\le_m^p G\le_m^p S,\qquad
      \mathsf{GI}\in\mathsf{coUP}\ \Longrightarrow\
      \mathsf{GI}\in U=\mathsf{UP}\cap\mathsf{coUP}.
$$
For the first reduction, over a fixed prime field make a unital algebra with vertex idempotents and a one-dimensional radical corner for each oriented edge. Set all products between radical elements to zero. The quotient is a product of field copies, so the radical is intrinsic and the vertices permute modulo it. The conjugating unit in [Queries](Queries.md) aligns the idempotents, and the dimensions of their corners recover the edges. Every graph isomorphism gives an algebra isomorphism. Use the multiplication tensor as there. Empty graphs and unequal sizes can be decided directly. See also [Grochow and Qiao on tensor isomorphism](https://arxiv.org/abs/1907.00309).

To prove the implication, guess an isomorphism in vertex order. At each position prove nonexistence of extensions for **all** smaller unused images, with the previous images fixed. These are ordinary graph nonisomorphism tests by coloring corresponding pinned vertices alike with distinct colors and leaving the rest in a common color. For an explicit uncolored encoding attach a distinct number at least two of pendant leaves for each color, the same multiplicity on both sides. Originals have degree at least two, leaves degree one, and the number of leaf neighbors recovers the color. All colors have polynomially bounded indices. Thus exactly the lexicographically first isomorphism can pass and each attached negative proof is unique.

With both answers available, find the first isomorphism or failure by sequential feasibility tests. For a self-comparison fixing the first $i$ vertices, test all possible images of vertex $i+1$ to compute its orbit. The product of the orbit sizes is the group order, since the last pointwise stabilizer is trivial. Complete one isomorphism per possible image by the same first-extension procedure. These transversal elements generate the group by successively eliminating the image at each level. The nonempty transporter has the same size as the source stabilizer. Thus search, exact counts and generators have total FUP procedures in this case. No graph canonization claim is needed. For the background upper bound see [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002).

The following consequences hold.

* Any negative polarity for either tensor problem forces both graph polarities and the preceding function results. A positive polarity for either forces at least the positive graph polarity.
* If GI lacks UP, the only profile left is D3. If it lacks coUP, only B, C3 and D3 remain.
* If $G$ has only the negative polarity, $G\notin\mathsf P^{\mathsf{GI}}$. The same applies to $S$ with only the negative polarity. Indeed GI then has both, and unique adaptive simulation contradicts the missing positive polarity.
* More generally, let an NP language $K$ have a fixed-length polynomial witness relation for which every prefix-completion question reduces many-one to $K$. Then $K\in\mathsf{coUP}$ implies $K\in U$ by the same first-witness proof. A negative-only tensor problem $L$ can have no such $K$ with $K\le_m^p L$ and $L\le_T^p K$. In particular its own full binary witness-prefix problem cannot reduce many-one to $L$, for **any** NP presentation.
* Any language mutually many-one reducible with ordinary comparison inherits its precise two polarities on the corresponding field domain. A deterministic Turing equivalence alone transfers the property of having both.

## What two ordinary polarities give for tensor search

Assume $G\in U$. For smallest dimension $d\ge2$ let $L=(q^d-1)/(q-1)$. With polynomial time in $L$ and the explicit input length, one unambiguous computation recovers ordinary and special comparison counts and a transporter when one exists, also with specified nonzero determinants. This gives polynomial time when $L$ is polynomially bounded. The method uses polynomial-size ordinary queries. Compare [Grochow and Qiao, Section 7.3](https://arxiv.org/pdf/2306.16317#page=39).

A comparison with prescribed images of a list of lines in the smallest space is an ordinary diagram comparison. Add a separate one-dimensional space for each line with an inclusion taking its basis to a specified representative. The scalar on this space is allowed to vary. Use [Components, Sections 2–6](../PrimeFieldsAndTensorStabilizerOrders/Components.md) to make one ordinary query. Use a projective frame of the $d$ coordinate lines and the all-ones line. A projective map fixing this frame is the identity, since it is diagonal with all coefficients equal. Enumerate all $L$ lines in normalized order. Choosing the first feasible image at each step determines a projective transporter, recovered by a linear solve or by scaling the basis representatives according to the final line. Test ordinary feasibility at the start.

For a self-comparison the chain of frame stabilizers in the projected projective group has orbit sizes obtained by these tests, and the product gives that group's order. Obtain generators from the bottom upwards. At a given level begin with generators of the next stabilizer. For each feasible image outside the current generated orbit complete the frame as above and adjoin the resulting projective element. Each addition at least doubles group size. The number of additions over the chain is at most $\log_2|\mathrm{GL}_d(q)|$. Orbits can be recomputed by traversal on the $L$ lines. Once the orbit is complete, the subgroup contains the next stabilizer and has the full orbit, proving equality. The polynomial addition bound keeps each generator list small.

Lift each projective generator and the cross transporter using its normalized representative on the first space. A scalar change there is absorbed in the second space. The remaining matrix tuple comparison is $B X_j=Y_j C$ with actions $B,C^{-t}$ after incorporating the prescribed first map. Use [the tuple algorithm, Section 2](../SingletonTestsAndTensorComparison/Projection.md) to produce one lift. For original source slices the projective kernel has the bijective description
$$
  (\lambda,B,C)\longmapsto(\lambda I,\lambda^{-1}B,C^{-t}),
 \quad\lambda\in\mathbb F_q^\times,\quad
 (B,C)\in E^\times,\quad E=\{(B,C):B X_j=X_j C\ \forall j\}.
$$
Indeed the scalar factors cancel and every projectively trivial first matrix has this form. Multiply its order by the projected order for the full order. The unit order and determinant image of $E^\times$ follow from [Units, Sections 1–2](../SingletonTestsAndTensorComparison/Units.md). More explicitly, in each simple matrix factor the determinant on each original module is a power of a field norm with exponent its composition multiplicity. Choose a generator of the base units by enumerating the field, allowed since $q\le L$. For each factor lift that generator as a norm on one diagonal entry, take identities elsewhere and use a fixed section modulo the radical. These units generate the determinant image, since the radical kernel has determinant one. Include the scalar kernel generator and the lifted projective generators.

The three determinants of a transporter range over the resulting subgroup coset. With $q\le L$, even direct traversal of the at most $(q-1)^3$ triples is polynomial in $L$. Store a matrix lift at each visited triple in fixed traversal order. Membership supplies a prescribed transporter and the full count divided by the image size, with zero for failure. All choices above are deterministic or use unique transcripts.

This is a parameterized statement. It leaves open polynomial search and exact counts for unrestricted dimensions. In the three profiles with $G\in U$ and $S\notin U$, no polynomial bound on $L$ can cover all the hard inputs for the special decision. More precisely, if every input outside such a bound had both verifiers on that promise, the decidable split would give both globally.

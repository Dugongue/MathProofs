# Three uses per site and linear triple systems

The planar realization in [Planar.md](Planar.md) can simultaneously satisfy these conditions.

* Each site lies in at most three designated triples.
* Distinct designated triples intersect in at most one site.
* The incidence graph with one node for each complementary pair of tests and one node per site is planar. In particular the primal graph is planar with maximum degree at most six.

All claims of [Operation.md](Operation.md) about solution spaces and both conventions of the existential theory of the reals reduction continue to hold. Sharing two inputs or reversing a triple on the same sites is unnecessary.

## A linear planar unit device

Use three indices $i$ cyclically modulo three and nine distinct sites $x_i,h_i,b_i$. Impose only the six triples

$$
(1-h_i x_{i+1})x_i=1/2,\qquad
(1-h_{i+1}b_i)h_i=1/2.
$$

Every $h_i$ is at least $1/2$. Consequently

$$
x_i\ge \frac{1}{2-x_{i+1}}\ge x_{i+1}.
$$

The second inequality follows from $(1-x_{i+1})^2\ge0$, with equality only at one. Going around the cycle forces $x_i=1$ throughout. The two families of equations then give $h_i=1/2$ and $b_i=0$.

Use the supported tie labels at zero and one and choose label zero at every $h_i$. On the first kind of triple an output $001$ means the first probability is at most $1/2$, the second strictly below one and the last exactly one. The cost exceeds $1/2$. On $110$ the first exceeds $1/2$, the second is exactly one and the cost is below $1/2$. On the second kind of triple, $001$ makes the second probability zero and the last greater than $1/2$. For $110$ both factors are positive and the last probability is at most $1/2$. These are precisely the strict inequalities needed under the inclusive convention.

Each $x_i$ has two uses, each $h_i$ three and each $b_i$ one. Two triples of the first kind share just one $x$, two of the second share just one $h$, and across the kinds only the first triple's $h$ could be shared. Draw the alternating cycle of the $x_i$ and the first triple nodes on an outer circle. Place $h_i$ radially inward from its first triple node. Inside draw the alternating cycle of the $h_i$ and the second triple nodes with the $b_i$ as inward leaves. This gives an incidence drawing with a spare exterior use at $x_1$.

## Assembly

Replace every private unit occurrence in [Planar.md](Planar.md) by the exterior port $x_1$ of a fresh device. Use distinct devices for the two units making a half. No ordinary site's previous incidence count exceeded three. The incidence drawing now works throughout, including the constants.

For clarity, in each multiplication, complementation or equality piece the two triples share just their internal site $z$. Two different pieces meet only at ports. In addition the displayed cycle for a sum has distinct site vertices with separate attachments along the exterior. No two constituent pieces of that sum share two ports. Make bound pieces with independent constants and distinct private factors. Take separate occurrence ports even on two inputs representing the same scalar, and use a fresh equality piece on each joining segment, also at the crossings. Each triple of a joining equality contains only one external port. Private constant attachments share a single site with the rest of the drawing. These observations give the intersection bound for every pair of distinct triples.

The added coordinates are absolutely fixed and all tie choices above work simultaneously with the ordinary ones from [Operation.md](Operation.md). The realization and complexity conclusions follow without altering the decoded variables.

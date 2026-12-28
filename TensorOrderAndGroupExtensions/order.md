# Reducing tensor order with a linear number of entries

Write $d=a+b+c$ with $a\ge b\ge c\ge1$ differing by at most one. Use independent invertible transformations in the $d$ ordered factors. Fix $n\ge2$.

**Theorem 2.** Over every field, and even every nonzero commutative ring with identity, there is a uniform coordinate projection with constants zero and one from order-$d$ tensor isomorphism with all sides $n$ to one ordinary three-tensor of format

$$
O(n^a)\ \times\ O(n^b)\ \times\ O(n^c).
$$

The constants are absolute. Thus the entire rectangular output including padding has $O(n^d)$ entries. Each input entry occurs once. Comparisons are preserved up to a fixed product of copies of the unit group, with multiplicative lift and retraction. For $d=3$ use the identity.

This answers the dense entry question in [Ganz, final question (3)](https://hexagonmath.org/pdf/2612.04214v1#page=79). It gives the requested dimension in [Grochow and Qiao, Question 10.8](https://arxiv.org/pdf/1907.00309#page=51) when $3\mid d$, with relative exponent error $O(1/d)$ as $d$ grows in general. At order four the sides are $O(n^2),O(n),O(n)$, and at order five $O(n^2),O(n^2),O(n)$. See the [lower bound](lower.md) for the fixed-order maximum side.

## A partitioned tensor made from three trees

Take three rooted binary trees with $a,b,c$ leaves on consecutive segments of the input factors. Each tree of size $j>1$ splits into a tree of size $j-1$ and one leaf. Give the roots three different colors $A,B,C$. At any internal node give its children the two remaining colors in a fixed order.

Make one separate block for each node, in the mode of its color, of rank $n^j$ for a node with $j$ leaves below it. Use the ordered product coordinates of those leaves. Place the input in the three root blocks by reshaping. For each internal node $v$ and children $w,z$ insert in their three blocks the constant tensor

$$
\sum_{i,j} e_{(i,j)}^{v}\otimes e_i^w\otimes e_j^z,
$$

in mode order. All these block triples are distinct. Unused entries are zero. This uses the product identification underlying [Ganz, Theorem 7.1](https://hexagonmath.org/pdf/2612.04214v1#page=70), with duals alternating by depth to avoid a second large root block.

If $G_v$ denotes a block transformation, preservation of the displayed tensor is equivalent to

$$
G_v=(G_w\otimes G_z)^{-{\rm t}}.
$$

At a leaf choose the input transformation for even depth and its inverse transpose for odd depth measured from its own root. The root is then the ordered tensor product of the original transformations. Conversely each leaf recovers an input transformation by the same rule and all other transformations are forced. The remaining equation is the input comparison at the three roots. The bijection respects composition since inverse transpose is a group homomorphism.

## Keeping the short modes short

Apply [Theorem 1](partitions.md) with $A$ the first mode. For every internal $A$ node take as each private pair fresh copies of its two child spaces, in colors $B,C$, with the identification by the same product coordinates, permuted if necessary. The action on the dual of this $A$ block is already the product of the child maps. Hence they give a multiplicative choice of the private transformations. For an $A$ leaf use the default pairs of ranks $n,1$. The theorem gives exactly the stated comparison sets.

Each nonroot node has at most $a-1\le c$ leaves below it. In each tree the sum of nonroot ranks is at most

$$
\sum_{j=1}^{a-1} n^j + a n = O(n^c).
$$

Indeed $a\le c+1$ and $(c+1)/2^{c-1}$ is bounded. Each child appears in at most two private copies, with the default leaf markers contributing at most $O(dn)=O(n^c)$ more. Thus the left and right ranks before adding auxiliary vertices are respectively $O(n^b)$ and $O(n^c)$. There are $O(d)$ vertices to mark and $d=O(n^c)$. The graph adds $O(d)$ lines and $O(n^b)$ edge coordinates, giving the three bounds with constants independent of $d$.

The construction works with unequal positive sides using actual products. Each node rank is at most the input volume and the construction is polynomial in the explicit format and volume. The constant-factor volume assertion is for equal sides. At $n=1$ a scalar is already classified up to units in format $1\times1\times1$.

**Counting and search.** Extraction uses the literal leaf blocks with inverse transpose where required. Over $\mathbb F_q$ the comparison count is multiplied by $(q-1)^h$ with $h$ given in Theorem 1. The same statement uses $|R^\times|^h$ over a finite ring. This is an identity between cardinalities. It entails no division of an unknown signed count. Any exact zero-one signed decision predicate for ordinary three-tensors transfers just by substitution. The construction itself uses no counting hypothesis.

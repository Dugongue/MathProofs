# Positive exponents in graph polynomials

Source for both conjectures: MathOverflow 337187. Jan Kynčl poses the
maximum question in his answer, and the original questioner poses the
minimum question in the comments on that answer.
https://mathoverflow.net/a/337289

Let G be a nonempty finite simple graph and P_G the product of one
factor x_i−x_j over each edge {i,j}. Choosing edge orders changes only
the overall sign. For an exponent vector e of a nonzero monomial
coefficient, put rad(e)=|{e_v:e_v>0}|. Work over the integers unless
another coefficient ring is specified.

## Kynčl's maximum conjecture

The maximum of rad(e) equals the degree for every regular G. More
generally, for any graph it is at least the degeneracy and at most the
maximum degree. Both bounds hold over every nonzero commutative ring.

Choose a minimum-degree vertex, delete it, and repeat. List the deleted
vertices in order as v_1,...,v_n, and let d_i denote the current degree
of v_i when it is removed. The last degree is zero. A deletion lowers
every degree that remains by at most one. Since d_i was the minimum at
its stage, d_{i+1}≥d_i−1. If D is the maximum of the d_i, the sequence
after attaining D must pass through every integer between D and zero.

Use the lexicographic variable order x_{v_1}>...>x_{v_n}. The leading
choice in each edge factor is the earlier endpoint, with coefficient 1
or −1. This yields a monomial with exponents (d_i) and coefficient 1
or −1. For completeness, any different set of choices has a first
vertex where an edge's choice changes. The affected edges at that
vertex can only change away from it. A change toward it would have
changed an earlier endpoint as well. Thus the alternative monomial is
strictly lexicographically smaller and cannot cancel the leading one.

The maximum D equals the degeneracy. Each remaining induced graph has
minimum degree d_i, so D is at most the degeneracy. Conversely in any
nonempty induced subgraph H, consider the first vertex of H that is
deleted. All of H is still present at that stage, so the deleted
vertex's degree is at least the minimum degree of H. Taking the
maximum over H shows that D is at least the degeneracy. All monomials
of P_G have exponents at most the maximum degree of G, giving the
upper bound. In the regular case the two bounds coincide.

## The minimum conjecture fails on the eight-vertex Möbius ladder

The proposed formula was min rad(e)=χ(G)−1 on regular simple graphs
outside the original exceptions. Take the graph on 0,...,7 with the
cycle edges and four opposite chords. It is cubic and is neither
complete nor a cycle. It contains the odd cycle 0,1,2,3,4,0, and
(0,1,0,1,2,0,1,2) is a proper 3-coloring.

In an expansion of P_G, encode a term selection by directing each
edge toward the selected endpoint. Its exponents are the indegrees.
Consider exponents zero at 0 and 3 and two at every other vertex.
The two zero vertices must be sources. On the remaining vertices,
the induced graph consists of the 4-cycle 1,2,6,5,1 and two leaves,
4 attached to 5 and 7 attached to 6. Each nonsource must have one
outgoing edge within this induced graph. The leaf edges therefore
point from the leaves toward the 4-cycle. The cycle may be oriented
in either direction, and there are no other choices. Reversing four
edges leaves the polynomial sign unchanged. The exponent vector has
coefficient 2 up to sign, so min rad=1 although χ(G)−1=2.

With the ordinary numerical ordering of vertices, direct enumeration of
the 2^12 edge selections gave two contributions, both +1. The argument
above explicitly accounts for every contributing selection.

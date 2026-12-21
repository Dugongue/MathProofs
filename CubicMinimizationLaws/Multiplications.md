# How many multiplications does one cubic polynomial need?

Count nonscalar multiplications in a division-free arithmetic circuit over a field. Additions, subtractions, constants, arbitrary scalar operations and reuse are free. The output is a formal polynomial, also over finite fields. Denote the minimum by $M$.

**Theorem.** For every finite simple graph $G=(V,E)$ and every field,
$$
 M\left(\sum_{ij\in E} z_{ij}x_i x_j\right)=|E|+\tau(G),
$$
where $\tau$ is the minimum vertex cover size. This concerns one scalar output. No homogeneity, depth, multilinearity, disjointness of subcomputations, or restriction on cancellations is imposed on the circuit.

More generally let $X,Z$ be finite-dimensional variable spaces. Let $F(x,z)=\sum_{i=1}^m z_i q_i(x)$, with $m=\dim Z$ and the quadrics $q_i$ linearly independent. Let $c$ be the least codimension in $X$ of a linear space on which all $q_i$ vanish identically. Then
$$
                                  M(F)\ge m+c .
$$
The lower bound is valid even for computing the cubic part with zero quadratic part and arbitrary terms of higher degree.

## 1. What cancellation leaves

Let a circuit use $s$ multiplications. Normalize the two inputs of every gate to have zero constant term. Indeed multiplying $a+A$ by $b+B$ for scalars $a,b$ requires only $AB$ as new product. Keeping the other terms by free operations gives the normalization successively. Every gate input is then a linear form plus a linear combination of earlier normalized gates. Write $l_i,r_i$ for the two linear parts. The quadratic output of gate $i$ is $l_i r_i$.

Call a gate active if its coefficient $\alpha_i$ in the final linear combination is nonzero. Let $t$ be the active count and $W$ the span of both input linear parts for all active gates. Then
$$
                   \sum_{\text{active }i}\alpha_i l_i r_i=0,
                  \qquad \dim W\le t .
$$
Indeed evaluation of the listed linear parts has totally isotropic image for a split quadratic form in $2t$ coordinates, whose polar pairing is perfect even in characteristic two.

In degree three, only a linear part times an earlier quadratic part can contribute. Thus
$$
                 F=F_0+\sum_{j=1}^{k} L_j u_j v_j,
                 \qquad k\le s-t ,
$$
where $F_0$ is a cubic in $W$, every $L_j$ is nonzero in $W$, and $u_j,v_j$ are the two linear parts of one inactive gate. Terms with the same inactive gate are combined. This identity retains the effect of all higher-degree cancellations that can matter here.

## 2. Recovering a common zero space

Let $K=W^\perp\subset X\oplus Z$ mean the common kernel and put $Z_0=K\cap Z$. Divide the $k$ terms into $A$ where $L_j|_Z\ne0$ and $B$ where it vanishes. For any index set $J$ define
$$
     T_J(w)=(u_j(w),v_j(w))_{j\in J}.
$$
The map $T_{A\cup B}$ is injective on $Z_0$. A vector in its kernel there would leave $F$ invariant under translation, contradicting independence of the $q_i$ unless it is zero.

Write $D=T_A(Z_0)$ and $H=T_A(K)$. We claim
$$
                         \dim D\ge\dim Z_0-|B|.
$$
Indeed on $Z_0$ the quadratic terms in $z$ of $F(w+z)$ vanish for every $w$. By the preceding expansion this says
$$
                   \sum_j L_j(w)u_j(z)v_j(z)=0 .
$$
Use a generic $w$, so all weights are nonzero. On the kernel of $T_A$ in $Z_0$ the $B$ coordinates give an injective totally isotropic image of dimension at most $|B|$. This proves the claim. Throughout, generic weights can be taken over a purely transcendental extension. The dimensions of all spaces defined over the original field are unchanged.

For $w\in K$ and $z\in Z$ the derivative in direction $z$ is
$$
                  \sum_i z_i q_i(x_w)=
                   \sum_{j\in A} L_j(z) u_j(w)v_j(w),
$$
where $x_w$ is the $X$ component. Thus $D$ lies in the radical on $H$ of each quadratic form on the right, and the forms themselves vanish on $D$. Indeed the left hand side does not change on adding any element of $Z_0$ to $w$.

In the $2|A|$ coordinates let $E$ be the subspace with first coordinate zero in each pair. The subspace
$$
                         H'=(H\cap E)+D
$$
annihilates all the quadratic forms simultaneously. Its codimension in $H$ is at most $|A|-\dim D$. To see this, take $z$ generic so all $L_j(z)$ on $A$ are nonzero. For the resulting perfect polar pairing, $H+E$ is orthogonal to $D\cap E$. Hence
$$
 \begin{aligned}
  \dim H-\dim H'
      &=\dim(H+E)-|A|-\dim D+\dim(D\cap E)\\
      &\le |A|-\dim D .
 \end{aligned}
$$
These subspaces use only linear algebra over the original field, so the use of generic weights costs no descent assumption.

Take the preimage of $H'$ in $K$. It contains $Z_0$, and its projection to $X$ is a common zero space of the $q_i$ of dimension at least
$$
 \dim X+m-\dim W-|A|+\dim D-\dim Z_0
       \ \ge\ \dim X+m-t-k\ \ge\ \dim X+m-s .
$$
This proves the lower bound.

## 3. The graph case and hardness

For the distinct edge monomials $q_{ij}=x_i x_j$ a common zero space must kill at least one endpoint variable on each edge because its coordinate ring is a polynomial ring. Conversely a vertex cover suffices, so $c=\tau(G)$. Given a minimum cover, assign each edge to a covering endpoint. Compute the products $z_{ij}x_j$ for edges assigned to $i$, sum them at $i$, and multiply by $x_i$. This gives the matching upper bound.

For the constant gap, use the bounded-occurrence satisfiability theorem in [Feige, Theorem 1](https://thibaut.horel.org/submodularity/papers/feige1998.pdf). Put a triangle on the three occurrences of each clause and join complementary occurrences across clauses. An independent set selects consistent witnesses, so its maximum size equals the maximum number of satisfied clauses. Thus with $n$ clauses and optimum $n-h$, the cover size is $2n+h$. The graph has bounded degree and $O(n)$ edges. The gap $h=0$ versus $h\ge\eta n$ implies NP-hardness of approximating the number of multiplications within a constant factor greater than one, even on squarefree cubics with binary coefficients and bounded occurrence of every variable. On this graph family the threshold problem is NP-complete because a cover is a certificate.

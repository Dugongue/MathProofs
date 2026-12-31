# Affine families of tensor transporters in characteristic two

Here is an application of [the flat algorithm](Flats.md) directly to tensor equations. No complexity-class hypothesis is needed in this chapter. The [noncommutative rank version](BlockRank.md) also removes the choice of a polar combination. We separate finding a large affine family from finding an unrestricted isomorphism.

## 1. Finding a family of changes of basis

Let $T,T'$ be dense order-three tensors over an explicitly presented finite field $K$ of characteristic two. Allow rectangular formats with matching dimensions on the two sides. Give injective affine parametrizations of a joint family
$$
                     x\longmapsto (A(x),B(x),D(x)), \qquad x\in K^n,
$$
where $A,B$ act on the first two spaces and $D$ denotes the inverse change on the third space. Here injectivity is required only for the joint map. Assume every triple belongs to the allowed group, either three general linear groups or three special linear groups. For example, multiply fixed allowed matrices by unitriangular matrices whose strict upper entries are arbitrary affine functions. One may change bases separately in each factor.

The equations in the parameters are
$$
           (A(x)\otimes B(x)\otimes I)T
                   =(I\otimes I\otimes D(x))T'.                      \tag{1}
$$
They have degree at most two and are exactly the transporter equations on this family. Compute the polar of a given linear combination of entries of (1), of rank $2k$.

**Theorem 1.** A deterministic polynomial-time algorithm decides whether (1) holds on an affine $(n-k)$-flat of parameters and constructs one in the affirmative case. A larger affine family inside this chart is impossible. The same holds for families required to include a particular parameter. The flat consists entirely of genuine transporters under $A,B,D^{-1}$.

Apply [Theorem 1 and Section 5 of Flats](Flats.md) over $K$. Since the joint parametrization is affine and injective, dimension in the chart is preserved in the coordinates $(A,B,D)$. This dimension assertion uses the **inverse** third coordinate. Taking inverses need not preserve affine flats.

One deterministic decision consequence applies to both tensor actions. Generate any polynomial list of such charts and polar combinations by a fixed polynomial-time rule. Accept if a search succeeds. This decides the unrestricted comparison on the promise that every isomorphic pair in the input family has a successful chart. No condition is placed on nonisomorphic pairs. The promise can equivalently be stated as the existence, in at least one listed chart for each positive instance, of a transporter flat of codimension half the specified polar rank. It does not require a given isomorphism, point on the flat or flat direction. There is no proof here of such coverage for general tensors.

### Eliminating a slot

For concise third slots let $S,S'$ denote the two slice spaces, with bases the given slices. For general linear comparison one can use only charts of $A,B$ and test
$$
                             (A\otimes B)S\subseteq S'.
$$
Composing the transformed slices with a fixed quotient by $S'$ gives quadratic equations. Invertibility and matching slice dimensions force equality. Expansion of the transformed slices in the second basis recovers the unique coefficient matrix in (1) and its invertibility. Thus the same theorem holds on this smaller parameter space.

For special linear comparison with $A,B$ already special linear, one may prescribe an affine family of coefficient matrices contained in the special linear group. Impose membership by affine equations on the coefficients, which are quadratic functions of the parameters obtained by extending the coordinate functionals of $S'$ to the ambient matrix space. Include the slice containment equations. This forces determinant one without a higher-degree determinant equation. Dropping this condition would only give an invertible third change.

## 2. Quadratic systems really do occur in these families

**Theorem 2.** Any given list of degree-at-most-two equations on $K^n$ can be realized as the parameter equations of special linear transporters of concise square matrix tensors with a one-dimensional third slot, using only unitriangular changes on the first two slots in suitable bases. The realization preserves the solution set in parameter coordinates and permits the original polar combination to be read off by linear functionals.

Write the system as
$$
                          C(x,x)+L(x)=c\quad\text{in }K^m
$$
for a bilinear map $C$, linear map $L$ and constant $c$. Define a unital associative algebra on
$$
                     K1\oplus E\oplus Z,\qquad E=K^n,\ Z=K^m.
$$
The product of two elements of $E$ is their image under $C$ in $Z$. All products within $E\oplus Z$ involving a factor from $Z$ vanish. Associativity follows because triple products there are zero. Let $\lambda$ be the left regular representation, faithful by evaluation on $1$. In an ordered basis respecting the filtration by $Z\subseteq E\oplus Z$, every $\lambda(1+u)$ with $u\in E\oplus Z$ is unitriangular.

Take the input slice to be the identity and the target slice to be $\lambda(1+c)$. Both are invertible. Write $X$ for $x$ in $E$ and use the chart
$$
       A(x)=\lambda(1+X+L(x)),\qquad
       B(x)^t=\lambda(1+X),\qquad D=1.
$$
Transposition reverses triangularity, which is immaterial for determinant one. The chart is injective since the second matrix recovers $X$. In characteristic two,
$$
           A(x) B(x)^t=\lambda(1+L(x)+C(x,x)).
$$
Consequently the matrix equality is exactly the original system. Evaluating the matrix difference on $1$ and taking its $Z$ coordinates recovers each equation by a linear functional. All dimensions and arrays are polynomial in the explicit data. In particular the search at the polar bound for arbitrary binary quadratic systems and the corresponding chart problem reduce to one another.

This last construction concerns **restricted transporters**. Outside the indicated chart the two matrices always have a special linear transporter, for example left multiplication by the target matrix. It would be incorrect to infer a reduction of arbitrary quadratic feasibility to unrestricted tensor isomorphism from this construction.

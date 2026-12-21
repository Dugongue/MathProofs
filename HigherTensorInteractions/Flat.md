# A simultaneous flat for all higher derivatives

For a circuit with $s$ binary nonscalar products and arbitrary affine operations, at any input $x$ there is a linear subspace of directions of codimension at most $s$ on which all outputs become affine around $x$. In particular **all** Taylor terms of orders two and higher vanish there simultaneously.

Process products in topological order. After earlier restrictions both operands are affine on the current plane. Restrict the first to its value at $x$, losing at most one dimension. The product is then affine there. For one output a further restriction of codimension at most one makes it constant. Both conclusions pass to coefficientwise limits by taking fixed-dimensional subspaces, choosing orthonormal bases and passing to a converging subsequence. Each fixed Taylor coefficient after restriction varies continuously for bounded degrees. At fixed $s$ the degree is at most $2^s$.

## Slice-sensitive bound

Suppose a nonzero polynomial $P$ vanishes on the three-tensor border rank at most $r$ locus. Freeze at any point with nonzero value. The resulting constant plane avoids rank at most $r$. The minimum-slice-rank argument of [the slice theorem](../TensorSliceCircuitBounds/README.md) applies directly to **any** such plane. With smallest mode $c$ and $r+1=cu+v$, $0\le v<c$, it yields
$$
 \mu(P)\ge (c-v)\binom{u+1}2+v\binom{u+2}2-1 .
$$
Indeed minimizing the sum of slice ranks on the plane gives ranks $\ell_j$ totaling at least $r+1$. In the blocks $U_j(I+Z_j)V_j$ of rank factorizations of the minimizer, directions in the plane force each $Z_j$ nilpotent by scaling. This costs codimension at least $\sum_j\binom{\ell_j+1}2$ by the nilpotent dimension bound. Balance the ranks. Take the maximum with [the projection estimate](Projection.md) to cover both small and large modes.

If the restriction of $P$ is a nonzero separator of singular matrices from identity on a full $k$-square matrix slice, the same argument gives $\mu(P)\ge k(k+1)/2-1$. For a symmetric slice the bound is $k(k+1)/2-\lfloor k^2/4\rfloor-1$. Indeed the frozen plane through identity consists entirely of invertible matrices so its direction space consists of nilpotents. For symmetric matrices we give the dimension argument next. These bounds apply, respectively, to the [secant and determinant orbit examples](../TensorCertificateCircuits/Exterior.md).

## Symmetric nilpotent spaces over the complex numbers

By a change of basis make the nondegenerate symmetric form antidiagonal. Self-adjoint matrices then have entries paired by $(i,j)\leftrightarrow(j^*,i^*)$ with $i^*=k+1-i$. Conjugate by a diagonal isometry with exponents $w_i$ given by distinct positive powers of ten on the first half, $w_{i^*}=-w_i$, and zero at a middle index. The nonzero differences $w_i-w_j$ are distinct apart from the required pairing, by uniqueness of signed digits of magnitude at most two. The zero weight space has dimension $\lceil k/2\rceil$ and is diagonal.

Echelonize the nilpotent space in weight order and take leading-weight limits as in [the pencil calculation](PencilJets.md). There is no leading diagonal, and at most one weight from each opposite pair can occur. Indeed the weight vectors for opposite weights are transposes up to scalar, with nonzero trace pairing, whereas polarization of the trace of the square makes the space totally isotropic. Thus the dimension is at most $(k(k+1)/2-\lceil k/2\rceil)/2=\lfloor k^2/4\rfloor$. This is the self-adjoint case of the structured Gerstenhaber bound.

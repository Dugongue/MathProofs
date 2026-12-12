# Tensor comparison when an eigenmatrix can move inside a small space

**Research draft.** Fix $k=\mathbb F_q$. For two matrix pencils $T,B:k^n\to M_n(k)$ list the invertible ground-field triples satisfying
$$
                    P T(x)=B(fx)Q .
$$
We impose an additional restriction on the label map $f$. Over a supplied field $E=\mathbb F_{q^d}$ take one matrix $A\in M_n(E)$ and an affine matrix space $\mathcal U\subseteq M_n(E)$ of dimension $m$. Require
$$
                      f A f^{-1}\in\mathcal U.
                      \tag{1}
$$
An individual target matrix need not be specified. Let $h$ be the smallest power of the characteristic at least $32$ as in [the geometric comparison theorem](Geometric.md). The extension degree $d$ is allowed to be polynomial in $n$, including degrees greater than $n$. Supply $\lambda\in E$ and $v\in E^n$ such that
$$
                      Av=\lambda v,\qquad
                      \dim_E\ker(A-\lambda I)=L,
                      \qquad \dim_k\langle v_1,\ldots,v_n\rangle_k\ge h .
                      \tag{2}
$$

**Theorem.** Put $s=m+L$. On the source test of [geometric comparison](Geometric.md) the following deterministic bounds hold, including the test and streaming the entire list without repetitions. We fix polynomial bounds on the field representation and input sizes.

| Bit time | Working space |
| --- | --- |
| $n^{O_q(s)}$ | $n^{O_q(s)}$ |
| $n^{O_q(s^2\log n)}$ | $\operatorname{poly}_q(n)$ |

For uniform $T$ that test passes simultaneously for all the stated choices and all presentations except with probability at most $q^{-4n}$ for large $n$. Both bounds also hold in mean time for total exact algorithms, including the maximum over targets, presentations and admissible constraints of the specified sizes inside the expectation. In particular the comparison takes polynomial mean time and polynomial space when $m,L$ are bounded.

The key issue is that the matrix in (1) might not be determined by its action on $f(v)$. Leaving all its coefficients free could introduce a positive-dimensional solution space in the search equations. We remove the redundant parameters without knowing $f(v)$.

## 1. Information from the pencil

We use the following results from [geometric comparison, §4](Geometric.md) and [the growing dimension proof, §1](../TensorTraceExtensions/Growing.md). At each genuine value $u=f(v)$ the tensor equations supply polynomial equations in the $n$ coordinates of $u$ whose differentials have common kernel zero over $E$. More precisely there are polynomially many charts, each giving polynomially many equations of degree $\operatorname{poly}_q(n)$. In at least one chart all the equations vanish at $u$ and their differentials span the cotangent space. They are bordered minors of a linear system on two matrices using the $h+1$ labels
$$
             v,\ v^q,\ v^{q^2},\ldots,\ v^{q^h}
$$
and the corresponding powers of $u$, taken entrywise. The positive powers have zero derivative. The source tests in those proofs ensure that the component at $u$ itself detects every nonzero differential direction. For each proposed $u$ the ground-field completion of the restricted image proof lists all compatible triples in polynomial time. We check (1) directly on these triples.

The following construction applies whenever $|E|$ exceeds the polynomial size required for the cited charts and the coefficient grids below. Otherwise enumerate the at most $|E|^m$ possible matrices $N$ in $\mathcal U$. Discard any for which $N-\lambda I$ has nullity different from $L$. Enumerate all $|E|^L$ vectors in the remaining kernels as candidate images of $v$. This fits the first time bound and uses polynomial space.

## 2. A chart with no redundant matrix parameters

Write $N=N_0+\sum_{j=1}^m t_j N_j$ for an affine parametrization with independent directions. At a genuine solution let $N_*=fAf^{-1}$ and $u=f(v)$. Then $(N_*-\lambda I)u=0$ and the rank of $N_*-\lambda I$ is $n-L$. Fix row and column sets $R,J$ of size $n-L$ giving a nonsingular submatrix. These choices will be tried by the algorithm.

Choose a subset $I$ of the directions for which $(N_j u)_{j\in I}$ is a basis of the span of all $N_j u$. For every choice of the coefficients outside $I$ there is a unique choice of the coefficients in $I$ making $(N-\lambda I)u=0$. Indeed the right side after moving the fixed terms lies in the indicated span, since this holds for the genuine choice. The resulting coefficients in $I$ are affine functions of the others.

On this affine family the pivot determinant
$$
                 \Delta=\det\big((N-\lambda I)_{R,J}\big)
$$
is a nonzero polynomial of degree at most $n-L$, by its value at $N_*$. Therefore the coefficients outside $I$ can be fixed on a grid of $n+1$ values per coordinate so that an adjusted matrix $\widehat N$ still satisfies $(\widehat N-\lambda I)u=0$ and $\Delta\ne0$. This adjusted matrix is used only to recover the label image. It is allowed to differ from $N_*$ and may have larger rank after subtracting $\lambda I$.

The algorithm tries all $I$, all such grid assignments, and all pivot sets. There are at most
$$
                 2^m(n+1)^m\binom nL^2
                  =n^{O(s)}
$$
choices. Given a choice, keep just the coefficients $t_j$ for $j\in I$ as variables. Add $L$ variables $z$ for the entries of $u$ in the complementary column set $\bar J$. Put $K=N-\lambda I$ and use the rational substitution
$$
           u_{\bar J}=z,\qquad u_J=-K_{R,J}^{-1}K_{R,\bar J}z.
           \tag{3}
$$
The empty pivot has determinant one. Each coordinate is a ratio of polynomials of degree at most $n+1$ with common denominator $\Delta$. Keep the **entire** equation $Ku=0$, including its rows outside the pivot, as well as the pencil equations of §1. Substitute (3) and clear denominators. The resulting equations have degree $\operatorname{poly}_q(n)$ and can be evaluated in polynomial time, including at $\Delta=0$ by the polynomial formulas with adjugates. For example, a degree-$D$ equation in $u$ becomes its degree-$D$ homogenization evaluated at the numerators and $\Delta$. For a minor one can homogenize each matrix entry to the same degree first and take the determinant.

For the choice proved to exist at the genuine $u$, evaluate at the coefficients of $\widehat N$ and at the true $z$. A variation killing all differentials kills $\dot u$ by §1, since clearing denominators at a zero with $\Delta\ne0$ merely scales each differential by a nonzero number. Thus $\dot z=0$. Differentiating $Ku=0$ now yields
$$
                         \sum_{j\in I}\dot t_j N_j u=0.
$$
Independence forces $\dot t_j=0$ for every $j\in I$. Hence these equations have full differential rank in at most $s$ variables.

## 3. Simple roots, verification and completion

Try every square subsystem with as many equations as variables. The number of choices is $n^{O_q(s)}$. At least one subsystem has the indicated point as a simple zero. Apply [the simple-root construction and its polynomial-space implementation, §§2–5](../TensorTraceExtensions/Growing.md) with the variable count at most $s$ and the polynomial degree bound just given. Its coefficient access by interpolation uses the homogeneous evaluations described above. If $s>n$ one can instead apply the same cited algorithm with unrestricted image $u\in E^n$ and then filter by (1), so the variable count can always be kept at most $n$.

Discard candidates with $\Delta=0$, evaluate (3) on the others, and run the ground completion and verification of §1. For each image only the first occurrence is needed. Regenerating the earlier candidates to test for repeats at most squares either time bound. An invertible ground triple determines exactly one image of $v$. Completeness follows because at every genuine image a chart and a simple root were proved to exist. The auxiliary adjusted matrix does not enter the final check of (1).

On source decline use [the total completion of the geometric comparison proof, §4](Geometric.md), filtering by (1). This uses the same source test, with the simultaneous exceptional probability and unconditional final-stage mean bound from that proof. It proves the stated total mean claims. $\square$

## 4. Eigenmatrices of an intrinsic operator

Suppose a source linear operator $\Theta$ on the space of label matrices and a target operator $\Theta'$ obey
$$
    \Theta'(f C f^{-1})=c\, f\Theta(C)f^{-1}
                      \qquad(C\in M_n(k))
$$
for every transporter, with $c$ in a fixed finite list of possible nonzero ground scalars. For an eigenmatrix $\Theta(A)=\mu A$ over $E$, one may use
$$
                   \mathcal U=\ker(\Theta'-c\mu I)
$$
and try all $c$, taking $m=\dim_E\ker(\Theta-\mu I)$. Mismatched dimensions rule out that choice. This is an application to ordinary tensor comparison when (2) holds and the eigenmatrix is available. The operator $\Phi^*\Phi$ in [partial contractions, §4](../TensorTraceExtensions/Orthogonal.md) has the stated transport law on a direct mode. On its dual label space one transports the transposed matrices, which gives the same law after conjugating the operator by transposition. The cost of constructing the operators is additional, $2^n\operatorname{poly}_q(n)$ for the gradient construction in characteristic two.

For a ground matrix $A$ and eigenvalue $\lambda$ of degree $d\ge h$, take $E=k(\lambda)$. Every nonzero eigenvector over $E$ satisfies (2) because its conjugates for the $d$ distinct eigenvalues are independent. If the degree is $d'<h$ but $d'L\ge h$, take $e=\lceil h/d'\rceil$ eigenvectors independent over $k(\lambda)$ and use coefficients forming a basis of $E=\mathbb F_{q^{ed'}}$ over $k(\lambda)$. The resulting vector and its conjugates under $q^{d'}$-Frobenius are independent by the Moore determinant. Their $d'$ conjugate blocks belong to distinct eigenspaces, giving the required coordinate rank. Here $ed'\le d'L\le n$.

For a matrix $A$ over an intermediate extension $E_0$, one may take an eigenvalue in a further extension $E$ of degree at most $n$ over $E_0$. If $[E_0(\lambda):E_0]\ge h$, the conjugates of any corresponding eigenvector under the $|E_0|$-power map already give at least $h$ independent vectors, which suffices for (2). More generally one checks the coordinate rank directly. Enlarging the field preserves this rank. A nonscalar operator on the matrix space alone gives no bound on the dimensions $m,L$ or on the existence of the required eigenvector.

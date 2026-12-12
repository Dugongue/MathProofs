# Tensor comparison at labels over arbitrary extension fields

**Research draft.** Fix $k=\mathbb F_q$ of characteristic $p$. Put $h$ equal to the smallest power of $p$ at least $32$, let $\bar k$ be an algebraic closure, and write $F$ for entrywise $q$-power. The coordinate rank of $v\in\bar k^n$ is the dimension of the $k$-span of its entries.

**Geometric theorem.** For a uniform pencil $T:k^n\to M_n(k)$ set $K=\lfloor n/40\rfloor$. Except with probability $q^{-\Omega_q(n^2)}$, simultaneously over $\bar k$ and in all ground-field presentations,

1. every nonzero $x\in\bar k^n$ has $\operatorname{rank} T(x)>2K$,
2. for every $v\in\bar k^n$ of coordinate rank at least $h$, any two matrices $R,S$ over $\bar k$ satisfying
$$
               R T(F^i v)=T(F^i v) S,\qquad 1\le i\le h,
$$
have $\operatorname{rank}(R-\lambda I),\operatorname{rank}(S-\lambda I)\le K$ for some common $\lambda\in\bar k$.

**Comparison theorem.** Supply a finite extension $E/k$ of polynomial degree in explicit coordinates, a label $v\in E^n$ of coordinate rank at least $h$, and a target affine $E$-space $U\subseteq E^n$ of dimension at most $L$, where $1\le L\le n$. For ground pencils $T,B$ list all invertible ground triples with
$$
                   P T(x)=B(fx)Q,\qquad f(v)\in U.
$$
A deterministic polynomial-time source test suffices for exact comparison on acceptance, with the following bounds.

| Bit time | Working space |
| --- | --- |
| $n^{O_q(L)}$ | $n^{O_q(L)}$ |
| $n^{O_q(L^2\log n)}$ | $\operatorname{poly}_q(n)$ |

The input size limits are fixed polynomial bounds. The source passes simultaneously for all these data and presentations outside an event of probability at most $q^{-4n}$ for large $n$. Including a fallback exact on every input, the two bounds hold in mean time with the maximum over presentations, admissible data and targets inside the expectation. The geometric theorem allows the coordinates to span only a small part of $E$ over $k$. The field degree may exceed $n$.

Sections 5 and 6 give a stronger geometric estimate for arbitrary independent labels. It provides a joint comparison test for $h$ ordered labels even when every one individually has coordinate rank one.

## 1. Counting geometric witnesses over a fixed finite ground field

Consider $N$ ground entries $t$ and two blocks of geometric parameters $z,v$ of lengths $u,n$. Suppose $m$ equations are linear in $t$, of total degree at most two in $z$ and degree at most $q^h$ in $v$. On a Zariski open subset of the parameters suppose the $m$ linear equations are independent in $t$. Set $c=m-u-n>0$. We claim that for uniform $t\in k^N$ the probability of any solution in this open subset is at most
$$
             (1+3/h)^m h^{u+n}q^{hn-c}.
             \tag{1}
$$
The open subset may be specified by arbitrarily many nonvanishing tests. No cost for their degrees is needed.

Use degree over the algebraic closure, summed over irreducible components of all dimensions. We use the [affine Bézout inequality as stated by Krick, Pardo and Sombra, §1.2.1](https://mate.dm.uba.ar/~krick/KrPaSo01.pdf#page=13). For an algebraic set $V$ with irreducible components $C$ and a positive integer $b$, put
$$
                  \mathcal P_b(V)=\sum_C(\deg C)b^{\dim C}.
$$
Intersecting with an equation of degree at most $b$ cannot increase this quantity. A contained component is unchanged. On each other component the dimension drops by at least one and the sum of degrees increases by a factor at most $b$. The empty intersection contributes zero. This argument tolerates repetitions or components becoming contained in others.

Put $w=q^h$ and $a=hw$. Over $\bar k$ replace the coordinates individually by
$$
                      t_i=y_i^a-y_i,\qquad z_j=b_j^w-b_j,
$$
leaving $v$ unchanged. Every value of each polynomial has exactly its degree many distinct preimages because $a,w$ are powers of $p$ and the derivatives are $-1$. These substitutions define a finite map, since every new coordinate satisfies a monic equation over the old coordinates. The new equations have degree at most $(h+3)w$.

Take the union $V$ of those irreducible components of the lifted zero set that meet the open parameter condition. Its degree is at most $((h+3)w)^m$ by successive Bézout bounds. Its dimension is at most $N-c$. Indeed before lifting, on the open set one can solve for $m$ of the $t$ coordinates on each nonzero pivot chart. The remaining coordinates and parameters number $N-m+u+n$. The lifts are algebraic over these values, so the transcendence degree cannot increase. The open part of each retained component is dense in that component.

Now impose $t_i^q-t_i=0$ for every $i$ in lifted coordinates. These are equations of degree $qa$, so the remaining set has $\mathcal P_{qa}$ at most
$$
                        ((h+3)w)^m(qa)^{N-c}.
$$
It is a disjoint union of fibers at finitely many $y$, and the quantity adds over those fibers. Each successful $t\in k^N$ has $a^N$ choices of $y$. At each such $y$ take one witnessing pair of old parameters $(z,v)$ in the open set. Within this fiber impose the equations fixing $v$ to its chosen value and $b_j^w-b_j$ to the chosen $z_j$. All have degree at most $qa$. The resulting set consists of $w^u$ points, all retained because they meet the open condition. Thus the fiber contributed at least $w^u$ before this further intersection. The number of successful $t$ is bounded by
$$
                 \frac{((h+3)w)^m(qa)^{N-c}}{a^N w^u}.
$$
Divide by $q^N$ and substitute $a=hw$ and $m-c-u=n$ to obtain (1). This includes positive-dimensional witness sets.

## 2. Two geometric exclusions

We use (1) with $N=n^3$. First suppose some nonzero $x$ gives rank at most $2K$. Then there is an $(n-2K)$-space contained in the kernel of $T(x)$. Choose a graph chart for this space, fixing an identity row submatrix in its basis. There are at most $2^n$ charts. Its entries use
$$
                 u=2K(n-2K)
$$
parameters. The other parameters are the $n$ entries of $x$, with open condition $x\ne0$. The equation that $T(x)$ kills this basis gives $m=n(n-2K)$ independent linear tests on the tensor. Indeed $T(x)$ ranges over all matrices as the geometric tensor entries vary, and the basis columns are independent. Here $u/m\le1/20$.

For the other exclusion take $K<s<n-K$, put $d=s(n-s)$, and ask whether there exist geometric $s$-spaces $A,B$ and a label $v$ of coordinate rank at least $h$ with
$$
                         T(F^i v)A\subseteq B,\qquad 1\le i\le h .
                         \tag{2}
$$
The rank condition means that the $h$ vectors $F^i v$ are independent, hence it is open. This equivalence follows by the Moore determinant, or by observing that a nonzero linearized polynomial with powers $1,q,\ldots,q^{h-1}$ cannot vanish on a space of size $q^h$. Frobenius is bijective on $\bar k$.

Choose graph charts for $A$ and the annihilator of $B$, at most $4^n$ choices. Their entries use $u=2d$ parameters and the $n$ remaining parameters are $v$. Multiplication on the left by an annihilator basis and on the right by a basis of $A$ gives $m=hd$ independent equations in the tensor entries. Independence holds because the $h$ labels are independent and the two bases have full rank. Each equation has degree at most two in the graph parameters and at most $q^h$ in $v$.

In both applications $m=\Omega_q(n^2)$ and $u/m\le1/16$. Since $h\le32p\le32q$, we have $\log_q h\le6$, and $\log_q(1+3/h)<0.14$. The base-$q$ logarithm of (1) is at most
$$
                 -0.86m+7u+O_q(n)=-\Omega_q(n^2).
$$
Summing over the charts and dimensions preserves this bound. Both exclusions are invariant under all three ground changes of basis, as the label changes commute with Frobenius.

## 3. From the exclusions to a scalar

For a fixed $v$, put $M_i=T(F^iv)$. A pair $R M_i=M_i S$ has both ranks at most $K$ or both at least $n-K$. Indeed if $\operatorname{rank}S\ge\operatorname{rank}R$, the images give (2) for any intermediate $s$ by restricting the input image and enlarging the output image. In the other ordering use kernels, since $M_i\ker S\subseteq\ker R$. The same dichotomy holds for $(g(R),g(S))$ for every polynomial $g$.

Factor the characteristic polynomial of $R$ over $\bar k$. Multiply its linear factors successively, starting at the identity and ending at zero upon evaluation at $R$. At some step the rank drops from at least $n-K$ to at most $K$. If the factor at that step is $z-\lambda$, then the kernel of $R-\lambda I$ has dimension at least $n-2K$. Thus $R-\lambda I$ has rank at most $2K<n-K$, and the dichotomy forces both residual ranks to be at most $K$. This proves the geometric theorem. $\square$

## 4. The comparison algorithm

Write $v$ in any $k$-basis of $E$ and take $D\subseteq k^n$ spanned by the resulting ground vectors. Its dimension is the coordinate rank of $v$, so is at least $h$. A specified value $u=f(v)$ determines the entire restriction $f|_D$ on a ground solution by expansion in the same basis. Inconsistent linear relations reject the candidate. Use the [ground completion tests and algorithm, §1](../TensorFieldActions/Factor.md) for this $D$. Their proof needs only $\dim D\ge20$.

For the differential test use the matrix $\mathcal M_{T,B}(u)$ of the linear map in $P,Q$ with components
$$
                    P T(F^i v)-B(F^i u)Q,\qquad 0\le i\le h.
$$
Test by linear algebra over $E$ that
$$
      (-T(\Delta),0,\ldots,0)\in\operatorname{im}\mathcal M_{T,T}(v)
                              \quad\Longrightarrow\quad \Delta=0 .
$$
The geometric theorem guarantees this test. A pair giving such an output intertwines the last $h$ slices. Subtracting the common scalar pair shows that the first output has rank at most $2K$, impossible for nonzero $\Delta$.

At a genuine $u=f(v)$ the matrix has the same rank as $\mathcal M_{T,T}(v)$ by the invertible changes using a solution pair. The derivative at that pair in direction $\Delta$ has only the first component nonzero, since $F^i$ has vanishing derivative for $i>0$. After undoing the changes that component is $-T(f^{-1}\Delta)$. The differential test therefore ensures full cotangent span of the next-order minors, exactly as in [the rank test for restricted images, §2](../TensorFieldActions/Factor.md). The degree bound in the entries is now $q^h$, a constant for the fixed field.

Apply the [charts, simple-zero enumeration and space bounds for growing images, §§1–6](../TensorTraceExtensions/Growing.md) with this degree bound and these $h+1$ blocks. The charts use polynomially many bordered minors of polynomial degree, and the simple-zero argument only needs the stated differential condition. The arithmetic and root routines there use polynomial field representation size. In particular the coordinate-prefix search for roots uses the prime-field dimension of $E$, still polynomial in $n$. The small-field fallback enumerates the affine space when $|E|$ is below a fixed polynomial threshold. The ground completion already described verifies every candidate. These steps give the two asserted complexities.

By [the exceptional-cost analysis, §3](../TensorFieldActions/Factor.md), the failures of the ground tests have probability at most $q^{-15n+O_q(\log n)}+q^{-\Omega_q(n^2)}$. Together with the geometric exclusions this fits $q^{-4n}$ for large $n$. On decline use the same total completion and filter the output by the supplied constraint. Its first scan costs $q^{n+o(n)}$ on the exceptional event, and the remaining endomorphism stage has negligible unconditional mean. This proves the stated mean bounds. $\square$

## 5. Arbitrary geometric tuples

**Tuple theorem.** With failure probability $q^{-\Omega_q(n^2)}$, for every independent ordered list $v_1,\ldots,v_h\in\bar k^n$ and every pair $R,S$ of matrices over $\bar k$ satisfying
$$
                       R T(v_j)=T(v_j)S,\qquad 1\le j\le h,
$$
both matrices differ from a common scalar matrix by rank at most $K$. This assertion and the first conclusion of the geometric theorem hold on one simultaneous event.

In §1 replace the parameter block of length $n$ by one of length $b$, with $c=m-u-b$. The proof is unchanged and gives the bound
$$
                         (1+3/h)^m h^{u+b}q^{hb-c}.
$$
In (2) of §2 replace the $h$ conjugate labels by the arbitrary tuple. Now $b=hn$ and the open condition is independence of its columns. The equations on the parameters in this block are merely linear. All $m=hs(n-s)$ equations on $T$ are still independent. As $h$ depends only on $q$, replacing $n$ by $hn$ in that block changes the logarithmic estimate by $O_q(n)$. Thus there is no intermediate pair of spaces as in (2) even for an arbitrary independent tuple, except with the asserted failure probability. Apply §3 to this tuple to conclude. $\square$

## 6. Comparison on a tuple of images

Supply $h$ independent vectors $v_1,\ldots,v_h$ over the explicit polynomial-degree field extension $E/k$, and an affine $E$-space of possible image tuples in $(E^n)^h$ of dimension at most $L$, where $1\le L\le hn$. Require the same ground-field isomorphism equations and that the tuple $(f(v_1),\ldots,f(v_h))$ belong to this space.

**Tuple comparison theorem.** The two time and space bounds of the comparison theorem, including source acceptance and the total mean assertion, hold for this problem. In the full ambient space of $hn$ image coordinates there is a system of polynomially many charts, each with polynomially many equations of polynomial degree, such that every genuine image tuple is a zero with full differential rank on at least one chart. This last statement applies on source acceptance when $E$ is large enough for the polynomial chart grids.

For the completion take $D$ spanned over $k$ by all the ground vectors obtained by expanding the $v_j$ in a basis of $E$ over $k$. Since the $v_j$ lie in the scalar extension of $D$ and are independent, $\dim_k D\ge h$. A specified tuple $u_1,\ldots,u_h$ determines $f|_D$ on any ground solution. These are exactly the hypotheses needed for the ground completion in §4.

Use a linear map $\mathcal N_{T,B}(\mathbf u)$ on pairs $(P,Q)$, with $2h$ output matrices in two groups
$$
       \big(P T(v_j)-B(u_j)Q\big)_{j=1}^h,
       \qquad
       \big(P T(Fv_j)-B(Fu_j)Q\big)_{j=1}^h .
$$
In the source test put $\mathbf v=(v_j)_j$ and require
$$
     \big((-T(\Delta_j))_{j=1}^h,(0)_{j=1}^h\big)
             \in\operatorname{im}\mathcal N_{T,T}(\mathbf v)
                    \quad\Longrightarrow\quad \Delta_1=\cdots=\Delta_h=0.
                    \tag{3}
$$
The tuple theorem applies to $(Fv_j)_j$ since these labels are independent. Subtracting the resulting common scalar pair from any preimage leaves all first-group outputs of rank at most $2K$. The geometric minimum rank gives (3). This implication is tested by linear algebra on the given source. It is unnecessary to check the entire geometric event.

At a genuine tuple $\mathbf u=(f(v_j))_j$ with solution pair $P_0,Q_0$, the matrix of $\mathcal N_{T,B}(\mathbf u)$ has the known rank of $\mathcal N_{T,T}(\mathbf v)$. Indeed substitute $(P,Q)=(P_0R,Q_0S)$ and multiply all output matrices on the left by $P_0^{-1}$. The ground map $f$ commutes with $F$. In these coordinates, applying the derivative in direction $(\Delta_j)_j$ to the solution pair gives
$$
              \big((-T(f^{-1}\Delta_j))_{j=1}^h,(0)_{j=1}^h\big).
$$
Its second group vanishes because the derivative of $q$-power is zero. By (3) every nonzero variation therefore sends a kernel vector outside the image. This proves full differential rank for the next-order minors. In adapted bases for the linear system those differentials read the whole block from kernel to cokernel, multiplied by the determinant of the pivot. The [bordered-minor charts, §6](../TensorFieldActions/Repeated.md) give the asserted polynomial lists. The polynomial degrees in the system matrix are at most $q$.

On an affine space of tuple images the injective parameter differential preserves this property. Apply the same simple-root and completion argument as in §4, enumerating the space directly if the field is too small. Increasing the parameter bound from $n$ to $hn$ only changes constants in the polynomial degree and bit length estimates since $h$ is fixed. All exceptions and mean charges are uniform by §5 and the ground tests. $\square$

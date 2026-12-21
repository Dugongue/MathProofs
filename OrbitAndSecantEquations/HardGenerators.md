# Exponentially many independent equations of high circuit complexity

All varieties and circuits in this note are over $\mathbb C$. We combine the large spaces of minimal generators with the permanent extraction. A count of generators alone would say nothing about the complexity of any one member.

**Theorem.** Use the following parameter $s$ and exponent $a$.

| Variety | $s$ | $a$ |
|---|---|---|
| Determinant orbit closure and the corresponding border determinantal locus on polynomials of degree at most four in $2s+1$ variables | matrix size | $5$ |
| Matrix multiplication orbit closure and full matrix algebra law closure | matrix size | $5$ |
| Any fixed simple graph with a cycle at critical physical dimensions | common bond dimension | $5$ |
| Border rank or border cactus rank at most $s$ in format $s\times s\times s$ | rank threshold | $5/2$ |

For every sufficiently large $s$ there is a point of the variety at which **every** polynomial generating family for the local defining ideal contains at least
$$
                     \exp(\Omega(s^a))
$$
linearly independent members, each of border arithmetic circuit size at least
$$
               \exp\left(\Omega\left(\frac{\log^2 s}{(\log\log s)^2}\right)\right).
$$
Each such member also has degree at least $\exp(\Omega(s^2))$ in the first three rows or $\exp(\Omega(\sqrt{s}))$ in the last. The circuit bound uses OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1, as specified in [the transfer argument](Transfer.md). The parameter in the determinant row is the matrix size, even for the orbit in the full coefficient space.

## 1. Detecting an entire quotient

Let $Z$ be an $n\times n$ matrix of variables and use the distinct homogeneous polynomials
$$
         G_b(Z)=(-1)^{n-|b|}\prod_{i=1}^n \sum_{j=1}^n Z_{ij}b_j,
                          \qquad b\in\{0,1\}^n.
$$
They are distinguished by their monomials supported in one column, and sum to the permanent by inclusion-exclusion. Let $\beta$ range over $B$ distinct scalars. Put $D=B2^n$. Use vectors $T,X,Y$ of length $M$. We need an affine-linear map $\Phi(T,X,Y,Z)$ satisfying two properties.

1. Every graph $T=\beta X+G_b(Z)Y$ maps into the variety.
2. At the origin the completed pullback ideal contains all products obtained by choosing, independently for every pair $(\beta,b)$, a coordinate of $T-\beta X-G_b(Z)Y$.

All maps below have polynomially many nonconstant or nonzero entries and polynomial evaluation cost in $s$, and $n$ grows at least as a positive power of $s$.

For any equation $F$, restrict to $T=t v$, $X=xv$, $Y=yv$ for a constant vector $v$. The restriction is divisible by
$$
                    \prod_{\beta,b}(t-\beta x-yG_b(Z)),
$$
since these are distinct monic linear factors in $t$. Hence on $X=Y=Z=0$ all pulled-back equations vanish to order at least $D$ in $T$, by varying $v$. Their initial degree-$D$ terms span the full space of forms of degree $D$ by property 2. This holds for any local generating family because multipliers act by their constants on that quotient.

Whenever this degree-$D$ term is nonzero take $v$ where it is nonzero. The quotient after division by the product then has nonzero constant term. Give $t,x$ weight $n+1$ and $y,Z$ weight one. The weighted limit in [the transfer proof](Transfer.md) recovers the product at polynomial overhead. Set $x=0,y=1,t=1$ and replace $Z$ by $\rho Z$. Subtract the result from one, divide by $B\rho^n$ and pass to the limit. This recovers the permanent. It follows that **every** equation mapping nontrivially to the quotient has the stated lower bound. Thus even the span of all equations of smaller circuit size misses at least $\binom{D+M-1}{M-1}$ independent directions. In particular if these equations are adjoined to any other family to generate locally, the other family must supply at least that many members.

## 2. Determinants

In [the determinant generator construction](DetGenerators.md) use the same parameter $k$, hence $B=\exp(\Omega(k^2))$ distinct $\beta$ from the Schubert intersection, and $M=k^3$. Add disjoint scalar wires from [the arithmetic section](DetSections.md) computing $G_b$ using $O(n^2)$ operations including Boolean sign factors $\prod_j(2b_j-1)$. Take $n=\lfloor\sqrt k\rfloor$. Do not impose the scalar output test. Keep the output line $[o_0:o_1]=[1:G_b(Z)]$.

Replace the graph label called $B$ in that construction by a space of triples $(u,v,w)$ of $k$-vectors, prescribing first-color dimension $k$, vertical second-color space $u=0$, and the corresponding dual label. Keep the test for $v=\beta u$. With the output line and a full first-color label impose the analogous vector equation
$$
                              o_0 w=o_1 u .
$$

The last trilinear test now uses $T_{ijl}u_i-X_{ijl}v_i-Y_{ijl}w_i$ in place of the old coefficient in the same sum. The unused side of these tests vanishes by the full first-color labels. The total size is $O(k)$. Before the last test the choices are exactly the pairs $(\beta,b)$ up to swap, with zero tangent kernel at fixed parameters. Indeed the two original systems are independent before the graph tests, and those tests determine the new graph uniquely also to first order. Complementarity holds. This gives property 1. The implicit solutions in the proof of the generator construction agree on the parameter space with these explicit branches. In coordinates $u$ on their graphs the omitted trilinear coefficients give all entries of the required residual. If the basis in the implicit charts is different, apply the invertible holomorphic change of basis along the section, extending its entries to the ambient space using linear parameter readout. Multiplying one residual for each oriented choice as in that proof gives property 2.

## 3. Matrix multiplication and networks

Use $r=4k+1$ and the same $B,M$ estimates as in [the matrix generator construction](MatrixGenerators.md). Keep the column $Q$ encoding the scalar ratio $\beta$. Introduce a separate circuit for $G_b(Z)$ as in [the projective construction](MatrixProducts.md), with the same $n$ as above, sharing the identity anchors. Use the primary output column wire with normalized coordinates $(1,G_b(Z))$. Since the circuit has bounded types, its ordinary slots can all be placed in positions $3k+1,\ldots,r-1$ for large $k$. All unused positions for a node may be forced zero with **one** test. Use the positive slot followed by the list of unused positions against the prescribed positive vector followed by zeros. This keeps the size linear.

For the output column wire with coordinates $(o_0,o_1)$ reserve three more rows in positions $1,3,r$ equal respectively to
$$
                    -o_1 e_1^{\mathsf T},\quad
                     o_0 e_1^{\mathsf T},\quad
                     o_0 e_2^{\mathsf T}
$$
by the signed copy tests. This does not affect any circuit edge since its row node is zero at these slots. Replace the matrix $H$ of the generator construction by
$$
          H=\sum_{i=1}^k e_i(a e_{3i-2}+b' e_{3i-1}+c e_{3i})^{\mathsf T}
                         +a e_{k+1}e_r^{\mathsf T}.
$$
Use three projection tests grouping equal coefficients as in that construction. Give its products with $Q$ and the output wire the common projective target $E_{k+1,2}$. The resulting equations give $b'=\beta a$ and $c o_0=a o_1$, hence $a\ne0$. The products have nonzero distinguished entry. Use the $k$ array columns as before with rows in triples holding $T,-X,-Y$, and the same last unit pivot. The final residuals are exactly the required ones with $a=1$.

The linear slot tests allowing zero products are handled by the perturbations in the projective construction. Perturb the circuit coordinates and the three coefficients of $H$ to avoid zeros, maintaining all signed copies exactly. The distinguished entries in the two linking products and the final array tests have nonzero limits. Thus the forward construction still applies. Before those final array tests the fiber is reduced and indexed by $(\beta,b)$, since the additional constraints determine $H$ by linear equations with invertible pivots. The implicit solution argument of the generator construction gives property 2. For graphs apply [the induced cycle retraction](GraphEquations.md) to this very family.

## 4. Segre secants

Use $k$ independent auxiliary bits and the subset sum $z$ in [the Segre generator construction](SegreGenerators.md), giving $B=2^k$ distinct $\beta$. Keep the array side $k^2$, hence $M=k^4$. Adjoin the branching program for $G_b(Z)$ on separate bits with $n=\lfloor\sqrt k\rfloor$ and output coordinate $o$ as in [the finite section proof](SecProduct.md), omitting the output check. Share the unit coordinate $u$. Use the matrix check
$$
                          A_{uu}T-A_{uz}X-A_{uo}Y .
$$
There are $O(k)$ projective coordinates and scalar checks. Only two non-anchor basis elements require unbounded column support, of size $k^2+O(1)$. Use lift parameter $k+O(1)$ for those and a sufficiently large fixed constant for all others. The total side cost remains $O(k^2)$ including isolated slices. The finite relative witness section has exactly the disjoint components indexed by $(\beta,b)$ with equations $T-\beta X-G_b(Z)Y=0$, by the same chart elimination. The rank-one basis argument gives property 1, and the block Fitting presentation gives property 2.

In each case choose $k$ as large as a sufficiently small constant times $s$ in the first three rows or $\sqrt{s}$ in the last, respecting divisibility and padding as in the respective constructions. Finally
$$
     \log\binom{D+M-1}{M-1}\ \ge\ (M-1)(\log D-\log(M-1))
$$
gives the asserted exponents.

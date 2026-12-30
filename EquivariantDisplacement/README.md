# Displacement rank of equivariant tensor flattenings

Let $V=A_1\otimes A_2\otimes A_3$ with $A_i=\mathbb C^n$ and $G=\prod_i\mathrm{SL}(A_i)$. An admissible pencil is a $G$-equivariant linear map
$$
 F:V\longrightarrow\operatorname{Hom}(U,W),\qquad
 0<M=\dim U=\dim W,
$$
where $U,W$ are finite-dimensional rational $G$-modules and $\det F$ is a nonzero polynomial. All displacement operators and choices of bases below are independent of $T\in V$. The maximum rank over $T$ equals the Zariski-generic rank by the minor criterion.

## Results

For odd $n\ge3$, as $n$ tends to infinity,
$$
 \boxed{r_{\mathrm{GT}}(n)=2^{\Theta(n)}},
 \qquad
 \boxed{r_{\mathrm{free}}^{\mathrm{irr}}(n)=2^{\Theta(n)}} .
$$

* For $r_{\mathrm{GT}}$, take irreducible $U,W$ in tensor-product Gelfand–Tsetlin bases, ordered lexicographically by the three patterns, each read from top to bottom and left to right in increasing lexicographic order. Minimize the maximum rank of $F(T)-Z_M F(T) Z_M^{\mathsf t}$, where $Z_M$ sends each basis vector to the next and the last to zero.
* For $r_{\mathrm{free}}^{\mathrm{irr}}$, keep irreducibility and minimize over all invertible Sylvester or Stein displacement operators. This includes arbitrary changes of bases since they are absorbed by conjugating the two operators separately.
* For $r_{\mathrm{free}}$, also allow arbitrary reducible representations with multiplicities. The results here give
$$
 2\le r_{\mathrm{free}}(n)\le r_{\mathrm{free}}^{\mathrm{irr}}(n)
 \le r_{\mathrm{GT}}(n)\le n\binom{n}{(n-1)/2}.
$$
The asymptotic growth of $r_{\mathrm{free}}$ remains unresolved here. In particular the proofs do not rule out a polynomial bound in this last setting.

## Proofs of the lower bounds

1. [Exponential matrix size](Size.md) proves $M\ge2^{\lfloor n/(6\cdot256\cdot64^2)\rfloor}$ for every admissible pencil. The proof constructs a common kernel of pair contractions in any prescribed triple of sufficiently small Young diagrams.
2. [Irreducible displacement](Irreducible.md) gives the lower bound $\sqrt M/(36\cdot16^4\pi^2n^{10})$ for $n\ge9$ for every invertible displacement when $U,W$ are irreducible. The proof uses the graph of one operator, partial transposition of a Pieri projection and unitary averaging. It also proves a bound for a pencil containing an admissible irreducible direct summand, even if the displacement mixes the blocks.
3. [Ordered bases](Ordered.md) gives the independent lower bound $M^{1-1/(n-1)}/(6n^4)$ for the specified shift. This proof allows reducible modules when the bases are listed consecutively by irreducible summand. It uses only the order of the bottom $\mathrm{SL}_2$ strings.
4. [Rectangular summands and the general lower bound](Blocks.md) treats a further class of restrictions and excludes displacement rank one for every admissible pencil.

The first two estimates combine to give $2^{\Omega(n)}$ for the irreducible minimum even with freely chosen operators. The third gives this growth for the ordered shift in its larger class. The distinction in the reducible case is that the individual irreducible blocks of an equivariant pencil can share source and target summands. A decomposition of the two modules alone does not supply an independent block of the pencil.

## The upper bound

Let $n=2p+1$. The central Koszul pencil
$$
 \bigwedge^p A_1\otimes A_2^*
 \longrightarrow
 \bigwedge^{p+1} A_1\otimes A_3
$$
takes $\omega\otimes\beta$ to $(a\wedge\omega)\otimes\beta(b)c$ on $T=a\otimes b\otimes c$ and extends linearly. This map is equivariant and both modules are irreducible of dimension $n\binom np$. Benjamin Lovitz proves invertibility at an explicit tensor in [*Explicit tensors beyond the linear flattening barrier*, Theorem 5.2](https://arxiv.org/pdf/2610.08504#page=15). Rank is at most the matrix size, giving the upper bound in every class. Only this nonvanishing assertion is needed from that result.

## Change of operators

For $X:U\to W$ the Sylvester operator is $X\mapsto AX-XB$ and the Stein operator is $X\mapsto X-AXB$, where $A$ acts on $W$ and $B$ on $U$. Triangularizing on each side gives the respective invertibility conditions
$$
 \operatorname{spec}(A)\cap\operatorname{spec}(B)=\varnothing,
 \qquad
 1\notin\operatorname{spec}(A)\operatorname{spec}(B).
$$
The fixed shift is allowed since both shifts are nilpotent. For a scalar $c$ avoiding the finitely many singular choices,
$$
 X-AXB=(A-cI)\big((A-cI)^{-1}X-XB(I-cB)^{-1}\big)(I-cB),
$$
$$
 AX-XB=-\big(X-(A-cI)X(B-cI)^{-1}\big)(B-cI).
$$
Each identity changes one displacement into the other followed by invertible multiplications. These preserve the rank for every $X$ and preserve invertibility as a map on the whole matrix space. The two minima agree for every fixed pencil.

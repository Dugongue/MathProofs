# Lifting and counting isomorphisms of modular tensors

A form on submodules need not extend to their ambient free modules. Pulling it back along free **surjections** always works. The issue is whether changing bases on these free modules creates spurious isomorphisms. We give an exact test, a count of all lifts and cases where a single ordinary free tensor comparison suffices.

In particular, let $R=\mathbb Z/p^e\mathbb Z$ and let $M$ be any finite $R$-module. Consider actual tensors in

$$
R^a\otimes_R R^b\otimes_R M
$$

whose $ab$ entries generate $M$. Isomorphism under the three independent module automorphisms reduces to ordinary free three-tensor isomorphism over $R$, with dimensions at most $a,b,\dim_{\mathbb F_p} M/pM$. The reduction transfers witnesses in both directions and converts exact counts by an explicit factor. No freeness assumption on $M$ is needed. A [companion construction](Free.md) removes the generation condition at the cost of extra rows and columns.

## What survives after removing radicals

Work first with a scalar multilinear form $T$ on a list of finite $R$-modules $M_j$. An isomorphism to $T'$ is a tuple of isomorphisms $f_j:M_j\to M'_j$ with $T=T'\circ(f_1,\ldots,f_k)$. Compare the module types in corresponding positions first and reject any mismatch. The modules can, for example, be the kernels in the [restriction theorem](Restriction.md), with the form given intrinsically or by restriction.

In each position suppress the index $j$. Let $N$ be the radical in that position, consisting of inputs which always give value zero. Write $q:M\to U=M/N$ and put

$$
F_i=q(M[p^i]),\qquad M[p^i]=\{x:p^ix=0\},\qquad 0\le i\le e+1.
$$

Thus $F_0=0$ and $F_e=F_{e+1}=U$. The form factors through a form $\bar T$ on the quotients, with zero radical in every position. Indeed every choice of the other quotient inputs can be lifted.

**Lifting theorem.** A tuple of isomorphisms $g:U\to U'$ carrying $\bar T$ to $\bar T'$ lifts to an isomorphism of the original forms exactly when $gF_i=F'_i$ at every level in each position. Write

$$
M\simeq \bigoplus_{i=1}^e (R/p^iR)^{r_i},\qquad
h_i=r_i-\dim_{\mathbb F_p} F_i/(F_{i-1}+pF_{i+1}).
$$

For each admissible tuple the number of lifts is the product over positions of

$$
L(M',N')=\prod_{i=1}^e\left(
 |N'[p^i]|^{r_i}\prod_{s=1}^{h_i}(1-p^{-s})
\right).
$$

**Proof.** An isomorphism of forms carries radicals onto radicals and preserves all torsion subgroups. Conversely, it suffices in each position to construct an invertible $f$ with $q'f=gq$. Each generator of order $p^i$ can be sent to any preimage in $M'[p^i]$ of its prescribed quotient value. The flag condition supplies such a preimage. These choices give all homomorphism lifts independently, with $|N'[p^i]|$ choices per generator.

Consider the vector spaces

$$
W_i=M[p^i]/(M[p^{i-1}]+pM[p^{i+1}]),\qquad
D_i=F_i/(F_{i-1}+pF_{i+1}).
$$

Only length-$i$ cyclic summands contribute to $W_i$, each with dimension one. The surjection $W_i\to D_i$ has kernel $H_i$ equal to the image of $N[p^i]$. Indeed the denominator of $W_i$ maps onto the denominator of $D_i$, so a representative mapping into that denominator can be corrected to lie in $N[p^i]$. In particular $\dim H_i=h_i$.

A homomorphism lift induces $W_i\to W'_i$ with prescribed invertible quotient map $D_i\to D'_i$. Varying the images of the length-$i$ generators changes this matrix by an arbitrary map $W_i\to H'_i$, equally often for each such change. Other lengths affect other diagonal blocks. Thus the block is invertible exactly when its restriction $H_i\to H'_i$ is invertible. The fraction of successful choices is $|\mathrm{GL}_{h_i}(\mathbb F_p)|/p^{h_i^2}$, giving the stated product.

These blocks suffice. Modulo $p$ the matrix of $f$ is block triangular in length order, since shorter generators have zero projection modulo $p$ in longer summands. Its diagonal blocks are precisely the maps on $W_i$. Invertibility modulo $p$ gives $M'=f(M)+pM'$, hence $M'=f(M)$ by iteration. Equal orders imply bijectivity. For a deterministic construction, choose any isomorphism $H_i\to H'_i$, extend the required correction by zero on a complement and lift its columns through $N'[p^i]$. This proves existence and the count.

## A single free tensor when the flags are determined

For each quotient $U$ choose a surjection $\pi:R^d\to U$ where $d=\dim_{\mathbb F_p} U/pU$. Lifts of a basis modulo $p$ generate by the same iteration argument. Compare quotient module types first. Pull $\bar T$ back along these surjections to obtain a free coefficient array $S$. Its radical in each position is exactly $\ker\pi$. Every isomorphism of free arrays therefore induces an isomorphism on the quotients. Conversely every isomorphism of quotient forms lifts to the free arrays by the theorem, since the flags for free covers are $p^{e-i}U$ for $0\le i\le e$.

Suppose the original flags are carried to each other by every module isomorphism $U\to U'$ in each position. Then **any** free witness gives an original witness by descent and lifting. Conversely any original witness gives a free witness. If $C$ is the number of free witnesses, the number of original witnesses is

$$
C\prod_j\frac{L(M'_j,N'_j)}
{|\ker \pi'_j|^{d_j}}.
$$

Indeed the cover kernels lie in $pR^{d_j}$ by minimality, so their only potentially contributing block, at length $e$, has $h_e=0$. Both counts thus count the same quotient tuples with their respective multiplicities. The zero module uses an empty basis.

Here are three sufficient cases, which may be mixed across positions.

* If $M$ is homocyclic of length $a$ then $F_i=p^{\max(a-i,0)}U$.
* If $N$ splits off in both modules then $F_i=U[p^i]$.
* If $U$ is cyclic, the orders of all $F_i$ determine the flag. Reject unequal orders first.

Each case is understood on both sides of the comparison. With arbitrary flags, a free witness descends to a quotient witness which must still pass the flag test. Failure for one witness need not decide the instance.

## From forms to genuine tensor products

For the three-factor claim at the start, write $t=(m_{uv})$ and dualize the factors. Evaluate

$$
T_t(x,y,\lambda)=\sum_{u,v}x_u y_v\,\lambda(m_{uv}),
\qquad \lambda\in M^*=\operatorname{Hom}_R(M,R).
$$

The evaluation map $M\to M^{**}$ is an isomorphism. On a cyclic summand $R/p^iR$ the dual is $p^{e-i}R$, which has the same order and separates points. Direct sums give the assertion. Consequently the three dual actions, taken by inverse transpose or inverse dual, correspond bijectively to the original actions. Evaluations recover the tensor because the first two factors are free and the dual of $M$ separates its entries.

The third radical is zero by generation. Its flag is therefore intrinsic. The first two inputs are free, so their flags are intrinsic as well. The free reduction and count now apply. In particular the third free dimension equals $\dim_{\mathbb F_p} M/pM$. This argument also handles any bilinear map $A\times B\to M$ under independent changes of all three modules by pairing its output with $M^*$ and using the general flag test.

**Why generation matters.** Take $e=2$, $M=R/pR\oplus R$ and $a=b=1$. The entries $(1,0)$ and $(0,p)$ are inequivalent because only the second lies in $pM$. For both, evaluation on $M^*$ has image $pR$ and gives the same reduced form after identifying the quotient with that image. Yet the image of $M^*[p]$ under evaluation is $pR$ in the first case and zero in the second. The forgotten flag detects exactly the lost distinction.

## Complexity and context

For explicit arrays of fixed order, radicals are kernels of the matrices obtained by fixing all other inputs at generators. Torsion subgroups, images, quotients, lifted columns and their orders are obtained by linear congruences and [Smith reduction with multipliers](https://doi.org/10.1137/0208040). Basis corrections use elimination over $\mathbb F_p$. These operations and the count conversion cost polynomial bit time in the explicit input, with $p,e$ supplied. For a factored composite modulus the comparison separates by the Chinese remainder theorem and the counts multiply. No algorithm for unrestricted free tensor isomorphism is assumed in the proof of the reductions.

The flag criterion is the quotient counterpart of the classical height-preserving extension principle recalled by [Hunter, Richman and Walker, p. 97](https://msp.org/pjm/1977/69-1/pjm-v69-n1-p09-s.pdf#page=2). The proof above gives the corrections and witness multiplicities directly. [Grochow, Qiao, Stange and Sun](https://arxiv.org/abs/2611.00735) distinguish tensor products of general modules from free tensor products. The application here requires two free factors and a condition on the entries of the third. For arbitrary nonfree factors, evaluating a tensor product on the duals can lose information. For instance over $\mathbb Z/p^2\mathbb Z$, two factors $R/pR$ have nonzero tensor product while each pair of dual evaluations multiplies to zero. The general lifting theorem concerns multilinear forms. It makes no identification of those two problems.

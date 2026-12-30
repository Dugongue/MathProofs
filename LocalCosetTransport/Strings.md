# String transport with a bound on large composition factors

For a fixed integer $d\ge 1$ put
$$
 \mu_d(G)=\prod_{S}|S|,
$$
over nonabelian composition factors of $G$ of order greater than $d$, counted with multiplicity. The empty product is one. This quantity is multiplicative across normal extensions and nonincreasing on subgroups and quotients. For subgroups intersect a composition series with the subgroup. The resulting sections embed in the original factors. A subgroup of a cyclic factor contributes nothing, a subgroup of a factor of order at most $d$ contributes nothing, and otherwise the contribution is at most the original order.

## Lemma 2

Given generators of a permutation group $G$ and two strings on a finite domain on which it acts explicitly, the full transporter is computable in time polynomial in the input size and $\mu_d(G)$, with exponent depending on $d$. One may use the value for the induced image instead by pulling the answer back. The algorithm need not calculate this parameter.

We give the accounting for the usual Luks recursion. Two inputs from the theory of finite primitive groups suffice. In a primitive group $P$ of degree $r\ge2$ the product of the abelian composition factor orders is polynomial in $r$ by [Guralnick, Maróti and Pyber, Corollary 6.7](https://arxiv.org/pdf/1603.00187#page=15). The total composition length is $O(\log r)$ by [Glasby, Praeger, Rosa and Verret, Theorem 1.3](https://arxiv.org/abs/1712.05520). Hence for a constant $c=c(d)$
$$
                       |P|\le r^c \mu_d(P).
$$
The remaining small factors each cost at most $d$.

Use a source window of size $t$ invariant under the current source subgroup $L$, with candidate maps of the form $fL$. Require string agreement at all points of that window. The answer is empty or a coset of the source subgroup preserving the source string there. At one point simply compare letters. For an intransitive window impose the orbit conditions successively, retaining the new coset after each success. Its subgroup only shrinks. For a transitive window of size above one take a maximal proper block system, allowing singleton blocks. The induced group $P$ on its $r$ blocks is primitive. Split $L$ into cosets of the action kernel $K$. For each coset enforce the $r$ blocks successively using subgroups of $K$. Aggregate all successes by one representative, their source subgroups and the ratios to the representative. This is exact since the entire successful set is a coset. For the source convention, with representative $h_0$ and other representatives $h_i$, use ratios $h_0^{-1}h_i$.

Charge $t^{c+1}\mu_d(L)$ to a call. Intransitive children fit within that charge by summing over orbit sizes. All recursive block subcalls together cost at most
$$
        |P| r (t/r)^{c+1}\mu_d(K)
          \le t^{c+1}\mu_d(L).
$$
Here the kernel may act nonfaithfully on a block. The analysis uses the whole subgroup, so no assumption about faithfulness is needed. Window sizes strictly decrease, and the number of calls is bounded by the initial charge times the depth plus one. Every enumerated kernel coset costs at least one block subcall unless an elementary early exit is used.

For implementation at the level of the proof, a maximal block system is found by starting from equality and trying pair identifications followed by invariant equivalence closure, keeping a strict coarsening whenever it remains proper. The quotient group on the blocks can be traversed explicitly, with lifts and Schreier kernel generators. Reduce generator lists after each step by [polynomial permutation-group operations](https://hdl.handle.net/1813/6282). To use only an induced image, compute a kernel by successive point stabilizers on the image domain and lift generators and representatives by prescribing those images successively, using the action on the disjoint union with the original domain. Thus the stated running time includes the pullback.

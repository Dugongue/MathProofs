# Counting comparisons with specified determinants

Let $k=\mathbb F_q$ be fixed. Let $A,B$ be bilinear tensors of format $a,b,c$ with positive dimensions. Write $A_i:X\to Y$ for the slices of the first input, with $\dim X=b,\dim Y=c$, and $S$ for their span. Write $T$ for the corresponding target space. We count invertible triples satisfying

$$
hA(v)=B(fv)g
$$

separately for every value of $(\det f,\det g,\det h)$. Throughout, the value at $(1,1,1)$ is the number of special-linear comparisons. A nonempty set of comparisons is a translate of the source automorphism group by any one comparison. The determinants form a homomorphism on that group. Consequently every attained value has the same multiplicity. Computing that multiplicity requires the order of the stabilizer as well as its determinant image.

**Results.** We give two exact algorithms from raw coefficients and a way to use their algebra calculations with ordinary tensor isomorphism (TI) queries. With $r$ the slice rank and $d=\min(r,bc-r)$, the first raw algorithm takes $q^{d^2}\operatorname{poly}(N)$ time for dense input size $N$. It can finish before all $d$ labels have been assigned. The second is polynomial in $N$ and the orbit size of the slice space under left and right multiplication. Neither estimate is polynomial in general. Sections 4 and 5 give bounds involving the dimensions of intersections computed along the way. The TI version pays for individual choices along stabilizer chains even if the number of complete assignments is exponential.

## 1. Removing coordinates and passing to an annihilator

Unequal slice ranks preclude comparison. For equal ranks, first divide the label spaces by their kernels. Now each pair $(g,h)$ with $L(S)=T$, where $L(s)=hsg^{-1}$, determines exactly one quotient label map. If $a>r$, lift by an arbitrary invertible kernel map and an arbitrary off-diagonal map from quotient to kernel. In arbitrary adapted bases this gives exactly

$$
q^{r(a-r)}|\mathrm{GL}_{a-r}(k)|/(q-1)
$$

lifts per desired label determinant, independently of the quotient determinant. If $a=r$ keep the original ordered slices. For zero tensors all three maps are independent.

Pair matrices by the dot product of their entries and suppose $bc-r<r$. Use the two annihilators instead, with ordered bases $D_A,D_B$. The new pair is $g'=g^{-\mathsf T}, h'=h^{-\mathsf T}$. The correspondence is bijective by double annihilation. Extend the ordered slices at each end by vectors pairing as the identity with the corresponding $D$. Let $c_A,c_B$ be the determinants of the resulting full bases in the same ambient coordinates. If $D$ denotes the determinant between annihilator bases, the quotient action of $L$ modulo the slice spaces has determinant $D^{-1}$ in the chosen extensions. Therefore

$$
(\det h)^b(\det g)^{-c}=(c_B/c_A)\det f\,D^{-1},
\qquad
\det f=(c_A/c_B)(\det g')^c(\det h')^{-b}D.
$$

This volume correction matters even for a one-dimensional annihilator. For the zero-dimensional one take $D=1$. A permutation of the three tensor modes is allowed by first passing to natural actions $(f^{-\mathsf T},g^{-\mathsf T},h)$, permuting, and converting back.

For one nonzero slice of rank $t$ on each side fix the scalar $f$. Use bases adapted to kernel and image. The two rank-$t$ blocks are identified up to the given scalar. Free changes on kernel and cokernel and the two off-diagonal blocks give

$$
|\mathrm{GL}_t(k)|\,|\mathrm{GL}_{b-t}(k)|\,|\mathrm{GL}_{c-t}(k)|\,q^{t(b+c-2t)}
$$

pairs. Their two determinants are independently uniform if at least one complementary block has positive dimension, by varying that block and the shared block. In the remaining square case $\det h=f^t(\det B/\det A)\det g$ with $\det g$ uniform. Unequal ranks give zero.

## 2. A search on decorated subspaces

Use the canonical reduced row basis $W$ of each visited subspace, flattening matrices in a fixed order. Record three nonzero scalars. The first is the determinant of the transported ordered source basis in $W$. The other two are the determinants of the acting pair. Start at $S$ with the appropriate basis change and two ones. Apply generators of $\mathrm{GL}_b(k)\times\mathrm{GL}_c(k)$, for example elementary additions with all coefficients and diagonal scalings. At a step multiply by the determinant of the transported old canonical basis in the new canonical basis and the two generator determinants. At the target convert the first determinant once more from the canonical basis to the ordered target basis.

Basis changes telescope. Hence this is a group action on decorated states, and each reached state has exactly $|\mathrm{GL}_b(k)|\,|\mathrm{GL}_c(k)|$ divided by the number of reached states as its multiplicity. Each undecorated space contributes at most $(q-1)^3$ states. Traverse states once, caching changes by subspace. This gives all counts without computing generators of a subspace stabilizer.

## 3. Transporting a partial list

Return to ordered slices after the reductions of Section 1. Prescribe images $s_i\mapsto t_i$ for some independent source slices. On $X\oplus Y$ take the block diagonal matrix spaces

$$
 M=\{(g,h):hs_i=t_i g\},\quad M'=\{(g,h):ht_i=s_i g\},\quad
 R=\{(g,h):hs_i=s_i g\}.
$$

All these spaces are obtained by linear equations. We require an invertible $P\in M$. The following implementation needs the radical $J$ of $R$ and linear algebra. It avoids constructing a splitting field.

If a solution $P_0$ exists, $M=P_0 R$ and $M'=R P_0^{-1}$. Test whether $x\in M$ is zero modulo $P_0J$ by testing $yx\in J$ for every basis member $y$ of $M'$. This works because $P_0^{-1}\in M'$. Begin with $a=0$ in $M$. Until $a$ is invertible, solve for $z\in M'$ with $aza-a$ zero by this test. Then add to $a$ one correction

$$
 (1-az)w(1-za),\qquad w\ \text{a basis member of }M,
$$

which is nonzero by the test. If either task fails, reject.

Indeed, identify $M,M'$ with $R$ by $P_0$ and reduce modulo $J$. In each simple matrix factor an inner inverse exists by choosing complements to image and kernel. The map $az$ projects onto the image of $a$ and $1-za$ projects onto its kernel. The correction maps that kernel into a complement of the image, vanishing on the complementary domain. Thus the ranks add. If some block is deficient a nonzero correction exists since the quotient covers all matrices, and linearity finds one on the basis. Full ranks give a unit modulo $J$, hence a unit. The sum of the block sizes is at most $b+c$ by faithfulness as explained below. This bounds the iterations. On an infeasible input only a genuinely invertible intertwiner could lead to acceptance.

### Computing just the required algebra data

For general background see [Friedl and Rónyai on computing radicals](https://www.cs.uoregon.edu/Reports/TR-1985-003.pdf) and [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495). Here are direct details for the counting algorithm. Write

$$
 R/J=\prod_l M_{t_l}(E_l),\qquad [E_l:k]=e_l,\qquad n=b+c.
$$

The natural faithful module has every simple column module among its composition factors. Indeed the regular module embeds into a sum of copies of the faithful module by evaluation on a basis. Write $m_l>0$ for these multiplicities in the natural module. In particular $J^n=0$ by a composition series.

Start with $I=R$. For $d=1,p,p^2,\ldots\le n$, where $p$ is the characteristic, intersect $I$ with the tests

$$
 [u^d]\det(1+u x y)=0,\qquad y\ \text{in a basis of } R,\quad x\in I .
$$

Inductively $I$ has zero components exactly at factors already removed, meaning it is the inverse image of the product on the remaining factors. On those factors $d$ divides $m_l$. Multiplicativity along the composition series and Frobenius give the coefficient as

$$
 \left(\sum_{l\ \mathrm{remaining}}(m_l/d)
 \operatorname{Tr}_{E_l/k}\operatorname{tr}(x_l y_l)\right)^d .
$$

Take inverse Frobenius before ordinary linear algebra if needed. The matrix trace pairing followed by field trace is nondegenerate, so the tests remove precisely the factors with $p\nmid m_l/d$. After the last step $I=J$. Coefficients may be computed by polynomial arithmetic, for instance by bordering a smaller matrix and expanding its inverse as a truncated geometric series.

In the quotient compute the center by commutation and the subspace fixed by $z\mapsto z^q$. This fixed part is one copy of $k$ on each factor. Split simultaneously using $1-(z-a)^{q-1}$ for basis members $z$ and $a\in k$. On each resulting piece the center dimension is $e_l$ and the algebra dimension is $e_l t_l^2$. Lift each central idempotent to any representative and raise to a power $p^j\ge n$. The result is idempotent since its original idempotency error was in $J$. On any left or right module the rank of this lifted idempotent divided by $e_l t_l$ is the corresponding composition multiplicity, by additivity of idempotent rank in short exact sequences.

A unit on one simple column or row contributes the norm of its field determinant. This follows on elementary and diagonal generators. The norms are surjective and different components can be varied independently since units lift. The order used for counts is

$$
 |R^\times|=q^{\dim J}\prod_l|\mathrm{GL}_{t_l}(E_l)|.
$$


## 4. Choices left after a partial comparison

Write $g_z,h_z$ for the two blocks of $z\in R$ and $L_P$ for the left and right action of an invertible partial solution. Every possible pair is $Pz$ for $z\in R^\times$. For a slice $s\in S$ form

$$
 E_s=\langle h_x s g_y:x,y\in R\rangle,\qquad W_s=S\cap E_s .
$$

The span uses independent left and right factors and is computed on bases. The actual image must belong to $T\cap L_P(E_s)$. If a full solution exists, its pair has the form $Pz$ and $L_z(E_s)=E_s$ by multiplication in the algebra. Consequently

$$
 T\cap L_P(E_s)=L_{Pz}(W_s).
$$

In particular the dimension of this candidate space in **every feasible target prefix** can be computed on the source alone. An additional test is whether $h_zs=sg_z$ for a basis of $R$. In that case the image is forced to be $L_P(s)$, even if $E_s$ is large.

There are two stopping rules.

1. If every slice is forced, the induced label action of $R^\times$ is trivial.
2. If $h_z S\subseteq S$ and $S g_z\subseteq S$ for every basis member, the two actions make $S$ a left and right module. Every $L_z$ for a unit preserves it.

In either case test $L_P(S)=T$. Failure discards the whole branch. Success accepts all $|R^\times|$ pairs. For factor $l$ let $b_l,c_l$ be the module multiplicities on $X,Y$. In rule 1 put $a_l=0$. In rule 2 take $a_l$ to be the left multiplicity on $S$ minus its right multiplicity. The difference occurs because the right action uses the inverse. Section 3 now gives the subgroup generated by

$$
 (u^{a_l},u^{b_l},u^{c_l}),\qquad u\in k^\times .
$$

Translate it by the three determinants for $P$, using its actual induced label basis change. Divide the number of pairs by the subgroup size for the contribution to each attained value.

Otherwise choose any unforced basis slice. It is independent of the pins because all their linear combinations are forced. Enumerate the intersection above, excluding images dependent on earlier images. Each child fixes one more image and distinct children are disjoint. This proves correctness by induction. For example the implementation selects a small $E_s$ among unforced basis members, starting with the first slice when all are tied. With $d$ effective labels there are at most $\sum_{i=0}^d q^{di}$ trials up to polynomial factors. The algebra, rank and intersection computations per node take polynomial time. Thus even the worst-case estimate is polynomial for $d=O(\sqrt{\log N})$.

**A check.** For the regular representation $S=k[J]$ with one nilpotent Jordan block of size $n\ge 2$, pinning $I,J$ forces every power. For a self-comparison $hg^{-1}$ is a unit of $S$ and $g$ normalizes $S$. The normalizer acts by algebra automorphisms with kernel $S^\times$ since a commuting operator is determined by one cyclic vector. Every algebra automorphism is realized on the regular module by its underlying linear map. It sends $J$ to a polynomial with zero constant and nonzero linear term, with the other coefficients free, by triangularity in the power basis. There are therefore $((q-1)q^{n-1})^2(q-1)q^{n-2}$ pairs. For $n=q=3$ this gives $1944$. The two unit determinants on the matrix modes independently cover both signs, and the substitution on labels contributes the cube of its linear coefficient. Hence all eight triples occur, each $243$ times.

## 5. Charging the largest intersection instead of the entire search tree

Here is an ordinary TI oracle version. Use the pin encoding of [Factors, Section 1](Factors.md) and first test feasibility. Work with the injective pencil after Section 1. Suppose we have fixed a feasible prefix of images. At a nonterminal step enumerate $T\cap L_P(E_s)$ for an unforced $s$ and ask TI which images actually extend the prefix. Choose any success and continue. In addition to the cross comparison do this at the identity prefix on the source for **each** feasible next image, completing that image once. All later choices in such a completion need just one success. Choose the same sequence of source slices in all runs, for example by minimizing $\dim W_s$ among unforced basis members. The source algebras depend only on these slices.

Let $w$ be the largest selected $\dim W_s$. The running time with the oracle is $q^w\operatorname{poly}(N)$, since each feasibility test leaves a feasible prefix for the next step and only the identity chain branches for extra completions. This statement also holds after an initial sequence of individual slice pins acquired by another procedure, provided that procedure supplies one cross prefix and representatives of all the required source cosets. Its cost and number of prefixes must then be included. At the empty prefix every nonzero slice spans the full matrix space under the two independent actions. Thus starting this rule from scratch can incur $w=\dim S$. The useful combination is with cheaper initial steps.

At each identity stage the feasible images index the cosets of the next source stabilizer. Multiply their numbers and the terminal order from Section 4 to get the full source order. The completed representatives together with that terminal group generate the source group, by writing an arbitrary element as a representative times an element fixing the next slice. Consequently the determinant images returned by Section 4 for those comparisons and the terminal source group generate the whole determinant group. One cross value translates it. Equal fiber sizes give all counts. Witnesses can be obtained by the norm construction in [Factors, Section 5](Factors.md).

**Combining with other choices.** The argument applies to a sequence of different image tests. In particular a vector enumeration from [Probes](Probes.md) applied to a label or a rank-factor computation from [Factors](Factors.md) can precede the intersection test. Keep only the original comparison and individual label pins when invoking the two stopping rules. Additional subspace conditions would require proving preservation separately.

For the rank-factor procedure the representative list may meet an orbit more than once. Merge successful **products** by the auxiliary group $U$ using a TI test with a pin mapping one product label to the other. An optional intermediate change of factor basis acts trivially on products. For a retained label $v$ the orbit has size $|U|/|U_v|$. Compute both orders by multiplying successive numbers of successful coordinate extensions along the identity in the unitriangular procedure of Factors, Section 1, with the extra pin $v$ for the second order. The final image fixing both matrices is trivial. The sum of these orbit sizes gives the exact next index. Use the auxiliary generators and representative completions of Factors, Section 4, for the determinant calculation. This adds polynomial cost in the same orbit counts. It gives exact counts in particular on the hidden coordinate patterns of Factors, Section 7. One can switch to the intersection rule at a fixed stage by using it also for completions of earlier successful source prefixes.

For the full procedure of Probes, including class pins, the same index multiplication works whenever the terminal label action is trivial. Count distinct feasible images of the next vector or the next **class space**, according to the actual pin. These are precisely the orbit sizes since each stage fixes earlier pins. Every terminal pin is determined by the label map, so the final kernel still has order $|R^\times|$ for the fully fixed pencil. This proves the counting assertion without needing an order algorithm for an arbitrary matrix group supplied by generators.

These are informal algorithms. The raw searches and algebra calculations are implemented in [Source](Source.md). The oracle combinations in this section are mathematical reductions. No polynomial estimate is obtained for all initial choices or all residual actions.

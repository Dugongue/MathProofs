# Exact integral rates and the role of a size-two diagonal

Let $K$ be any field with a nonarchimedean absolute value, possibly trivial, and let $d\ge2$. Write $T\to_K S$ for restriction by local linear maps over its valuation ring $\mathcal O$, allowing tensor entries in $K$. Use the maximum entry norm. A tensor is called split across a cut if its matrix flattening separating a nonempty proper subset of the legs has rank one.

The examples in [First-order obstructions](ResidueGap2.md) show that exact power rates over valued extensions can exceed ground-field rates, even for tensors indistinguishable by all weighted box functionals in the sense of the anonymous project *gln*, [asymptotic restrictions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/AsymptoticRestriction.lean). Here we give a sufficient condition ruling out any such rate loss, and show that the rank and subrank rates themselves never have this loss.

Use $\Delta_s=\sum_{x=1}^s e_x^{\otimes d}$ and products grouping corresponding legs. The exact rate is
$$
 R_K(T,S)=
 \sup\{m/n:T^{\boxtimes n}\to_K S^{\boxtimes m},\quad m,n\ge1\},
$$
with empty supremum zero. The diagonal cost exponent is
$$
 c_K(T,S)=\lim_{n\to\infty}\frac1n\log
 \min\{s\ge1:\Delta_s\boxtimes T^{\boxtimes n}\to_K S^{\boxtimes n}\},
$$
with empty minimum infinite. These are two distinct comparisons.

**Theorem.** For every isometric field extension $L/K$ the following hold.

1. The limit defining $c_K$ exists, and $c_L(T,S)=c_K(T,S)$ for every pair.
2. Some positive power of $T$ restricts to $\Delta_2$ over $\mathcal O$ exactly in the following two cases.
   * $\|T\|=1$ and the residue tensor is split across no cut.
   * $\|T\|>1$ and the tensor over $K$ is split across no cut.

   In the first case $d-1$ copies suffice. In either case
$$
 R_L(T,S)=R_K(T,S)\quad\text{for every }S.
$$
3. The asymptotic integral rank and subrank of any tensor are unchanged by the extension.

For the rank assertion, integral rank is the least size of a diagonal restricting to the tensor, allowing size zero for the zero tensor, or infinity if impossible. Integral subrank is the largest size of a diagonal obtainable from it, or zero if no positive size is obtainable. Asymptotic means taking the $n$th root of the quantity for the grouped $n$th power and passing to the limit.

## 1. The cost of an extra shared label

An integral map is nonexpanding in the entry norm, and norms multiply on grouped products. Thus the minimum defining $c_K$ is always infinite if $\|S\|>\|T\|$. If $S=0$ a size-one diagonal suffices. Otherwise for $\|S\|\le\|T\|$ a finite size always suffices. Indeed extract a largest entry of $T$ by selecting a coordinate and then use a shared label for each entry of $S$. Divide that entry by the extracted scalar as coefficient in one of the maps. These coefficients are integral. The minima form a submultiplicative sequence by taking products of maps, giving the limit by subadditivity of their logarithms.

The inequality $c_L\le c_K$ follows by extending maps. For the reverse take any fixed comparison at length $n$ over $L$ with size $s$. Repeat it $j$ times. By [Exact integral descent, Section 2](IntegralDescent.md#2-descending-the-maps), an additional shared label of polynomial size in $j$ suffices over $K$. The product of diagonals has the product size, so
$$
 c_K(T,S)\le\lim_{j\to\infty}\frac{j\log s+O(\log(j+1))}{jn}=\frac{\log s}n.
$$
Take the infimum over $s,n$. Using the scalar unit for $T$ proves the assertion on asymptotic rank for nonzero $S$. The zero tensor has rank zero with the empty representation convention.

## 2. A pairwise extraction lemma

Let $F$ be any field and $D$ a nonzero $d$-tensor over $F$ split across no cut. For **every pair** of legs, linear forms on the other legs can produce a matrix of rank at least two.

To see this, form the polynomial $P$ of the multilinear form of $D$ in $d$ groups of variables. It is irreducible. Indeed in any factorization, highest and lowest degrees in a group both add, by the domain property. Since $P$ has only degree one in that group, each factor is homogeneous there. Thus a nontrivial factorization partitions the groups of variables across a cut and gives rank one on its flattening.

Keep the chosen two groups, treating the rest as variables in a coefficient ring. Over the fraction field of this ring the coefficient matrix of the bilinear form in the two groups must have rank at least two. Otherwise the polynomial factors into two linear forms there and hence factors in the polynomial ring by Gauss's lemma. The polynomial is primitive since it is irreducible and depends on both retained groups.

A nonzero minor of size two is homogeneous of degree two in each remaining group. Such a multihomogeneous polynomial cannot vanish on all field inputs, even over $\mathbb F_2$. In one group evaluate on basis vectors and sums of two distinct basis vectors to recover all square and mixed coefficients. Apply this argument one group at a time. Choosing the witnessing inputs proves the claim.

## 3. Generating a diagonal

If $\|T\|<1$, no power can produce even a unit entry. When $\|T\|=1$ a restriction to $\Delta_2$ after taking a power reduces to a restriction of the corresponding power of the residue tensor. When $\|T\|>1$ one may use the fraction field. In either field a rank-one flattening across any cut remains of rank one on all powers, while $\Delta_2$ has rank two on every cut. This proves necessity of the alternatives in the theorem.

For sufficiency when $\|T\|=1$, apply Section 2 over the residue field to the pair of legs $1,i$ for each $i=2,\ldots,d$. Lift the forms to integral ones and select the two rows and columns of a minor with nonzero residue. The minor has integral inverse, so one copy of $T$ yields the exact size-two identity between these legs, with scalar coordinates elsewhere. Taking all $d-1$ products gives a common leg carrying all the chosen labels. Keep only the two words on this leg in which every label is equal, sending them to distinct coordinates. The result is $\Delta_2$.

For $\|T\|>1$ first use the identical argument over $K$, ignoring integrality. It gives a restriction of $T^{\boxtimes(d-1)}$ to $\Delta_2$. Divide each map by one of its entries of largest absolute value to make it integral, leaving a nonzero scalar multiplier on the output. Extract a largest entry from each of sufficiently many additional copies of $T$ to bring the multiplier to norm at least one. Its inverse is now integral and can be applied on one leg. This completes the criterion.

## 4. Removing assistance and comparing subranks

Suppose $T^{\boxtimes a}\to_K\Delta_2$. A shared diagonal of size $s\ge1$ can then be supplied by $a\lceil\log_2 s\rceil$ further copies of $T$, using no further copies at $s=1$. Thus $c_K(T,S)=0$ implies $R_K(T,S)\ge1$.

More directly, if $T^{\boxtimes n}\to_L S^{\boxtimes m}$, then $j$ repetitions descend over $K$ with a shared diagonal of polynomial size in $j$, as in Section 1. Therefore
$$
 T^{\boxtimes(jn+O(\log(j+1)))}\to_K S^{\boxtimes jm}.
$$
This gives $R_K(T,S)\ge m/n$ in the limit. Extending maps gives the opposite inequality. By the uniform degree statement in [Exact integral descent](IntegralDescent.md) the logarithmic correction here may even be taken bounded in $j$ for a fixed comparison.

For integral subrank, if $\|T\|<1$ every power has subrank zero. Otherwise every power admits a size-one diagonal by entry selection and rescaling. Subranks are supermultiplicative and bounded above by the dimensions of the legs, so the limit of their $n$th roots exists and equals the supremum of those roots.

The criterion of Section 3 is unchanged by extension, since the relevant field or residue-field ranks are unchanged. If it fails, these subranks are identically one over both fields. If it holds, the asymptotic subrank is $2^{R_K(T,\Delta_2)}$. Indeed an obtainable diagonal of size $s$ at length $n$ gives a diagonal of size $2^{\lfloor j\log_2 s\rfloor}$ at length $jn$ for all $j$, and conversely a rate $m/n$ to $\Delta_2$ yields subrank at least $2^m$ at length $n$. The rate equality just proved gives invariance. $\square$

In particular a norm-one tensor over a valuation ring has asymptotic integral subrank either one or at least $2^{1/(d-1)}$. The sufficient criterion for invariance of all exact rates concerns the source. It is not claimed to be necessary for invariance of a particular pair. These arguments are informal.

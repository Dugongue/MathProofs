# Extending one plane by one dimension over arbitrary rings

A plane of vector rank $r$ is a projective $(r-1)$-plane. For $L$ such a plane in a hypersurface $X\subset\mathbb P(V)$, denote by $E_X(L)$ the scheme of vector rank $r+1$ planes in $X$ containing $L$. Thus $E_X(L)$ is a closed subscheme of $\mathbb P(V/L)$. Over rings, projective points mean line subbundles and all containment tests are coefficient identities.

## 1. Universality with simultaneous good reduction

**Theorem.** Fix a prime $p$, a projective base $B$ over $\mathbb Z$ and a projective morphism $W\to B$. There exist an integral homogeneous equation $F$ of degree $p+1$ and a closed immersion $B\to F_{r-1}(X)$, where $X=V(F)$, such that the relative scheme of one-dimensional extensions of the indicated planes is exactly $W$ over $B$. This equality commutes with arbitrary base change. The hypersurface is smooth Fano over $\mathbb Q$ and $\mathbb F_p$, with arbitrarily large index. When $p=2$ it is a rational cubic over both fields.

In fact for each format of quadratic systems there is a single $X$ independent of the coefficients. Over **any** base scheme the same construction realizes the quadratic family with its coefficients as parameters. Consequently over every field of characteristic $p$, arbitrary projective families over projective bases have such a realization on a smooth degree-$(p+1)$ hypersurface. At $p=2$ it is rational. The extension has no auxiliary incidence restrictions. Only the starting plane is marked.

The [previous characteristic-zero construction](../UniversalIncidenceOnSmoothFanoHypersurfaces/algebra.md) retained an independently prescribed tensor comparison form modulo $p^e$. Its elimination used the invertibility of $p$. Here we give up prescribing that reduction. Every pivot for the incidence calculation has coefficient a unit over $\mathbb Z$, while the choice of a paired form gives smoothness at $p$ directly.

### Preparation and equation

Use projective embeddings and sufficiently high Veronese maps, so that on $B\subset\mathbb P^{s-1}$ the family in $B\times\mathbb P^{m-1}$ has equations

$$
           \sum_{j=1}^s t_j q_{ij}(w)=0,\qquad 1\le i\le a .
$$

The $q_{ij}$ are quadrics with integral coefficients, $t$ gives the base point, and $a\ge2$ by padding. Indeed take finite bihomogeneous defining equations. Multiply by all complementary monomials to get common bidegree $(d,2e)$, then use the base and relative Veronese maps of degrees $d,e$. The multipliers generate the unit ideal locally on each projective chart. The ordered factor exchanges generating the Veronese binomials work over $\mathbb Z$, since they connect all ways of splitting each monomial into equal-degree blocks. Include the relative Veronese quadrics multiplied by every new base coordinate. These operations prove the assertion on ideal sheaves. For general coefficients use the universal integral table with a variable for every coefficient in each row and one extra coordinate equal to one on the coefficient chart. Pullback then gives the assertion for arbitrary coefficient rings.

Use coordinates $Y=(C,D,w)$ with $C$ a large free block, $D$ an $s$ by $a$ matrix and $w$ the relative coordinates. Use one paired variable $Z_i$ for each $Y_i$. Put a red or blue color on every coordinate. Give the $D$ slots red, the $w$ slots blue, and each $Z_i$ the color opposite to $Y_i$. Use enough slots of each color in $C$ to make the following choices.

* Let $M_i(C)$ for slots outside $C$ be distinct mixed-color monomials of degree $p$.
* For the two-row minors $\Delta_\nu$ of **adjacent** columns of $D$ use distinct blue monomials $N_\nu(C)$ of degree $p-1$.
* Take $H(C)$ any monomial of degree $p-2$, including the constant one in the cubic case.

Define

$$
 \begin{aligned}
 F={}&\sum_i (Y_i^p Z_i-Z_i^pY_i)
       +\sum_{i\ \mathrm{outside}\ C} M_i(C)Z_i\\
    &+\sum_\nu N_\nu(C)\Delta_\nu(D)
       +H(C)\sum_{i,j}D_{ji}q_{ij}(w).
 \end{aligned} \tag{1}
$$

The marked planes have $Z=w=0$ and $D=t b^{\mathsf T}$ with free $C,b$. Their Plücker coordinates include all degree-$a$ monomials in $t$ up to signs, the others being zero or repetitions. This gives the closed immersion. The rank is $r=\dim C+a$.

**Smoothness.** At a geometric gradient zero in characteristic $p$, differentiating first in the $Z_i$ paired with $C$ kills $C$. The remaining $Z$ derivatives now kill all other $Y$. Every $M_i$ has degree at least two. The last two sums in (1) are homogeneous of degree at least three in $Y$. Hence the $Y$ derivatives give $-Z_i^p=0$. There is no projective singularity. The equation has a unit coefficient and defines a flat hypersurface over $\mathbb Z$ by primitivity. Properness of the relative projective singular locus gives smoothness in characteristic zero as well. For sufficiently many slots geometric integrality follows by projective intersection, and adjunction gives the Fano assertion. We make no assertion about all the other special fibers.

**Rationality for $p=2$.** Each monomial has both colors. The two complementary coordinate spaces lie in $X$ and the two bidegree pieces $(2,1)$ and $(1,2)$ are nonzero by the private paired terms. For generic projective directions $u,v$ of the two colors, the third point on their joining line has parameter $-F_{21}(u,v)/F_{12}(u,v)$ in $u+\lambda v$. This inverts projection to the two directions on dense opens.

### Scheme identity

On any test scheme work locally where some $t_j=1$. Lift a local generator of an extending line in the quotient by the marked plane to a vector $v$. Restrict $F$ to the marked plane plus $T v$, with independent indeterminates $C,b,T$. In the coefficient of $T$ the terms of $b$-degree zero are

$$
        \sum_{i\ \mathrm{in}\ C} C_i^p v_{Z_i}
           +\sum_{i\ \mathrm{outside}\ C} M_i(C)v_{Z_i}.
$$

The monomials are distinct. Thus $v_Z=0$. In the same coefficient the terms of $b$-degree one now come from the minors, separated by their distinct $N_\nu$. For every adjacent pair $i,i+1$ they require

$$
  b_i\,t\wedge (v_D)_{i+1}-b_{i+1}\,t\wedge(v_D)_i=0.
$$

Every column occurs in such a pair. Comparing the $b$ coefficients forces every column of $v_D$ to be a multiple of $t$ since it has a unit entry. Subtracting a vector in the marked plane leaves only $v_w$, still a line generator in the quotient. The entire remaining restriction is

$$
                  T^2 H(C)\sum_i b_i\sum_j t_jq_{ij}(v_w).
$$

Its coefficients give exactly the desired ideal. Inclusion and projection of the $w$ block give inverse maps on the subbundles. This proves the theorem. Only monomial independence and unit pivots were used, even for nonreduced bases. In particular over the integers the same cubic realizes the incidence functor before and after reduction modulo two.

### Uniform bounds

For fixed $p$ all sizes are polynomial in explicit quadratic tables. There are $sa+m$ distinct $M_i$ and $(a-1)\binom{s}{2}$ distinct $N_\nu$ needed. One red slot and enough blue slots suffice by using the mixed monomials $C_{\rm red}C_{\rm blue}^{p-1}$ and pure blue powers respectively. Enlarging $C$ adds no $M_i$ requirements. For affine input circuits adjoin one variable for each gate and then homogenize with $h$. The added values are unique on $h=1$. This chart is one Plücker open, using rows for all of $C$, the chosen pivot row in every matrix column, and coordinate $h$. It is necessary for general affine problems. Over arbitrary rings taking that open trivializes the direction line by the indicated invertible coordinate. Consequently arbitrary affine solution schemes have the same chart in every characteristic. This includes the fixed bilinear systems of [Manin, Conjecture 7.2](https://arxiv.org/pdf/2007.10632#page=17), with the integral decision consequence using [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2#page=2).

## 2. An NP-complete problem with finite étale solution schemes

**Theorem.** At each fixed prime $p$, testing whether a marked plane in a smooth Fano hypersurface of degree $p+1$ over $\mathbb F_p$ extends by one dimension is NP-complete. Counting the extensions is $\#\mathsf P$-complete under parsimonious reductions. These claims hold with the following simultaneous restrictions.

1. The ambient hypersurface is one fixed explicit variety per input format. The input-dependent part is the starting plane. In characteristic two these are smooth rational cubics.
2. On the hard instances the **entire** extension scheme is finite split étale, possibly empty. The number of geometric points is the same as the number of rational points over every field extension.
3. The reduction works integrally. Its extension scheme over $\mathbb Z$ is a finite disjoint union of copies of $\operatorname{Spec}\mathbb Z$. There is no restriction to a chart in this result.

**Proof.** Given a Boolean circuit with AND and NOT gates, use a wire variable $x_i$ for each input and gate and a common homogenizer $h$. Use

$$
 x_i^2=h x_i,\qquad x_i x_j=h x_k\ \ (\mathrm{AND}),\qquad
 h(x_i+x_k-h)=0\ \ (\mathrm{NOT}),\qquad h(x_{\rm out}-h)=0 .
$$

There are no geometric points with $h=0$ over any field. Hence the chart $h\ne0$ is the entire projective scheme over $\mathbb Z$, including its scheme structure. In this chart each input is an idempotent. The ring on the input variables is a product of copies of $\mathbb Z$ indexed by Boolean assignments, by repeated Chinese remaindering. Gate values are uniquely determined idempotents, and the output relation keeps precisely the accepting factors. Apply (1) using the universal table. Pad wire and row counts to bounds depending only on input length, fixing extra wires to zero by $h x_i=0$ together with their Boolean equations.

The output has polynomial length in dense encoding at fixed $p$. A witness is a normalized nonzero direction in a fixed complement to the supplied plane, with first nonzero coordinate one. Check all coefficients of the restriction of the hypersurface polynomial on the enlarged space. This is a polynomial test with one witness per extension. Reading the recovered direction in the $w$ block gives the accepting assignment. On promised inputs the upper bounds concern this extension test, with no need to recognize the promises.

The Boolean construction has solutions over every nonzero commutative ring exactly in the satisfiable case. Over a nonzero connected ring the number is again the Boolean count. A disconnected ring may choose different satisfying assignments on different clopen pieces.

**One cubic per length.** At $p=2$ put the bits of a padded circuit description into a fixed Boolean circuit that evaluates gates on free input bits. Such an evaluator is obtained by selecting earlier wire values by their addresses at each step and rejecting invalid descriptions. Use a fixed maximum number of free bits and force unused ones to zero. The evaluator equations are fixed, and specifying an instance just fixes its description wires. In (1) the entries of a frame of the starting plane are constants or affine-linear functions of the input bits. There is no multiplicity from gate wires.

## 3. A formal polynomial on a finite étale scheme

Use one input bit per directed edge on $n$ vertices, and the Boolean test that the selected edges give one directed Hamiltonian cycle. The test checks unit in-degree and out-degree and follows the successor of vertex one for $n$ steps, checking distinctness before return. Its polynomial size is immediate by multiplexing. Every accepted edge set is counted once. Apply Section 2 and write $A_n$ for the finite free integral algebra of the resulting extension scheme. Let $e_{ij}$ be the corresponding direction coordinate divided by $h$, an idempotent of $A_n$. With independent indeterminates $z_{ij}$ form

$$
  \Theta_n(z)=\operatorname{Tr}_{A_n[z]/\mathbb Z[z]}
       \left(\prod_{i\ne j}(1-e_{ij}+e_{ij}z_{ij})\right).
$$

Here the trace is that of the multiplication operator. By the product description this is exactly the directed Hamiltonian-cycle polynomial, integrally and after arbitrary base change. All inputs to the trace have polynomial-size descriptions by equations and products. The rank of the algebra can be factorial in $n$.

More generally every polynomial family in VNP is a trace of a polynomial-size, polynomial-degree circuit evaluated on the normalized coordinates of such extensions. Use all binary strings of witness length as the Boolean scheme and trace the summand from the definition of VNP. Conversely the Boolean circuit constructions with polynomial-size, polynomial-degree weights in normalized wire coordinates give VNP families. Sum over all wire bits, multiplying by the arithmetic indicators of all gate and output constraints. Each indicator has constant degree, each valid input has a unique wire assignment, and the number of wires is polynomial.

In particular any formal arithmetic circuit lower bound for the Hamiltonian-cycle polynomial, such as the one claimed in [the VP versus VNP preprint](https://hexagonmath.org/pdf/2611.00954v1), would apply verbatim to the displayed trace family. The identity itself is independent of that claim. Neither a lower bound for Boolean decision nor a lower bound for individual unweighted extension counts follows from a formal polynomial bound. Compare [the functional distinction](../FunctionalVPVNPBooleanConsequences/README.md).

## 4. One cubic in families and over the integers

Let a projective family over $\mathbb P^1_{\mathbb Q}$ encode a computably enumerable complete set through rational solubility at $[1:n]$ and admit points at every completion there. The [previous plane construction, Section 4](../UniversalIncidenceOnSmoothFanoHypersurfaces/algebra.md) gives such an input using [Bhargava and Burungale's Diophantine definition](https://arxiv.org/abs/2611.16130), the integer representation theorem and [Poonen, Proposition 6.2](https://arxiv.org/pdf/0712.1782#page=6), together with a disjoint constant scheme of roots of $(T^2-13)(T^2-17)(T^2-221)$. This is the arithmetic input to this paragraph.

Take projective closure over $\mathbb P^1_{\mathbb Z}$ and apply (1) at $p=2$. On a single integral cubic smooth and rational over $\mathbb Q$ and over $\mathbb F_2$, extension at these marks has the following properties.

* Existence over $\mathbb Q$ is computably enumerable complete. Existence of an integral extension as a subbundle over $\mathbb Z$ has exactly the same answer by properness. Indeed take the saturated lattice in the rational subspace, whose quotient is free, and observe that it contains the marked summand and the polynomial identities hold integrally.
* Over $\mathbb R$ and every $\mathbb Z_l$ an extension always exists, using the same argument over a discrete valuation ring. Hence one exists over **every** nonzero finite commutative ring, by reduction modulo its characteristic, the Chinese remainder theorem and scalar extension. There is no compatibility condition between primes in these individual tests.
* For any chosen positive modulus $M$ one can arrange all the marks congruent modulo $M$ in a fixed frame. First pull the rational family back along $[u:v]\mapsto[Mu:v]$, then take its scheme-theoretic closure over the integers. Use the integral marks $[1:Mn]$, which recover $[1:n]$ over $\mathbb Q$. The Veronese base frame contains the pivot $1$. Here the fixed cubic can depend on $M$.

There is also a single-variety version combining this arithmetic problem with Section 2 at any chosen finite size. Pad the geometric presentations of the two families to a common quadratic format. For the new base equations, the Veronese coordinates are already linear coefficients in the system on the direction variables. Substitute those entries directly as the coefficient list, using a unit pivot on the integral parameter chart. For the Boolean presentations take their original quadratic rows and pad by variables forced to zero by products with all coordinates. The two sets of marks then use precisely the same integral equation (1). This statement allows any fixed finite circuit size on the binary fiber. A fixed variety over a fixed finite field has only finitely many marks of the indicated kind.

## 5. Witness counts, signs and quantifiers

The Boolean construction is a count-preserving version of the [costed reduction principle](../UniversalEngineReductions/README.md). It gives the following dictionary, using just the binary cubics. A mark is computed from the input in polynomial time, and the cubic depends only on a polynomial size bound. All the extension schemes below are split finite étale, including the empty case. Denote their point count by $c(L)$.

| Representation on every input | Class characterized |
| --- | --- |
| $c(L)$ as a nonnegative integer function | $\#\mathsf P$ |
| $c(L_+)-c(L_-)$ as an integer function | $\mathsf{GapP}$ |
| Existence, with $c(L)\in\{0,1\}$ | $\mathsf{UP}$ |
| Existence, with positive $c(L)$ always a power of two | $\mathsf{EP}$ |
| $c(L_+)-c(L_-)$ equals the characteristic function | $\mathsf{SPP}$ |
| $c(L_+)>c(L_-)$ | $\mathsf{PP}$ |
| $c(L)$ nonzero modulo fixed $q\ge2$ | $\mathsf{Mod}_q\mathsf P$ |

For each row the characterization quantifies over uniform polynomial-size representations of the indicated type. The forward direction uses the witness machine of Section 2. For the reverse direction write accepting paths as bit strings, requiring unique zero padding after early halting. Compile the deterministic predicate on those strings into a Boolean circuit. Section 2 preserves every count, and common padding allows both marks to use the same cubic. For the majority test one may compare accepting and rejecting paths. Conversely given two counts on equally padded strings, accept on success of the first predicate on branch zero and failure of the second on branch one. This gives the stated majority comparison.

One can also quantify over parameters of a mark. Use the fixed evaluator with addressable input bits as above and fix all input wires to a tuple of parameters using linear equations on the affine chart. With no free witness bits the extension scheme has either zero or one point over each Boolean tuple. Quantify those parameters by any alternating Boolean prefix and test extension as the final predicate. This problem is PSPACE-complete even on this promise. For hardness, compile the matrix of a quantified Boolean formula with its variables as the parameter wires. The frame of the mark depends affine-linearly on those parameters. For membership, a depth-first evaluation of the prefix needs only polynomial space, including enumeration of possible extension directions at a leaf. The same argument for a fixed number of alternating blocks gives the corresponding levels of the polynomial hierarchy **for this evaluator presentation**, with polynomial-time verification of the unquantified predicate by evaluating the circuit. This last upper bound uses the evaluator presentation, since zero or one extension alone would not justify a polynomial decision procedure.

A unit difference of counts permits both schemes to have many points. For example one can add the same set of exponentially many dummy witnesses on two tagged branches without changing the difference. This is why a signed representation alone supplies no selection procedure for a unique extension.

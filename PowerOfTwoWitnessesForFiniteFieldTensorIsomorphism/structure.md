# Signed normalization of quasisimple component coordinates

## 1. The substitution

Work in the graded comparison setting of [the generalized Fitting argument](../PowerOfTwoCountsForTensorStabilizers/algebra.md) and [the short-class extension](../PowerOfTwoCountsForTensorStabilizers/matrix.md), Sections 1–4. In particular $G$ is the faithful image after dividing out the normal subgroup in the triangular kernel, $F=F(G)$ is of order prime to the field characteristic $p$, and the relevant layer $K$ is the product of the quasisimple lifts of the simple factors of
$$
                       \operatorname{soc}(C_G(F)/Z(F)).
$$
The homogeneous determinant conditions are already included. We use $V$ for the graded direct sum over $k=\mathbb F_{p^e}$ and $n=\dim_k V$. The same argument works for any intrinsic flags satisfying the stated graded hypotheses and the equality conditions for the order bound in Section 7.

The original proof requires a unique description of each embedded component at the optimum. Here we permit an entire orbit of descriptions, with **total signed mass one per component**. The description includes concrete generator matrices. This is useful because the permutation and transport arguments can then be executed on actual matrices, including in a representation with several overlapping components. We give precise hypotheses separating this counting argument from the construction of the group models.

### Group data

For a component supplied through this substitution use a fixed abstract nonabelian simple group $S$ and a perfect central cover $L_0\to S$. Write $\Gamma=\operatorname{Aut}(S)$ and $O=\Gamma/\operatorname{Inn}(S)$. A frame for an embedded quasisimple group $D$ is a surjective homomorphism
$$
                         \theta:L_0\longrightarrow D
$$
inducing an isomorphism $S\to D/Z(D)$. Its stored data include the images of a fixed ordered generating tuple of $L_0$. Assume the following uniform polynomial procedures or polynomial verifiers with unique auxiliary transcripts, with polynomial bit lengths throughout.

1. The order of $S$, generators of $Z(L_0)$ and orders and coordinates for $\Gamma$ are available. One has the inner identification $S=\operatorname{Inn}(S)$, the explicit quotient map to $O$ and one representative of every outer class, with $|O|$ polynomial. The group $\Gamma$ has a faithful polynomial-dimensional matrix realization over an explicit field of characteristic $p$. Group coordinates are unique, so membership in the matrix realization on affirmative instances may equally be certified by the unique preimage.
2. A frame can be verified by its generating tuple and unique auxiliary data. In particular all accepted tuples actually define homomorphisms with nontrivial perfect image and central kernel. For each given embedded group and model, the admissible frames are either empty or the entire set of lifts of all quotient isomorphisms. The admissibility condition is preserved by transport. One can evaluate central generators, obtain an image in $D$ lifting any given element of $S$, and evaluate precomposition $\theta^\alpha$ on the fixed generators for $\alpha\in\Gamma$. We use lifts of automorphisms of $S$ to $L_0$ with the usual composition law. For inner automorphisms the action is conjugation by a lift.
3. For large primes the torus and weight data of Section 4 are available. The cutoff separating small from large is a fixed polynomial, at least $n^2,e,|O|$. The defining prime is always handled separately, irrespective of size.

The image qualification in item 2 follows automatically for a nontrivial homomorphism from a quasisimple cover. A proper normal subgroup is central, since otherwise it maps onto the simple quotient, and a subgroup surjecting modulo the center contains the derived group. The preimage of the image center is then exactly $Z(L_0)$. Two lifts of the same quotient isomorphism to the same embedded image agree, since their pointwise ratio defines a homomorphism from the perfect cover to an abelian center. Consequently an admissible embedded component has exactly $|\Gamma|$ frames and precomposition acts freely and transitively on them. For a universal central cover the universal property gives the lift of every automorphism and of every quotient isomorphism. More generally if every automorphism lifts, one frame already supplies the others by precomposition.

For the faithful realization in item 1 it is enough to have one faithful matrix realization of $S$ in the indicated characteristic. A faithful projective representation suffices by conjugation on its endomorphism space. Induce the resulting representation from $S$ to $\Gamma$. Use the fixed outer representatives as block indices and act by the coset permutation and the corresponding inner multipliers. The degree grows by $|O|$. An element acting trivially fixes the identity coset, hence is inner, and its action on that block is faithful.

**Substitution theorem.** For the components with this data the short-class proof can use signed frame witnesses in place of unique component codes. At the optimum the sum of signed weights is one, the exact group order is recorded, and no witnesses occur above that optimum. The order bits on a valid positive instance thus have exact signed tests. All tag choices, normalizations and transfers are polynomial in the input length. The assertion allows a mixture with components handled by short classes. It is conditional on the group data, including the large-prime hypotheses below.

## 2. The local mass calculation

Put $a=|\Gamma|$ and let $\ell$ run through its prime divisors. For each $\ell$ we will give a positive family of decorated frames of the same embedded group, of known cardinality $d_\ell$ prime to $\ell$. One can include an additional family consisting of the raw frames, of size $a$. Thus
$$
                     \gcd\big(a,(d_\ell)_{\ell\mid a}\big)=1 .
$$
Use distinct tags for the families. Give each member of a family the corresponding coefficient from a fixed extended Euclidean calculation expressing one by these sizes. This gives mass one per embedded group. Every size has polynomial bit length. There are at most $\log_2 a$ primes. Successive two-integer Bezout calculations have polynomial bit cost and the accumulated coefficient bit lengths are bounded by the sum of the bit lengths of their factors. Use complete sorted factorizations checked by multiplication and primality. All arithmetic and field choices follow the [unique transcript conventions](../TensorIsomorphismSPPAudit/fields.md).

This normalization uses the order of the **abstract automorphism group**. The order of the unknown ambient stabilizer is not an input to it. Nor does it require a signed selector for one particular frame.

## 3. The defining prime and the polynomial-size primes

Let $\ell=p$ or $\ell$ be at most the polynomial cutoff. Write $a_\ell$ for the $\ell$-part of $a$ and $u=a/a_\ell$. Use the [prime subgroup and right-coset codes](../TensorIsomorphismSPPAudit/subgroups.md) in the fixed faithful realization of $\Gamma$.

If a nondefining prime here exceeds the representation dimension, pad with a trivial summand up to dimension $\ell$ when calling those procedures. This is polynomial for these primes. Input matrices being normalized are extended by the identity. Coset normalizations are used to compare or reduce orbits, so padding does not enlarge the group acting. More explicitly, from a selected right-orbit representative $b$ of $gQ$ the correction $g^{-1}b$ is in $Q$. One can require that the supplied input already be the selected representative when enumerating group cosets.

Guess a coded $\ell$-subgroup $R\le\Gamma$ of order $a_\ell$, checking containment on the generators and using their unique abstract preimages. Include one right $R$-orbit of normalizing elements in $N_\Gamma(R)$ by its canonical representative. Test normalization on generators by sifting. If there are $s$ Sylow subgroups then each offers $u/s$ such orbits. Thus there are $u$ decorations of this kind, without any need to know $s$ or to construct a distinguished Sylow subgroup.

For fixed $R$ we select exactly one frame per right $R$-orbit. Put $P=R\cap S$. Enumerate the quotient image in $O$ using the generators and fixed representative words. Schreier differences give generators for $P$, of known order $|R|/|R/P|$. The quotient list has polynomial size. The action of $P$ on a frame is simultaneous conjugation by its lifts.

Let $A_\theta=k[\theta(L_0)]\subseteq\operatorname{End}_k(V)$. Do not assume this algebra semisimple. Use its echelon coordinates. Form an ordered basis of $A_\theta$ consisting of evaluated words in the tuple, beginning with the identity and scanning the products of retained words with generators in fixed order, appending each first linearly independent word until closed. This uses only a polynomial number of products. The coordinate matrix $B_\theta$ with these columns is invertible. For $s\in P$,
$$
               B_{\theta^{\operatorname{Inn}(s)}}=
               \operatorname{Ad}_{\theta(\tilde s)}|_{A_\theta}\, B_\theta .
$$
Indeed the algebra and its echelon basis are unchanged, and all dependence tests in the ordered scan are invariant under simultaneous conjugation. The induced group $Q$ of conjugations by $P$ on $A_\theta$ is faithful as a representation of $P$, since an element acting trivially centralizes the entire image. It is unchanged when the frame is moved by $P$.

Use the unique code for $Q$, checked by containment of all the specified generators and order $|P|$. In the ambient linear group of $A_\theta$, normalize $B_\theta^{-1}$ modulo right $Q$. Exactly one frame in its $P$-orbit satisfies the canonical condition. Indeed the inverses run through the whole right multiplication orbit, without repetitions by faithfulness. Finally consider the polynomially many translates by $R/P$, and retain only the least $P$-normalized generating tuple among them. For each translate one can obtain its unique normalized tuple by guessing the correcting element of $P$ with a successful test. The correcting element is unique and membership can be checked by sifting in $R$ and projecting to $O$. Alternatively use the correction matrix in $Q$ and its unique preimage. The procedure is unchanged by the originally supplied frame within its $R$-orbit, since $P$ is normal in $R$. Normalized tuples from distinct $P$-orbits are distinct.

There are $u$ accepted frames for each fixed decoration and hence
$$
                             d_\ell=u^2 .
$$
All verified data for a particular choice have multiplicity one.

## 4. Large primes without choosing roots of large degree

Let $\ell\ne p$ exceed the cutoff. Then every Sylow $\ell$-subgroup of $\Gamma$ lies in $S$. Let
$$
          c=\operatorname{ord}_\ell(p),\qquad
          b=v_\ell(p^c-1),\qquad m=\ell^b .
$$
For a valid component with $\ell\mid |S|$, $c\le en$. Indeed $|S|$ divides the order of the matrix group on $V$, and $\ell$ must divide $p^{ei}-1$ for some $i\le n$. On arbitrary guesses one can check this condition by direct tests through $en$, rejecting if necessary.

For any finite field of characteristic $p$ and absolute degree $h$ divisible by $c$ and prime to $\ell$, its multiplicative group has $\ell$-part of order exactly $m$. This follows by factoring $(p^c)^{h/c}-1$ and observing that the second geometric factor is congruent to $h/c$ modulo $\ell$. Use polynomial-degree splitting fields satisfying these conditions.

Here are the large-prime data used in this section.

* There is a fixed parametrization of a Sylow $\ell$-subgroup $P$ of $S$ by $(\mu_m)^r$, where $\mu_m$ denotes the group of $m$th roots of unity in the splitting field. Its lift in $L_0$ is an isomorphic subgroup. Alternatively there is an auxiliary choice of parametrization from a family of known positive cardinality $w_\ell$ prime to $\ell$, independent of the frame. Such choices are included in the decoration and must be verifiable without further multiplicity. Put $w_\ell=1$ for a fixed choice.
* For a given frame one obtains the weight spaces on $V$ for this lifted torus subgroup over a splitting field as above. The weights are exponent vectors in $(\mathbb Z/m)^r$ for the specified parametrization. The data can be computed or certified uniquely for a given frame and auxiliary choice. The parametrization concerns the fixed abstract group. It does not change when an inner translate of the same frame is used.

### The pivot argument

Use a fixed order of weight characters and the echelon basis of each actual weight space. In these coordinates list all entries of the generator tuple in order. An entry from a weight $\nu$ to a weight $\lambda$ transforms under precomposition by the inner element parametrized by $t\in(\mu_m)^r$ by the scalar
$$
                         t^{\lambda-\nu}.
$$
All spaces, their ordered bases and the nonzero positions in this calculation are constant on the orbit. This is because the subgroup is abelian and inner precomposition by it leaves the homomorphism on that subgroup unchanged.

The exponent rows $\lambda-\nu$ at nonzero entries span modulo $\ell$. Otherwise choose a nonzero vector in their common kernel modulo $\ell$. Evaluating its coordinates as powers of a primitive $\ell$th root gives a nonidentity element of $P$ fixing every generator image under conjugation. This contradicts the faithful induced inner action of $S$ on $D$. The root in this argument is used only for existence.

Take the first $r$ independent rows in a greedy scan modulo $\ell$. The resulting square matrix is invertible modulo $m$. Require the scalar at every selected entry to have trivial $\ell$-part. For a nonzero field element $z$ in a field of size $Q$ this is the test
$$
                              z^{(Q-1)/m}=1.
$$
The map taking $t$ to its $r$ pivot characters is an automorphism of $(\mu_m)^r$. The values needed to cancel the $\ell$-parts of the current entries belong to this same group by the degree condition. There is exactly one translating element giving the prescribed normalization. No root of degree $\ell$, discrete logarithm in a newly chosen base or search through the translating group occurs in the verifier. One guesses the actual normalized frame and checks the displayed tests.

Thus the large-prime family has the known cardinality
$$
                     d_\ell=w_\ell\,|\Gamma|/m^r ,
$$
prime to $\ell$. This is where the common exponent $m$ matters. A proper nontrivial subgroup of the $\ell$-primary scalars in the working field would not suffice for the same pivot test.

### Obtaining the actual weight spaces

If generators corresponding to a common primitive root are available in the abstract group, evaluate them on the frame and split the commuting semisimple matrices. Eigenvalue exponents have unique witnesses modulo $m$ by powering with that primitive root. No primitive root selection is required in the following alternative.

Suppose the frame certification gives a concrete semisimple module over a suitable field extension, isomorphic to the extended matrix tuple, with weight spaces and exponent vectors for the abstract torus. The isomorphism need not be part of the witness. To compute one by fixed rules, form the algebra spanned by the simultaneous block diagonal generators on the sum of the two modules over that field. It is semisimple, since the sum is a faithful semisimple module for the image algebra and its radical annihilates every simple module. Split it by the matrix-unit construction of [the generalized Fitting proof](../PowerOfTwoCountsForTensorStabilizers/algebra.md). Reject failures or inconsistent decompositions. In each simple factor with matrix units $e_{ij}$ take bases over its center field of the two $e_{11}$-spaces by a first-independent-vector rule. Require equal dimensions. Transport these bases by all $e_{i1}$ and match the resulting bases in order, using the same field coordinates. This gives an intertwiner, checked on the generators. The converse follows since every intertwiner respects those spaces and dimensions.

Transfer the weight spaces by this intertwiner, combine all summands for the same weight, and take echelon bases. Any two intertwiners differ by a map commuting with the group images and hence preserve every weight space with its exact character. Thus the output is intrinsic to the frame and the parametrized subgroup even if auxiliary module coordinates change. The auxiliary module descriptions themselves must have unique transcripts or a separately justified multiplicity. In particular the procedure does not count arbitrary choices of intertwiner. The same argument applies if an existing certification supplies such an intertwiner directly by a fixed rule.

No global extension for all primes or components is taken. For each large-prime tag the field containing the transported spaces need only contain the original field and the roots of order $m$. Indeed the spaces over a larger field are kernels of the group action minus the corresponding scalar character values and are defined over this smaller field. Their echelon bases descend by uniqueness. The field of absolute degree $\operatorname{lcm}(e,c)$ suffices for these bases. Temporary extensions used to compute module coordinates need not be the fields in which the pivot tests are made.

## 5. Two torus details

### Homocyclic primary groups

Here is a sufficient condition behind Section 4. Suppose the torus is described on split coordinates by a twisted endomorphism $\sigma$ some power of which acts as ordinary $p^h$ powering, with the power and $h$ prime to $\ell$. Its fixed $\ell$-elements lie in the split $\ell$-torsion of the field of absolute degree $h$. If the fixed $\ell$-group is nontrivial then $c\mid h$, so this split primary part is $(\mu_m)^d$ for the torus dimension $d$. On the exponent module $(\mathbb Z/m)^d$ the fixed submodule is the image of the averaging projection for the given power of $\sigma$. It is free over $\mathbb Z/m$ as a direct summand. Explicitly choose independent columns of this projection modulo $\ell$ that span its image there. Successive subtraction and division by $\ell$ within the image suffice to span the whole image. Indeed if an image element is divisible by $\ell$ in the full module, project a quotient back into the image. Independence follows by reduction modulo $\ell$ after removing the largest common $\ell$-power from a nontrivial relation. These columns give a parametrization by $(\mu_m)^r$ and restriction of weights is multiplication of exponent rows by the column matrix. This uses no primitive root. When the ambient model uses separate blocks of rational torus cycles the same argument applies to their primary parts individually.

### Allowing a nonunique Lang solution

Suppose $\mathbf G$ is a connected algebraic group with a Frobenius or Steinberg endomorphism $\varphi$, and a fixed representative $w$ gives torus parameters for the twisted endomorphism $\operatorname{Int}(w)\varphi$. Suppose the twisted subgroup $P_0\simeq(\mu_m)^r$ maps isomorphically onto a Sylow subgroup of the simple quotient after transport to $\mathbf G^\varphi$, with $m^r$ the full $\ell$-part of $|\mathbf G^\varphi|$. Assume the solutions of
$$
                         g^{-1}\varphi(g)=w
$$
exist, are uniquely verifiable as matrices in a fixed faithful realization and lie in a working field as in Section 4. It suffices that the realization be faithful on $P_0$ if additional group coordinates are supplied with all their multiplicities accounted for and right multiplication respects the matrix projection. Suppose the weights of $P_0$ in this realization are given.

The solution set is one left $\mathbf G^\varphi$-torsor and is closed under right multiplication by $P_0$. Indeed $w\varphi(t)w^{-1}=t$ for $t\in P_0$. Choose a fixed weight basis on the column domain. For the nonzero entries of $g$ the characters under this right multiplication are the column weights. They span modulo $\ell$ since all columns are nonzero and the torus subgroup acts faithfully. Apply the same pivot test to these entries. This gives exactly one accepted solution per right $P_0$-orbit. The number of decorations is
$$
                  w_\ell=|\mathbf G^\varphi|/m^r .
$$
For each such solution use the parametrization $t\mapsto gtg^{-1}$. Even if different solutions induce the same parametrization they are counted as separate decorations of the known total size. The count for the frames is the same for every one of them. Thus selecting a distinguished Lang solution is unnecessary.

## 6. Outer labels and transport

The frames themselves can now be used without any symbolic entries. Write $J$ for the product of the candidate components, and $Y,D_{\rm large},A,L$ for the nilpotent and algebra data of the [short-class extension](../PowerOfTwoCountsForTensorStabilizers/matrix.md). In particular $L=G_0\cap A^\times$, where $G_0$ denotes the actual graded source group for the candidate flags. Require centralization of $Y$ and $A$ by the component generators, pairwise commutation across components, and membership of all generators in $G_0$. Require
$$
                     Z(J)\le YD_{\rm large}.
$$
Check the centers as in the earlier proof, using the images of generators of $Z(L_0)$ on the new components. The generator and center tests concern actual matrices.

For each frame-coded component $D$ take the label set
$$
              \operatorname{Iso}(S,D/Z(D))/
                   \operatorname{Inn}(S),
$$
using right precomposition. This is a torsor for $O$, numbered by the frame and the ordered outer representatives. Any transport of embedded components of the same model induces a bijection by postcomposition. The structures being transported exclude the tags, subgroup choices and other decorations used to count frames. In particular the normalizer need not preserve the chosen coordinate frame. Its action is computed with respect to the numbering supplied by that frame.

More precisely, given a proposed matrix $s$ carrying a component with frame $\theta$ to one with frame $\eta$, guess the unique automorphism $\alpha\in\Gamma$ satisfying
$$
                     s\theta(x)s^{-1}=\eta^\alpha(x)
$$
on the fixed generating tuple. The equality certifies transport and equality on the entire cover. Conversely transport induces such an automorphism on the central quotients, and agreement modulo the center lifts to equality by perfectness. The quotient action is the indicated left multiplication on outer classes. Across a list of components require a matching bijection, checking these equations for the proposed pairs. The matching is unique when feasible, because two distinct components commute and cannot be the same nonabelian subgroup. These are affirmative witness checks only. There is no need to certify nonexistence of an automorphism or to decide membership of arbitrary matrices in the embedded group. All short-class component tests remain as in the preceding proof.

For the simultaneous normalizer $N$ preserving the Fitting data, the component kinds, models and short-class lists, let $\rho$ be its action on the combined labels, including the Fitting labels. Put $\Lambda=\rho(JY)$. Here $L$ acts trivially and the image of every new component is trivial, since its action is inner on its own labels and centralizes the others. The generators give $\Lambda$ explicitly. For the true Fitting data and layer, with the full intrinsic choices, $N=G$ and
$$
                       \rho^{-1}(\Lambda)=KF.
$$
Indeed an element of this preimage can first be multiplied by an element of $KY$ so that it fixes every label. It then centralizes the short-class components and acts by an inner automorphism on each frame-coded component modulo center. The latter action lifts to an inner automorphism of the component itself since an automorphism fixing the central quotient pointwise is trivial on a perfect group. Remove those inner actions using elements of the frame-coded components, each of which acts trivially on all labels. The pointwise kernel intersected with $C_G(K)$ is normal in $G$. Its action on $F$ has nilpotent image and fixes $Z(F)$ by the [Fitting label proof](../PowerOfTwoCountsForTensorStabilizers/counting.md). Its kernel on $F$ lies in $C_G(F)\cap C_G(K)=Z(F)$. It is therefore nilpotent and lies in $F$. Conversely $F=YL$ gives the reverse inclusion.

### Comparison cosets

As in the previous proof, code a translated algebra subspace $sA$ by echelon basis and extract a canonical invertible representative. Test intersection with the appropriate graded comparison set or $G_0$. Two feasible representatives of the same subspace differ on the right by $L$. Even if the extracted representative itself is not feasible, its conjugation on every generator of $J$ equals that for a feasible one because $A^\times$ centralizes $J$. The same observation applies to the Fitting data.

The new operation is to normalize a component transport under right multiplication by that component. From the checked $\alpha$ above choose the fixed representative $\alpha_0$ for its outer class. The difference $\alpha^{-1}\alpha_0$ is inner, and the corresponding element of $S$ has a lift in the source component supplied by the group data. Right multiplication by this lift changes the induced automorphism precisely to $\alpha_0$. Choosing another lift changes the correction only by the center. More generally any two corrections yielding the same normalized transport differ by a central element. These corrected maps depend on the chosen frame coordinates, which remain fixed throughout the coset calculation.

Normalize the other components separately, using for short-class components the ordered generator tuple under its permutation group. All corrections commute across components. Two feasible maps in the same right $JYL$-orbit give, after these steps, identical conjugations on $J$, so their ratio is in $Z(J)YL=YL$. The converse follows because all corrections stayed in the orbit. Finally normalize the corrected translated algebra subspace under $Y$ using the [commuting prime subgroup procedure](../SelfInjectiveAlgebrasAndSpinorComparison/counting.md), Section 4. This preserves the component normalizations. Requiring the original code to equal the final one gives exactly one code per right $JYL$-orbit.

The attainable permutations or bijections for a code are exactly $\beta\Lambda$ for $\beta$ computed in the supplied frame coordinates from its extracted representative. In fact some feasible representative differs from that one by $A^\times$, acting trivially on the transported objects. Right multiplication by $JY$ gives exactly the additional actions $\Lambda$. These calculations apply both to self-transports and to maps between two independently framed systems.

## 7. Order and exact mass at the optimum

We state the order calculation with an explicit triangular factor to accommodate the flag step in the [integration proof](counting.md). In the original setting the source certificate specifies $P\le H\cap U$ for the kernel $U$ of the graded projection at a candidate flag stabilizer $B_0$ and takes $t=|P|$. More generally suppose a certified $t$ divides $|H\cap U|$, equality of the total order and the flag priorities select the intrinsic flags and their unique data, and at those flags $H\le B_0$, $t=|H\cap U|$, $G_0=G$. These are the required flag hypotheses.

Guess a canonical permutation subgroup $\Pi$ containing $\Lambda$ and one source coset code for each of its canonical generators, testing the requested permutation in the corresponding $\beta\Lambda$ by permutation membership. Thus $\Lambda\le\Pi\le\rho(N)$. The certified order
$$
             M=t\, |Y|\, |D_{\rm large}|\, |J/Z(J)|\,
                                    [\Pi:\Lambda]
$$
divides $|H|$. In fact $J\cap YD_{\rm large}=Z(J)$ and the product of the middle three orders is $|JYD_{\rm large}|$. This divides $|\rho^{-1}(\Lambda)|$. The image index divides $[\rho(N):\Lambda]$ and $|N|$ divides $|G_0|$. Finally $|H\cap U|\,|G_0|=|H\cap B_0|$. Each new component contributes $|S|$ to $|J/Z(J)|$ irrespective of its center or any overlaps with the other components.

Maximize $\lfloor\log_2 M\rfloor$ and apply the flag priorities. After these use the preceding priorities maximizing the binary logarithms rounded down of $|Y||D_{\rm large}|$ and $|J/Z(J)|$, then the sum of short-class list lengths. Use a fixed model for each remaining simple type, as specified in the [integration proof](counting.md). If several admissible models with polynomially many indices are allowed, one may instead add a last priority maximizing the sum of distinct model preferences, with higher preference for the first admissible model in a fixed ordering. This variant requires model eligibility invariant under transport and a common list on both sides. The true layer with all full nonempty short-class lists and the preferred eligible models on the remaining factors realizes all simultaneous maxima. Its normalizer is $G$ because the choices of kinds and models are intrinsic. Frames and decorations can vary independently.

Equality $M=|H|$ is forced by the first priority, since any proper divisor is at most half the true order. It requires $N=G_0$, the full image $\Pi=\rho(N)$ and $\rho^{-1}(\Lambda)=JYD_{\rm large}$. After the flags, $YD_{\rm large}$ is thus normal nilpotent and the next priority forces the entire $F$. Then $J$ is normal in $G$ and centralizes $F$. By the [intrinsic component argument](../PowerOfTwoCountsForTensorStabilizers/algebra.md) it is the product of some of the true components. A proper such product loses at least a factor of two on the central quotient. Hence the layer priority forces $J=K$. The class priority forces exactly the full nonempty lists, since each is bounded by its corresponding intrinsic full list and a frame code contributes zero to this priority. The model priority, if needed, forces the unique preferred model on each remaining component by the same sum argument. In particular a guessed mixture on conjugate components cannot supply extra optimal witnesses.

### Multiplicities

Store the component records in strictly sorted order by their kinds, models and actual matrix generator tuples, using fixed encodings. Distinct embedded components cannot have identical generating tuples. A choice of one decorated frame independently for each embedded component therefore contributes a single sorted list, even when the components are abstractly isomorphic or their frame choices reverse the list order. Conversely one can recover the choice attached to each actual subgroup from that sorted list. There is no factor counting orderings.

For fixed optimal frame choices the numbering of all labels is fixed. The full permutation image has a unique canonical subgroup code in that numbering. Each canonical generator has precisely one coset code since the preimage of its permutation coset modulo $\Lambda$ is a single coset modulo $KF=KYL$. Each transport check for that code has a unique successful transcript. The same reasoning works on the target. For every pair of optimal framed source and target records, the comparison bijections form one translate of the full source permutation group. Require the cross code to contain the least bijection of $\beta\Pi$ in its attainable set $\beta\Lambda$. This selects exactly one code by the kernel identity, independently of both numberings. The graded translate test excludes negative comparisons.

Consequently the total signed mass at the optimal score is the product, over frame-coded components on both sides, of
$$
                c_0 a+\sum_{\ell\mid a}c_\ell d_\ell=1 ,
$$
where the coefficients are those of Section 2 for the relevant model. A record receives the product of its chosen signed coefficients. Signed integer weights are implemented by a sign and a binary index smaller than their absolute value, with polynomial bit cost. The counts at lower scores are immaterial.

For example on positive inputs let $u_i$ be the signed mass at score $i$ and $v_i$ the mass there with a specified bit of the source order $M$ set. Then
$$
                         \sum_i v_i\prod_{j>i}(1-u_j)
$$
is exactly the requested bit. The optimal row has $u_i=1$, every higher row is empty, and all rows below it are killed by that factor. The same argument applies to polynomial-bit weights computed from the order. This finishes the substitution proof. The conversion from these signed order statistics to positive acceptance uses a separate argument, as in the [signed normalization proof](matrix.md). $\square$

## 8. Removing torus parametrizations by elementary abelian subgroups

For the large-prime step there is a stronger alternative to Sections 4 and 5. It dispenses with explicit Sylow parametrizations, rational torus constructions, choices of Lang solutions and weight lists for the full primary subgroup. The hypothesis concerns only the **abstract isomorphism type** of a Sylow subgroup. The argument works on arbitrary verified frames, including reducible and nonsemisimple matrix representations.

**Theorem.** Retain items 1 and 2 of the group data in Section 1. Use the faithful model of $\Gamma$ there, or just its restriction to $S$, of dimension $N$ over $\mathbb F_{p^f}$. Increase the polynomial cutoff to include $N,f,n^2,e$ and $|O|$. For each remaining nondefining $\ell\mid |\Gamma|$ define $c,b,m$ as in Section 4. Replace item 3 by the assumption that a Sylow $\ell$-subgroup of $S$ is isomorphic to
$$
                            (C_m)^r,\qquad m=\ell^b .
$$
Then the substitution theorem holds with
$$
          d_\ell=(\ell-1)\,\frac{|S|}{m^r}\,\frac{|\Gamma|}{m^r}.
$$
No generators for the full primary subgroup need be chosen. Neither a test for recognizing a particular Sylow subgroup nor knowledge of the number of Sylow subgroups is needed. The group model must imply homocyclicity independently of any guesses.

**Proof.** The assumptions give $r=v_\ell(|S|)/b$ and the same valuation for $|\Gamma|$ since $\ell>|O|$. Throughout take one field extension of absolute degree $\operatorname{lcm}(e,f,c)$ with the fixed embeddings. This degree is polynomial and prime to $\ell$ by Section 4, and its multiplicative group has $\ell$-part of order $m$. Call the field $M$ and its size $Q$. Guess a single $\zeta\in M$ with $\zeta^\ell=1$ and $\zeta\ne1$. These $\ell-1$ choices are explicitly counted. They are used for all elementary abelian tests in this decoration.

### A common determinant argument

Let $P\simeq(C_m)^r$ and $E=P[\ell]$ be its subgroup killed by $\ell$. On a vector space of dimension less than $\ell$ over $M$, let $P$ act linearly with faithful restriction to $E$. Only the matrices of an ordered basis of $E$ will be required. Split the space into nonzero simultaneous eigenspaces $W_\chi$ for $E$. This takes successive univariate factorizations of degrees at most the matrix dimension, retaining only nonzero intersections. Each eigenvalue of a basis element has a unique exponent relative to $\zeta$ in $[0,\ell-1]$, certified by powering. Use the echelon bases of the spaces and order them by their subspace encodings, independently of any numbering of the generators of $E$.

The characters $\chi$ span the dual of $E$ over $\mathbb F_\ell$ after using $\zeta$ to record their exponents. Otherwise some nonidentity element would act trivially. Take the first $r$ independent characters in this order. Since $P$ is abelian, each $W_\chi$ is $P$-stable. The character
$$
                   \delta_\chi(t)=\det(t|_{W_\chi}),\qquad t\in P ,
$$
takes values in $\mu_m$ and restricts on $E$ to $\chi^{\dim W_\chi}$. The selected $\delta_\chi$ still restrict to a basis since $0<\dim W_\chi<\ell$. Hence
$$
                    t\longmapsto (\delta_\chi(t))_{\chi\ \mathrm{selected}}
                       \quad\text{maps }P\text{ isomorphically to }(\mu_m)^r .
$$
Indeed a nontrivial kernel in an $\ell$-group would contain an element of order $\ell$, and the two orders coincide.

Suppose on a free $P$-orbit one has $r$ nonzero scalars transforming by the indicated determinant characters or their inverses. Then requiring
$$
                          z^{(Q-1)/m}=1
$$
for every selected scalar $z$ retains exactly one orbit member. The characters map onto all possible primary corrections. It suffices to evaluate these scalars on the proposed member. The verifier never computes a translating element of $P$.

### One basis per elementary subgroup

Guess $r$ elements of $S$ which commute and have order $\ell$. In the faithful $N$-dimensional abstract representation perform the simultaneous splitting with respect to this tuple and require rank $r$ for the exponent rows. This certifies that the tuple generates an elementary abelian subgroup $E$ of rank $r$, since a relation among the generators annihilates every row. Conversely every basis of any such subgroup gives rank $r$ by faithfulness.

The ordered eigenspaces and their first independent characters depend only on $E$. Order the proposed basis $x_1,\ldots,x_r$ by requiring the selected characters $\chi_i$ to satisfy
$$
                               \chi_i(x_j)=\zeta^{[i=j]} .
$$
These equations prescribe the actual dual basis. Each subgroup contributes exactly one tuple for each fixed $\zeta$.

Every rank-$r$ elementary abelian subgroup lies in some Sylow subgroup $P$, where it must equal $P[\ell]$ by the rank. Consequently all the possible $E$ are conjugate and every such $P$ lies in $N_S(E)$. A single $E$ can belong to several Sylow subgroups. In the counts below fix any one such $P$ for the proof only. No choice of $P$ is encoded.

### Normalizer decorations

Guess $v\in N_S(E)$. Verify this by expressing $vx_jv^{-1}$ in the ordered basis of $E$ for each $j$. The exponents are unique, and containment suffices for equality. On the faithful model of $S$, with the selected spaces of the previous step, take the determinant of the map
$$
                            v:W_\chi\longrightarrow v W_\chi
$$
in the two echelon bases. Under right multiplication by $t\in P$ the target space and both bases are unchanged and the determinant is multiplied by $\delta_\chi(t)$. The test of the common determinant argument retains $|N_S(E)|/m^r$ elements. This number does not depend on which containing Sylow subgroup was used in the argument. The actual test depended only on $E$. As $E$ ranges over its conjugacy class, the number of decorations for a fixed $\zeta$ is therefore
$$
                [S:N_S(E)]\, |N_S(E)|/m^r=|S|/m^r .
$$

### The frame determinant

Now take the verified frame $\theta$ and its algebra $A_\theta$ in the actual $n$-dimensional graded representation, extending scalars to $M$. Use the ordered word basis from Section 3. The group $S$ acts faithfully on $A_\theta$ by conjugation by lifts. This is well defined since different lifts differ by an element of $Z(D)$ and such elements centralize the span. Faithfulness follows since the kernel on the generators is exactly the center before passage to the simple quotient. The algebra dimension is at most $n^2<\ell$.

For each of the $x_j$ evaluate a lift in the frame and use its conjugation on this algebra. Split for $E$ as above and write $A_\chi$ for the resulting eigenspaces. Use subspace encodings in the ambient matrix space. For each selected character take the projections of the ordered word basis onto $A_\chi$ along all the other eigenspaces. Keep the first independent projected vectors until obtaining a basis of $A_\chi$. Let $z_\chi$ be the determinant of their columns in its echelon basis. These determinants are nonzero by construction.

Under inner precomposition by $t\in P$ the span algebra is unchanged and the word basis transforms by conjugation by a lift of $t$. Since $t$ centralizes $E$, this conjugation commutes with the action of $E$ on the algebra. Thus the actual eigenspaces, their order and the projections onto them are unchanged. The projected vectors transform by the same conjugation, so the chosen independent positions are unchanged and $z_\chi$ is multiplied by the determinant character on $A_\chi$. The pivot requirements on $z_\chi$ therefore retain exactly one frame per $P$-orbit. For every fixed decoration there are exactly $|\Gamma|/m^r$ retained frames.

Multiplying the three factors proves the formula for $d_\ell$. Its value is prime to $\ell$. All tests on the frame itself used the generator tuple and group evaluation on lifts of the elementary subgroup. Semisimplicity of the whole frame was never used. The resulting accepted frames are concrete and Section 6 applies without alteration. $\square$

### Variant retaining a Lang equation

If the model already supplies the twisted elementary subgroup $E_0=P_0[\ell]$ inside the Lang construction of Section 5, one can use the same determinant argument there in place of full torus weight extraction. Assume the working field contains the entries of all Lang solutions and has primary unit order $m$ as above. Take the cutoff larger than the dimension of the faithful matrix realization used for these solutions. For a fixed admissible basis of $E_0$ use its simultaneous eigenspaces $W_\chi$ and test the determinants of
$$
                        g:W_\chi\longrightarrow g W_\chi
$$
in echelon bases. Right multiplication of $g$ by $P_0$ preserves these target spaces and transforms the determinants by the required characters. Thus exactly $|\mathbf G^\varphi|/m^r$ Lang solutions pass. With each retained solution transport the elementary basis to the finite group and project to $S$. Apply the frame determinant test to that basis, reusing the same $\zeta$. If the basis of $E_0$ was specified uniquely for that $\zeta$ and the fixed abstract data, the total count is
$$
                  (\ell-1)\,
                  \frac{|\mathbf G^\varphi|}{m^r}\,
                  \frac{|\Gamma|}{m^r}.
$$
This variant replaces the elementary-subgroup and normalizer decorations. It does not multiply them by an additional Lang count.

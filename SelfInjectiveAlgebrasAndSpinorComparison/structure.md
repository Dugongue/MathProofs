# Fourth-order comparison from sums of paired bilinear forms

Let $k=\mathbb F_3$. In a four-linear table allow products of bilinear forms on **any** of the three pairings of its four slots. Write $r(T)$ for the minimum number of summands in
$$
 T=\sum_{ij\mid kl}\sum_{a=1}^{r_{ij}} B_{ij}^a B_{kl}^a ,
 \qquad ij\mid kl\in\{12\mid34,13\mid24,14\mid23\}.       \tag{1}
$$
Each slot occurs once in each product. This is partition rank restricted to the three balanced partitions. In particular it can be much smaller than every matrix flattening rank. The one-against-three partitions are excluded.

**Theorem 1.** Consider any finite list of named four-linear forms and linear and bilinear data. Spaces can repeat within and between forms. Dual spaces are permitted using evaluation. Let $r$ be the maximum of $r(T)$ over the individual source four-linear forms, taking zero on an empty list. With ordinary three-tensor isomorphism decisions one can do the following in deterministic total cost
$$
                       3^{O((r+1)^2)}\operatorname{poly}(N)
$$
for explicit length $N$.

* Decide simultaneous comparison, with any specified products of determinants.
* Return the full affine space of attainable signs when nonempty, a comparison for requested feasible signs, and the exact number of comparisons giving those signs.

No decomposition, rank bound, input group generators or comparison matrix are supplied. There is no bound on the number of forms. The exponent uses the maximum of the individual costs. We count the original comparisons. No multiplicities introduced by decision queries are counted.

The applications in Section 8 include the [single matrix algebra and a line](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/matrix.md) and [Frobenius multiplication of socle degree four](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md). In particular the special orthogonal problem on one matrix algebra and a line reduces to ordinary TI for metrics of balanced rank $O(\sqrt{\log N})$. The usual input metric on the matrix part can have full matrix rank $d^2$ in this result.

## 1. Two ingredients

Throughout, $H_i\le V_i$ are current subspaces with prescribed maps on $V_i/H_i$. Initially take $H_i=V_i$. They are attached to vertices, so a repeated vertex has the same subspace at each occurrence. Ordinary TI decisions test feasibility of any intermediate pins. Indeed a four-linear table can be represented by its map on two tensor products with the two product arrows retained. Their values span, forcing the induced maps. All subspace, fixed-map and quotient tests below are named linear or bilinear data as in [the diagram packing](../HiddenFlagsAndTensorOrientation/algebra.md).

### Terminal calculation

Suppose all forms vanish whenever any three arguments are in the corresponding $H_i$, independently of the remaining arguments. With the maps on the quotients fixed we have polynomial time without an oracle, including witnesses and counts for prescribed signs. This follows by exactly the [simultaneous comparison lemma](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/structure.md) with the following extension to higher arity.

Choose complements with prescribed quotient maps represented by identities. The substitutions are $(h,q)\mapsto(X_i h+c_i q,q)$. Expand every ordered slot, retaining each component separately. Entries with two arguments in the $H_i$ are named bilinear forms on those spaces indexed by the other quotient basis arguments. Entries with exactly one are lists of covectors $\ell$. Substitution by shifts $c$ changes these lists by a linear operator $Dc$ formed by contracting the two-argument entries. There is no term with three arguments from the $H_i$. Thus the same equations
$$
        Y_i M=M'X_j,\qquad Y\ell=\ell'+D'c,\qquad Y_i=X_i^{-t}
$$
hold with all positions used. Here $M$ ranges over the two-argument entries and their transposes and $Y$ acts on each covector by its own dual map. We still have $YD=D'X$ on the shifts by the first equations. The endomorphism algebra with involution, scalar normalization and shift kernel of the cited proof therefore apply verbatim. Finally the differences in the entries with all arguments from the quotients are additive on the group of truncated source comparisons, since this group fixes every table pulled back from the quotients. Hence the same correction by the additive image and the independent binary sign image gives the full result. This argument does not require the four positions to belong to different spaces.

### Sampling a finite list of frequent values

For any multilinear function of at most four independent vector variables over $k$, frequencies of each individual output vector can be estimated simultaneously to additive error $\epsilon$ by an explicit list of $\operatorname{poly}(N,1/\epsilon)$ evaluations. The output dimension does not appear in the exponent. Indeed on a space of dimension $b>0$ choose an extension $E$ with $|E|>4b/\epsilon$ and take
$$
               (\operatorname{Tr}_{E/k}(y x^j))_{0\le j<b},
                     \qquad x,y\in E.
$$
Every nonzero linear functional has additive character bias at most $(b-1)/|E|$, by summing first over $y$ and bounding the roots in $x$. The extension can have size $O((b+1)/\epsilon)$ by choice of degree and can be constructed by trial division within polynomial cost in that size. Use the singleton distribution for a zero space. Replacing uniform inputs by these lists one variable at a time changes each output character expectation by at most $\epsilon$ in total, since fixing the rest leaves a linear function. The same holds for affine dependence in each variable. Fourier inversion for the indicator of one vector averages these errors. Only values encountered in the explicit list have to be stored.

Given $0<\tau<1$ choose $\epsilon=\tau^2/256$. In $[\tau/2,\tau]$ choose a threshold at distance greater than $2\epsilon$ from all empirical frequencies on the source. This is possible since only frequencies at least $\tau/4$ can interfere and there are at most $4/\tau$ of them. On the target use that same threshold. For any genuine comparison transporting the input distributions and intertwining the outputs, the two retained lists above threshold are matched exactly. This holds for every comparison extending the currently fixed earlier choices. Every value of true frequency at least $\tau$ is retained. This is the frequent-value method of [the trilinear construction](../SpecialLinearTensorTransport/Heavy.md) with several independent input arrays.

## 2. The tests on the current subspaces

Fix a trial integer $t\ge1$. In the proofs of success assume $r\le t$. Use
$$
             R=20t,\qquad m=64t,\qquad \tau=3^{-256t^2}.
$$
The following tests are performed for each table, with all choices of output slot. Use independent variables in distinct positions even when their underlying spaces coincide.

* For output in $H_1^*$ take three independent arrays of $m$ uniform vectors in $H_2,H_3,H_4$ and an independent uniform array $\Theta\in k^{m\times m\times m}$. Use the frequent values of
$$
                \sum_{a,b,c}\Theta_{abc} T(-,x_a,y_b,z_c)|_{H_1}.
                                                               \tag{2}
$$
* For one of the other positions, say slot four, take one basis element of $V_4/H_4$ and a uniform lift $w$ of it, independently of the two other arrays and a uniform $\Theta\in k^{m\times m}$. Use the frequent values of
$$
                \sum_{a,b}\Theta_{ab} T(-,x_a,y_b,w)|_{H_1}.       \tag{3}
$$
Use all quotient basis elements, with their respective prescribed images on the target.

Both are covered by Section 1, with each array a single vector variable. A nonzero retained covector gives a mark in a transportable list of size $3^{O(t^2)}$. We can prescribe its image by ordinary decisions and shrink its output space $H_i$ to the kernel of that covector. The induced map on the new line quotient of $H_i$ is known. To complete the map on $V_i$ modulo the smaller subspace we only have to determine a linear map from the previously prescribed quotient to this line. For each old quotient basis lift, try all three remaining values of its image modulo the smaller subspace. All preceding prescriptions stay in force. On the source identity branch take the actual identity on the enlarged quotient.

Repeat until there is no nonzero retained value in any of these tests. Each step decreases the sum of dimensions of the current subspaces. The tests may depend on earlier quotient maps and the chosen source basis. Section 7 explains the stabilizer argument for handling these choices.

## 3. What the first test forces

Take the restriction $T_0$ to the product of the four current subspaces and a minimum presentation (1) of it. For a split indexed by $ij\mid kl$ let $E_{ij}$ and $E_{kl}$ be the two factor spans, in the respective spaces of bilinear forms. Both lists are independent by minimality. The split tensor identifies each span with the dual of its partner. We will show that when (2) has no nonzero frequent value, every nonzero form in each $E_{ij}$ has matrix rank **greater than $R$**. Empty spans are allowed.

Call $L_{ij}$ the subspace spanned by all forms in $E_{ij}$ of rank at most $R$. It has a basis of such forms. Use a complementary space $D_{ij}$ in $E_{ij}$. The change of basis on one side of the split transforms the list on the opposite side dually. In particular the coefficient space paired with $D_{ij}$ in this expansion is $L_{ij}^{\perp}\le E_{kl}$, the annihilator for the perfect pairing just specified.

### Restriction to small grids

Fix output slot $i$. In each other slot $j$ choose the $m$ uniform sample vectors, giving a linear map from $k^m$ to $H_j$. With probability greater than $1/2$ all of the following hold.

1. Restricting a factor span involving $i$ along the other slot keeps its forms linearly independent.
2. Restricting either argument or both arguments of any other factor span to the grids preserves the rank of each of its forms up to truncation at $R+1$. That is, the lesser of the rank and $R+1$ is unchanged.

Indeed for a fixed form of rank at least $a$, the loss below rank $a$ in one random restriction has probability at most $3^{a-m}$, by testing a fixed independent set of $a$ coordinate functionals in its image and taking a union bound over nonzero linear combinations. Apply this conditionally to the second restriction too. Taking $a$ the rank truncated at $R+1$ and summing over the at most six spaces of size at most $3^t$ proves the assertion. We call such grids good for this output.

On a good grid, as $\Theta$ varies the output of (2) belongs to a space of dimension at most $mt$. Indeed each split contributes at most $m r_{ij}$ vectors by varying the argument directly paired with $i$. Every attainable vector thus has conditional probability at least $3^{-mt}$. Let $P_i\le H_i^*$ be the sum of the column spaces in slot $i$ of the low-rank bases of the $L_{ij}$. It has dimension at most $Rt$. If every good grid admitted some nonzero output in $P_i$, one fixed such vector would have frequency at least $3^{-mt-Rt}/2>\tau$. Thus for each $i$ there is a good grid such that
$$
       \operatorname{im}(\Theta\mapsto\text{output of (2)})\cap P_i=0 .
                                                               \tag{4}
$$
This grid is only used in the proof.

### Eliminating the low factors

We use the following elementary fact about a relation on three spaces, written in the form
$$
             \sum_a v_{j,a}\otimes F_{kl,a}
            +\sum_b v_{k,b}\otimes F_{jl,b}
            +\sum_c v_{l,c}\otimes F_{jk,c}=0 .                   \tag{5}
$$
If the total number of terms is at most $t$, then every contraction of the **first sum** at slot $j$ has matrix rank at most $t$, by moving the other two sums to the other side. The same holds for the other sums. In particular, for the restricted $E_{kl}$ on a good grid, all these first-sum contractions belong to the restricted $L_{kl}$, by rank preservation. The same claim holds if several terms in the first sum are first combined in a basis of $E_{kl}$.

On the good grid (4), consider any $\Theta$ killing the arrays with one free argument at $j$ and a coefficient in the restricted $L_{ij}^\perp$ at the complementary slots, for every $j\ne i$. Precisely, $\Theta$ annihilates the sum of the spaces
$$
                 (k^m)^*\otimes (L_{ij}^\perp)|_{\rm grid}
$$
inside the trilinear arrays on this grid, with positions ordered as indicated. All the $D_{ij}$ contributions to (2) then vanish. The output lies in $P_i$ and hence is zero. By duality, for **every** test vector in slot $i$, the remaining scalar trilinear array from the $L_{ij}$ contributions belongs to that sum of spaces.

Subtract such an expression to obtain (5), combining terms on each split in the basis of the full restricted $E_{kl}$. Its total number of terms is at most $t$. Therefore modulo the restricted $L_{kl}$ the first group is zero. Vary the test vector at $i$ and the grid argument at $j$. The evaluation vectors of the low basis in $L_{ij}$ span their whole coordinate space, by independence after restricting the $j$ slot. Consequently the dual partners of that basis are in $L_{kl}+L_{ij}^\perp$. Together with $L_{ij}^\perp$ they span $E_{kl}$, so
$$
                          E_{kl}=L_{kl}+L_{ij}^\perp .
$$
The dimensions give $\dim L_{kl}\ge\dim L_{ij}$. Interchanging the two pairs gives equality. Thus the low spaces pair perfectly and the split tensor is a sum of its low-low part and its high-high part using the two mutually opposite annihilator complements.

Now use these complements in the same argument with the same grid. The low contributions in each of the three groups of (5) have coefficient space $L_{kl}$, and the subtracted terms have coefficient space $L_{ij}^\perp$. These spaces are disjoint. Since all contractions of the group belong to $L_{kl}$, each subtracted group is zero. The sum of the low-low terms therefore vanishes on the grid, with slot $i$ unrestricted.

To conclude that the low-low sum is zero globally, suppose otherwise. A nonzero scalar four-linear value is detected with probability at least $(2/3)^3$ by the first three sample vectors in the non-output slots, leaving a nonzero covector at $i$. Indeed at each step the kernel of a nonzero linear map has relative size at most $1/3$. The failure probability for goodness above is at most $12\cdot 3^{t+R+1-m}$ and the failure probability for (4) is at most $3^{mt+Rt}\tau$ by the conditional probability bound and a union bound. Their sum is less than $(2/3)^3$. Thus the same argument can use a grid detecting the low-low sum, a contradiction. Deleting the vanishing low-low sum would shorten (1) if any $L_{ij}$ were nonzero. This proves the rank claim.

## 4. Recovering the high-rank factors on the current spaces

We give a deterministic recovery of the factor spaces of the restricted table $T_0$. It also proves these spaces are carried by every comparison. For the moment suppose a presentation with at most $t$ terms has independent lists and the rank property of Section 3. The following construction applies to any such presentation.

Fix $ij\mid kl$, write $b=r_{ij}$, and let $s$ be the total number of terms in the other two splits. For any $x\in H_k,y\in H_l$, the matrix on $H_i,H_j$ obtained by contraction is
$$
                         M(x,y)=C(x,y)+D(x,y)
$$
where $C$ is the linear combination of the $b$ forms of $E_{ij}$ using the $b$ values in $E_{kl}$, and $D$ has rank at most $s$ by the crossed terms. We refer to $C$ as the center. Two such matrices have the same center exactly when the rank of their difference is at most $2t$. This follows from $R>4t$.

Every coefficient vector in $k^b$ occurs as a center. Moreover for each one there are three samples with that center for which the three sets of $s$ column factors of the crossed terms are collectively independent and the same holds for the three sets of row factors. Here each crossed term has the form of one column times one row, each depending linearly on $x$ or $y$.

To see this deterministically, use a bias bound $\epsilon=3^{-30t}$ independently in all slots of three sampled pairs as in Section 1. With uniform inputs the probability of a prescribed center is at least $3^{-b}-3^{-R}$ by Fourier inversion. Each nonzero character tests a bilinear form of rank greater than $R$, and its bias is the probability of a vector landing in its kernel. The small-bias lists change this probability by at most $2\epsilon$. The three samples are independent. A given nontrivial relation among the $3s$ column factors has probability at most $3^{-R}+6\epsilon$. Indeed one sample variable enters by a nonzero combination from one factor span of rank greater than $R$. The bound for uniform inputs follows by conditioning on the other variables, and the error bound follows by the same character argument. The same reasoning holds for rows. The union bound $2\cdot3^{3s}(3^{-R}+6\epsilon)$ is less than $(3^{-b}-3^{-R}-2\epsilon)^3$.

Here are the explicit steps, without any high-rank presentation as input. Use the above lists of pairs and the difference rank threshold to obtain the classes of common center. The largest within-class difference rank is $2s$. In each class find a triple $M_1,M_2,M_3$ attaining that rank on all pairs, with the column spaces of differences together spanning dimension $3s$ and the same for rows. Repetition is allowed for $s=0$. The triple just proved to exist works. For any successful triple, the column space of $M_a-M_b$ is the direct sum of those of $D_a,D_b$, by equality in the rank bound. Intersect the two difference column spaces using the index $a$ to get exactly the column space of $D_a$, since the three spaces are independent. Similarly get the row space. Solve for $C$ by requiring $M_a-C$ to belong to the tensor product of these recovered column and row spaces for each $a$. The intersection of the three product spaces is zero, hence this gives the true center uniquely.

The centers span $E_{ij}$. Repeat on all pairs of slots. The description by rank classes on the entire sets of pairs is intrinsic. In fact two possible high-rank presentations give exactly the same classes. For each, the largest within-class difference rank on the full domain equals twice its $s$. Any successful triple for one therefore works for the other and gives the same center. Transporting the presentation by any comparison gives the same conclusion on the target. The small lists need not themselves be equivariant.

Finally the product spaces for the three splits are independent. In a relation, fixing one slot leaves a relation of the form (5). The rank bound kills every group by the high-rank property, for every choice of the fixed argument. Thus the three split tensors can be recovered by a unique linear solve. In each split choose dual factor bases relative to its recovered tensor, giving (1) on the current spaces.

## 5. The entries with three current arguments

For brevity call arguments in $H_i$ hidden. Fix a lift $w_0$ of a quotient basis vector in slot four, and put $C=T(-,-,-,w_0)$ on the first three hidden spaces. We will extract a canonical term
$$
         C_{\rm main}\in E_{12}\otimes H_3^*+
              E_{13}\otimes H_2^*+
              E_{23}\otimes H_1^*                               \tag{6}
$$
such that $C-C_{\rm main}$ is a trilinear form of slice rank at most $2t$, independent of the lift. The three groups are independent by (5). Changing the lift only adds a contraction of the restricted table, which belongs to the displayed sum. We must ensure that precisely this addition goes to $C_{\rm main}$.

By the balanced bound on the original table, $C$ is a sum of at most $t$ terms each consisting of a bilinear form and a covector in the remaining position. For $i=1,2,3$ put $L_i$ equal to the span of the covectors so appearing in that position, and $K_i$ their common kernel in $H_i$. These spaces are only used in the proof. The $E_{ij}$ still restrict injectively to $K_i\times K_j$, since the two codimensions cost at most $2t$ in rank.

### Interpolation on a pair of kernels

We first show that on $K_i\times K_j\times H_k$ the table $C$ is in $E_{ij}|_{K_i,K_j}\otimes L_k$, for each of the three choices. Otherwise the output in slot $k$ on this rectangle takes values in $L_k$, but does not factor linearly through the evaluations of $E_{ij}$. Some scalar linear test of the output gives a bilinear form independent of the restricted $E_{ij}$.

Take the arrays of $m$ vectors in slots $i,j$ as in (3). With probability at least $3^{-2mt}$ all vectors lie in $K_i,K_j$, and then they are uniform there. On this event, with probability at least $1/2$ the evaluation arrays of a basis of $E_{ij}$ and the additional bilinear form are independent on the grid. Indeed each nonzero combination vanishes on the whole grid with probability at most $2\cdot 3^{-m}$ by testing one nonzero image direction in each of two successive restrictions. There are fewer than $3^{t+1}$ combinations.

Now take $w=w_0+u$ for uniform $u\in H_4$. Require all crossed terms of $T_0$ in (3) involving $u$ paired with a sampled vector in slot $i$ or $j$ to vanish, by setting these bilinear evaluations zero. These are at most $mt$ homogeneous linear equations on $u$. The remaining terms from $T_0$ use the evaluations of $E_{ij}$. Choose $\Theta$ annihilating those evaluation arrays but detecting the independent test. The probability under uniform $\Theta$ is at least $3^{-t-1}$. The resulting output is a nonzero vector of $L_k$. Dividing the product of these bounds by $3^t$ still gives more than $\tau$, contradicting termination of (3).

### Removing the interpolated terms

Subtract from $C$ these three uniquely extended terms, one for each pair, to obtain $C_0$. The term for $ij$ has its last factor in $L_k$ and vanishes on the other two tested rectangles. Therefore $C_0$ vanishes whenever two entries belong to the $K_i$. In adapted bases this says each nonzero entry has at least two factors from the $L_i$.

The sum of the three subtracted terms is $C_{\rm main}$. To recover it without any of the spaces $L_i$, fix a vector in slot $k$ and contract $C$ there. The result is a matrix within rank $4t$ of the contribution from $E_{ij}\otimes L_k$. Indeed the other two subtracted terms together contribute rank at most $2t$ by their numbers of summands. For $C_0$ with two or more low factors, the surviving matrix has one row or column factor in the low spaces, so has rank at most $2t$. Thus the total error rank is at most $4t$. Only one element of $E_{ij}$ is within rank $4t$, since every nonzero difference has rank greater than $20t$. Try the at most $3^t$ candidates on a basis of the contracted slot and extend linearly. This recovers the three contributions exactly. Also $C_0$ has slice rank at most $2t$ by its original expansion of length at most $t$ and subtraction of at most $t$ terms.

The recovery is intrinsic under the action on the hidden spaces. Changing $w_0$ by $u\in H_4$ adds a term from (6) whose three components are the contractions of the three split tensors of $T_0$. Adding those contributions to the interpolated terms leaves $C_0$ unchanged. The matrices are still within rank $4t$ of the respective new contributions because the numbers of forms in the other two groups have not changed. Uniqueness proves the claim. We use fixed quotient bases and their prescribed images, so no linearity of this rule under rechoosing those bases is needed.

## 6. Lifting bilinear forms and finishing the comparison

The recovered high factors live on $H_i\times H_j$. For each $E_{ij}$ there is now a canonical linear lift of these forms to
$$
     (V_i^*\otimes V_j^*)/(H_i^\circ\otimes H_j^\circ),           \tag{7}
$$
where $H_i^\circ$ denotes the annihilator of $H_i$. This quotient records all entries in which at least one argument is hidden.

To see this, write the split tensor as $\sum_a B_{ij}^a B_{kl}^a$ on the hidden spaces. For a quotient basis lift in position $i$, the recovered component along $E_{kl}$ in Section 5 has the form $\sum_a \ell_j^a B_{kl}^a$. Set the value of $B_{ij}^a$ at that lift and an argument in $H_j$ to $\ell_j^a$ on that argument. Do the same with position $j$. This specifies precisely a lift to (7). Changing the quotient lift adds exactly the old hidden bilinear evaluation, as proved in Section 5. The rule is independent of the factor basis because the split tensor gives the duality of the two bases. Consequently every original comparison satisfying the previous prescriptions transports these lifted spaces.

We can therefore recover the images of the bilinear bases of each $E_{ij}$ by trying at most $3^t$ possibilities per basis member. For every chosen representative of the lifted forms, its image as a **full** bilinear form has only a correction on the product of the two quotients left to specify. This is a vector in $H_i^\circ\otimes H_j^\circ$ with already prescribed transformation on that whole space. Try its entries successively, with only three choices at each step. The corresponding pins modulo the span of unused coordinates are ordinary diagram tests. For example include the tensor product of the duals with the product arrow, and the indicated subspace and quotient by inclusion and projection. The prior quotient prescriptions already force the action on $H_i^\circ\otimes H_j^\circ$. After this step we impose the matched full representatives as named bilinear forms.

For each original four-linear table subtract on the source the sum of products of its chosen lifts in the recovered presentation of $T_0$. On the target subtract the transported sum under the just prescribed full bilinear matches. This preserves exactly the comparisons with those pins. The target split tensor on the hidden spaces is correct by the uniqueness in Section 4, since pins have been extended only when feasible. The remaining table vanishes on the four hidden slots. Its components with three hidden slots are exactly $C_0$ from Section 5, with their images for the prescribed quotient basis. Thus these trilinears are transported on the hidden spaces, each having slice rank at most $2t$.

For completeness, one can shrink the hidden spaces once more using the [spanning argument for trilinear tables](../SpecialLinearTensorTransport/OneRound.md). For a trilinear form of slice rank at most $s$, choose a vanishing product of subspaces of minimum total codimension, at most $s$. This choice is only for the proof. On the first two subspaces the contractions span the annihilator of the third by minimality. Any nonzero functional on this span takes nonzero values on at least $1/4$ of the pairs in this rectangle, by testing the two arguments successively. Since the possible outputs on the rectangle number at most three to the third codimension, one output detected by this functional has unconditional frequency at least $3^{-s}/4$. Hence the retained lists of Section 1 with $\tau=3^{-2t}/4$ contain a spanning set for this annihilator on each slot. Take the combined kernels of the retained lists on each vertex over all occurrences, prescribing the covector images and completing the new quotient maps as in Section 2. There is no need to test every vector of the combined span. The list images are taken one at a time.

After this refinement the residual tables vanish whenever three arguments are hidden in the new spaces. Indeed this follows by splitting the fourth argument into the earlier hidden part and a quotient lift. Apply the terminal calculation of Section 1 to the residual forms, all original lower-arity data and the additional named bilinear matches. The previous hidden flags and prescribed quotients are consequences of the final quotient maps. There are no free additional witnesses from marking a subspace or a quotient. In particular the only remaining constraints involving the choices made on the bilinear lifts are precisely the named bilinear equations retained here.

## 7. Soundness, adaptive search, counts and costs

The tests can run without knowing the minimum $r$. We give the details since a mistaken small trial bound could otherwise alter the answer.

First test ordinary feasibility. If it fails there are no signs and every count is zero. If it succeeds, start at $t=1$ and double after an unsuccessful trial. The frequent lists of Section 2 are equivariant even for a trial below $r$. At the end of that section demand, separately on each needed input, an explicit presentation on the hidden product with at most $t$ terms, independent lists, and all nonzero combinations on each side of every split of rank greater than $20t$. Use Section 4 to attempt recovery. Any ill-defined step or failed verification abandons the trial. The certificate is checked directly by matrix ranks and tensor equality, with at most $3^t$ combinations per span. The intrinsic uniqueness proof in Section 4 only requires such a certificate.

In Section 5 verify that the computed residual $C_0$ on every basis lift, contracted at **any** vector in any one slot, has rank at most $2t$. This test is deterministic in $3^{O(t^2)}\operatorname{poly}(N)$ time by the rank test below. It guarantees the uniqueness and independence of lifts by the very same $4t$ argument, even when the trial underestimates $r$. The trilinear frequent-value step needs only a direct verification of its final vanishing condition. Thus if all checks pass we have genuine intrinsic lists, transported lifted forms and a correct terminal system. If $t\ge r$ the proofs above guarantee success for every feasible prefix of every comparison. For a trial below $r$, abandon it on any missing completion or failed check. The stopping cost is at most a geometric sum with the displayed bound, with a harmless polynomial factor for the number of doublings.

### Universal contraction rank test

For a linear matrix family $M(x)$ over $k$ put $a=2t+1$. If some $M(x)$ has rank at least $a$, a particular $a$-minor is a nonzero function of degree at most $a$. It is then nonzero on a fraction at least $3^{-a}$ of the arguments. To see this, reduce powers by $x_i^3=x_i$ and induct on a variable of positive degree $d$ using the leading coefficient and the bound of $d$ roots, with $d\in\{1,2\}$. The leading coefficient has total degree at most $a-d$ and $(3-d)/3\ge3^{-d}$. With that many $x$, an independent uniform matrix $Y$ of $a$ columns has $M(x)Y$ of rank $a$ with conditional probability at least $\prod_{j=1}^a(1-3^{-j})\ge1/2$ by projection onto $a$ independent rows. Otherwise the full-column-rank probability is zero.

To approximate this probability, for each subspace $L\le k^a$ estimate the event $M(x)Y L=0$. Using a basis of $L$ it is a single zero-output event for a bilinear table in $x,Y$ and hence is covered by Section 1. Invert on the lattice of subspaces of $k^a$ to estimate the probability that the kernel is zero. Explicitly the weight for a subspace of dimension $j$ is $(-1)^j3^{\binom{j}{2}}$. Indeed the weighted sum over subspaces of a positive-dimensional space vanishes, by grouping the subspaces not containing a chosen line according to their sum with that line. For each containing space of dimension $j\ge1$ there are $3^{j-1}$ complementary hyperplanes, and their weights cancel the containing space's weight. The dimension-zero sum is one. There are at most $3^{a^2}$ subspaces by spanning lists and the weights are at most $3^{a^2}$. Additive precision $3^{-2a^2-a-3}$ per event therefore distinguishes the two cases. This verifies the required test in the stated time. All uses of frequencies in this proof are deterministic estimates with proved margins.

### The group calculation

Carry out the prescribed choices one after another, keeping only prefixes extending to full comparisons by ordinary decisions. To obtain one comparison, try a feasible next image from the current transportable list or the three possible next entries. At the end use Section 1. For generation and counting, run the identity branch on source self-comparisons, with earlier prescribed data fixed to their actual identity images. At each step test every possible next image and complete each success through the later steps, obtaining one actual witness per distinct image. The list of marks at a new stage is determined on the source. The list on the other side is formed with the matched quotient data. These lists may depend on earlier images. They need only contain the possible next images under the current stabilizer. At the identity step the tested object is a covector, a map on a section, a form, or the next entry of an already matched image in a prescribed affine space. For the last case this is a pin modulo the subspace of unused coordinates, which is preserved by the earlier stabilizer because the action on the whole correction space is fixed.

The successful images therefore count the index of the next stabilizer in the preceding one. The witnesses give coset representatives. Along the identity branch multiply these indices by the exact final terminal stabilizer order to obtain the source group order. The terminal sign image, with witnesses, and the signs of the coset representatives span the full binary image. Translate by one cross comparison and solve binary linear equations for any desired products. Composition of the corresponding witnesses realizes the signs. Every attainable product tuple has count equal to the group order divided by the size of the projected binary image, since comparisons form a coset. This accounts for the original comparison fibers as in the [witness transfer framework](../UniversalEngineReductions/README.md).

There are polynomially many successive independent pins and quotient-coordinate entries, since the subspace refinements have total length at most the sum of the original dimensions and bilinear spaces have at most quadratic dimension. Work per list, per tested image and per completion is $3^{O(t^2)}\operatorname{poly}(N)$, including the production of the explicit ordinary decision instances. At each stabilizer step we complete a single witness per image, without enumerating tuples of later choices. Multiplying these bounds and summing over all stages gives Theorem 1. $\square$

## 8. Applications and the role of balanced partitions

### One matrix algebra and a scalar

Use the multiplication comparison $T(xy)=R(x)S(y)$ on $M_d(k)\times k$ with $d>1$. Write the supplied metric on the first mode in these coordinates as a symmetric block matrix
$$
                        \begin{pmatrix}B&m\\m^t&c\end{pmatrix}.
$$
Here $B$ is a four-linear table using $U,V,U,V$ for the row and column coordinates, and $m$ a bilinear form on $U,V$. No nonsingularity of $B$ itself is required. By [the matrix-algebra argument](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/matrix.md), the first map acts by $G\otimes L$ on the matrix factor and by a sign $\alpha$ on the line. Indeed every multiplication comparison has $R=a\phi,\ S=\phi b,\ T=a\phi b$ for an algebra isomorphism $\phi$ and units $a,b$, with $\phi$ inner on the matrix factor and identity on the scalar. Conversely independent invertible left and right matrix multiplications and the scalar sign give precisely the possible first maps. Check $c=c'$ and for each $\alpha$ impose
$$
    B'(G-,L-,G-,L-)=B,\qquad
    m'(G-,L-)=\alpha m,\qquad
    \det R=\alpha(\det G\,\det L)^d .
$$
Theorem 1 applies. There are exactly two lifts $(G,L)$ of each such first map, by simultaneous negation. The first map determines $a$ and $\phi$, leaving $b$ arbitrary. Thus for a prescribed first sign divide the summed pair counts by two and multiply by $2|\mathrm{GL}_d(3)|$. If the second sign is prescribed, exactly half the units realize it by varying their scalar coordinate, and the third sign is the product of the first two. These assertions are in common algebra frames and require the respective basis corrections on changing frames. A witness first map immediately supplies the other two. For $d=1$ all dimensions are bounded.

For example take $d$ a multiple of three, using standard dot products and the bilinear contraction $f(u,v)=u^t v$. Put
$$
       B(u,v,u',v')=(u^tu')(v^tv')+f(u,v)f(u',v').
$$
The three balanced flattenings have ranks $d^2,d^2,d(d+1)/2$. The first two, after relabelling, are identity plus the outer square of the vectorized identity, still invertible because $d=0$ in $k$. The other is identity plus interchange. Yet (1) has just two terms. One may use a rank-one cross term $m$ of choice, taking $c$ outside its Schur-complement obstruction. Thus imposing a small bound on one flattening alone would omit instances covered here.

There is a sharp limitation to replacing balanced partitions with unrestricted partition rank. In the [matrix-algebra encoding](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/matrix.md) the metric block is $H\otimes J+A_1+A_2+A_3$. The first term and $A_2$ each use a single balanced product. Every term of $A_1$ has a fixed covector $u^*$ on one of the two $U$ slots, and every term of $A_3$ has $u^*+p^*$ on one of those same slots. Group each family by the slot bearing the fixed covector. This gives **four** one-against-three terms in total. Consequently even unrestricted partition rank at most six on this metric block retains the full special orthogonal problem. Here the coefficient six concerns the matrix block and the scalar coupling remains as in the encoding. Section 10 below improves six to three and treats the two-term case.

### Standard graded Gorenstein multiplication

For a split local commutative standard graded Gorenstein algebra of socle degree four, take the intrinsic fourfold multiplication on $J/J^2$ with values in $J^4$, in chosen frames. When its balanced rank is $r$ we obtain the same $3^{O((r+1)^2)}\operatorname{poly}(N)$ bound with ordinary decisions for the special-linear multiplication problem. Test each top scalar $\mu=\pm1$. By [the complementary pairing construction](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/algebra.md), an invertible first-degree map carrying the fourfold form to its counterpart with multiplier $\mu$ extends to a graded comparison, since the kernels of contraction are exactly the defining relations in each degree. Every ungraded comparison has the same determinant as its associated graded comparison in adapted frames. The determinant in degrees zero, one, three and four is determined by the multiplier and paired frame changes. It remains to request the determinant on degree two.

To retain that determinant without adding unconstrained trilinear data, we give a separate argument below.

## 9. Signs on additional induced spaces

Here is a useful strengthening of the terminal calculation. One can request polynomially many additional signs, provided each is a multiplicative function of actual comparisons, effectively evaluable on a supplied map in polynomial time. This includes determinant signs on induced subquotients. The assertion applies to the full Theorem 1 because each transversal member is completed to an actual comparison. We need only ensure that the terminal source kernel in Section 1 provides the whole joint image of these characters. One should not assume such a character extends to the group of truncated comparisons.

Write $P$ for the source substitution group preserving entries with a hidden argument. As in [the simultaneous calculation](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/structure.md), the actual source group is $K=\ker(\partial:P\to C)$ for an additive ternary space $C$ of discrepancies on quotient inputs. Thus $g^3\in K$ for every $g\in P$. The group $P$ is an extension by a ternary shift space of the scalar-normalized unitary group of an algebra with involution. Reduction of this unitary group modulo its radical is surjective by the odd-order correction, and the kernel has odd order by the Cayley bijection. Scalar normalization is quotient by the central negation, since the scalar line has sign $\pm1$ before normalization. On the semisimple quotient this normalization is well defined because its odd-order kernel acts trivially on the scalar line. Thus $P$ maps onto a quotient $Q$ of a product of classical groups by a central subgroup with odd-order kernel for the map $P\to Q$.

Take generators of a Sylow two-subgroup of the product of classical groups. Project to $Q$, lift each to $P$ by the unitary correction, scalar normalization and linear shift equations, then **cube each lift**. The resulting elements of $K$ map onto generators of a Sylow two-subgroup of $Q$. Indeed images of Sylow subgroups under surjections are Sylow, and cubing an individual two-element does not change its cyclic subgroup. Since $P/K$ has odd order and the kernel of $P\to Q$ has odd order, the subgroup generated by the cubed lifts has odd index in $K$. Its image under any joint list of binary characters is therefore the whole binary image. Evaluate on these actual comparisons. For cross comparisons start with any corrected comparison, then compose with the cubed lifts. This yields all signs and witnesses, with equal counts for each attainable sign tuple as before.

We include elementary details on obtaining the required Sylow generators over fields of odd order $q$ in characteristic three. Put $e$ equal to the sign for which $q\equiv e\bmod 4$, $a=\nu_2(q-e)$ and $b=\nu_2(q^2-1)=a+1$. Full two-parts of field multiplicative groups are generated by a nonsquare raised to the odd part of the group order. Use repeated square roots of $-1$ to find a nonsquare as in the cited simultaneous calculation. Norm-one cyclic subgroups in quadratic extensions are obtained on two-parts by raising such an extension generator to $q-1$. A norm of any prescribed nonzero element can be lifted by first correcting its square class with the norm of a nonsquare, then taking a square root in the base field.

In the following lists, permuting equal blocks means using a Sylow two-subgroup of their symmetric group. For $h$ blocks, split according to the binary expansion of $h$ and use swaps at each internal vertex of each binary tree on those blocks. Its order has exponent $\nu_2(h!)$ by summing the internal vertices. The valuation checks follow from the classical group order products in [the joint recovery proof](../CoupledClassicalActionsAndMovingAlternatingForms/algebra.md). For clarity $\nu_2(q^{2i}-1)=b+\nu_2(i)$ by repeated squaring and the odd geometric sum.

* In $\mathrm{GL}_h(q)$ if $e=1$ use independent diagonal two-parts and permute the lines. Otherwise use $m=\lfloor h/2\rfloor$ two-spaces with multiplication by the quadratic extension two-part and its Frobenius involution. Permute the planes and on any remaining line take its two-part. The exponents are respectively $ha+\nu_2(h!)$ and $m(b+1)+\nu_2(m!)+(h-2m)$, from $\prod_{i\le h}(q^i-1)$.
* In $\mathrm U_h(q)$ reverse these cases. For $e=-1$ use orthogonal lines with norm-one scalars. For $e=1$ use hyperbolic planes with diagonal $\operatorname{diag}(z,z^{-q})$ from the extension two-part and interchange the two basis vectors, with the analogous permutations and remaining line. The exponents are the same in the respective cases, now from $\prod_{i\le h}(q^i-(-1)^i)$.
* In $\mathrm{Sp}_{2h}(q)$ permute $h$ symplectic planes and on each take a subgroup of $\mathrm{SL}_2(q)$ of order $2^b$. For $e=1$ take the split diagonal two-part and the signed interchange of square $-I$. For $e=-1$ take norm-one multiplication on the quadratic field and compose the field involution with multiplication by an element of norm $-1$. The latter composite has determinant one, squares to $-I$ and inverts the torus. The total exponent is $hb+\nu_2(h!)$.
* For orthogonal groups call a plane preferred if it is hyperbolic for $e=1$ or anisotropic for $e=-1$. On a hyperbolic plane take inverse diagonal scalars from the two-part and interchange. On an anisotropic plane use the norm form, projectively rescaled if necessary, with norm-one two-part and field involution. These give exponents $b$ for a preferred plane and two otherwise. In dimension $2h+1$ use $h$ preferred planes and one line of the needed norm type. Permute the planes and negate the line independently, giving exponent $hb+\nu_2(h!)+1$. In dimension $2h>0$ use $h$ preferred planes if the type $\delta$ is $e^h$, taking hyperbolic total type positive. Otherwise use $h-1$ preferred and one opposite. Permute the preferred planes. The respective exponents are $hb+\nu_2(h!)$ and $(h-1)b+\nu_2((h-1)!)+2$, as follows from $2(q^h-\delta)\prod_{i<h}(q^{2i}-1)$. Dimension zero is trivial.

All changes of bases for the block descriptions are ordinary form isometries by diagonalization and plane or hyperbolic splitting. Each generating list is polynomial in the table sizes.

For the degree-four application the needed character is the determinant on the quotient of the symmetric square by the contraction kernel. It is computable directly on a supplied first-degree comparison since that kernel is transported. For fixed top multiplier, the source stabilizer used in the argument preserves the four-linear form exactly. Thus Section 9 supplies precisely the missing test in Section 8. The sign on the whole algebra follows by the complementary pairings and the known basis corrections. Existence with this sign on associated graded maps suffices by the standard graded hypothesis, even if the input tables use other bases. This proves the stated decision bound for special-linear multiplication. Counts in Theorem 1 and Section 9 here count the first-degree maps. Passing to ungraded multiplication isotopies would also require their additional lift factors.

These are sufficient algorithms for ordinary TI reduction. In particular the one-against-three terms of the matrix encoding are outside the uniform balanced bound proved here. Neither a separation nor elimination of the unrestricted special orthogonal constraint follows.

## 10. The threshold for ordinary partition rank

In the setting of Section 8, let $s(B)$ denote the usual partition rank of the matrix block as a four-linear table. A summand may now also be a covector in just one position times an arbitrary trilinear form on the others. The scalar cross term is unrestricted. Measure the first mode with the other two general linear.

**Theorem 2.** Over $\mathbb F_3$ the following hold for multiplication on a matrix algebra and a line.

* If $s(B)\le2$, special orthogonal comparison reduces to ordinary TI. The bound on the source alone suffices.
* Already on the family $s(B)=3$, this comparison is equivalent to unrestricted special orthogonal TI. Hardness holds with $d$ odd, both matrix blocks nonsingular and the whole metric nonsingular of square discriminant.

These are statements on promised families. No strict separation is assumed.

### Two terms

For $d\le2$ the dimension is bounded. Otherwise a sum of two one-against-three terms has matrix rank at most $2d$ on the matrix arguments. The nonsingular metric with one extra scalar requires rank at least $d^2-1>2d$. Two balanced terms need no change. In the mixed case write
$$
                B=A+S,\qquad S=\lambda(x)C(y,x',y')
$$
after relabeling, with $A$ one balanced term. If the slice is nonzero, fix $x$ with $\lambda(x)=1$ in $S=A^t-A+S^t$, where transpose interchanges the two matrix arguments. Each balanced term then becomes a one-against-two term, and $S^t$ has its covector on the other matrix argument. Thus $C$ is a sum of at most three one-against-two terms. Reattaching $\lambda$ turns them all into balanced products. The balanced rank is at most four, so Section 8 applies without any decomposition as input.

### Three terms

Start with the simultaneous comparison of a nonsingular symmetric metric $H_X$ and a symmetric trilinear table $C$ on $X$ from [the polarizable construction](../FrobeniusMultiplicationAndSpecialOrthogonalComparison/circuits.md). This carries the required determinant on an even dimension $n\ge12$ in common metric coordinates, enlarging the fixed markers if needed. Set $a=(n-2)/2$. Take mutually orthogonal four-dimensional spaces $W_i$ with dot products, $1\le i\le a$, and put
$$
 \begin{aligned}
 W&=\bigoplus_i W_i,&
 P&=k\oplus\bigoplus_i\Lambda^2 W_i^*,\\
 U&=(ku+kp)\perp X\perp P,&
 V&=kv\perp Y\perp Z\perp W .
 \end{aligned}
$$
Here $u,p$ are paired isotropic vectors with pairing one. Use any fixed nonsingular symmetric metric on $P$, norm one on $v$, and copies of $H_X$ on $Y,Z$. Write $H,J$ for the resulting forms on $U,V$. Both dimensions are
$$
                      d=1+2n+4a=2+n+1+6a ,
$$
which is odd. Use $w$ for the coordinate of $u$, equal to $H(p,-)$.

Define a linear map $T:U\to\Lambda^2 V^*$, zero on $u,p$, by the following values, extended by alternation on $V$ and by zero on all other pairs. Use $x,y,z$ in the respective copies $X,Y,Z$.

* $T(x)(v,y)=H_X(x,y)$ and $T(x)(y,z)=C(x,y,z)$.
* The first coordinate line of $P$ has basis vector sent to the alternating form with $Y,Z$ entry $H_X(y,z)$.
* Each $\Lambda^2 W_i^*$ maps by the usual inclusion.

Let $D$ be the symmetric form with just the $Y,Z$ and $Z,Y$ cross terms given by $H_X$. For $b,c\in U$ and $s,t\in V$ give the matrix block the metric
$$
 B(b\otimes s,c\otimes t)
 =H(b,c)J(s,t)+w(b)T(c)(s,t)-w(c)T(b)(s,t)+w(b)w(c)D(s,t).
$$
This is symmetric. Group the last term with the second. There is one balanced product and two single-slot slices. The space $p\otimes V$ pairs perfectly with $u\otimes V$ and annihilates all other blocks. On $(X\oplus P)\otimes V$ the restriction is the nonsingular product metric. This proves nonsingularity, with a discriminant independent of $C$ by the same paired-block elimination. As in [the two-character construction](matrix.md), use $m_0=u\otimes v$ and the full metric
$$
 ((b,s),(c,t))\longmapsto B(b+s m_0,c+t m_0)+\xi st
$$
for matrix arguments $b,c$, with $\xi=\pm1$ making the discriminant square.

The rank is exactly three. Contract the first $U$ slot at $u$ and restrict the other three arguments to $P,W,W$. Take one alternating coordinate on the first two basis vectors per $W_i$ and use those respective basis vectors in the two $W$ slots. This gives the diagonal trilinear table of length $a$. It has slice rank $a$. Indeed if a slice presentation uses $r_i$ slices single in position $i$, the common kernel of the first-position covectors has dimension at least $a-r_1$. By echelon form it contains a vector supported on at least $a-r_1$ coordinates. Contracting with that vector gives matrix rank at least $a-r_1$ and at most $r_2+r_3$. Each balanced product would give just one slice after the contraction at $u$. Hence the balanced rank is at least $a\ge5$, excluding partition rank two by the preceding argument.

### Every comparison gives the intended determinant

As in Section 8 the matrix action is $G\otimes L$, and the scalar action a sign $\alpha$. The cross term and nonsingular matrix block force $(G\otimes L)m_0=\alpha m_0$, so $Gu=\epsilon u$, $Lv=\delta v$ and $\alpha=\epsilon\delta$. Here all nonzero scalars are signs.

The part of $B$ alternating in the two $U$ slots is isolated by subtracting the interchange and dividing by two. Its common radical on $U$ is precisely $kp$. Indeed $T$ is injective on $X\oplus P$ by testing first on $v,Y$ and then the disjoint remaining blocks. Contracting with $u$ forces a radical vector to lie in $\ker T$, and contracting with $X$ forces its $u$ coordinate to be zero. Thus $Gp=\eta p$. The $p,u$ entry gives $L^t J L=(\eta\epsilon)^{-1} J$. Odd dimension forces multiplier one, hence $\eta=\epsilon$. On $v,v$ we get exact preservation of $H$, so $wG=\epsilon w$. On $u,u$ we get exact preservation of $D$. In particular $G$ restricts to $X\oplus P$ without a shear.

The alternating part on $u,b$ gives
$$
              T'(Gb)(Ls,Lt)=\epsilon T(b)(s,t)
                 \qquad (b\in X\oplus P).
$$
Contracting with $v$ recovers $P$ as the kernel there and $Y$ as the $J$-dual of the span of the resulting covectors. Thus $G$ preserves $X$ with some isometry $g$. The equation on $v,Y$ gives $L_Y=\epsilon\delta g$. The operator $J^{-1}D$ interchanges $Y,Z$, hence $L_Z=L_Y$. The remaining summand $W$ is invariant. Testing $Y,Z$ on the $X$ inputs proves that $h=\epsilon g$ is a simultaneous comparison of $C,H_X$.

To account for the last determinant, write $L_W=L|_W$. The equation on $P$ shows that $L_W$ preserves the space of alternating forms $\bigoplus_i\Lambda^2 W_i^*$. Its nonzero rank-two forms are supported on individual blocks, by additivity of rank across the blocks. Their supporting two-planes are exactly all two-planes in the individual $W_i^*$, since every decomposable nonzero wedge occurs. These planes recover the unordered blocks. Within one block any two such planes are joined by a chain of planes with nonzero consecutive intersections, by using a line in each. Planes from different blocks are disjoint. Taking the span in each connected component recovers the block. Thus $L_W$ permutes the four-dimensional blocks. The determinant of pullback on the alternating space is $\det L_W$, since each block contributes the third power of the determinant and block permutations have positive sign in both dimensions four and six. The additional alternating form on $Y,Z$ is preserved exactly. As $\dim P=1+6a$ is odd, the displayed transport law gives
$$
             \det(G|_P)=\epsilon\det L_W .
$$
Here and in the determinant calculation an inverse gives the same sign over $k$. The dimensions of the two matrix factors are odd, so the determinant on the entire first mode is
$$
 \begin{aligned}
     \alpha\,\det G\,\det L
       &=(\epsilon\delta)(\det g)(\epsilon\det L_W)
                   (\delta\det L_W)\\
       &=\det g=\det h .
 \end{aligned}
$$
The last equality uses even $n$. Conversely any simultaneous comparison $h$ acts on $X,Y,Z$ by that map, with identity on all other spaces, and every entry is respected. This proves the lower bound. The converse reduction is the general diagram formulation of special orthogonal comparison. With different input frames, choose the two changes to the common standard Gram matrix with the same determinant, using a final reflection if necessary. $\square$

In particular extending the balanced-rank algorithm even to one balanced term and two opposite single-slot terms on this family would suffice for the full special orthogonal reduction.

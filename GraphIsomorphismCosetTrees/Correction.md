# A limit on simultaneous correction of whole maps

The free choice in [Xuda Ye, *A Faster Deterministic Algorithm for Graph Isomorphism*, version 1](https://hexagonmath.org/2612.07827v1), Lemmas 59.8–59.9, uses the derived series of a **relative** loop group. The prerequisites of an occurrence already have exact whole maps when this group is formed. Can one take a deep derived subgroup just once at the top of a block and then impose the prerequisite identities by intersection?

We give a negative answer for independent correction. The example has one component, one physical block, a perfect upper node, and only two ranks below that node. All destination names are fixed. Even the upper whole map can be fixed exactly **before** taking the common derived subgroup. The obstruction is a relation on four values of an affine function.

We use the chart and witness definitions in Chapters 37–39 and 58 of that manuscript. The example concerns those structural hypotheses. It does not assert that a particular reduction of ordinary graph isomorphism produces this comparison.

## 1. Statement

Use $X^{[0]}=X$ and $X^{[i+1]}=[X^{[i]},X^{[i]}]$. In one component let $T$ be the group of passing tuples. At a key with node $D$ the whole map is the coset $t(T\cap D)$ for $t\in T$. We will have $T$ normalizing every node in the block, so the maps at each node form a group. Write $\lambda_D$ for the quotient homomorphism. Let $B$ be the upper node and put

$$
T_0=T\cap B,\qquad
J_D=\bigcap_{D<E\leq B} E,\qquad
W_D=\lambda_D(T\cap J_D).
$$

The intersection uses the nodes in the chart. All strict ancestors through $B$ are present by Definition 58.9. With the dummy root address and no incoming edge this is precisely the relative loop group of Definition 58.11.

**Theorem.** For every integer $c\geq1$ there is such a comparison over $\mathbb F_2$ with a rank-two key $D$ and an element $g\in T_0^{[c]}$ having the following properties.

1. The element $g$ has identity whole maps at every key of rank less than two. Its whole map $w=\lambda_D(g)$ is nonidentity, and $W_D$ is abelian.
2. There is no witness with value $w$ at $D$ and identity maps at all other keys of rank two and all earlier keys. In fact the identity values at just three other rank-two keys already preclude such a witness.

Thus a genuine tuple can agree with the identity in every quotient by the image of $T_0^{[c]}$, even jointly on each test, while its value at a single remaining key cannot be chosen independently. This applies also to quotients using $T^{[c]}$. The test length is four, and the rank bounds and the field are independent of $c$.

## 2. A group with deep translations

Let $H$ be a finite $2$-group with commuting independent involutions $u_0,\ldots,u_c$ in $H^{[c]}$. For example take $c+1$ copies of the upper unitriangular group of degree $2^c+1$ over $\mathbb F_2$ and use the top right elementary transvection in each copy. A transvection at distance $2^i$ above the diagonal belongs to the $i$-th derived group by induction, since the commutator of the two transvections meeting halfway is the required transvection.

Take the left regular module $M=\mathbb F_2[H]$. Let $V=\mathbb F_2^n$, with $n$ chosen sufficiently large after $H$, and put

$$
S=\operatorname{SL}(V),\qquad
A=\operatorname{Aff}(V,M),\qquad
Q=A\rtimes H.
$$

Here $A$ is the additive group of all affine functions and $H$ acts on their values. We identify $M$ with the constant functions. Put

$$
m=(u_c-1)\cdots(u_0-1)\mathbf e_1 ,
$$

where $\mathbf e_1$ is the basis vector of the group identity. All subset products are distinct, so $m\ne0$. It belongs to $[H,M]$. Moreover, as a constant function it belongs to $Q^{[c+1]}$. Indeed the first $i$ factors applied in order $u_0,\ldots,u_{i-1}$ give an element of $Q^{[i]}$. The next difference is its commutator with $u_i\in H^{[i]}$.

## 3. The comparison

Take a copy of $Q$ at every point $x\in V$, writing a tuple as $((f_x,h_x))_x$. The two copies of $V$ in the following group are translation groups.

$$
T=Q^V,\qquad C=T\rtimes(V\oplus V),\qquad G_0=C\rtimes S .
$$

The first copy translates the indices $x$. The second translates the argument $b$ of every affine function. The scalar $S$ acts simultaneously on indices and arguments by change of variables, trivially on $M$ and $H$. Thus $C$ is the kernel of the scalar projection and $T$ is normal in $G_0$.

Use this same group as the high cover with full supported space, and the displayed $S$ as its minimal lift. Take $K_0=T$ in the single component, with a zero initial output and linear operating transports in $S$. There are no edges or labels. The block has dummy address. Its upper node is $B=G_0^\infty$, the stable derived subgroup. The initial recognition requirement is automatic.

To specify the fresh records, put $X=V\setminus\{0\}$, let $L=\operatorname{Hom}(V,M)$ be the linear functions at the index zero, and take

$$
N=L\times Q^X\leq T,\qquad D=(N\rtimes S)^\infty .
$$

The condition at index zero for $N$ is $h_0=1$ and $f_0(0)=0$. Take all points of the coset space $G_0/(N\rtimes S)$ as bare records. At the identity coset the least scalar mark is empty and the terminal of Definition 58.3 is $D$. Write $D_{x,b}$ for the conjugate of $D$ by the translation $(x,b)$. At the indicated index $x$ its kernel in $T$ requires $h_x=1$ and $f_x(b)=0$. We verify the other conditions on that kernel next.

The log orbit size of the bare record is $2n+\log_2|H|+\dim M$. It is $O(n)$ for our choice of $n$, so the scale for the conditional orbit bound (58.1) may be taken proportional to $n$. The scalar dimension can be arbitrarily large. We take the test length $\ell=4$, the increment bound $w_0=2$ and any fixed rank bound $R_0\geq8$ in Definition 58.7.

## 4. The terminal, its normalizer and its rank

In a semidirect product $P\rtimes S$ with $P$ a finite $2$-group the terminal is the normal closure of $S$. Indeed it contains the perfect subgroup $S$ and the quotient by the normal closure is solvable. This closure is $[P,S]\rtimes S$, where $[P,S]$ is generated by the differences with the $S$-action. In particular

$$
T\cap D=L\times [Q^X,S] .
$$

Here $[L,S]=L$ because $L$ is a sum of dual natural modules. The quotient

$$
Z=Q^X/[Q^X,S]
$$

is abelian. To see this, $S$ is transitive on $X$ and its transport acts trivially in the quotient. Hence two elements from one coordinate can be represented on distinct coordinates where they commute. The quotient is generated by the image of any one coordinate, and $[Q^X,S]$ contains $(Q^{[1]})^X$.

This also bounds the order of $Z$. Fix a nonzero index $x$. Its image group factors through the abelianization of $Q$ with the stabilizer $S_x$ acting trivially. The abelianization is

$$
Q_{\mathrm{ab}}=H_{\mathrm{ab}}\times\operatorname{Aff}(V,M_H),
\qquad M_H=M/[H,M].
$$

Indeed the differences with $H$ act separately on each coefficient of an affine map. The constant part contributes at most $\dim M_H$ bits. The linear part contributes at most $\dim M_H$ further bits, since the coinvariants of $V^\vee$ under $S_x$ have dimension one. Their dual is the fixed space on $V$, which is the line spanned by $x$. Thus

$$
\log_2 |Z|\leq \log_2 |H| + 2\dim M_H .
$$

The group $T$ normalizes $D$. At zero, conjugation by $Q$ preserves $L$, and the difference of an element of $Q$ with a scalar belongs to $L$ because the scalar fixes the argument zero. On $X$ the subgroup $[Q^X,S]$ is normal in $Q^X$ and contains all the required differences by construction. This proves the assertion on the generators of $D$. By normality of $T$ in $G_0$ it normalizes every conjugate of $D$, and then every chart ancestor by Lemma 39.24. All these keys have fixed names. The list of fresh terminals consists exactly of the $D_{x,b}$, since $T$ and $S$ both normalize $D$.

For the rank calculation, $P_D=C\cap D=T\cap D$. The interval from $C$ to $T$ gives the two natural modules of translations. The remaining quotient $T/P_D$ is

$$
(M\rtimes H)\times Z
$$

with trivial $S$-action. Thus the two moving factors are the entire moving count. Explicitly one can refine the latter quotient by a central elementary series with trivial action and compare the two series by Lemma 37.9. Alternatively $\log_2[C:P_D]=2n+O_H(1)<3n$ for sufficiently large $n$, so the grades are thin by Lemma 37.8 and no third moving factor fits. The scalar mark is empty, hence $r(D)=2$. The upper terminal $B$ has rank zero since $G_0/B$ is solvable and the image of $S$ there is trivial.

## 5. What all earlier keys forget

Write $F_{x,a}\in T$ for the element supported at $x$ with constant value $a\in M$ and trivial $H$-coordinate. First, $B$ contains the subgroup $Q^{[1]}$ at every index. Indeed $B$ contains $D$ and its translates, and $D$ already contains each such subgroup away from zero. Consequently

$$
g=F_{0,m}\in T_0^{[c]}
$$

by the construction of $m$. Its class at $D$ is nonidentity.

**Claim.** Every strict chart ancestor $E$ of $D$ contains $F_{0,a}$ for every $a\in[H,M]$.

Since $D$ contains $S$, so does $E$. There is an element $t(v,b)\in C\cap E$ with $t\in T$ and $(v,b)\ne(0,0)$. Otherwise $C\cap E\leq T$ and the interval from $C$ to $C\cap E$ would still have both moving factors from $C/T$, contradicting strict rank drop under proper inclusion. We use the two cases separately.

* If $v\ne0$, then $D$ contains $F_{-v,a}$ for every $a\in[H,M]$ because $[H,M]\leq Q^{[1]}$. Conjugation by $t(v,b)$ moves these elements to zero and permutes their values by an element of $H$. The set of values remains $[H,M]$.
* If $v=0$, then $b\ne0$. Conjugate the linear functions in $L$ by $t(0,b)$. At index zero the translated function for $\ell\in L$ has linear part $h_0\ell$ and constant part $h_0\ell(b)$, where $h_0$ is the $H$-coordinate of $t$ there. Subtract the linear part using $L\leq D$. This supplies all constant functions at zero since $b$ is nonzero.

This proves the claim. By translation of the second argument it holds also for each $D_{0,b}$ with the same constants at zero. For $x\ne0$ already $D_{x,b}$ contains $F_{0,m}$ because $m\in [H,M]$. Thus $g$ gives identity whole maps at every earlier key, including those introduced by interval closure.

To see that $W_D$ is abelian, consider the subgroup

$$
E_*=\left(\big((A\times Q^X)\rtimes(0\oplus V)\big)\rtimes S\right)^\infty .
$$

Here at zero we allow all affine functions with identity $H$-coordinate. It contains $D$ and the second translation group, since $[0\oplus V,S]=0\oplus V$. Hence it strictly contains $D$. It is a chart node since it is a perfect overgroup of $D$ with the same scalar and inherits thin grades by Lemma 37.10. Consequently $T\cap J_D\leq T\cap E_*$ has trivial $H$-coordinate at zero. Its image in $(M\rtimes H)\times Z$ is contained in the abelian subgroup $M\times Z$. In particular

$$
1\ne w=\lambda_D(g)\in W_D\cap\lambda_D(T_0)^{[c]},
\qquad W_D^{[1]}=1 .
$$

## 6. The test preventing independent choice

For a tuple $((f_x,h_x))_x$ the whole map at $D_{0,b}$ determines $(f_0(b),h_0)$. This follows from the kernel description in Section 4 translated to the argument $b$. Distinct arguments give distinct keys since a linear function vanishing at zero can separate zero from any other point, and translations reduce the general pair to this one.

Pick independent $b_1,b_2\in V$. The four principal entries at the common endpoint with nodes

$$
D_{0,0},\quad D_{0,b_1},\quad D_{0,b_2},\quad D_{0,b_1+b_2}
$$

must have a single representative by Definition 58.14. In particular their evaluation coordinates must satisfy

$$
f_0(0)+f_0(b_1)+f_0(b_2)+f_0(b_1+b_2)=0 .
$$

All affine functions satisfy this identity in characteristic two. The requested map $w$ at the first position and the identities at the other three would give the nonzero sum $m$. This contradiction proves the theorem. $\square$

The identity tuple and $g$ are both genuine witnesses. They agree on all earlier whole maps and modulo every joint image of $T_0^{[c]}$ on the remaining lists. The obstruction appears when one selects the map of $g$ at one key and identity maps elsewhere. Any sequence of $c$ successive subgroup restrictions with abelian factors starting at $T_0$ still contains $T_0^{[c]}$ at its end, by induction on the commutator operation. Restricting that same sequence to an image on a list therefore cannot by itself authorize the independent choice.

Taking the prerequisite kernel **first** removes the obstruction here. Its image is contained in the abelian $W_D$, so one more abelian comparison can determine this entry exactly. The example does not exclude keeping relations between the remaining choices or adapting the sequence after exact prescriptions. It gives no lower bound on the complexity of graph isomorphism.

## 7. A sufficient condition for containment

The missing containment can hold even for a nontrivial action on relative loops. It suffices to split a particular extension after passing to a derived subgroup of the quotient. We state the condition for an individual reading.

**Proposition.** Let $R\trianglelefteq G$, $Q=G/R$, and take integers $c\geq1$, $\delta\geq0$. Suppose the projection

$$
G/R^{[c]}\longrightarrow Q
$$

admits a homomorphic section $s$ over $Q^{[\delta]}$. For each $0\leq i<c$ suppose $s(Q^{[\delta+i]})$ acts trivially on $R^{[i]}/R^{[i+1]}$ by conjugation. Then

$$
G^{[\delta+c]}\cap R\ \leq\ R^{[c]} .
$$

**Proof.** Work modulo $R^{[c]}$ and use bars for images there. We claim

$$
\overline{G^{[\delta+i]}}
\ \leq\ \overline{R^{[i]}}\,s(Q^{[\delta+i]})
\qquad(0\leq i\leq c).
$$

For $i=0$ this holds by the section property. In the induction step pass further modulo $\overline{R^{[i+1]}}$. The first factor on the right is then abelian and commutes with the second by hypothesis. Taking the derived group leaves only the image of $s(Q^{[\delta+i+1]})$, proving the next inclusion. At $i=c$ the first factor is trivial. The second factor intersects $\bar R$ trivially by injectivity of its projection to $Q$. Pulling back gives the result. $\square$

For example, if $G=R\rtimes A$ and the image of $A$ on each $R^{[i]}/R^{[i+1]}$ for $0\leq i<c$ has derived length at most $\delta$, the given complement supplies the section and the required actions are trivial. There is no requirement on the derived length of $A$ itself.

To apply the test, let a group of representatives fix the names at a specified key and its prerequisites. Restrict to representatives fixing the block as well. Let $G$ be their image in the loop group at that key, and let $R$ be the image there of the kernel of all their prerequisite readings. The latter kernel is normal because at the fixed names the prerequisite readings compose as group elements. Its image is contained in the relative loop group $W_y$ by Lemma 39.26, using the incoming pointer when present.

For two such representatives agreeing exactly on the prerequisites and modulo $G^{[\delta+c]}$ at the key, their difference at that key is in $R\cap G^{[\delta+c]}$. Under the proposition it lies in $R^{[c]}\leq W_y^{[c]}$. This checks the loop membership required in Lemma 59.8 when $c$ is its cutoff. The lemma allows changes at later grades. The containment alone gives no guarantee that a correction preserves any classes already prescribed there.

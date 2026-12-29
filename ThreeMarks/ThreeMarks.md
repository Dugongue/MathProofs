# Three indistinguishable marks and reconstruction of the central paths

This note gives sufficient results toward [Stanley's tree conjecture, ProofAtlas 458](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The general conjecture is open here.

In a finite tree $K$ mark three distinct vertices, with the **same** mark. For every subset of edges take the spanning forest retaining precisely that subset, and record for each component its order and number of marks. Write $U$ for the sum of these monomials with a separate variable $x_{i,j}$ for order $i$ and mark count $j$. No vertex names are recorded.

The union of the three paths between marks has a unique median $o$, common to all three paths. There are three arms starting at the marks and stopping just before $o$. One arm is empty if $o$ is a mark. A **prefix** of an arm consists of a nonempty initial segment starting at the mark, together with all branches attached to that segment outside the three paths. Its mass is its number of vertices. Equivalently the prefixes are the single-mark sides of cuts of one edge that separate the marks.

**Theorem 1.** From $U$ one can recover the three lists of prefix masses, in order, up to permuting the arms. This holds for arbitrary repetitions between lists. In fact the forests obtained by deleting at most two edges suffice. Thus all three paths and the number of vertices attached outside them at each position, including the median, are determined.

**Theorem 2.** The polynomial $U$ determines the marked tree up to isomorphism if all prefix masses are distinct. Section 3 gives a linear criterion allowing repetitions. In particular if just one mass $r$ repeats, it suffices that among the arms containing $r$ all but at most one contain a further mass different from $n-2r$, where $n=|K|$.

**Ordinary unmarked application.** Fix distinct integers $a,b\ge2$, excluding $(a,b)=(2,3)$. At the three marked vertices attach $b-1$ new leaves each, and at every other vertex $a-1$ new leaves each. Under the conditions of Theorem 2, the ordinary chromatic symmetric function distinguishes the resulting unmarked tree among **all** trees. The rival need not be given by this construction. Section 4 proves that for the indicated choices of $a,b$ the ordinary function recovers the entire three-mark polynomial of the core, regardless of repetitions among the prefix masses.

The method builds on [two indistinguishable marks](../StanleyTreeMethods/TwoMarks.md) and [the colored core extraction](../StanleyTreeMethods/Core.md). The obstruction with three marks is that a partition into three marked regions carries no label indicating which region contains the median. The first proof resolves this ambiguity using a second observation on the same prefixes.

## 1. Recovering the incidence matrix

Index the arms temporarily by $1,2,3$. Write $V_i\in\{0,1\}^3$ for the vector indicating which arms have a prefix of mass $i$. The masses on each arm strictly increase. The sum $m_i$ of the entries of $V_i$ is known by single cuts. We show that
$$
 C_{i,j}=V_i\cdot V_j
$$
is known for every pair. In particular $C_{i,i}=m_i$. Compare two candidates giving the same observations, and use $\Delta$ for their difference.

Deleting two edges to give three components each carrying one mark amounts to selecting prefixes on different arms. If their masses are $i,j$, the remaining mass is $k=n-i-j$. Counting with the possible assignments of positions to equal masses gives
$$
 \Delta C_{i,j}+\Delta C_{i,k}+\Delta C_{j,k}=0
 \qquad(i,j,k>0,\ i+j+k=n).
 \tag{1}
$$
Indeed the count with the three components assigned to the three specified slots of those sizes is the sum of $m_i m_j-C_{i,j}$ over the three pairs of slots. Each choice determines the cuts, with the remaining slot for the component containing $o$.

For a prefix of mass $i$, count the edges outside the three paths in that prefix whose deletion separates a subtree of order $d$ away from the paths. Sum over such prefixes and call the result $f_{i,d}$. When $i>d$, the number of two-edge deletions producing a one-mark side of order $i-d$, a two-mark side of order $n-i$, and an unmarked part of order $d$ is
$$
 f_{i,d}+(m_{i-d} E_d-f_{i-d,d})+C_{i-d,i}. \tag{2}
$$
Here $E_d$ is the total number of off-path edges giving such a subtree, known by single cuts with an unmarked side. The first two terms cut a path edge and one edge inside or outside its prefix, respectively. The third cuts two edges on the same arm. Formula (2) is for $i<n$. Put $C_{s,t}=0$ for $t\ge n$ or $s\le0$ and set $f_{i,d}=0$ when $i\le d$ or $i\ge n$. Taking differences gives
$$
 \Delta f_{i,d}-\Delta f_{i-d,d}=-\Delta C_{i-d,i}. \tag{3}
$$
This holds also for $i\ge n$. Indeed a prefix of mass $i-d$ leaves at most $d$ vertices, including the median. Every off-path subtree of order $d$ must then be inside it, so $f_{i-d,d}=m_{i-d}E_d$. In particular on each progression of step $d$, the sum of the differences $\Delta C_{s,s+d}$ is zero.

Suppose some pair differs and choose the **largest distance** $d$ of any differing pair. For $\Delta C_{s,s+d}\ne0$ we must have
$$
 3s\le n\le 3(s+d).
 \tag{4}
$$
For the lower inequality, if $n<3s$ then $k=n-2s-d<s-d$. When $k>0$, both other distances in (1) exceed $d$, impossible. When $k\le0$, two prefixes of the specified masses cannot be on different arms since the median lies outside both. Thus $C_{s,s+d}=m_s m_{s+d}$ in both candidates. The upper inequality follows similarly since $n>3(s+d)$ would give $k>s+2d$.

An interval of length $d$ has at most two members of a progression of step $d$. By (3) and (4), a differing pair therefore requires $n=3b$ and the two differences at $(b-d,b)$ and $(b,b+d)$ to be nonzero and opposite. Write $c=b+d$. No differing pair can have larger endpoint $t>c$. Its smaller endpoint $s$ would be greater than $b$ by the distance bound, forcing $n-s-t<b-d$. The same argument using (1) or a nonpositive remaining mass excludes it. A differing pair ending at $c$ can have only $b$ as the smaller endpoint, by the same reasoning for $s>b$.

It follows from (3), summing from above, that $\Delta f_{c,j}=0$ for every $j\ge1$. But
$$
 \sum_j f_{c,j}=c\,m_c-\sum_{s\le c} C_{s,c}.
 \tag{5}
$$
Indeed in each prefix the off-path edges count exactly its vertices outside the path, and each path vertex corresponds to a prefix on the same arm up to that position. In (5) the right side differs by $-\Delta C_{b,c}\ne0$, a contradiction. This proves equality of all the inner products.

Finally the indicator vectors with entry sum zero or three are determined outright. Replace every vector of entry sum two by its complement. The remaining singleton vectors have known inner products after this operation, so their equality classes are known. They are therefore recovered up to a common permutation of three coordinates. Restoring the complemented rows and ordering the masses proves Theorem 1.

## 2. Recovering the hanging trees

We give a comparison proof that handles all masses in one induction. At each position of the three paths, including the median, the vertex together with its attached off-path trees forms a rooted tree $B$, rooted at that position. Call these the pieces. Their orders follow by successive differences in the prefix lists and subtraction from $n$ at the median.

For a rooted tree $B$ write $P_B$ for its forest polynomial omitting the root component from each monomial, with variables $x_j=x_{j,0}$ for the other components of order $j$. Give $x_j$ weight $j$ and write $[P]_h$ for the layer of weight $h$. For an ordinary unmarked tree use $U_B$ for the polynomial with no omission. Then
$$
 P_B=\prod_{F}(P_F+U_F),\qquad
 U_B=\sum_{h<|B|}x_{|B|-h}[P_B]_h,
 \tag{6}
$$
where $F$ ranges over the child subtrees of the root. The two choices keep or cut the attachment. The factor for a child tree of order $j$ is monic linear in $x_j$ and involves no higher variables. Thus it is irreducible. Its lower weights give $P_F$ in full. By unique factorization with constant terms normalized to one and recursion, $P_B$ determines the rooted tree.

For a set of positions let its polynomial be the product of its pieces' $P_B$. When a path segment or a subtree of the three paths stays connected, its polynomial records what is detached from it, and subtraction of each monomial's weight from the full mass gives the remaining component order. In particular the product over **all** positions is known by removing the three-mark component variable in every term having one. Indeed keeping all three marks together is equivalent to keeping the entire union of paths connected.

Compare two candidates after matching their arm lists by Theorem 1. If their pieces differ, choose the first weight $d>0$ where any piece polynomial differs and fix a monomial of that weight for which there is a difference. At this monomial the difference of products over any positions is the sum of the individual differences, since every constant term is one. Denote the individual differences by $h_v$. Then
$$
 \sum_v h_v=0,\qquad h_v=0\quad\text{if the piece at }v\text{ has order }\le d.
 \tag{7}
$$
Write $F_i\in\mathbb Q^3$ for the sums of $h_v$ on the respective prefixes of mass $i$, zero on any arm without such a prefix. In particular $F_i=0$ if $i\le d$.

To justify reading differences from the observed polynomial, fix the edges cut on the three paths. Every unmarked region of positions has to contribute its whole mass in variables of mark count zero. If there is any such region, its mass is at most $d$ in a contributing term. Its piece polynomials are already identical by (7) and the choice of first weight, and any detached parts of the marked regions must have total weight less than $d$. Thus these cuts contribute **no** difference. If all regions have marks, the only differences come from removing the specified monomial's full weight from exactly one region, with coefficient difference the sum of $h_v$ there. A region of mass at most $d$ has zero sum and contributes no such difference.

Choose one component with one mark of order $i-d$ and another with two marks of order $n-i$, for $d<i<n$. Only one path cut matters in the difference. The mass removed can be from the prefix of mass $i$ or the complement of a prefix of mass $i-d$. With $\mathbf1=(1,1,1)$ the resulting identity is
$$
 \mathbf1\cdot F_i=\mathbf1\cdot F_{i-d}. \tag{8}
$$
It follows that $\mathbf1\cdot F_i=0$ for all $i$. When the prefix masses are distinct this forces every $F_i$ to be zero. Taking successive differences and using (7) at the median gives all $h_v=0$, a contradiction.

## 3. Allowing repeated prefix masses

For each $1\le d<n$, take the linear conditions (7), $\mathbf1\cdot F_i=0$ and the following further equations on rational numbers $h_v$ at the known positions. Put $G_i=F_{i+d}-F_i$. For every positive triple $i_1+i_2+i_3=n-d$ impose
$$
 \sum_{\substack{1\le a,b\le3\\a\ne b}} G_{i_a}\cdot V_{i_b}=0 .
 \tag{9}
$$
If these conditions force $h=0$ for every $d$, the polynomial identifies the tree.

To see necessity for any first difference, assign the three one-mark components to slots of the indicated orders, with multiplicity as in (1). We need only consider two cuts on different arms. Take slots $a,b$ to be the two prefixes, for now as an unordered pair. The sum of the differences when the weight is lost by prefix $a$ is
$$
 (\mathbf1\cdot F_{i_a+d})m_{i_b}-F_{i_a+d}\cdot V_{i_b}
 =-F_{i_a+d}\cdot V_{i_b}.
$$
There is a corresponding term for prefix $b$. If the remaining region loses the weight, (7) makes its difference the negative of the two prefix differences. This gives $F_{i_a}\cdot V_{i_b}+F_{i_b}\cdot V_{i_a}$. Summation proves (9). The comparison proof in Section 2 now applies.

**One repeated mass.** Suppose only $r$ repeats. Then the only possibly nonzero vector is $F=F_r$, which we assume nonzero. Thus $r>d$. A nonzero coordinate requires a jump into prefix $r$, and a jump out if another prefix follows on the same arm. Each jump requires a piece of mass greater than $d$. Hence
$$
 w_j:=F\cdot V_j=0\qquad(|j-r|\le d),
$$
including $j=r$ by the zero sum. Write $N=n-r$. Since at least two arms contain $r$, $N>r$, and $w_j=0$ for $j\ge N$ since a prefix of that size together with a different arm of mass at least $r$ leaves no median.

In (9) the vectors $G$ are $F$ at $r-d$ and $-F$ at $r$, zero elsewhere. Taking one slot equal to $r-d$ gives
$$
 w_j+w_k=0\quad(j+k=N)
$$
for positive $j,k$ unless one equals $r$. Taking one slot equal to $r$ gives the same equation for $j+k=N-d$ unless one equals $r-d$. A repetition of the fixed slot merely doubles its contribution when the remaining index is different, and the already known zero there suffices. Consequently
$$
 w_{j+d}=w_j\qquad(1\le j<N-d)
$$
except possibly at $j=r-d,r,N-r,N-r-d$. Indeed reflect first in sum $N-d$ and then in sum $N$. The first two exceptions satisfy equality anyway. At $u=N-r$ the neighboring terms $w_{u-d},w_{u+d}$ are zero when in range, by the reflections with partners $r$ and $r-d$, respectively. Thus every term except possibly $w_u$ is zero. In detail, each progression avoiding $u$ meets the zero interval around $r$, and each portion on either side of $u$ in its progression ends at one of the known zeros.

Every further mass other than $u=n-2r$ on an arm containing $r$ therefore forces that arm's coordinate of $F$ to be zero, since it occurs just once. The condition in Theorem 2 leaves at most one possible coordinate, which is zero by the sum. This contradiction proves the assertion.

## 4. Recovering the colors from an ordinary tree

We prove the full polynomial extraction in the application. Use $U_T$ for the ordinary unmarked forest polynomial of the expanded tree $T$. By inclusion-exclusion on monochromatic edges its chromatic symmetric function has precisely these coefficients in the power-sum basis, with a factor $(-1)^{|T|-k}$ for a term of $k$ components. The number of leaves is the number of cuts of one edge producing a singleton, so the order $n$ of the core induced by nonleaves is known. In the construction it is exactly $K$.

Set the variable for a singleton equal to zero. All leaf edges must then be retained, and there are at most $n$ components. The term with $n$ components is present, since every core vertex has a leaf and one can cut every core edge. The same holds in a rival, so every core vertex of the rival has a leaf too. This term gives the multiset of weights, one plus the number of attached leaves. Choose weight $b$ for the marks in both cores. If both weights occur three times, the comparison works for the choice made in the original construction.

Return to the full unmarked polynomial. For clarity denote its variables by $X_i$ and specialize $X_1=1$. Put
$$
 u=t(1+t)^{a-1},\qquad v=t(1+t)^{b-1},\qquad
 \mathcal L(P)=\sum_{i\ge2} [t^i]P\,X_i .
$$
For a core component with $r$ ordinary vertices and $j$ marked vertices the corresponding factor in the expanded forest sum is
$$
 H_{r,j}+[t]u^r v^j,\qquad H_{r,j}=\mathcal L(u^r v^j).
$$
Indeed each leaf may stay in that component, adding one to its order, or detach as a singleton. All $u^rv^j$ with $r+j>0$ are divisible by $t(1+t)$, so $\mathcal L$ is injective on their linear span. Its only possible kernel there consists of multiples of $t$, which cannot be divisible by $1+t$ unless zero.

For each fixed number of components, we show that the products of the linear forms $H_{r,j}$ are linearly independent over $\mathbb Q$ as the multisets of pairs $(r,j)$ range over the possible counts summing to $(n-3,3)$. This suffices by descending induction on the number of components. Subtract the contributions already recovered using the full factors and take the highest remaining degree in the $X_i$. The claimed independence then determines the new coefficients.

Let $W$ be the span of the ordinary forms $H_{r,0}$ for $r\ge1$, which are independent since their highest indices differ. We can use all positive $r$ in an ambient polynomial ring with countably many variables. We need two elementary facts.
$$
 [\mathbb Q(t):\mathbb Q(u)]=a,\qquad
 \mathbb Q(u,v^j)=\mathbb Q(t)\quad(j>0). \tag{10}
$$
For the first, the defining equation of $u$ has degree $a$, and $1,t,\ldots,t^{a-1}$ are independent over $\mathbb Q(u)$ by clearing denominators and comparing distinct degrees modulo $a$. For the second, any embedding over $\mathbb Q(u,v^j)$ sends $1+t$ to $\zeta(1+t)$ for a root of unity $\zeta$, since $(v/u)^j=(1+t)^{j(b-a)}$. Preserving $u$ forces
$$
 \zeta^{a}(1+t)-\zeta^{a-1}=(1+t)-1.
$$
Thus $\zeta=1$, and separability gives the second assertion. This is an application of the simple-subfield calculation in [ratFunc_mem_subfield_of_C_X_mem](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/FieldTheory/RationalFunctionField/SubfieldGeneration.lean) and [degreeOverSimpleSubfield_holds](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AnabelianGeometry/Foundations/CurvesGoodReduction/FunctionFields/DegreeOverSimpleSubfield.lean). An intermediate field containing $t$ contains every rational function, and the degrees in the tower multiply by multiplying bases. Here the calculation gives degree $a$ for every $v^j$ over $\mathbb Q(u)$.

Choose a linear complement to $W$ and grade by degree in that complement. By (10) the forms $H_{r,j}$ for any fixed $j>0$ are independent modulo $W$. Thus products with the three marks in separate components are independent in complement degree three, and products with all three together are independent in degree one. For the remaining case of a pair and a singleton we need degree two. If $a\ge3$, $1,v,v^2$ are independent over $\mathbb Q(u)$, so the two lists for $j=1,2$ taken together are independent modulo $W$. Hence all the required degree-two products are independent as well. These statements follow by extending independent linear forms to a basis and comparing monomials. Descending from complement degree three to one now proves the desired independence.

For $a=2$ and $b\ge4$, put $m=b-2$. The other root over $\mathbb Q(u)$ is $-1-t$, giving
$$
 v^2=P(u)v-(-u)^b,\qquad
 P(u)=u((1+t)^m+(-t)^m).
$$
The parenthesis is a polynomial in $u$ with at least two distinct terms. It satisfies $R_m=R_{m-1}+uR_{m-2}$ with $R_0=2,R_1=1$, giving positive constant and linear coefficients for $m\ge2$.

Write $Y_r$ for the projection of $H_{r,1}$ into the complement. These are independent, and $H_{s,2}$ projects to $\sum_h P_h Y_{s+h}$ where $P_h=[u^h]P(u)$. Group a relation at complement degree two by the common monomial in ordinary forms. Within each group all pairs $(r,s)$ have $r+s$ fixed since the total number of ordinary vertices is fixed. If $A(z,w)=\sum c_{r,s}z^r w^s$ encodes a group's coefficients, the relation is
$$
 A(z,w)P(w)+A(w,z)P(z)=0.
$$
Indeed the coefficient identity is just symmetrization of products $Y_rY_{s+h}$. Since $A$ is homogeneous, each nonzero term of $P$ gives a separate identity by total degree. Using two distinct powers $h,k$ and eliminating $A(w,z)$ gives $(w^h z^k-w^k z^h)A(z,w)=0$. Thus $A=0$. This proves independence in the remaining stated cases and completes the ordinary-tree application.

The two-variable calculation matters, for example, when each ordinary vertex receives one new leaf and the three exceptional vertices each receive at least three. No uniqueness of subset sums is needed. The argument at $a=2$ does not give this extraction for $b=3$, since then $P(u)=u$.

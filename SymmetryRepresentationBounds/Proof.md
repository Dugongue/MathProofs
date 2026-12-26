# The exact induced extension bound in four-variable rigid strongly regular graphs

Put $q=2^D$. Consider graphs with strongly regular parameters
$$
(q^2-1,\ q^2/2,\ q^2/4,\ q^2/4).
$$

**Theorem 1.** For every sufficiently large $D$ there is a set of $q^2-1$ points with a distinguished list of $q-1$ points such that every simple graph $F$ on the list occurs as the induced graph there in an extension $G_F$ with these parameters. For each point of the entire set, one parameter-free formula of adjacency with four variable names defines that point in **every** $G_F$. Both the size of the list and the variable bound are sharp.

In particular there are $2^{\binom{q-1}2}$ pairwise nonisomorphic rigid extensions in this family. The order of quantifiers allows names depending on $D$, independent of the prescribed graph.

The list cannot be larger even in the absence of the logical requirement. For an adjacency matrix $A$ as above, $A^2=(q^2/4)(I+J)$ where $J$ is all ones. An independent set of size $s$ has indicator whose constant component has squared norm $s^2/(q^2-1)$. On the perpendicular complement the operator norm is $q/2$. Thus
$$
(q^2/2)s^2/(q^2-1)\le(q/2)(s-s^2/(q^2-1)),
$$
so $s\le q-1$. For three variable names, even with counting, induction on formulas gives dependence at fixed parameters only on the equality and adjacency pattern of the free variables. After rebinding a name, the counts for all possible patterns against at most two fixed vertices follow from the parameters. Thus no individual vertex is definable with three names.

For background see [Cameron's embedding theorem and the Wallis and Fon-Der-Flaass construction](https://www.sciencedirect.com/science/article/pii/S0012365X03002310). In *Prescribing almost the entire independent-set bound inside a rigid strongly regular graph* the list lost $O(D^2)$ points to a fixed system of labels. Here we store the bits needed for recognition in the row permutations, releasing **every** pair on the list for prescription.

**Theorem 2.** The five names in *Ordered induced universality at the counting threshold in rigid strongly regular graphs* can also be reduced to four. More precisely, for every sufficiently large $D$ a graph of the displayed parameters with four-variable names for all its vertices admits a linear order containing every ordered graph of size
$$
\left\lfloor b_D-8\log(4D)/D\right\rfloor,\qquad
b_D=4D-2\log(4D)+1+2\log e
$$
as an ordered induced subgraph. At size $k=\lfloor b_D-1\rfloor$ every ordered graph has at least $c q^2/k^4$ copies intersecting pairwise in at most one vertex, for an absolute $c>0$. Logs are binary. Here names may depend on the host graph. The two theorems concern separate choices of graph.

## 1. Recognizing a block using three rows

Write $V=\mathbb F_2^D$ with its usual dot product. Use all points $(i,x)\in V^2$ except $(0,0)$. For permutations $d_i$ of $V$ fixing zero, $d_0$ the identity, and arbitrary symmetric bits $b_{ij}$ with $b_{ii}=b_{i0}=0$, put
$$
A((i,x),(j,y))=x\cdot d_i(j)+y\cdot d_j(i)+b_{ij}.
\tag{1}
$$
Include the deleted zero row temporarily. In the sign matrix $(-1)^A$ rows in different blocks (first coordinates) are orthogonal on each column block by injectivity of its permutation. Distinct rows in one block are orthogonal overall by surjectivity of its own permutation. Consequently all nonzero rows have binary weight $q^2/2$ and pairwise distance $q^2/2$. Deleting the zero point yields the stated parameters.

We will ensure two properties.

1. For distinct nonzero $i,j,l$, some $t$ satisfies $d_t(i)+d_t(j)+d_t(l)\ne0$.
2. For nonzero $i,u,v$, some $t$ satisfies $u\cdot d_i(t)\ne v\cdot t$.

Then the zero block consists exactly of the points lying in a triple of distinct rows summing to zero modulo two. Indeed such a triple must have block labels whose images under every $d_t$ sum to zero, by varying the second coordinate in column block $t$. Property 1 and injectivity leave only labels $0,0,0$ or $i,i,0$. In the latter case take $u$ the difference of the two second coordinates in block $i$ and $v$ the second coordinate in block zero. Equation (1) contradicts property 2. Conversely any surviving point of block zero is in such a triple.

This test uses three points and a test column. Agreement of two rows on the now recognizable zero block is exactly equality of their block labels. Three labels sum to zero exactly when the sum of their rows vanishes there. Hence equality and addition on labels are available with four names. All operations on labels use arbitrary representatives in their blocks. The zero label has representatives even after deletion.

A further test on labels $i,j$ will be crucial:
$$
P(i,j)\quad\Longleftrightarrow\quad d_i(i)+d_i(j)=d_i(i+j).
\tag{2}
$$
Take a representative $a$ of $i$, one of $j$ and a third of $i+j$. Ask that the sum of the three adjacency bits against these representatives be constant as a fourth point varies in the block of $a$, comparing each time to its value at $a$. This gives (2) by (1). Using $a$ both as an argument of the sum and as a block reference saves a variable. Throughout, a subformula may rebind every name other than its arguments.

## 2. Naming labels and points

Subdivide the edges of a complete graph on four vertices to distinct path lengths $2,3,4,5,6,D-18$. The resulting $J_0$ has $D$ vertices. Use these to index the units of $V$. Set
$$
U=\{e_i\}\cup\{e_i+e_j\mid ij\in E(J_0)\}.
$$
Choose a basis $B$ disjoint from $U$ by successively avoiding polynomially many points and a proper subspace. Put $S=U\cup B$, of size $3D+2$. Choose an injection $g:U\to V\setminus\{0\}$ such that
$$
g(e_i)+g(e_j)+g(e_i+e_j),\qquad ij\in E(J_0),
\tag{3}
$$
span $V$. Choose the unit images first. On each of the first $D$ edges avoid the translate of the span obtained so far and the previously chosen images and zero. Finish injectively.

Require the following.

* Among nonzero labels, $U$ consists exactly of the $i$ for which $P(i,j)$ holds for all $j$.
* For $i\in U$, $d_i$ fixes $S$ pointwise. For $i\in B$, $d_i$ equals $g$ on $U$.
* Every $d_i(S)$ spans $V$.

Now every block can be named. In $U$ the zero-sum triples of distinct labels are exactly the two units and the corresponding edge label for each edge of $J_0$, since there are no triangles. A unit has at least three distinct partners in such triples by minimum degree two. An edge label has only two. This uses four names since individual partnership uses only its two arguments and a local witness. Adjacency of units in $J_0$ is recognized by their sum lying in $U$.

The degree-three vertices are distinguished by their triples of incident path lengths. Degree at least three uses four names. For the lengths test nonbacktracking walks starting at a degree-three vertex through degree-two vertices to a degree-three vertex. Recursion keeps just the preceding, current and next vertex. After naming both ends of each subdivided edge, its internal points are named by requiring passage through a specified point at a specified step, keeping one more variable. This names every unit. Recursive addition of individually named units names every block.

Suppose the bits $b_{ij}$ for $i,j\in S$ are known. For $i\in B$ name $(i,0)$ as follows. For every zero-sum triple $j,l,m$ of distinct labels in $U$ require points in those respective blocks with the following properties.

* Their adjacencies to the candidate in block $i$ are respectively $b_{ij},b_{il},b_{im}$.
* For each $t\in U$, the sum of their adjacencies to every point in block $t$ equals $b_{jt}+b_{lt}+b_{mt}$.

Use a finite conjunction over the named labels. After selecting the three points and checking the first requirement, rebind the candidate's name inside the second requirement to range over the test points. Thus four names suffice. By (1), the second condition says that the sum of the three second coordinates is orthogonal to $U$, hence zero. For a candidate $(i,x)$ the first condition gives
$$
x\cdot(g(j)+g(l)+g(m))=0
$$
since the three row permutations fix $i$. By (3) this forces $x=0$, which works by taking all three second coordinates zero.

For $i\in U$ the point $(i,0)$ now has a name by specifying adjacency $b_{ij}$ to each $(j,0)$ with $j\in B$. Indeed $d_i$ fixes that basis. If all bits incident to $S$ are known, then the same test against all named $(j,0)$ with $j\in S$ names $(i,0)$ for every nonzero $i$. More generally the complete adjacency pattern to these named points separates the points of any one block, because $d_i(S)$ spans. Thus each point is individually definable for a given choice of data.

## 3. Storing the bits

For Theorem 1 set **all** bits between distinct nonzero indices according to the prescribed graph on the list $(i,0)$, $i\ne0$. Call the indices outside $S\cup\{0\}$ ordinary. For each ordinary $i$ assign the bits $b_{ij}$, $j\in S$, to separate pairs $\{a,a+i\}$ avoiding $S\cup\{0,i\}$. Assign also every bit between distinct labels of $S$ to further such pairs at one designated ordinary index. For each row there are at least $q/2-|S|-1$ eligible pairs and only $O(D^2)$ assignments needed. Make these assignments once, independently of the prescribed graph. Require $P(i,a)$ to have the assigned truth value. Since every label has a name, these are sentences testing all bits incident to $S$, with diagonal and zero bits already fixed.

Choose row permutations independently. At $i\in U$ take a uniform permutation commuting with translation by $i$, fixing pointwise the pairs meeting $S\cup\{0\}$. This permutes the remaining pairs uniformly with independent orientations. At $i\in B$ complete the prescribed images on $U\cup\{0\}$ uniformly.

At an ordinary $i$ first take $d_i(i)=w$ uniform nonzero. For each assigned pair with bit one choose a fresh target pair $\{z,z+w\}$, uniformly without replacement among pairs other than $\{0,w\}$, with independent orientation. For each assigned pair with bit zero use elements from **two** fresh target pairs, choosing the pairs and orientations uniformly and using just one element of each. Now complete the permutation uniformly among all remaining points. This enforces the prescribed tests and leaves only $O(D^2)$ entries exposed before completion.

## 4. Verifying the construction

All required properties hold with probability tending to one. The estimates below also apply if **no** pairs are assigned at ordinary indices, in which case the ordinary permutations are uniform subject only to fixing zero.

First consider property 1 of Section 1 for a fixed triple of distinct nonzero labels. For every ordinary $t$ other than these three labels and their three pair sums, they lie in distinct pairs modulo $\langle t\rangle$ outside $\{0,t\}$. The probability their images sum to zero is $O(1/q)$. Indeed if any one is unassigned, condition on the assigned images and expose that unassigned image last among the three, leaving $q-O(D^2)$ possibilities. If all are assigned, they use distinct target pairs modulo $\langle d_t(t)\rangle$. Expose the pairs used for two labels first, then the pair used for the third. At most one remaining pair can work. Independence across $t$ permits a union bound over all triples.

For property 2 fix $i,u,v$ as there. At an ordinary or basis index, after the prescribed entries and any assigned pairs are exposed, examine $\lfloor q/8\rfloor$ free images in succession. At each step the probability of meeting the specified dot product is at most
$$
(q/2)/(q-O(D^2)-q/8)\le 2/3.
$$
For $i\in U$ examine just one entry from each of $\lfloor q/8\rfloor$ free pairs. Each image is uniform on the remaining target pairs with uniform orientation, so the denominator is now at least $3q/4-O(D)$ and the probability at most $3/4$. Both bounds give exponential decay, enough for all choices.

Every $i\in U$ passes all the tests in (2) by construction. For a basis or ordinary index expose also $d_i(i)$ if necessary. Choose $\lfloor q/8\rfloor$ wholly free pairs modulo $\langle i\rangle$. After exposing the first image of each pair the second is prescribed if the test is to pass. The probability of passing all tests at any such index tends to zero even after summing over indices.

Spanning is automatic on $U$, at zero and by (3) on $B$. In an ordinary row $S$ is wholly free. For a specified linear hyperplane the probability of all images of $S$ belonging to it is at most
$$
\left(\frac{q/2}{q-O(D^2)-|S|}\right)^{|S|}
=(1+o(1))2^{-3D-2}.
$$
There are fewer than $q^2$ choices of row and hyperplane. This proves the required existence for each prescription.

Choose one successful extension per prescribed graph. Section 3 supplies the bits incident to $S$ by sentences. Hence the formulas of Section 2 naming $(i,0)$ can be made independent of the prescription by finite case splits on these sentences. Adjacencies between the named list points now determine the entire prescription by (1). Finally, for each remaining point, take the disjunction over all prescriptions of the sentence recognizing that prescription conjoined with its individual point formula in the chosen extension. All formulas still use only four names. This proves Theorem 1.

## 5. Ordered hosts

For Theorem 2 omit all assignments and choose the bits between ordinary indices independently and fairly, independently of the permutations. Order blocks consecutively in a fixed order. Apply Section 2 of *Ordered induced universality at the counting threshold in rigid strongly regular graphs*. Its packing estimate for (1) uses only the $q-O(D)$ ordinary blocks with independent uniform permutations fixing zero and independent fair bits between distinct ordinary indices. With probability bounded away from zero the two ordered embedding conclusions in Theorem 2 hold simultaneously, using only these blocks. Section 4 gives the structural properties with probability tending to one. Choose a joint success and use its actual bits in Section 2 to name all points. This proves Theorem 2. $\square$

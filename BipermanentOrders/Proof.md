# Exactly which rectangles admit standard bipermanent orders?

Write a bitableau as two arrays of the same shape. Corresponding columns specify row and column indices of square submatrices, and the **bipermanent** is the product of their permanents. Standard means strictly increasing columns and weakly increasing rows in each array. Work in the polynomial ring on a generic $n\times m$ matrix over a field $k$, with positive sizes. We use the standard indexing of [Grochow and Natarajan, Section 7 and Open Question 9.6](https://arxiv.org/pdf/2510.11212#page=95).

**Theorem 1.** The standard bipermanents give a pseudo-ASL admitting a pseudo-ASL term order precisely in the following cases.

* The characteristic is two.
* At least one matrix dimension is one.
* Up to transpose the dimensions are $2\times2$ or $2\times3$.

The conditions are alternatives. We also classify every term order for the $2\times3$ case in characteristic different from two by an explicit family of orders on $\mathbb Z^6$. The obstruction at $3\times3$ uses the restrictions on the first two columns in each choice of a row pair. The construction at $2\times3$ shows why this argument needs the third row.

## 1. Necessary comparisons

Suppose the stated standard basis and order exist. Recall that the unit is least and a strict increase of one factor with a weak increase of the other gives strict increase of the leading standard monomial of the product whenever both products survive. Here all nonzero products survive since the algebra is a domain.

The leading monomial of a product of two nonzero polynomials is the leading monomial of the product of their leading monomials. Indeed the top pair gives a strictly larger leading monomial than every other pair. Its coefficient cannot cancel. Consequently the standard labels form a commutative ordered monoid by taking the leading label of a product. This operation is associative by applying the assertion to three factors, and it is cancellative by strict order preservation. Its group of differences is ordered by cross addition. Let $w(f)$ be the label of the leading monomial of $f\ne0$ viewed in this ordered abelian group, with the unit labelled zero. It satisfies
$$
 w(fg)=w(f)+w(g).
$$
Distinct standard labels have different weights. A sum of nonzero terms of different weights has the larger weight, and a nonzero sum of two of equal weight has smaller weight exactly when their leading terms cancel.

For any two rows in increasing order put
$$
 a_i=x_{r i},\qquad b_i=x_{s i},\qquad
 p_{ij}=a_i b_j+a_j b_i\quad(i<j),\qquad
 \delta_i=w(a_i)-w(b_i).
$$
The labels $p_{ij}$ and $a_i b_j$ are distinct standard products. Therefore $\delta_i\le\delta_j$, since otherwise $p_{ij}$ would have the weight of $a_i b_j$. At equality we necessarily have
$$
 w(p_{ij})<w(a_i b_j).
 \tag{1}
$$

For $i<j<l$, a strict $\delta_i<\delta_j$ would give
$$
 w(a_l p_{ij})=w(a_l a_j b_i)=w(a_j p_{il}),
$$
as the antidiagonal terms dominate in both permanents. Both outside products are standard and distinct, a contradiction. Hence
$$
 \delta_i=\delta_j\qquad(i<j<l).
 \tag{2}
$$

Over characteristic different from two there cannot be three columns with equal differences. Indeed for $i<j<l$ with all three differences equal use the identity
$$
 2a_i a_j b_l=a_i p_{jl}+a_j p_{il}-a_l p_{ij}.
$$
By (1) each term on the right has weight strictly smaller than that on the left, which is impossible. This rules out $2\times4$ by (2). It also rules out $3\times3$ as follows. For each pair of rows (2) gives equal differences on columns 1 and 2. Rearranging, the differences between the weights of the first and second entries in each row are the same on all three rows. Apply the three-equal-differences contradiction to the transpose. The comparisons only used standard products on the indicated rows and columns, so larger rectangles containing the forbidden ones are excluded too.

## 2. The six parameters in three columns

Use two rows and three columns. In characteristic different from two the necessary conditions give
$$
 \delta_1=\delta_2<\delta_3 .
$$
Write $p=p_{12}$. Use formal Laurent variables $A,B,C,P,U,V$ corresponding respectively to $a_1,b_1,b_2,p,a_3,b_3$. Consider any translation-invariant total order on the exponent lattice $\mathbb Z^6$ and compare Laurent monomials by this order. Impose
$$
 A,B,C,U,V,P>1,\qquad AC/B>1,\qquad
 P<AC,\qquad UB>AV .
 \tag{3}
$$
For instance take respective weights $(2,2,2,3,4,2)$ in the order $A,B,C,P,U,V$, breaking ties lexicographically by exponents. Substitute
$$
 a_1=A,\quad b_1=B,\quad b_2=C,\quad
 a_2=(P-AC)/B,\quad a_3=U,\quad b_3=V.
$$
This is injective, since there is an inverse on the rational function fields by sending $P$ to $p$. Under (3) the leading Laurent monomials, ignoring scalar signs, are
$$
\begin{array}{c|ccccccccc}
 &a_1&a_2&a_3&b_1&b_2&b_3&p_{12}&p_{13}&p_{23}\\ \hline
 & A&AC/B&U&B&C&V&P&UB&UC .
\end{array}
\tag{4}
$$
In particular $w$ for any order in Section 1 assigns the weights of the right-hand expressions to the corresponding labels, interpreting $A,\ldots,V$ by their six given weights. This follows from equality of the first two differences, (1) and strict dominance of the antidiagonal for both other permanents.

**Lemma.** Every product of entries of the lower row of (4) is the Laurent monomial of exactly one standard product.

*Proof.* Write it as
$$
 A^a B^h C^j P^p U^u V^v,
$$
using $p$ here as an exponent. The numbers $a,u,v,p,j$, $b=h+j$ and $a+h$ are all nonnegative by inspection. The counts of $p_{12}$ and $b_3$ must be $p$ and $v$. In the remaining factors, $a$ counts the $a_1,a_2$ singles, $b$ counts the $b_1,b_2$ singles together with all $p_{13},p_{23}$, and $u$ counts the $a_3$ singles together with those same two kinds of permanents.

A standard product cannot use $a_3$ together with either $b_1$ or $b_2$, since the one-entry columns must be sorted simultaneously in both arrays. Thus the total number of $p_{13}$ and $p_{23}$ is exactly $r=\min(b,u)$. The numbers of $a_3$ and of the remaining $b_1,b_2$ singles together are $u-r$ and $b-r$, respectively.

Form the sorted list of $a+h$ copies of label 1 and $j$ copies of label 2. This list has size $a+b$. Read its first $r$ labels as first indices of the permanents with second index 3. Read the next $a$ as indices of the $a$-type singles, and the last $b-r$ as indices of the $b$-type singles. These are forced because they must occur in this sorted order in the first row of the column-index tableau. Insert the $p_{12}$ factors first, the $a_3$ singles after the other $a$-type singles and the $b_3$ singles last. This gives a standard product since $a_3$ and the $b_1,b_2$ singles never coexist. Its Laurent monomial is the required one by (4), which proves existence and uniqueness. $\square$

## 3. Classification

**Theorem 2.** For a $2\times3$ matrix over a field of characteristic different from two, the pseudo-ASL term orders on standard bipermanents are in bijection with the translation-invariant total orders on $\mathbb Z^6$ satisfying (3). The correspondence compares standard products by their Laurent monomials (4).

The lemma gives distinct leading Laurent monomials for all standard products. They are therefore linearly independent. They form a basis, since in each degree there are just as many as standard bideterminants, which form a basis by the [classical straightening theorem](https://doi.org/10.1016/0001-8708(78)90077-4). Subproducts of standard products are standard, so the complement is a monomial ideal in the formal generators. The basis and the generators thus give a pseudo-ASL.

Ordering this basis by its Laurent monomials puts the unit first by (3). The top Laurent monomial of a nonzero polynomial in its standard expansion is exactly the Laurent monomial of its largest standard label, by distinctness. These top Laurent monomials multiply. Thus a strict increase in one factor and a weak increase in another strictly increase the leading standard label of the product. This constructs the required order.

Conversely, start with any pseudo-ASL term order and take the ordered group in Section 1. Map the free group of Laurent monomials into it by the six given weights. By (4) this gives the correct weight on every standard label. Every monomial with nonnegative exponents in the six variables occurs in the lemma since the six variables individually occur in (4). Two such monomials of different exponents correspond to different standard labels and hence cannot have equal weight. Clearing negative exponents proves injectivity on the entire lattice. Its induced order satisfies (3) by the strict comparisons and positivity proved above. It is uniquely determined, since any two Laurent monomials can be compared after clearing negative exponents by the corresponding standard labels. This proves Theorem 2.

The positive construction restricts to $2\times2$ by omitting column 3. Indeed the remaining standard products are independent and have the correct number in each degree by the same argument. For one matrix dimension equal to one, standard products are the ordinary monomials. In characteristic two the permanents are determinants and [Grochow and Natarajan, Theorem 7.14](https://arxiv.org/pdf/2510.11212) applies. Together with Section 1 and transposition this proves Theorem 1.

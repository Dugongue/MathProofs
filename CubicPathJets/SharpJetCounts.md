# Exact dimension over the vertex and discrepancies of ordinary jets

Let $X$ be the affine cone on a smooth projective cubic in $n\ge9$ variables over an algebraically closed field of characteristic zero. For any finite local test algebra $A$ with residue field the ground field and embedding dimension at most two put
$$
 L=\dim_k A,\qquad q=\dim_k(A/\mathfrak m_A^3).
$$
Then the full jet scheme $J_A(X)$ is integral, normal and a complete intersection, and
$$
 \dim J_A(X)=(n-1)L,\qquad
 \dim \operatorname{Sing} J_A(X)=(n-1)L-n+q .
$$
The fibre over the vertex is itself cut out by the expected number $L-q$ of equations in $\mathfrak m_A^n$. In particular it is a complete intersection, with no assertion here of its reducedness.

## 1. The exact cost

First take $B=k[s,t]/(s^M,t^N)$ with $M,N\ge3$ and write $D=MN$. In nine variables the [path proof, §§7–8](README.md) gives cost at least $D+3$ in $B^9$ for the equations together with the condition that the centre be zero. Indeed the initial vertex has order at least one and retains at least three conditions in §7. Completing a partial last edge adds at most one condition per missing scalar equation and leaves the same excess after subtraction. Degeneration preserves the lower bound.

For general $n$ restrict to a general nine-dimensional linear subspace of the ambient vector space. The restricted projective cubic is smooth by Bertini. Inside the space $\mathfrak m_B^n$ the equations are homogeneous and all components contain zero. Restriction to $\mathfrak m_B^9$ can only decrease the codimension, by the dimension inequality for intersections at zero. Thus the cost inside $\mathfrak m_B^n$ is at least $D+3-9=D-6$. This is exact because the cubic takes values in $\mathfrak m_B^3$, of dimension $D-6$.

Now present any $A$ in the theorem as a quotient of such a rectangle by choosing two generators of its maximal ideal, permitting zeros, and taking the exponents sufficiently large. The maps of maximal ideals and of their third powers are surjective. Choose a basis of $\mathfrak m_B^3$ adapted to the quotient onto $\mathfrak m_A^3$. Among the $D-6$ scalar cubics defining the vertex fibre for $B$, the $L-q$ coordinates retained by this quotient give precisely the pullback of the equations for $A$. They have codimension $L-q$ because every subsystem of the full list has its expected codimension. Indeed otherwise adding the omitted equations could not attain the full codimension, since every component contains the origin. The pullback just adds free coordinates and does not change codimension. This proves the vertex formula without a grading assumption on $A$.

The complementary open is smooth irreducible of dimension $(n-1)L$ by smooth coordinates on the punctured cone. The vertex fibre has dimension
$$
 n(L-1)-(L-q)=(n-1)L-(n-q).
$$
Since $q\le6$, no component of the scheme defined by $L$ scalar equations in $A^n$ lies over the vertex. This gives irreducibility and the complete intersection property. Generic smoothness then gives reducedness by Cohen–Macaulayness. At every point over the vertex the differential of the equation map takes values in $\mathfrak m_A^2$, a proper subspace of $A$, so the entire fibre is singular in the full jet scheme. Its codimension is at least three, proving normality by Serre's criterion.


In fact both polynomial maps
$$
 A^n\to A,\qquad \mathfrak m_A^n\to\mathfrak m_A^3,\qquad x\mapsto f(x)
$$
are faithfully flat. In each case the homogeneous coordinate polynomials form a regular sequence by the dimension just proved. Choose homogeneous vector space representatives of a basis of the quotient by this sequence. Their products by monomials in the sequence generate the original polynomial ring by induction on degree, and are independent by the Hilbert series formula for a homogeneous regular sequence. Hence the coordinate ring is free of positive rank over the polynomial ring on the target coordinates. This includes a zero-dimensional target.

## 2. Exact discrepancies

Write $Y=J_m(X)$ for the ordinary jets, with $M=m+1$, and $W=\operatorname{Sing}Y$. Then
$$
 \operatorname{mld}_W(Y)=
 \begin{cases}
 n-3 & m=0,\\
 n-5 & m=1,\\
 n-6 & m\ge2 .
 \end{cases}
$$

Indeed $Y$ is a normal complete intersection of codimension $M$ in $P=\mathbb A^{nM}$. By [Ein and Mustaţă, Remark 7.5 and Theorem 8.1](https://arxiv.org/pdf/math/0612862), inversion of adjunction and the contact formula give the infimum over $N\ge1$ of the codimension in the arcs of $P$ of the conditions of centre in $W$ and contact at least $N$ with $Y$, minus $MN$. A contact threshold zero cannot lower the infimum since centres in $W$ already have contact at least one.

Truncating at $N-1$ identifies the conditions with the vertex fibre of the rectangular test $k[s,t]/(s^M,t^N)$ because $W$ is exactly the locus of jets centred at zero. Section 1 therefore gives $n-q$ after subtraction. The greatest value of $q$ is the number of monomials of total degree below three with $s$ exponent less than $M$, attained for every $N\ge3$. These numbers are $3,5,6$ respectively. In particular every ordinary jet scheme is terminal.

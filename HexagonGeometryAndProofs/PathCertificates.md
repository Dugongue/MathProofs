# Exact certificate size for directed-acyclic path systems

Let \(E\) be the edge set of a finite directed acyclic graph with distinguished vertices \(s\ne t\), and assume every vertex is on an \(s\)-to-\(t\) path. Parallel edges are allowed and have distinct labels. Let \(R\) be any nonzero commutative ring with identity. Use a variable \(x_v\) for each vertex and \(a_e\) for each edge. Consider the equations
\[
f_s=x_s=0,\qquad
f_v=x_v-\sum_{e:u\to v} a_e x_u=0\quad(v\ne s),
\qquad x_t-1=0.
\]
Let \(p\) be the number of \(s\)-to-\(t\) paths and \(L\) the maximum path length. Certificate degree means the largest degree of a displayed multiplier times its axiom. Support means the number of distinct monomials with nonzero coefficients after collection.

**Theorem.** The minimum Nullstellensatz certificate degree is exactly \(L+1\). The minimum support size for the multiplier of \(x_s\) is exactly \(p\). One certificate attains both minima. Polynomial Calculus refutes the system in degree \(2\), with \(O(|V|+|E|\log(2+\Delta^-))\) monomial occurrences, where \(\Delta^-\) is maximum indegree. If the graph is layered with every edge advancing one layer, the homogeneous degree-\(L\) part in edge variables alone of the source multiplier in every degree-\(L+1\) certificate is exactly the path polynomial \(\sum_P\prod_{e\in P}a_e\).

The same degree optimum holds for two-sided noncommutative certificates over every nonzero associative unital \(R\), with scalars commuting with variables. In the layered case, the minimum possible size of the union of the supports of the left multipliers of \(x_s\) is exactly \(p\). The degree-\(2\) dynamic refutation uses left multiplication only.

The equations are ordinary algebraic equations without imposed Boolean relations. Goel's repeated-alphabet chain gives an exact noncommutative separation, where abelianization has only polynomially many monomials for a fixed alphabet. The graph system instead labels each edge independently. Even after abelianization, the minimum expanded source multiplier measures the number of paths exactly. The measured size is expanded monomial support. Earlier work of Impagliazzo and Segerlind established a size separation on propositional systems with counting. The result here is an exact graph invariant for this ordinary algebraic family. [Goel, Theorem 1.1(3) and Remark 2.1](https://hexagonmath.org/pdf/2612.00453v1) · [Impagliazzo and Segerlind](https://arxiv.org/abs/cs/0308012)

## Dynamic refutation and a simultaneous static upper bound

Process the vertices in topological order. The source axiom supplies \(x_s\). Once \(x_u\) is derived for all predecessors of \(v\), multiply each \(x_u\) on the left by its edge variable \(a_e\) and add these terms to \(f_v\) to derive \(x_v\). Subtract \(x_t-1\) from \(x_t\) at the end. All lines have degree at most \(2\). A binary tree for the sums at each vertex uses \(O(d\log(2+d))\) monomial occurrences for indegree \(d\). Degree \(1\) cannot suffice, because only \(x_s\) and \(x_t-1\) can be downloaded at that degree, and assigning \(x_s=0,x_t=1\) satisfies both.

For each vertex \(u\), let \(C_u\) be the sum over \(u\)-to-\(t\) paths of products of their edge variables in reverse traversal order. Use the empty path at \(t\), so \(C_t=1\). Directly
\[
C_u=\sum_{e:u\to v} C_v a_e\quad(u\ne t),\qquad
\sum_v C_v f_v=x_t .
\]
This identity also holds in the free associative algebra, since the coefficient of \(x_u\) on the left is \(C_u-\sum_{e:u\to v} C_va_e\) for \(u\ne t\), with the order of all factors preserved. Subtract \(x_t-1\). Distinct directed paths have distinct edge sets and hence distinct products even in the commutative ring. Thus \(C_s\) has support size \(p\) and degree \(L\). For \(v\ne s\), a path from \(s\) to \(v\) of length at least one can be concatenated with every path from \(v\) to \(t\). Acyclicity guarantees a path of total length at most \(L\). Consequently \(C_v f_v\) has degree at most \(L+1\). The same construction gives the stated upper bounds for the noncommutative certificate.

## Laurent specializations for individual paths

Fix an \(s\)-to-\(t\) path \(P=(v_0=s,v_1,\ldots,v_q=t)\) with edges \(e_i:v_{i-1}\to v_i\). In the Laurent polynomial ring in independent central variables \(z_1,\ldots,z_q\) over \(R\), put
\[
a_{e_i}\longmapsto z_i,\qquad
a_e\longmapsto0\ (e\notin P),\qquad
x_{v_i}\longmapsto\prod_{j=i+1}^q z_j^{-1},\qquad
x_v\longmapsto0\ (v\notin P).
\]
Every non-source axiom vanishes. Indeed, each path vertex after \(s\) has precisely one surviving incoming term, and off-path vertices have none. The sink variable maps to \(1\). The source variable maps to \(\prod_j z_j^{-1}\).

For any ordinary Nullstellensatz certificate, if \(A\) is the multiplier of \(x_s\), the Laurent constant-term identity under this substitution is
\[
[z_1^0\cdots z_q^0]\left(A\big|_P\prod_{j=1}^q z_j^{-1}\right)=1_R.
\]
A monomial contributing to this coefficient must contain every \(a_{e_i}\), since its exponent in \(z_i\) starts at \(-1\) and vertex factors only make it more negative or leave it unchanged. It must contain no off-path edge variable, because those variables map to zero. Thus the edge support of any contributing monomial is exactly the edge set of \(P\). Distinct paths require distinct monomials, and the longest path requires degree at least \(L\) in its contributing multiplier. The nonzero constant term is an argument in a free \(R\)-module on Laurent monomials and uses no integral-domain hypothesis.

For a two-sided noncommutative certificate the same specialization defines a ring homomorphism into the Laurent ring with central variables, including over noncommutative \(R\). After the substitution, a contributing word in a collected source-axiom product must contain \(x_s\) and all the edge variables of \(P\). A longest path gives the degree lower bound \(L+1\), even if some of the individual products had cancellations before the specialization.

## The degree-optimal multiplier in a layered graph

Suppose \(s\) is in layer \(0\), \(t\) in layer \(L\), and every edge advances one layer. In the commutative ring let \(P_v\) denote the sum of edge monomials over paths from \(s\) to \(v\), with \(P_s=1\). The path polynomial \(P_t\) is homogeneous of degree \(L\) and is a nonzerodivisor. In a monomial order its leading coefficient is \(1_R\), and multiplication by a nonzero polynomial therefore has nonzero leading coefficient. The polynomial ring injects into its localization by \(P_t\).

Evaluate a certificate by mapping \(x_v\) to \(P_v/P_t\) in this localization, preserving each edge variable. Every non-source axiom again vanishes, and the multiplier \(A\) of \(x_s\) is sent to \(P_t\). Give the localization its grading by edge degree, so \(P_v/P_t\) has degree \(\operatorname{layer}(v)-L\le0\). If \(A\) has total degree at most \(L\), every monomial of \(A\) containing a vertex variable maps to a homogeneous term of degree at most \(L-1\). The degree-\(L\) component of the image is therefore the unchanged degree-\(L\) part of \(A\) in the edge variables alone. Injectivity of localization identifies this part with \(P_t\).

## Left multipliers in layered noncommutative certificates

Fix a path \(P\) of length \(L\) with the same notation as above. On the free left \(R\)-module with basis all words in the edge labels, interpret \(a_e\) as the operator deleting the first letter if that letter is \(e\) and sending the word to zero otherwise, for \(e\in P\). Set the operator for \(a_e\) to zero for \(e\notin P\). Interpret \(x_{v_i}\) as prepending the suffix \(e_{i+1}\cdots e_L\), and the off-path \(x_v\) as zero. An element \(c\in R\) acts by left multiplication of coefficients by \(c\). The word operations commute with these scalar actions, so the assignment gives a ring homomorphism from the free associative algebra to the endomorphisms of the underlying abelian group. All the non-source axioms vanish by the same one-surviving-edge calculation, and \(x_t\) acts as the identity.

Apply a full two-sided certificate to the empty word. After any source right multiplier and then \(x_s\), each nonzero basis term begins with \(e_1\cdots e_L\) and may have an arbitrary tail. Fix one left word \(w\) and read its operators right to left. In any nonzero evaluation, the height relative to that tail starts at \(L\), grows by \(L-\operatorname{layer}(v)\) under a vertex letter \(x_v\), and falls by \(1\) under an edge deletion. The height increments depend only on the letters of \(w\), independently of the path chosen. To reach the empty word the running minimum must first fall from \(L\) to \(L-1\), then from \(L-1\) to \(L-2\), and so on down to \(0\). The operator at each of these first drops deletes the next edge of the original prepended path, because the suffix of that path below the running minimum has yet to be touched. Thus the letters at these uniquely determined positions of \(w\) specify the entire path \(P\). A left word can contribute to the empty-word coefficient for at most one path, regardless of the right multiplier.

The identity operator has coefficient \(1_R\ne0\) on the empty word. Repeating the argument for every path forces at least \(p\) distinct left words in the source multipliers. The certificate above attains this minimum.

For example, serially compose \(j\) directed diamonds with distinct edge variables. This is a simple layered graph with \(O(j)\) vertices and edges, \(2^j\) paths and maximum path length \(2j\). It gives exact degree \(2j+1\) and exact source support \(2^j\) for static certificates, against degree \(2\) and linear monomial occurrences for the dynamic refutation, uniformly over all nonzero commutative coefficient rings.

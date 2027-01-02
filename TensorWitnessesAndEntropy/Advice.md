# From overlapping marked stabilizers to one accepting word

Let $H$ be the rational stabilizer of a tensor system and $h=|H|$. Use the [full-order certificate theorem](../TensorUniqueMaxima/FullOrder.md) as a research input. Each source record has a positive report $m\mid h$. Exactly one reports $h$. With the full record every equivalent target has exactly one comparison certificate, and an inequivalent target has none with any record. The same order argument applies to graphs using a canonical permutation subgroup table and the least transporter modulo that subgroup.

## 1. A lower bound from a list of marks

Let $H_i\le H$ be the subgroups fixing extra marks. They need not be normal. Assume only unique polynomial-time verification of the integers
$$
          h_i=|H_i|,\qquad h_{ij}=|H_i\cap H_j|
$$
for the polynomial-size list used. These are orders of singly and doubly marked structures, never a list of all elements. Include $h_{ii}=h_i$. Define $A=(h_{ij})$, $x=(h_i)$ and solve $Au=x$ over the rationals. Set
$$
       D=\max\left\{x^t u,\ \max_{i,j}\frac{h_i h_j}{h_{ij}}\right\},
       \qquad L=\operatorname{lcm}_i h_i .
$$
Then $D\le h$ and $L\mid h$. The first term is the Gallot–Kounias lower bound in counting measure, compare [bounds using partial union information](https://arxiv.org/abs/1506.08331). For completeness $A$ is the Gram matrix of the subgroup indicators on $H$, and $x$ gives their inner products with the all-ones vector. Its kernel is orthogonal to $x$, so the equations are consistent. The squared length of the orthogonal projection of one is $x^t u$ for any solution. The other terms count the product sets $H_i H_j$ by equal fibers. All calculations have polynomial bit complexity by rational linear algebra and the bounds on minors.

Suppose $M$ is a known multiple of $h$, for instance the ambient group order. Let $b\ge2$ be any polynomially bounded integer such that no prime less than $b$ divides $M/L$. One can always take two. **If $D>h/b$, there is a unique polynomial-time verification of the full order** using this list. Require a record with $m\ge D$ and $L\mid m$. If $m<h$, then $h/m$ is an integer greater than one dividing $M/L$, so $m\le h/b$. The true record always passes. No certificate of the strict inequality is needed on this promise.

A deterministic list with this property gives positive comparison in UP. A second benefit is that the order records themselves can supply inputs to another application with additional marks forgotten. For a polynomial-size directed acyclic family of these calculations check every node once in a fixed order, using the children as the required marked orders. When each internal calculation meets its strict inequality and the leaves have uniquely verified orders, induction gives a single full transcript, without multiplying the cost along repeated subproblems.

## 2. Random lists and advice

Suppose marks are generated in polynomial time from random bits, and for every promised input **every** generated list has uniquely available correct marked orders. Suppose a single list satisfies $D>h/2$ with probability at least $\delta$, an inverse polynomial. There is a polynomial advice string per input length giving the full order with one accepting word. Take $\lceil(N+2)/\delta\rceil$ independent lists and maximize $D$ over them. With probability of failure at most $\exp(-N-2)$ a particular $N$-bit input receives no good list. The union bound fixes common tapes good for every promised input. Verify the computations for all lists, then require the one source report at least the maximum lower bound. No index of a successful tape is guessed. The same argument works with a common larger $b$ by taking the lcm over the lists, when the stated small-prime test holds. With source guarantees on positives this gives promise UP/poly.

For both polarities make the same numerical hypothesis on the stabilizer of the pair under independent changes with optional exchange, with corresponding uniquely available subgroup and intersection orders. This is a substantive extra condition. Its true order is
$$
                  h_X h_Y 2^{[X\simeq Y]} .
$$
A record consists of two source records and a bit $z$, with the comparison certificate required just for $z=1$. Report $m_Xm_Y2^z$. This divides the true number, and equality forces both true orders and the correct bit, hence exactly one word. Apply the list argument once to this order and check the desired bit. This gives promise $\mathsf{UP/poly}\cap\mathsf{coUP/poly}$ under the pair hypothesis. A test that only uses subgroups fixing the two positions separately cannot exceed half the true order on equivalent pairs, so the pair hypothesis cannot be inferred from the source version.

There is also a noninteractive implication without the full-order results. Suppose both objects have lists with $D\ge h/(2-\eta)$ with inverse-polynomial probability for specified inverse-polynomial $0<\eta\le1$, and the marked orders are computable in randomized polynomial time. Amplify by taking the maximum and cap error probabilities as in [the entropy proof](Entropy.md). Replace the independent uniform of size $d_i$ in that proof by a uniform of size $\lceil 2^s D_i\rceil$, adding $s$ to the baseline. Use the independent fair bit for the added uniform as in Section 2 of the entropy proof. Keep that bit and the list tapes independent of the hidden orbit choice. Thus the added entropy is the average of the two padding logarithms even if their sizes differ. The rounding error in bits is at most $2^{1-s}$ since $D_i\ge1$. On the good tapes the unmarked mixture loses at most $\log_2(2-\eta)$ on negative instances and at least one bit on positives, up to rounding. This leaves an inverse-polynomial gap. Thus this family also has comparison in coNISZK. The computational assumption on marked orders here is stronger than unique verification.

## 3. Why combining many orders can matter

Suppose $H$ projects onto the following matrices acting on $k^3\oplus k$ with arbitrary kernel, over $k=\mathbb F_q$.
$$
          \begin{pmatrix}\lambda I_3 & v\\0&\tau\end{pmatrix},
          \qquad v\in k^3,\quad\lambda,\tau\ne0 .
$$
For each line $l$ in $k^3$ mark the plane $l\oplus k e_4$, and also use the mark $k e_4$. Their stabilizers $H_l,H_0$ impose $v\in l$ and $v=0$, respectively. Each product of two of these subgroups has size at most $h/q$. Yet
$$
          \sum_l {\bf1}_{H_l}-(q^2+q){\bf1}_{H_0}={\bf1}_H .
$$
Thus the Gram term equals $h$.

The projection occurs on the dual label space of an ordinary diagonal matrix pencil. Take the vectors $e_i$ for $i\le3$ and the pair sums in these three coordinates as projective linear forms with separate multiplicities. Add all $e_4+v$ with one new common multiplicity. The determinant polynomial forces the indicated colored line permutation by unique factorization, and every such permutation lifts by monomial row and column operations. The first six lines force a common scalar on the first three coordinates. The remaining affine points admit exactly the displayed group. The number of marks is polynomial in the written tensor size. This example demonstrates strict improvement of the numerical test, without any claim that the pencil is difficult to classify.

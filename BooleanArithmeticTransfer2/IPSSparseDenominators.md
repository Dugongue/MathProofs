# Exact denominator cost for rational-function IPS

Work over the fixed rational-function field ℚ(t). For each scalar used in an IPS circuit, provide a rational numerator and denominator. The denominator is supplied as an explicit sparse polynomial in t, with binary exponents and rational coefficients. The cost assigned to a nonzero denominator q is the number of its nonzero monomials minus one. Shared scalar records need only be charged once. The same rule applies if a denominator is supplied as a product of explicitly sparse factors, possibly raised to powers. The theorem allows unrestricted proof circuits with addition, subtraction and multiplication.

Let a_1,…,a_n be integer weights and write f(x)=Σ a_i x_i. Choose an integer c such that c+f(x)>0 on every Boolean assignment. Let S be the set of distinct subset sums of the weights, and put K=|S|. Consider the system
$$
g(t,x)=t-c-f(x)=0,\qquad x_i^2-x_i=0\quad(1\le i\le n).
$$
It is unsatisfiable over the algebraic closure of ℚ(t), since the Boolean equations force Boolean values for all x_i while t is transcendental.

**Theorem.** The minimum total denominator cost of an IPS refutation is exactly K. There is a certificate achieving this cost with O(nK) arithmetic gates. In particular, for c=1 and a_i=2^(i−1), the minimum cost is exactly 2^n, and the total sparse-encoding bit size of every refutation is at least 2^n. This last family has input encodings of polynomial bit length in n.

## Lower bound

For each k ∈ S choose a Boolean witness e with f(e)=k. In the IPS identities
$$
C(x,0,0)=0,\qquad
C(x,g(t,x),x^2-x)=1
$$
substitute x=e. The second gives C(e,t−c−k,0)=1 over ℚ(t). If every scalar of C were regular at t=c+k, both identities could be specialized there. The first would give C(e,0,0)=0 and the second would give C(e,0,0)=1. Therefore at least one scalar has an actual pole at t=c+k, even if its supplied fraction has not been reduced.

A nonzero polynomial with r monomials has at most r−1 distinct positive roots. One proof divides by its least power of t, which preserves positive roots and leaves a nonzero constant term. The derivative of that polynomial has at most r−1 monomials. Rolle's theorem and induction on r give the bound. The same argument works when a sparse Laurent denominator is allowed, since any power of t is nonzero at positive t.

All K forced specialization points are distinct and positive. Each is a root of at least one recorded denominator, or of one sparse factor in a factored presentation. The union of their positive roots therefore has cardinality at most the total denominator cost, proving the lower bound.

## Matching construction

Let S_i be the sums of the first i weights. Define W_(0,0)=1, and use the zero polynomial for any state with a sum outside S_i. For i≥1 set
$$
W_{i,k}=(1-x_i)W_{i-1,k}+x_iW_{i-1,k-a_i}.
$$
The W_(i,k) sum to 1 over k ∈ S_i as a formal polynomial. Write f_i=Σ_(j≤i) a_j x_j. With placeholders z_i for the Boolean axioms, define R_(0,k)=0 and
$$
R_{i,k}
=(1-x_i)R_{i-1,k}+x_iR_{i-1,k-a_i}
+a_i z_i\left(W_{i-1,k-a_i}-W_{i-1,k}\right).
$$
By induction R_(i,k) is zero when all z_i are zero, and after substituting z_i=x_i²−x_i it equals (f_i−k)W_(i,k). Indeed the first branch contributes the extra term a_i x_i(1−x_i)W_(i−1,k), and the second contributes a_i x_i(x_i−1)W_(i−1,k−a_i), giving exactly the correction in the recurrence.

Use one scalar r_k=1/(t−c−k) per final state. A full IPS certificate, with y the placeholder for g, is
$$
C(x,y,z)
=y\sum_{k\in S}r_k W_{n,k}
 +\sum_{k\in S}r_k R_{n,k}.
$$
The first identity follows from the placeholders. After substituting the axioms the k-th contribution is r_k(t−c−k)W_(n,k)=W_(n,k), so the sum is 1. Each denominator has exactly two monomials, since c+k is positive. Thus the total cost is K. Also |S_i|≤K since a prefix assignment can be extended by zero bits, and each state costs a constant number of gates using DAG reuse. This proves O(nK).

## Prior art and scope

The specialization argument and the use of the binary value equation over a rational-function field come from Alekseev, Grigoriev, Hirsch and Tzameret. They also give an upper bound polynomial in the ordinary numerical sum of the weights and use circuits for scalar denominators to derive a lower bound conditional on the Shub–Smale τ-conjecture. The unconditional sharpening here specifies an explicit sparse scalar encoding, gives the exact optimum K for its denominator cost, and gives an upper bound proportional to n times the number of distinct attainable sums. In particular the lower bound applies directly to general IPS syntax in this encoding. [Alekseev–Grigoriev–Hirsch–Tzameret, §3.2, Proposition 3.7 and Theorem 3.9](https://www.doc.ic.ac.uk/~itzamere/SoS-NS.pdf) · [Published article](https://doi.org/10.1137/20M1374523)

The same forced-pole argument explains the prior conditional circuit-encoding result. If the scalar denominators are instead given by constant-free straight-line circuits, their product has the K forced integer roots and a circuit of size linear in the descriptions. A polynomial integer-root bound in straight-line complexity would imply a K^Ω(1) size bound. The unconditional theorem concerns the displayed sparse scalar encoding. Its exponential bit lower bound does not quantify the number of proof gates when arbitrary rational functions are charged unit cost.

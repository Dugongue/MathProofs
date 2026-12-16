# Exact list identification by polynomial questions

Let an unknown scalar in an algebraically closed field satisfy a Boolean combination of univariate integer polynomial equations. We can pay one unit to ask whether any polynomial of degree at most $d\ge1$ vanishes there. Its coefficients can be chosen freely in the field. A reply must be a list of at most $\ell\ge1$ elements containing the unknown scalar. Assume the legal set is nonempty.

We compute the minimum number of questions in both the adaptive and precommitted models in every characteristic, including all exceptional primes. The [executable](Source.md) also constructs optimal fixed menus as incidence matrices. This specializes [constructible observation trees](../UniformFieldTrees/README.md), avoiding elimination over all possible adaptive query coefficients.

## Optimal prices for a finite legal set

Let $n$ denote the number of **distinct** legal points. The identically zero question gives no information. Every other question selects at most $d$ points. Conversely any subset of at most $d$ points is selected by the product of the corresponding linear factors, taking the empty product to be one.

Define $a_0=\ell$ and
$$
a_{j+1}=a_j+\min(a_j,d).
$$
The adaptive price is the first $j$ with $a_j\ge n$. Indeed one branch can contain at most $a_j$ points and the selected branch at most $\min(a_j,d)$. A set of any size up to the sum can be split within these two capacities and the induction applied recursively. Constant questions do not improve the bound.

For the fixed price, take $h$ questions and form a multiset of all $h$-bit words with $\ell$ copies per word. Write $W(n,h,\ell)$ for the sum of Hamming weights of the lightest $n$ entries, or infinity if the multiset has fewer entries. The answer is the least $h$ with
$$
W(n,h,\ell)\le hd.
$$
Each realized word can occur at most $\ell$ times, and each column has at most $d$ ones, proving necessity. For sufficiency start with the lightest rows, breaking ties arbitrarily. If column $i$ has at least two more ones than $j$, pair words of pattern 10 in those columns with their 01 exchanges. Some 10 word has higher multiplicity than its mate, since the differences sum to the column imbalance. Replace one copy by its mate, respecting the multiplicity cap. This strictly decreases the sum of squared column weights while preserving total weight. At termination no column exceeds the ceiling of the average, which is at most $d$. This constructs the desired fixed tests. Feasibility is monotone by adjoining a zero column, so binary search suffices.

For example $n=8,d=2,\ell=1$ gives four adaptive questions and five fixed. At four columns the eight lightest distinct words have total weight ten. At five columns they have weight nine. Infinite legal sets cannot be covered by finitely many finite lists.

## Finding the legal size in every characteristic

Run the following computation over the rationals first. On the complement of the union of the root sets of nonzero input polynomials, the atomic truth vector is immediate. If it is accepted the legal set is infinite. Otherwise take the product of all nonconstant polynomials. Split its root set according to each atom. Given a polynomial $A$ for the current root set and a nonzero test polynomial $B$, the yes branch uses $\gcd(A,B)$. For the no branch repeatedly divide out common factors with this gcd until coprime. This removes all multiplicities of every shared root. Zero tests with zero polynomial are constant true. Thus the accepted branches count disjoint finite sets.

In characteristic zero a nonconstant polynomial $A$ has $\deg A-\deg\gcd(A,A')$ distinct roots. In characteristic $p$ put $H=\gcd(A,A')$. If $A'$ is nonzero then $A/H$ has exactly one copy of each root whose multiplicity is not divisible by $p$, and no others. This follows by differentiating at each root. Add its degree to the count in $H$ after removing all roots shared with $A/H$. If the derivative is zero then $A(X)=B(X^p)$, so recurse on $B$ using bijectivity of Frobenius. The degree strictly decreases at each recursive call.

During the characteristic-zero computation record the prime divisors of every nonzero leading coefficient numerator and denominator, including all normalized intermediate polynomials and Euclidean remainders. Away from these primes no degree or zero test changes. All polynomial divisions specialize since their divisors keep invertible leading coefficients. In the characteristic-zero root count, also the degrees of $A'$ and of the gcd are preserved. The difference of degrees counts every root with multiplicity **not divisible** by the prime. To ensure none is missed, one may include every prime up to the total product degree in the exception candidates. Recompute the entire procedure over each candidate prime. Retain only changes in the final profile.

The program reports empty legal sets and infinite ones separately, treating both as infeasible. The construction and proof use algebraically closed fields, so they count all geometric roots regardless of the field of definition of each point. The trial divisions for exception detection can be expensive with large coefficients.

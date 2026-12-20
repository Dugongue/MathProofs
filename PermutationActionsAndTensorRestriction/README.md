# Permutation actions, tensor restriction and matrix proofs

Six informal research manuscripts. The complete results below concern specific mathematical questions and input models. The papers contain proofs for independent review. No formal verification or priority claim is made.

## Groups

**[Minimum faithful actions](Actions.md).** For a supersolvable group given by its multiplication table, the least faithful degree and a witnessing permutation action are computable in deterministic logspace-uniform NC. The algorithm also handles an orbit-size cap and a relative kernel requirement under a prime-series hypothesis. One orbit can contribute to several character spaces. A weighted exterior-algebra calculation handles those simultaneous contributions. The general permutation-generator problem of Kantor and Luks remains outside this result.

**[Absorption of direct factors](Absorption.md).** There is a supersolvable group $G$ with $\mu(G\times H)=\mu(G)$ precisely when $H$ is abelian of odd order. In that case $G$ can be chosen to have an odd-order normal subgroup of class at most two and index two. The paper also proves $\mu(G\times C_2^a)=\mu(G)+2a$ for every supersolvable $G$. The necessity argument uses the general classification of Easdown, Hendriksen and Saunders.

## Integral tensors

**[Restriction to binary targets](Ranks.md).** For every integral trilinear form of geometric rank at least four, restriction to a prescribed integral $2\times2\times2$ tensor is decidable. This covers the square $4\times4\times4$ case and the target $W$. The proof uses control of one additional prime and gives a separate criterion for a possible singular family. It extends to subrings of the rationals with decidable membership and allows congruence conditions for concise targets. The unrestricted problem below geometric rank four remains open here.

## Matrices and polynomials

**[Permanental ranks of Cauchy matrices](Circuits.md).** For any distinct prescribed real column parameters, exactly the integers $1\le r\le\min(n,m)$ satisfying
$$
                     (n-r)(m-r)\le r
$$
occur as permanental ranks of $n\times m$ Cauchy matrices. Over algebraically closed fields of characteristic zero or greater than $n$ the rank strata have the expected codimension $(n-r)(m-r)$. This extends the counterexample constructions for Yu's A6.2 to a complete spectrum in this family.

**[Extension of nonzero products](Overlap.md).** A support-sensitive bound in a square-zero algebra proves Yu's A7.2 for $j=0$ and A7.1 for disjoint lists over all fields. The paper also covers characteristic two and certain cases of overlap. The general shared-factor questions in other characteristics remain open here.

**[Sparse polynomial calculus](ProofSize.md).** For displayed diagonal conjugacy with linear discrepant multiplicities on both sides and a gap visible in the field, binary polynomial-calculus refutations have optimal expanded size $\Theta(n^2\log n)$ even with unrestricted degree. Section 7 gives a linear-algebra test separating this size from a cubic lower bound for simultaneous conjugacy with bounded blocks and all types abundant. The single-matrix results address cases of Question 7.3 of Galesi, Grochow, Pitassi and She. General input coordinates and the full congruence problem require separate treatment.

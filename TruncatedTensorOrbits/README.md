# Special-linear orbits of truncated polynomial multiplication

Let K be a finite field of order q. For r ≥ 1 and d ≥ 1 let A be the polynomial algebra in r variables over K modulo all monomials of total degree d + 1. Write μ for its multiplication, with ordered inputs and output. The acting triples satisfy C μ(x,y) = μ′(Ax,By). Special-linear equivalence requires all three determinants to equal 1. Passing to a three-covariant tensor dualizes the output change of basis and inverts that determinant. All formulas below use the bilinear convention.

### Classification theorem

Set N = binom(r+d,d) and E = binom(r+d,d−1). The single GL orbit of μ splits into exactly

    gcd(N,q−1)² gcd(E,q−1)

special-linear orbits. There is a deterministic polynomial-time test for the class of a raw multiplication tensor in this family, including arbitrary independent changes of its three bases. Arithmetic costs are polynomial in its dense input size and log q in an effective finite-field representation.

The invariant has three entries. For a transporter from the reference μ to a presented tensor, write (a,b,c) for its input, input and output determinants. Record

    (c/b mod (K*)^N,   c/a mod (K*)^N,   ab/c mod (K*)^E).

These are multiplicative cosets; equality means the quotient of corresponding entries is a power of the specified degree. This triple is independent of the reference transporter. Two tensors in this GL orbit are SL-equivalent exactly when the triples agree.

### Why one determinant product loses information

Over F₃ take r=d=2. A has basis 1,x,y,x²,xy,y², hence dimension 6. Let J negate the constant coordinate and fix the other five. Compare μ with

    μ′(s,t) = J μ(J⁻¹s,t).

They have identical ordinary GL invariants. The displayed transporter (J,I,J) even has ab/c = 1, the same as the identity. Yet c/b is −1, which is not a sixth power in F₃. No triple of determinant-one changes takes μ to μ′. In fact all eight sign triples represent different SL classes. In the same dimension, the one-variable algebra F₃[t]/(t⁶) has just four classes in its GL orbit. The dimension and field alone do not determine the splitting.

### Proof of completeness

1. **Normalize every symmetry.** For any unital commutative K-algebras, an isotopy C(xy)=A₁(x)B₁(y) factors uniquely as A₁=Mᵤφ, B₁=Mᵥφ, C=Mᵤᵥφ. Here M denotes multiplication, u=A₁(1) and v=B₁(1) are units, and φ is an algebra isomorphism. Indeed left multiplication by u equals C composed with the inverse of B₁, so it is surjective and u is a unit. The analogous statement holds for v. Substitution of 1 in either slot yields φ=Mᵤ⁻¹A₁=Mᵥ⁻¹B₁=M₍ᵤᵥ₎⁻¹C. Substituting back shows φ is multiplicative. Conversely each such triple works. This normalization is classical in associative algebra isotopy. The accompanying Lean theorem checks both directions for arbitrary unital commutative algebras. [Classical context](https://www.mathnet.ru/links/c9cd3bdb3d95ccde4b256e9ca9eb7447/im8930_eng.pdf)

2. **Retain the action on successive degrees.** Let m be the ideal of elements with zero constant coefficient. An automorphism φ preserves m and acts on m/m² by some g in GL(r,K). On mʲ/mʲ⁺¹ it acts by the j-th symmetric power of g, since terms of degree greater than one in the generator images disappear on that quotient. Every g occurs by linear substitution. Higher-order changes can shear these layers but cannot change their contribution to a determinant. Likewise Mᵤ acts on every layer, including the constant layer, by the residue u₀. Thus det Mᵤ = u₀ᴺ.

3. **Compute the missing exponent.** For j ≥ 1 the determinant of the j-th symmetric power of g equals (det g)^binom(r+j−1,j−1). To see this in any characteristic, triangularize g over an algebraic closure. Its diagonal on degree-j monomials consists of their eigenvalue products. Symmetry gives every eigenvalue the same exponent, and the sum of all exponents is j times the number of degree-j monomials. Dividing the integer counts gives the displayed binomial coefficient. Multiplying over all layers adds the exponents, giving E by the hockey-stick identity. The constant layer contributes a factor of 1.

4. **Take the exact quotient.** The determinant triples of all stabilizers are exactly

       (U H, V H, U V H),     U,V ∈ (K*)^N, H ∈ (K*)^E.

   Every listed triple is attained: independently choose constant units with the prescribed N-th powers and substitute a diagonal change of variables with the prescribed E-th power of its determinant. The group automorphism (a,b,c) ↦ (c/b,c/a,ab/c) takes this stabilizer image onto (K*)^N × (K*)^N × (K*)^E. Its inverse is (U,V,H) ↦ (UH,VH,UVH). Two reference transporters differ on the right by a stabilizer. Equal cosets therefore allow an actual stabilizer correction to make a transporter between their targets special linear. The converse follows by taking determinants. Every determinant triple occurs among presentations because the ambient group is GL(N,K)³. Cyclicity of K* now gives the stated index. This argument allows a nonlinear automorphism or any isotopy whatsoever.

### Recovering the reference transporter from raw structure constants

On an input T:X×Y→Z, check equal dimensions N. Scan a basis of X for e making Lₑ=T(e,−) invertible and a basis of Y for f making R_f=T(−,f) invertible. In a transformed copy of μ each singular locus is a transported copy of m, a linear hyperplane, so both scans succeed. On Z form the product z ⋆ w = T(R_f⁻¹z,Lₑ⁻¹w). Its unit is T(e,f). For a transported copy, if e and f correspond to units s and t, the new multiplication in the old output coordinates is zw/(st). Dividing those coordinates by st is an algebra isomorphism to A.

Check unitality, commutativity and associativity on a basis. For qᵏ ≥ N, the map z ↦ z^(qᵏ) is K-linear in this commutative algebra. Its kernel is the nilradical: a nilpotent in an N-dimensional algebra has nilpotence index at most N, and the converse follows from the defining equation. In a member of the family the kernel is m. Compute its square by taking products of basis elements. Lift a basis of m/m²; its size is r. In a genuine truncated polynomial algebra, the degree-j monomials in any such lifts give a basis on each graded layer because their linear parts form a basis change. Obtain d from the candidate parameters or the largest nonzero ideal power. Reject impossible parameters before enumerating monomials. Check that the N monomials of degrees 0 through d form a basis and verify their full truncated multiplication table. These final checks certify an explicit isomorphism P:A→(Z,⋆), even on an unpromised input. Consequently (R_f⁻¹P,Lₑ⁻¹P,P) is a reference transporter. This recognition uses no supplied decomposition or TI oracle. Even for an unpromised input there is no need to enumerate beyond N basis candidates or beyond N+1 ideal powers.

For each coset test on a quotient z of two entries use z^((q−1)/gcd(k,q−1)) = 1, with k=N or E. This is a decision test and requires neither root extraction nor a discrete logarithm. All tables, products, Frobenius powers and linear systems above have polynomial cost. A different choice of units, lifted generators, or basis scan alters the reference transporter by precisely an allowed stabilizer.

### Relation to earlier results and verification

For r=1 and length n=d+1, E=n(n−1)/2. Over F₃ the number of classes for n congruent to 0, 1, 2, 3 modulo 4 is respectively 8, 2, 4, 1. The last entry recovers the project's earlier explicit correction for n ≡ 3 modulo 4 under the reversed-coordinate top pairing. Prior project work also used first jets for monogenic algebras. The point here is the exact three-coordinate classification, including several generators, arbitrary finite fields and a direct test on raw presentations. No publication-priority claim is made.

This is a written proof for this family. Factor.lean certifies the general isotopy factorization in step 1. DegreeTwo.lean certifies the exponent 4 on the linear and quadratic layers in the six-dimensional two-generator example over any commutative ring. The determinant of the graded action, orbit count and recognition algorithm are proved above on paper. The companion script checks 2,304 unrestricted input-map pairs for the dual numbers over F₃ and 230,400 over F₅. In the six-dimensional two-generator example it enumerates all 486 units and all 34,992 algebra automorphisms, finding determinant +1 throughout. The same enumeration gives four classes in the one-generator example. Unrestricted special-linear tensor isomorphism remains open in this work.

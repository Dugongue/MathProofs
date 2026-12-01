# Orientation of a four-vertex algebra from overlapping relations

Over F₃ consider the following unital associative algebra. There are four ordered vertices with distinct split matrix algebra sizes s₀,s₁,s₂,s₃, respectively odd, even, even, odd. Adjacent radical bimodules are the corresponding rectangular matrix bimodules tensored with spaces U,V,W. In the relative length-two path spaces impose arbitrary linear relations A⊆U⊗V and B⊆V⊗W. Put P=(U⊗V)/A and Q=(V⊗W)/B. The relative length-three space is L=(U⊗V⊗W)/(A⊗W+U⊗B). These are the multiplication spaces of the truncated directed path algebra with the indicated relations and matrix factors. Assume all five dimensions of U,V,W,P,Q are even.

There is a polynomial many-one reduction from determinant-one algebra isomorphism on such presented algebras to ordinary TI when the relation overlap E below has logarithmic dimension. The two individual relation spaces can be arbitrary and large. When dim E is odd, the ordinary and determinant-one algebra decisions agree without any width bound.

Because the four matrix sizes are distinct, any algebra isomorphism preserves the labels on the semisimple quotient. One can align the chosen lifts of that quotient by conjugation with a radical unit, which has determinant one on the full algebra. After that a quotient isomorphism is inner on each matrix factor. Normalize it to the identity using the corresponding diagonal units. For clarity, this step uses standard conjugacy of Wedderburn complements over finite fields and innerness for split matrix automorphisms. With the semisimple blocks fixed pointwise, the remaining maps on the relative path spaces are exactly the maps induced from the adjacent bimodule actions. There is no mixing of different path lengths, since the endpoints determine their length. These assertions can equivalently be enforced by including the chosen semisimple basis as fixed marks in the ordinary tensor-system instance.

## A determinant identity for the overlap

In K=U⊗V⊗W let A′=A⊗W, B′=U⊗B, and E=A′∩B′. There is a natural exact sequence

    0 → E → K → (P⊗W)⊕(U⊗Q) → L → 0.

The middle map sends x to ([x] modulo A′, −[x] modulo B′), and the next sends a pair to their sum class modulo A′+B′. The kernel of the middle map is E. If [x]+[y] maps to zero, write x+y=a+b with a∈A′ and b∈B′. The common representative x−a=−y+b shows exactness at the next space. Surjectivity onto L is immediate.

Each actual algebra transporter induces one compatible map on the sequence. Its determinant on K and on C=(P⊗W)⊕(U⊗Q) is 1, as seen by the determinant rule for tensor products of maps and the five even dimensions. In chosen bases of E and L, choose the K frame obtained by appending lifts of a basis of the image I of the middle map to E. Choose the C frame with that same I basis followed by lifts from L. Write τ for the ratio of determinants of these two frames relative to the chosen raw K,C bases. Determinant multiplication in the two short exact sequences now gives

    det(g_L) = (τ_target/τ_source) det(g_E).

This is an orientation calibration across raw presentations, not just an automorphism identity.

## Passing to ordinary TI

The normalized algebra map contributes determinant one on every corner apart from L, since each other rectangular matrix multiplicity sᵢsⱼ is even. The remaining multiplicity s₀s₃ is odd, so the normalized proper-algebra condition is exactly the value of det(g_L) calibrated by the full raw algebra frame determinants. If dim E is even then dim L is even by exactness. All relative corner dimensions are then even, so quotient inner changes have determinant one on the entire algebra. In fact conjugation by diagonal matrices Gᵢ on a corner from i to j contributes powers of det Gᵢ and det Gⱼ with exponents sⱼ and −sᵢ times the relative corner dimension. On diagonal matrix factors conjugation has determinant one. Radical-unit changes are unipotent. Thus the normalization loses no determinant signs.

When dim E is odd, dim L is odd. A negative determinant matrix at vertex 0, acting by inner conjugation with identity at the other vertices, gives a negative sign on the entire algebra. Other contributions from vertex 0 have even exponents, and the contribution from L has odd exponent s₃ dim L. An ordinary isomorphism can then be corrected to determinant one.

For even dim E, include the full multiplication table, the normalized semisimple marks, the adjacent relative spaces via primitive matrix units, the tensor-product maps, and the inclusion E→K. These arrows use the same actual algebra isomorphism throughout. With dim E logarithmic, its exterior algebra is polynomial-size and its oriented top line imposes the required sign, with the raw frame offsets computed above. The typed tensor-system encoding gives one ordinary TI instance. If E=0 only the scalar frame precheck and ordinary algebra comparison are needed. The same scalar method also works for some unbounded E. For example when A=U⊗V₀ with V₀ its intrinsic support in V, the overlap is U⊗(B∩(V₀⊗W)). If the latter factor is even-dimensional, both factors have even dimension and det(g_E)=1. This condition is checkable by linear algebra.

One may take V=V₁⊕V₂⊕V₃ with disjoint even-dimensional factors, choose large arbitrary even-dimensional A⊆U⊗V₁ and B⊆V₂⊗W, and keep U,W even. Then E=0 while L contains U⊗V₃⊗W with no small-dimension bound. This makes clear that the overlap criterion does not require either of the original relations to be small.

This is a sufficient reduction for the stated algebra family, not an unrestricted reduction on arbitrary relation pairs. The proof is written and was checked by hand. [Ordinary tensor-system encoding](https://arxiv.org/html/2306.03135v2#S4.Thmtheorem1)

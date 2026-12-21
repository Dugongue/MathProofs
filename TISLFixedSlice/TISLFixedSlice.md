# Fixed-slice TI_SL decision by quiver determinant characters

2026-12-21. Candidate derivation; no Lean or independent algorithm audit. This is a sufficient finite-field algorithm, not the unrestricted TI_SL to TI reduction.

Let K = F_q be explicitly represented, and let T,T' have format (a,b,c). For prescribed (d_A,d_B,d_C) in (K*)^3, enumerate S in GL_b(K) with det S = d_B. For each S, construct the transformed ordered slices Y_i = sum_j S_{ji} T_j and seek P Y_i Q = T'_i. With H = Q^(-1), this is P Y_i = T'_i H, an isomorphism of b-arrow Kronecker representations. A constructive module-isomorphism algorithm returns a checked (P,H) or rejects this S.

For a successful S, compute the endomorphism algebra E by solving X T_i = T_i Z simultaneously. E* is exactly the fixed-S ambiguity. Let J be its Jacobson radical and decompose E/J into factors Mat_{m_t}(F_{q^{e_t}}). The A and C vertex spaces are E-modules. Write mu_{A,t},mu_{C,t} for their composition multiplicities of the natural simple module of factor t. The complete determinant image on (P,Q) is generated over K* by columns (mu_{A,t},-mu_{C,t}). Indeed a quotient unit U_t contributes (Norm(det U_t)^mu_{A,t},Norm(det U_t)^(-mu_{C,t})); radical units act unipotently, finite-field norms are onto, and every quotient unit lifts to a unit of E.

Test the offset-adjusted determinant pair by integer Smith form of this two-row exponent matrix and bounded-degree root extraction, without assuming unrestricted discrete logarithms. On YES, construct norm preimages and quotient units, lift to E*, compose with the raw transporter, and check every slice equation and all three determinants.

Subject to constructive polynomial-time finite-field algebra decomposition and module-isomorphism primitives, this gives a Las Vegas q^(b^2) poly(a+b+c,log q) algorithm. For fixed b and fixed q it is polynomial in a+c. The exponential dependence on b and log q is explicit. This does not give the unrestricted polynomial reduction. A production proof must check the stated primitive bounds and the vertex multiplicity computation; this note has not done that audit.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Convexity of Wasserstein complexity for quantum channels

## Original statement

    Let $\mathcal H=\mathbb C^d$ be a nonzero finite-dimensional Hilbert space and let $A=(A_j)_{j=1}^k$ be any finite family of Hermitian observables on $\mathcal H$. For density matrices $\rho,\omega$, let $\mathcal C(\rho,\omega)$ be the set of density matrices $\Pi$ on $\mathcal H\otimes\mathcal H^*$ with $\operatorname{tr}_{\mathcal H^*}\Pi=\omega$ and $\operatorname{tr}_{\mathcal H}\Pi=\rho^{\mathsf T}$. With $B_j=A_j\otimes I-I\otimes A_j^{\mathsf T}$, define
    
    $$D_A^2(\rho,\omega)=\inf_{\Pi\in\mathcal C(\rho,\omega)}\sum_{j=1}^k\operatorname{tr}(B_j\Pi B_j),\qquad
    d_A(\rho,\omega)=\sqrt{D_A^2(\rho,\omega)-\tfrac12\bigl(D_A^2(\rho,\rho)+D_A^2(\omega,\omega)\bigr)}.$$
    
    For a completely positive trace-preserving complex-linear map $\Phi$ on matrices on $\mathcal H$, equation (37) defines its Wasserstein complexity by $C_W(\Phi)=\max_\rho d_A(\rho,\Phi(\rho))$, where $\rho$ ranges over all density matrices. Is $C_W$ convex on channels for every such $\mathcal H$ and $A$? That is, for any two such channels $\Phi_1,\Phi_2$ and every real $s\in[0,1]$, does
    
    $$C_W\bigl(s\Phi_1+(1-s)\Phi_2\bigr)\le s C_W(\Phi_1)+(1-s)C_W(\Phi_2)$$
    
    hold?

## Source or original work

    Gergely Bunth, József Pitrik, Tamás Titkos, and Dániel Virosztek, On the metric property of quantum Wasserstein divergences, arXiv:2402.13150v4 (2 April 2025). Journal DOI 10.1103/PhysRevA.110.022211. §5.1, p. 18, final sentence, “We note that whether the Wasserstein complexity (37) is convex or not is an open question.” Equation (37) is on p. 17. The definitions are equations (7), (10), and (13) on pp. 4–6.

## Definitions and assumptions

    A density matrix is positive semidefinite and has trace one. Transposes act on the dual factor in the chosen orthonormal basis. Equation (12) gives the nonnegativity of the radicand. The Lean target expresses the maximum in (37) by a real supremum and follows the fixed upstream convention that the empty state space at $d=0$ has complexity zero.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hiai–Mosonyi–Hayashi’s differentiability question for the group-invariant asymptotic overlap ψ (finite groups and faithful states)

## Original statement

    Let $G$ be a finite group and $u\colon G\to U(\mathcal H)$ a unitary representation on a finite-dimensional complex Hilbert space. Let $\rho_0,\rho_1$ be faithful density matrices. For $k=0,1$ and $n\ge 1$, define the density matrices averaged over the group by
    
    $$
    \rho_{k,n}=\frac{1}{|G|}\sum_{g\in G}u_g^{\otimes n}\rho_k^{\otimes n}(u_g^{\otimes n})^*.
    $$
    
    For $0<s<1$, put
    
    $$
    \psi_n(s)=\log\operatorname{Tr}\!\left(\rho_{0,n}^{\,s}\rho_{1,n}^{\,1-s}\right),
    \qquad
    \psi(s)=\lim_{n\to\infty}\frac{\psi_n(s)}{n}.
    $$
    
    Assume that the limit exists as a real number for every $s\in(0,1)$. For every such choice of $G$, $u$, $\rho_0$ and $\rho_1$, is $\psi$ differentiable at every point of $(0,1)$?

## Source or original work

    Fumio Hiai, Milán Mosonyi and Masahito Hayashi, “Quantum hypothesis testing with group symmetry,” arXiv:0904.0704v2 (18 April 2009), J. Math. Phys. 50 (2009), 103304, DOI 10.1063/1.3234186. §7, first paragraph, p. 26, “The main open question of the present work is to show that this is indeed the case.” The finite-group faithful-state target is a restriction of the compact-group question.

## Definitions and assumptions

    Faithful means positive definite with trace one. Matrix powers are defined by spectral functional calculus. The trace of the product of the two powers is positive real. The Haar probability measure of a finite group with its discrete topology is uniform, so the average is the finite-group case of Eq. (2.1). Lemma 3.1(1) gives a finite limit on $[0,1]$ for faithful pairs. The Lean target states pointwise convergence on $(0,1)$ explicitly to specify the value of its limit expression.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Amiri–Arrazola’s hidden-matching cloning fidelity conjecture (Eq. 21)

## Original statement

    Is it true that for every even dimension $n\ge2$ and every channel $\Psi$ above, the mean of the two marginal fidelities, averaged uniformly over all $2^n$ strings, satisfies
    
    $$
    \overline F(\Psi)=\frac{1}{2^n}\sum_{x\in\{0,1\}^n}\frac{\langle\phi_x|\eta_x|\phi_x\rangle+\langle\phi_x|\tau_x|\phi_x\rangle}{2}\ \le\ \frac12+\frac1n.
    $$

## Source or original work

    Ryan Amiri and Juan Miguel Arrazola, Quantum money with nearly optimal error tolerance, arXiv:1610.06345v1 (2016). arXiv:1610.06345v1, § II.A.2, Eq. (21) on p. 8 and the conjecture in the first paragraph of p. 9. Eq. (4) and Eq. (11) are on p. 7, with the CPTP condition stated at the top of p. 8. The positive even dimension comes from the hidden-matching ensemble on pp. 2–3.

## Definitions and assumptions

    Let $n\ge 2$ be even and let $X,Y,Z$ be copies of $\mathbb C^n$ with their standard bases. For each $x\in\{0,1\}^n$ set $|\phi_x\rangle=n^{-1/2}\sum_{i=1}^n(-1)^{x_i}|i\rangle$ and $\rho_x=|\phi_x\rangle\langle\phi_x|$. Let $\Psi:\mathcal L(X)\to\mathcal L(Y\otimes Z)$ be any completely positive trace-preserving linear map. Let $\eta_x=\operatorname{Tr}_Z\Psi(\rho_x)$ and $\tau_x=\operatorname{Tr}_Y\Psi(\rho_x)$.

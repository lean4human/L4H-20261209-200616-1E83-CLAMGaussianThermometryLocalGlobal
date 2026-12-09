# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cenni–Lami–Acín–Mehboudi conjecture on local versus joint Gaussian thermometry

## Original statement

    Consider a finite family of $m$ independent bosonic modes in a product thermal state at a common temperature $T>0$. Mode $k$ has energy $\omega_k>0$. In normal-mode coordinates $(q_1,p_1,\ldots,q_m,p_m)$, put
    $$
    \nu_k=\coth\!\left(\frac{\omega_k}{2T}\right),\qquad
    \nu_k'=\frac{\omega_k}{2T^2}(\nu_k^2-1),\qquad
    \Sigma=\bigoplus_{k=1}^m\nu_k I_2,\qquad
    D=\partial_T\Sigma=\bigoplus_{k=1}^m\nu_k' I_2.
    $$
    A physical joint Gaussian measurement covariance is a real symmetric $2m\times2m$ matrix $\Gamma$ satisfying $\Gamma+\mathrm{i}\Omega_m\succeq 0$ over $\mathbb C$, where $\Omega_m=\bigoplus_{k=1}^m J$ and $J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}$. For zero displacements, its classical Fisher information is
    $$
    F(\Gamma)=\frac12\operatorname{tr}\!\left[\left((\Sigma+\Gamma)^{-1}D\right)^2\right].
    $$
    A local measurement has covariance $\bigoplus_{k=1}^m M_k$, where each $M_k$ is real symmetric and $M_k+\mathrm{i}J\succeq 0$. Let
    $$
    F_{\mathrm{loc}}=\sup\left\{F\!\left(\bigoplus_{k=1}^m M_k\right): \text{each }M_k\text{ is physical}\right\}.
    $$
    Does every physical joint covariance $\Gamma$ satisfy $F(\Gamma)\le F_{\mathrm{loc}}$ for every such choice of modes and temperature? Local measurements are included among joint measurements, so the proposed bound expresses equality of the joint and local suprema in Eq. (47).

## Source or original work

    Marina F. B. Cenni, Ludovico Lami, Antonio Acín and Mohammad Mehboudi. Thermometry of Gaussian quantum systems using Gaussian measurements. arXiv:2110.02098v4 (2022). §3.2.7, printed and PDF pp. 8–9, especially Eq. (47) and Fig. 3(b) on p. 9. The conjecture is restated in §4, p. 11.

## Definitions and assumptions

    $m\in\mathbb{N}$, $T>0$, and every $\omega_k>0$. The energies $\omega_k$ are fixed as $T$ varies and may coincide or differ. Both displacements vanish. The admissible covariances include pure and mixed Gaussian measurements. Optima are expressed as suprema to include the Fisher information of ideal homodyne detection as a squeezing limit.

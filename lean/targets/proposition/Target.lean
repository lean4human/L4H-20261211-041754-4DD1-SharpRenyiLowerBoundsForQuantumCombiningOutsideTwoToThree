import Mathlib

open scoped Kronecker MatrixOrder Matrix.Norms.L2Operator ComplexOrder

def wishpool_target_prop : Prop :=
  let logTwo : ℝ := Real.log 2
  let entropyRange : Set ℝ := Set.Icc 0 logTwo
  let probabilityRange : Set ℝ := Set.Icc 0 (1 / 2)
  let shannonTerm (p : ℝ) : ℝ := -(p * Real.log p)
  let binaryEntropy (alpha p : ℝ) : ℝ :=
    if alpha = 1 then shannonTerm p + shannonTerm (1 - p)
    else (1 / (1 - alpha)) * Real.log (p ^ alpha + (1 - p) ^ alpha)
  let binaryInverse (alpha : ℝ) : ℝ → ℝ :=
    Function.invFunOn (binaryEntropy alpha) probabilityRange
  let convolution (p q : ℝ) : ℝ := p * (1 - q) + (1 - p) * q
  let lowerBranch (alpha h1 h2 : ℝ) : ℝ :=
    binaryEntropy alpha (convolution (binaryInverse alpha h1) (binaryInverse alpha h2))
  let upperBranch (alpha h1 h2 : ℝ) : ℝ :=
    h1 + h2 - logTwo + lowerBranch alpha (logTwo - h1) (logTwo - h2)
  let cqEntropy {n : Type} [Fintype n] [DecidableEq n] (alpha : ℝ)
      (blockZero blockOne : Matrix n n ℂ) : ℝ :=
    let marginal := blockZero + blockOne
    if alpha = 1 then
      let spectralEntropy (m : Matrix n n ℂ) : ℝ :=
        (Matrix.trace (cfc shannonTerm m)).re
      spectralEntropy blockZero + spectralEntropy blockOne - spectralEntropy marginal
    else
      let sandwich := marginal ^ ((1 - alpha) / (2 * alpha))
      let moment (m : Matrix n n ℂ) : ℝ :=
        (Matrix.trace ((sandwich * m * sandwich) ^ alpha)).re
      (1 / (1 - alpha)) * Real.log (moment blockZero + moment blockOne)
  let inputEntropy {n : Type} [Fintype n] [DecidableEq n] (alpha : ℝ)
      (s0 s1 : Matrix n n ℂ) : ℝ :=
    cqEntropy alpha ((1 / 2 : ℂ) • s0) ((1 / 2 : ℂ) • s1)
  let xorEntropy {n m : Type} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
      (alpha : ℝ) (s0 s1 : Matrix n n ℂ) (t0 t1 : Matrix m m ℂ) : ℝ :=
    cqEntropy alpha
      ((1 / 4 : ℂ) • ((s0 ⊗ₖ t0) + (s1 ⊗ₖ t1)))
      ((1 / 4 : ℂ) • ((s0 ⊗ₖ t1) + (s1 ⊗ₖ t0)))
  let isDensity {n : Type} [Fintype n] [DecidableEq n] (s : Matrix n n ℂ) : Prop :=
    s.PosSemidef ∧ s.trace = 1
  let symmetricZero (p : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
    Matrix.diagonal (fun i => if i = 0 then Complex.ofReal (1 - p) else Complex.ofReal p)
  let symmetricOne (p : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
    symmetricZero (1 - p)
  let pureZero : Matrix (Fin 2) (Fin 2) ℂ :=
    Matrix.diagonal (fun i => if i = 0 then 1 else 0)
  let pureOne (c : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
    let coordinate (i : Fin 2) : ℂ :=
      if i = 0 then Complex.ofReal c else Complex.ofReal (Real.sqrt (1 - c ^ (2 : ℕ)))
    fun i j => coordinate i * coordinate j
  ∀ alpha : ℝ, 0 < alpha → (alpha < 2 ∨ 3 < alpha) →
    (∀ (n m : ℕ) (s0 s1 : Matrix (Fin n) (Fin n) ℂ)
        (t0 t1 : Matrix (Fin m) (Fin m) ℂ),
      isDensity s0 → isDensity s1 → isDensity t0 → isDensity t1 →
      let h1 := inputEntropy alpha s0 s1
      let h2 := inputEntropy alpha t0 t1
      let hOut := xorEntropy alpha s0 s1 t0 t1
      (h1 + h2 ≤ logTwo → lowerBranch alpha h1 h2 ≤ hOut) ∧
      (logTwo ≤ h1 + h2 → upperBranch alpha h1 h2 ≤ hOut)) ∧
    (∀ h1 h2 : ℝ, h1 ∈ entropyRange → h2 ∈ entropyRange →
      (h1 + h2 ≤ logTwo →
        ∃ p q : ℝ, p ∈ probabilityRange ∧ q ∈ probabilityRange ∧
          inputEntropy alpha (symmetricZero p) (symmetricOne p) = h1 ∧
          inputEntropy alpha (symmetricZero q) (symmetricOne q) = h2 ∧
          xorEntropy alpha (symmetricZero p) (symmetricOne p)
            (symmetricZero q) (symmetricOne q) = lowerBranch alpha h1 h2) ∧
      (logTwo ≤ h1 + h2 →
        ∃ c d : ℝ, c ∈ Set.Icc 0 1 ∧ d ∈ Set.Icc 0 1 ∧
          inputEntropy alpha pureZero (pureOne c) = h1 ∧
          inputEntropy alpha pureZero (pureOne d) = h2 ∧
          xorEntropy alpha pureZero (pureOne c) pureZero (pureOne d) =
            upperBranch alpha h1 h2))

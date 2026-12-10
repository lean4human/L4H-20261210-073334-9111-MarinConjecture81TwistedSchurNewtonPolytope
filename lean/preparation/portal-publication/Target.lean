import Mathlib

def MarinConjecture81.N (t r : ℕ) : ℕ := t + 2 * r

def MarinConjecture81.sourceIndex {t r : ℕ} : (Fin t ⊕ (Fin r ⊕ Fin r)) → ℕ
  | .inl a => a.val
  | .inr (.inl k) => t + 2 * k.val
  | .inr (.inr k) => t + 2 * k.val + 1

def MarinConjecture81.delta (t r : ℕ) (j : (Fin t ⊕ (Fin r ⊕ Fin r))) : ℤ :=
  (MarinConjecture81.N t r : ℤ) - 1 - (MarinConjecture81.sourceIndex j : ℤ)

def MarinConjecture81.NormalizedBeta (t r : ℕ) (beta : (Fin t ⊕ (Fin r ⊕ Fin r)) → ℤ) : Prop :=
  (∀ i j : (Fin t ⊕ (Fin r ⊕ Fin r)), MarinConjecture81.sourceIndex i < MarinConjecture81.sourceIndex j → beta j < beta i) ∧
  (∀ j : (Fin t ⊕ (Fin r ⊕ Fin r)), MarinConjecture81.sourceIndex j + 1 = MarinConjecture81.N t r → beta j = 0)

/-- The powers x_i^b, with reciprocal variables represented by negative exponents. -/
noncomputable def MarinConjecture81.alphabetPower (t r : ℕ) (b : ℤ) :
    (Fin t ⊕ (Fin r ⊕ Fin r)) → AddMonoidAlgebra ℂ (Fin r → ℤ)
  | .inl a =>
    AddMonoidAlgebra.single 0 (Complex.exp (((2 * Real.pi / (t : ℝ)) : ℂ) * Complex.I) ^ ((a.val : ℤ) * b))
  | .inr (.inl k) => AddMonoidAlgebra.single (Pi.single k b) 1
  | .inr (.inr k) => AddMonoidAlgebra.single (Pi.single k (-b)) 1

noncomputable def MarinConjecture81.numerator (t r : ℕ) (beta : (Fin t ⊕ (Fin r ⊕ Fin r)) → ℤ) :
    AddMonoidAlgebra ℂ (Fin r → ℤ) :=
  Matrix.det (fun i j : (Fin t ⊕ (Fin r ⊕ Fin r)) => MarinConjecture81.alphabetPower t r (beta j) i)

noncomputable def MarinConjecture81.denominator (t r : ℕ) : AddMonoidAlgebra ℂ (Fin r → ℤ) :=
  Matrix.det (fun i j : (Fin t ⊕ (Fin r ⊕ Fin r)) => MarinConjecture81.alphabetPower t r (MarinConjecture81.delta t r j) i)

/-- The nonzero-denominator alternant quotient in the Laurent polynomial ring. -/
noncomputable def MarinConjecture81.IsPhi (t r : ℕ) (beta : (Fin t ⊕ (Fin r ⊕ Fin r)) → ℤ)
    (f : AddMonoidAlgebra ℂ (Fin r → ℤ)) : Prop :=
  MarinConjecture81.denominator t r ≠ 0 ∧ f * MarinConjecture81.denominator t r = MarinConjecture81.numerator t r beta

noncomputable def MarinConjecture81.newtonPolytope {r : ℕ} (f : AddMonoidAlgebra ℂ (Fin r → ℤ)) : Set (Fin r → ℝ) :=
  convexHull ℝ ((fun a : (Fin r → ℤ) => fun k => (a k : ℝ)) ''
    (f.coeff.support : Set ((Fin r → ℤ))))

/-- W(C_r) acts by all signed coordinate permutations. -/
def MarinConjecture81.signedOrbit {r : ℕ} (mu : (Fin r → ℤ)) : Set (Fin r → ℝ) :=
  {x | ∃ (sigma : Equiv.Perm (Fin r)) (epsilon : Fin r → ℤ),
    (∀ k : Fin r, epsilon k = 1 ∨ epsilon k = -1) ∧
    ∀ k : Fin r, x k = (epsilon k : ℝ) * (mu (sigma k) : ℝ)}

def MarinConjecture81.orbitPolytope {r : ℕ} (mu : (Fin r → ℤ)) : Set (Fin r → ℝ) :=
  convexHull ℝ (MarinConjecture81.signedOrbit mu)

def MarinConjecture81.Dominant {r : ℕ} (mu : (Fin r → ℤ)) : Prop :=
  (∀ k : Fin r, 0 ≤ mu k) ∧ Antitone mu

/-- Conjecture 8.1 in its explicitly stated equivalent Newton-polytope form. -/
def wishpool_target_prop : Prop :=
  ∀ (t r : ℕ), 1 ≤ t → 1 ≤ r →
    ∀ beta : (Fin t ⊕ (Fin r ⊕ Fin r)) → ℤ, MarinConjecture81.NormalizedBeta t r beta →
      (∃ f : AddMonoidAlgebra ℂ (Fin r → ℤ), MarinConjecture81.IsPhi t r beta f) ∧
      (∀ f : AddMonoidAlgebra ℂ (Fin r → ℤ), MarinConjecture81.IsPhi t r beta f → f ≠ 0 →
        ∃ mu : (Fin r → ℤ), MarinConjecture81.Dominant mu ∧
          MarinConjecture81.newtonPolytope f = MarinConjecture81.orbitPolytope mu)

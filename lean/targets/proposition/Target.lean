import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (parties settings outcomes : ℕ), 2 ≤ parties → 0 < settings → 0 < outcomes →
    let Event := (Fin parties → Fin settings) × (Fin parties → Fin outcomes)
    let Table := Event → ℝ
    let Response := Fin parties → Fin settings → Fin outcomes
    let deterministic := fun (response : Response) (e : Event) =>
      Finset.univ.prod fun i : Fin parties =>
        if response i (e.1 i) = e.2 i then (1 : ℝ) else 0
    let evaluate := fun (coefficients behavior : Table) =>
      Finset.univ.sum fun e : Event => coefficients e * behavior e
    let affineDimension := fun (points : Set Table) =>
      Module.finrank ℝ
        (Submodule.span ℝ {difference : Table |
          ∃ p ∈ points, ∃ q ∈ points, difference = p - q})
    let facet := fun (coefficients : Table) (bound : ℝ) =>
      let vertices : Set Table := Set.range deterministic
      let tight : Set Table := {p ∈ vertices | evaluate coefficients p = bound}
      (∀ p ∈ vertices, evaluate coefficients p ≤ bound) ∧
        tight.Nonempty ∧ affineDimension tight + 1 = affineDimension vertices
    let invariant := fun (table : Table) =>
      ∀ (permutation : Equiv.Perm (Fin parties)) (e : Event),
        table ((fun i => e.1 (permutation i)), (fun i => e.2 (permutation i))) = table e
    let equivalent := fun (coefficients : Table) (bound : ℝ)
        (other : Table) (otherBound : ℝ) =>
      ∃ (permutation : Equiv.Perm (Fin parties))
        (inputLabels : Fin parties → Equiv.Perm (Fin settings))
        (outputLabels : Fin parties → Fin settings → Equiv.Perm (Fin outcomes))
        (scale : ℝ),
        0 < scale ∧ ∀ response : Response,
          evaluate other (deterministic response) - otherBound =
            scale * (evaluate coefficients (fun e =>
              deterministic response
                ((fun i => inputLabels i (e.1 (permutation i))),
                 (fun i => outputLabels i (e.1 (permutation i)) (e.2 (permutation i))))) - bound)
    let quantum := fun (behavior : Table) =>
      ∃ (d : ℕ) (state : Matrix (Fin parties → Fin d) (Fin parties → Fin d) ℂ)
        (measurement : Fin parties → Fin settings → Fin outcomes → Matrix (Fin d) (Fin d) ℂ),
        0 < d ∧
          (∃ factor : Matrix (Fin parties → Fin d) (Fin parties → Fin d) ℂ,
            state = factor.conjTranspose * factor) ∧
          (Finset.univ.sum fun u : Fin parties → Fin d => state u u) = 1 ∧
          (∀ i x a, ∃ factor : Matrix (Fin d) (Fin d) ℂ,
            measurement i x a = factor.conjTranspose * factor) ∧
          (∀ i x, (Finset.univ.sum fun a : Fin outcomes => measurement i x a) = 1) ∧
          ∀ e : Event,
            behavior e = Complex.re (Finset.univ.sum fun u : Fin parties → Fin d =>
              Finset.univ.sum fun v : Fin parties → Fin d =>
                state u v * Finset.univ.prod (fun i : Fin parties =>
                  measurement i (e.1 i) (e.2 i) (v i) (u i)))
    ∀ (coefficients : Table) (bound : ℝ), facet coefficients bound → invariant coefficients →
      ∃ (other : Table) (otherBound : ℝ),
        equivalent coefficients bound other otherBound ∧
        ¬ invariant other ∧
        ∀ behavior : Table, quantum behavior → invariant behavior →
          evaluate other behavior ≤ otherBound

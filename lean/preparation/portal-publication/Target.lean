import Mathlib

def wishpool_target_prop : Prop :=
  let Vertex := ℤ × ℤ × Bool
  let seed : Vertex := (0, 0, false)
  let omittedNeighbor : Vertex := (0, -1, true)
  let neighbors : Vertex → List Vertex := fun v =>
    let (x, y, color) := v
    match color with
    | false => [(x, y, true), (x - 1, y, true), (x, y - 1, true)]
    | true => [(x, y, false), (x + 1, y, false), (x, y + 1, false)]
  -- Zero denotes intact, one denotes newly born, and two denotes inactive.
  let state : ℕ → Vertex → ℕ :=
    Nat.rec (motive := fun _ => Vertex → ℕ)
      (fun v => if v = seed then 1 else 0)
      (fun _ previous v =>
        if previous v = 0 then
          let proposals := (neighbors v).filter (fun u =>
            decide (previous u = 1 ∧ (u ≠ seed ∨ v ≠ omittedNeighbor)))
          if proposals.length = 0 then 0 else if proposals.length = 1 then 1 else 2
        else 2)
  -- Each edge changes either integer coordinate by at most one.
  let births : ℕ → ℕ := fun t =>
    let coordinates : Finset ℤ := Finset.Icc (-(t : ℤ)) (t : ℤ)
    Finset.sum coordinates (fun x =>
      Finset.sum coordinates (fun y =>
        (if state t (x, y, false) = 1 then 1 else 0) +
        (if state t (x, y, true) = 1 then 1 else 0)))
  let a : ℕ → ℕ := fun n => Finset.sum (Finset.range n) births
  let dilatedCoeff : ℕ → ℕ → ℚ := fun i n =>
    let stride : ℕ := 2 ^ i
    if n % stride = 0 then (a (n / stride) : ℚ) else 0
  ∃ (m : ℕ) (p : ℕ → Polynomial ℚ),
    1 ≤ m ∧ p 0 ≠ 0 ∧ (∃ i : ℕ, 1 ≤ i ∧ i ≤ m ∧ p i ≠ 0) ∧
      ∀ n : ℕ,
        Finset.sum (Finset.range (m + 1)) (fun i =>
          Finset.sum (Finset.range (n + 1)) (fun j =>
            (p i).coeff j * dilatedCoeff i (n - j))) = 0

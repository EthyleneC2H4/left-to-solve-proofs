import SpanExtract
namespace A366724.Beam
open Finset

variable {n u i : ℕ} {f g : ℕ → ℕ}

theorem stack_add (n : ℕ) (f g : ℕ → ℕ) :
    stack n f+stack n g=stack n (fun i ↦ f i+g i) := by
  simp only [stack,mul_add,sum_add_distrib]

theorem stack_sub (p : ∀ i < n, g i ≤ f i) :
    stack n f-stack n g=stack n (fun i ↦ f i-g i) := by
  apply Nat.sub_eq_of_eq_add
  rw [stack_add]
  apply sum_congr rfl
  intro i h
  simp only [Nat.sub_add_cancel (p i (mem_range.mp h))]

theorem repeat_eq (h : n ≤ 32768) (u : ℕ) : band n 0 0*u=stack n (fun _ ↦ u) := by
  rw [band_eq h (by decide) (by decide)]
  simp [stack,sum_mul]

theorem two : 2*S=2^153 := by decide +kernel
theorem space : 5*S < B := by decide +kernel

theorem mask_spec (v : n ≤ 32768) (a : 2*u < S)
    (b : ∀ i < n, f i+S+u < B) :
    flags n u (stack n f)=stack n (fun i ↦ (2*S+2*u-(f i+S+u)%(2*S)) &&& (2*S)) := by
  unfold flags
  simp only [repeat_eq v,stack_add,← add_assoc]
  have p : ∀ i < n, 2*S-1 < B := fun _ _ ↦ by have := space;omega
  have q : ∀ i < n, (f i+S+u &&& (2*S-1)) ≤ 2*S+2*u := by
    intro j _
    exact le_trans Nat.and_le_right (by omega)
  have r : ∀ i < n, 2*S+2*u-(f i+S+u &&& (2*S-1)) < B :=
    fun _ _ ↦ by have := space;omega
  have s : ∀ i < n, 2*S < B := fun _ _ ↦ by have := space;omega
  rw [stack_and b p,stack_sub q,stack_and r s]
  simp only [two,Nat.and_two_pow_sub_one_eq_mod]

theorem flag_bit (v : n ≤ 32768) (a : 2*u < S)
    (b : ∀ j < n, f j+S+u < B) (w : i < n) (t : (f i+S+u)%(2*S) ≤ 2*u) :
    (flags n u (stack n f)).testBit (lane*i+153)=true := by
  let F := fun j ↦ (2*S+2*u-(f j+S+u)%(2*S)) &&& (2*S)
  have c : ∀ j < n, F j < B := fun _ _ ↦ lt_of_le_of_lt Nat.and_le_right (by have := space;omega)
  have z : (F i).testBit 153=true := by
    let x := 2*S+2*u-(f i+S+u)%(2*S)
    have k : x / 2^153=1 := by
      apply Nat.div_eq_of_lt_le
      · rw [← two];unfold x;omega
      rw [← two];unfold x;omega
    change (x &&& (2*S)).testBit 153=true
    rw [Nat.testBit_and,two,Nat.testBit_two_pow,Bool.and_eq_true]
    have r := Nat.testBit_div_two_pow (n:=153) x 0
    rw [k,zero_add] at r
    exact ⟨r.symm.trans (by decide),by decide⟩
  rw [mask_spec v a b]
  have u0 := congrArg (fun z : ℕ ↦ z.testBit 153) (obtain_digit c w)
  simp only [digit,Nat.testBit_and,Nat.testBit_shiftRight,
    show (bits lane).testBit 153=true by decide +kernel,Bool.and_true,z] at u0
  exact u0

end A366724.Beam
#print axioms A366724.Beam.flag_bit

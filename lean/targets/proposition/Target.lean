import Mathlib

open SimpleGraph
open scoped Sym2

def cycleSize (t : ℤ) : ℤ := 18 * t^2

def removedDistance (t : ℤ) : ℤ := 9 * t^2 - 3*t

def branchCount (t : ℤ) : ℤ := 3*t^2 - 1

def pendantCount (t : ℤ) : ℤ := 6*t^2

def wishpool_target_prop : Prop :=
  ∀ t : ℤ, 1 ≤ t →
    let n := cycleSize t
    let b := removedDistance t
    let k := branchCount t
    let r := pendantCount t
    4 ≤ n ∧ 1 ≤ b ∧ 2*b < n ∧ 1 ≤ k ∧ 0 ≤ r ∧
    b*(b-1)+(n-b-1)*(n-b)=162*t^4 ∧
    (-243*t^6+162*t^4-6*t^2)+(k-1)*81*t^4+r=0

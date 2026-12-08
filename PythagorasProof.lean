import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace PythagorasProof

/-- Squared distance from the origin in the real coordinate plane. -/
def normSq (x y : ℝ) : ℝ := x ^ 2 + y ^ 2

/-- Coordinate version of Pythagoras, for perpendicular displacement vectors. -/
theorem perpendicular_add (a b c d : ℝ)
    (h : a * c + b * d = 0) :
    normSq (a + c) (b + d) = normSq a b + normSq c d := by
  unfold normSq
  calc
    (a + c) ^ 2 + (b + d) ^ 2 =
        (a ^ 2 + b ^ 2) + (c ^ 2 + d ^ 2) + 2 * (a * c + b * d) := by
          ring
    _ = (a ^ 2 + b ^ 2) + (c ^ 2 + d ^ 2) + 2 * 0 := by rw [h]
    _ = (a ^ 2 + b ^ 2) + (c ^ 2 + d ^ 2) := by ring

/-- A right angle at B: (A - B) dot (C - B) = 0.
    The squared length AC equals the sum of squared lengths AB and BC. -/
theorem right_triangle (ax ay bx by_ cx cy : ℝ)
    (right : (ax - bx) * (cx - bx) + (ay - by_) * (cy - by_) = 0) :
    normSq (ax - cx) (ay - cy) =
      normSq (ax - bx) (ay - by_) + normSq (cx - bx) (cy - by_) := by
  unfold normSq
  calc
    (ax - cx) ^ 2 + (ay - cy) ^ 2 =
      ((ax - bx) ^ 2 + (ay - by_) ^ 2) +
      ((cx - bx) ^ 2 + (cy - by_) ^ 2) -
      2 * ((ax - bx) * (cx - bx) + (ay - by_) * (cy - by_)) := by ring
    _ = ((ax - bx) ^ 2 + (ay - by_) ^ 2) +
      ((cx - bx) ^ 2 + (cy - by_) ^ 2) - 2 * 0 := by rw [right]
    _ = ((ax - bx) ^ 2 + (ay - by_) ^ 2) +
      ((cx - bx) ^ 2 + (cy - by_) ^ 2) := by ring

/-- Numerical 3-4-5 check. -/
example : normSq (3 : ℝ) 4 = 25 := by
  unfold normSq
  norm_num

#print axioms perpendicular_add
#print axioms right_triangle
end PythagorasProof

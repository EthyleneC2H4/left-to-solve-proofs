import LinnTo6
import LinnTo9
import LinnTo14
import LinnTo18
import LinnAt19
import LinnAt20
import RushAt21
import RushAt22
import RushAt23
import RushAt24
import RushAt25
import RushAt26
import RushAt27
import RushAt28
import RushAt29
import RushAt30
import RushAt31
import RushAt32
import RushAt33
import RushAt34
import RushAt35
import RheaAt36
import RheaAt37
import RheaAt38
import RheaAt39
import RheaAt40
import RheaAt41
import RheaAt42
import RheaAt43
import RheaAt44
import RheaAt45
import RheaAt46
import RheaAt47
import RheaAt48
import RheaAt49
import RheaAt50
import RheaAt51
import RheaAt52
import RheaAt53
import RheaAt54
import RheaAt55
import RheaAt56
import RheaAt57
import RheaAt58
import RheaAt59
import RheaAt60
import RheaTail
namespace A366724.Rhea

def Lower (n : ℕ) := ∀ v : ℕ, n ≤ v → v < 61 → Linn.Approved v ∨ Done v
theorem Lower_step {n : ℕ} (a : Linn.Approved n ∨ Done n) (b : Lower (n+1)) : Lower n := by
  intro v l u
  rcases eq_or_lt_of_le l with e|e
  · rwa [← e]
  exact b v e u

theorem Lower_end : Lower 61 := by intro v t u;omega

set_option maxRecDepth 12000 in
set_option maxHeartbeats 4000000 in
theorem Lower_full : Lower 2 :=
  Lower_step (n:=2) (Or.inl Linn.done2) <|
  Lower_step (n:=3) (Or.inl Linn.done3) <|
  Lower_step (n:=4) (Or.inl Linn.done4) <|
  Lower_step (n:=5) (Or.inl Linn.done5) <|
  Lower_step (n:=6) (Or.inl Linn.done6) <|
  Lower_step (n:=7) (Or.inl Linn.done7) <|
  Lower_step (n:=8) (Or.inl Linn.done8) <|
  Lower_step (n:=9) (Or.inl Linn.done9) <|
  Lower_step (n:=10) (Or.inl Linn.done10) <|
  Lower_step (n:=11) (Or.inl Linn.done11) <|
  Lower_step (n:=12) (Or.inl Linn.done12) <|
  Lower_step (n:=13) (Or.inl Linn.done13) <|
  Lower_step (n:=14) (Or.inl Linn.done14) <|
  Lower_step (n:=15) (Or.inl Linn.done15) <|
  Lower_step (n:=16) (Or.inl Linn.done16) <|
  Lower_step (n:=17) (Or.inl Linn.done17) <|
  Lower_step (n:=18) (Or.inl Linn.done18) <|
  Lower_step (n:=19) (Or.inl Linn.done19) <|
  Lower_step (n:=20) (Or.inl Linn.done20) <|
  Lower_step (n:=21) (Or.inl Linn.done21) <|
  Lower_step (n:=22) (Or.inl Linn.done22) <|
  Lower_step (n:=23) (Or.inl Linn.done23) <|
  Lower_step (n:=24) (Or.inl Linn.done24) <|
  Lower_step (n:=25) (Or.inl Linn.done25) <|
  Lower_step (n:=26) (Or.inl Linn.done26) <|
  Lower_step (n:=27) (Or.inl Linn.done27) <|
  Lower_step (n:=28) (Or.inl Linn.done28) <|
  Lower_step (n:=29) (Or.inl Linn.done29) <|
  Lower_step (n:=30) (Or.inl Linn.done30) <|
  Lower_step (n:=31) (Or.inl Linn.done31) <|
  Lower_step (n:=32) (Or.inl Linn.done32) <|
  Lower_step (n:=33) (Or.inl Linn.done33) <|
  Lower_step (n:=34) (Or.inl Linn.done34) <|
  Lower_step (n:=35) (Or.inl Linn.done35) <|
  Lower_step (n:=36) (Or.inr done36) <|
  Lower_step (n:=37) (Or.inr done37) <|
  Lower_step (n:=38) (Or.inr done38) <|
  Lower_step (n:=39) (Or.inr done39) <|
  Lower_step (n:=40) (Or.inr done40) <|
  Lower_step (n:=41) (Or.inr done41) <|
  Lower_step (n:=42) (Or.inr done42) <|
  Lower_step (n:=43) (Or.inr done43) <|
  Lower_step (n:=44) (Or.inr done44) <|
  Lower_step (n:=45) (Or.inr done45) <|
  Lower_step (n:=46) (Or.inr done46) <|
  Lower_step (n:=47) (Or.inr done47) <|
  Lower_step (n:=48) (Or.inr done48) <|
  Lower_step (n:=49) (Or.inr done49) <|
  Lower_step (n:=50) (Or.inr done50) <|
  Lower_step (n:=51) (Or.inr done51) <|
  Lower_step (n:=52) (Or.inr done52) <|
  Lower_step (n:=53) (Or.inr done53) <|
  Lower_step (n:=54) (Or.inr done54) <|
  Lower_step (n:=55) (Or.inr done55) <|
  Lower_step (n:=56) (Or.inr done56) <|
  Lower_step (n:=57) (Or.inr done57) <|
  Lower_step (n:=58) (Or.inr done58) <|
  Lower_step (n:=59) (Or.inr done59) <|
  Lower_step (n:=60) (Or.inr done60) <|
  Lower_end
end A366724.Rhea
#print axioms A366724.Rhea.Lower_full


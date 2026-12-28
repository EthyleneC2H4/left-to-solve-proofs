import RheaAt61
import RheaAt62
import RheaAt63
import RheaAt64
import RheaAt65
import RheaAt66
import RheaAt67
import RheaAt68
import RheaAt69
import RheaAt70
import RheaAt71
import RheaAt72
import RheaAt73
import RheaAt74
import RheaAt75
import RheaAt76
import RheaAt77
import RheaAt78
import RheaAt79
import RheaAt80
import RheaAt81
import RheaAt82
import RheaAt83
import RheaAt84
import RheaAt85
import RheaAt86
import RheaAt87
import RheaAt88
import RheaAt89
import RheaAt90
import RheaAt91
import RheaAt92
import RheaAt93
import RheaAt94
import RheaAt95
import RheaAt96
import RheaAt97
import RheaAt98
import RheaAt99
import RheaAt100
import RheaAt101
import RheaAt102
import RheaAt103
import RheaAt104
import RheaAt105
import RheaAt106
import RheaAt107
import RheaAt108
import RheaAt109
import RheaAt110
import RheaTail
namespace A366724.Rhea

def Middle (n : ℕ) := ∀ v : ℕ, n ≤ v → v < 111 → Linn.Approved v ∨ Done v
theorem Middle_step {n : ℕ} (a : Linn.Approved n ∨ Done n) (b : Middle (n+1)) : Middle n := by
  intro v l u
  rcases eq_or_lt_of_le l with e|e
  · rwa [← e]
  exact b v e u

theorem Middle_end : Middle 111 := by intro v t u;omega

set_option maxRecDepth 12000 in
set_option maxHeartbeats 4000000 in
theorem Middle_full : Middle 61 :=
  Middle_step (n:=61) (Or.inr done61) <|
  Middle_step (n:=62) (Or.inr done62) <|
  Middle_step (n:=63) (Or.inr done63) <|
  Middle_step (n:=64) (Or.inr done64) <|
  Middle_step (n:=65) (Or.inr done65) <|
  Middle_step (n:=66) (Or.inr done66) <|
  Middle_step (n:=67) (Or.inr done67) <|
  Middle_step (n:=68) (Or.inr done68) <|
  Middle_step (n:=69) (Or.inr done69) <|
  Middle_step (n:=70) (Or.inr done70) <|
  Middle_step (n:=71) (Or.inr done71) <|
  Middle_step (n:=72) (Or.inr done72) <|
  Middle_step (n:=73) (Or.inr done73) <|
  Middle_step (n:=74) (Or.inr done74) <|
  Middle_step (n:=75) (Or.inr done75) <|
  Middle_step (n:=76) (Or.inr done76) <|
  Middle_step (n:=77) (Or.inr done77) <|
  Middle_step (n:=78) (Or.inr done78) <|
  Middle_step (n:=79) (Or.inr done79) <|
  Middle_step (n:=80) (Or.inr done80) <|
  Middle_step (n:=81) (Or.inr done81) <|
  Middle_step (n:=82) (Or.inr done82) <|
  Middle_step (n:=83) (Or.inr done83) <|
  Middle_step (n:=84) (Or.inr done84) <|
  Middle_step (n:=85) (Or.inr done85) <|
  Middle_step (n:=86) (Or.inr done86) <|
  Middle_step (n:=87) (Or.inr done87) <|
  Middle_step (n:=88) (Or.inr done88) <|
  Middle_step (n:=89) (Or.inr done89) <|
  Middle_step (n:=90) (Or.inr done90) <|
  Middle_step (n:=91) (Or.inr done91) <|
  Middle_step (n:=92) (Or.inr done92) <|
  Middle_step (n:=93) (Or.inr done93) <|
  Middle_step (n:=94) (Or.inr done94) <|
  Middle_step (n:=95) (Or.inr done95) <|
  Middle_step (n:=96) (Or.inr done96) <|
  Middle_step (n:=97) (Or.inr done97) <|
  Middle_step (n:=98) (Or.inr done98) <|
  Middle_step (n:=99) (Or.inr done99) <|
  Middle_step (n:=100) (Or.inr done100) <|
  Middle_step (n:=101) (Or.inr done101) <|
  Middle_step (n:=102) (Or.inr done102) <|
  Middle_step (n:=103) (Or.inr done103) <|
  Middle_step (n:=104) (Or.inr done104) <|
  Middle_step (n:=105) (Or.inr done105) <|
  Middle_step (n:=106) (Or.inr done106) <|
  Middle_step (n:=107) (Or.inr done107) <|
  Middle_step (n:=108) (Or.inr done108) <|
  Middle_step (n:=109) (Or.inr done109) <|
  Middle_step (n:=110) (Or.inr done110) <|
  Middle_end
end A366724.Rhea
#print axioms A366724.Rhea.Middle_full


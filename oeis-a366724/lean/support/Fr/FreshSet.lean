import FreshBands
import FreshGroup00
import FreshGroup01
import FreshGroup02
import FreshGroup03
import FreshGroup04
import FreshGroup05
import FreshGroup06
import FreshGroup07
import FreshGroup08
import FreshGroup09
import FreshGroup10
import FreshGroup11
import FreshGroup12
import FreshGroup13
import FreshGroup14
import FreshGroup15
namespace A366724.Fresh

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk1 : Done 1 := ⟨(of_sheet (f:=1) (c:=0) (l:=1) (n:=5) f1c0s0),
    (of_sheet (f:=1) (c:=1) (l:=1) (n:=1) f1c1s0),
    (of_sheet (f:=1) (c:=2) (l:=1) (n:=1) f1c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit1 : check (fun j ↦ decide (¬ j ∣ 10080)) 2 0=true := by decide +kernel
theorem row1 : Covers 1 2 := skips (t:=2) chunk1 omit1

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk2 : Done 2 := ⟨(of_sheet (f:=2) (c:=0) (l:=1) (n:=10) f2c0s0),
    (of_sheet (f:=2) (c:=1) (l:=1) (n:=2) f2c1s0),
    (of_sheet (f:=2) (c:=2) (l:=1) (n:=2) f2c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit2 : check (fun j ↦ decide (¬ j ∣ 10080)) 3 0=true := by decide +kernel
theorem row2 : Covers 2 3 := skips (t:=3) chunk2 omit2

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk3 : Done 3 := ⟨(of_sheet (f:=3) (c:=0) (l:=1) (n:=15) f3c0s0),
    (of_sheet (f:=3) (c:=1) (l:=1) (n:=3) f3c1s0),
    (of_sheet (f:=3) (c:=2) (l:=1) (n:=3) f3c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit3 : check (fun j ↦ decide (¬ j ∣ 10080)) 4 0=true := by decide +kernel
theorem row3 : Covers 3 4 := skips (t:=4) chunk3 omit3

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk4 : Done 4 := ⟨(of_sheet (f:=4) (c:=0) (l:=1) (n:=20) f4c0s0),
    (of_sheet (f:=4) (c:=1) (l:=1) (n:=4) f4c1s0),
    (of_sheet (f:=4) (c:=2) (l:=1) (n:=4) f4c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit4 : check (fun j ↦ decide (¬ j ∣ 10080)) 5 0=true := by decide +kernel
theorem row4 : Covers 4 5 := skips (t:=5) chunk4 omit4

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk5 : Done 5 := ⟨(of_sheet (f:=5) (c:=0) (l:=1) (n:=25) f5c0s0),
    (of_sheet (f:=5) (c:=1) (l:=1) (n:=5) f5c1s0),
    (of_sheet (f:=5) (c:=2) (l:=1) (n:=5) f5c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit5 : check (fun j ↦ decide (¬ j ∣ 10080)) 6 0=true := by decide +kernel
theorem row5 : Covers 5 6 := skips (t:=6) chunk5 omit5

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk6 : Done 6 := ⟨(of_sheet (f:=6) (c:=0) (l:=1) (n:=30) f6c0s0),
    (of_sheet (f:=6) (c:=1) (l:=1) (n:=6) f6c1s0),
    (of_sheet (f:=6) (c:=2) (l:=1) (n:=6) f6c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit6 : check (fun j ↦ decide (¬ j ∣ 10080)) 7 0=true := by decide +kernel
theorem row6 : Covers 6 7 := skips (t:=7) chunk6 omit6

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk7 : Done 7 := ⟨(of_sheet (f:=7) (c:=0) (l:=1) (n:=35) f7c0s0),
    (of_sheet (f:=7) (c:=1) (l:=1) (n:=7) f7c1s0),
    (of_sheet (f:=7) (c:=2) (l:=1) (n:=7) f7c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit7 : check (fun j ↦ decide (¬ j ∣ 10080)) 8 0=true := by decide +kernel
theorem row7 : Covers 7 8 := skips (t:=8) chunk7 omit7

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk8 : Done 8 := ⟨(of_sheet (f:=8) (c:=0) (l:=1) (n:=40) f8c0s0),
    (of_sheet (f:=8) (c:=1) (l:=1) (n:=8) f8c1s0),
    (of_sheet (f:=8) (c:=2) (l:=1) (n:=8) f8c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit8 : check (fun j ↦ decide (¬ j ∣ 10080)) 9 0=true := by decide +kernel
theorem row8 : Covers 8 9 := skips (t:=9) chunk8 omit8

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk9 : Done 9 := ⟨(of_sheet (f:=9) (c:=0) (l:=1) (n:=45) f9c0s0),
    (of_sheet (f:=9) (c:=1) (l:=1) (n:=9) f9c1s0),
    (of_sheet (f:=9) (c:=2) (l:=1) (n:=9) f9c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit9 : check (fun j ↦ decide (¬ j ∣ 10080)) 10 0=true := by decide +kernel
theorem row9 : Covers 9 10 := skips (t:=10) chunk9 omit9

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk10 : Done 10 := ⟨(of_sheet (f:=10) (c:=0) (l:=1) (n:=50) f10c0s0),
    (of_sheet (f:=10) (c:=1) (l:=1) (n:=10) f10c1s0),
    (of_sheet (f:=10) (c:=2) (l:=1) (n:=10) f10c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit10 : check (fun j ↦ decide (¬ j ∣ 10080)) 11 1=true := by decide +kernel
theorem row10 : Covers 10 12 := skips (t:=12) chunk10 omit10

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk12 : Done 12 := ⟨(of_sheet (f:=12) (c:=0) (l:=1) (n:=60) f12c0s0),
    (of_sheet (f:=12) (c:=1) (l:=1) (n:=12) f12c1s0),
    (of_sheet (f:=12) (c:=2) (l:=1) (n:=12) f12c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit12 : check (fun j ↦ decide (¬ j ∣ 10080)) 13 1=true := by decide +kernel
theorem row12 : Covers 12 14 := skips (t:=14) chunk12 omit12

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk14 : Done 14 := ⟨(of_sheet (f:=14) (c:=0) (l:=1) (n:=70) f14c0s0),
    (of_sheet (f:=14) (c:=1) (l:=1) (n:=14) f14c1s0),
    (of_sheet (f:=14) (c:=2) (l:=1) (n:=14) f14c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit14 : check (fun j ↦ decide (¬ j ∣ 10080)) 15 0=true := by decide +kernel
theorem row14 : Covers 14 15 := skips (t:=15) chunk14 omit14

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk15 : Done 15 := ⟨(of_sheet (f:=15) (c:=0) (l:=1) (n:=75) f15c0s0),
    (of_sheet (f:=15) (c:=1) (l:=1) (n:=15) f15c1s0),
    (of_sheet (f:=15) (c:=2) (l:=1) (n:=15) f15c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit15 : check (fun j ↦ decide (¬ j ∣ 10080)) 16 0=true := by decide +kernel
theorem row15 : Covers 15 16 := skips (t:=16) chunk15 omit15

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk16 : Done 16 := ⟨(of_sheet (f:=16) (c:=0) (l:=1) (n:=80) f16c0s0),
    (of_sheet (f:=16) (c:=1) (l:=1) (n:=16) f16c1s0),
    (of_sheet (f:=16) (c:=2) (l:=1) (n:=16) f16c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit16 : check (fun j ↦ decide (¬ j ∣ 10080)) 17 1=true := by decide +kernel
theorem row16 : Covers 16 18 := skips (t:=18) chunk16 omit16

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk18 : Done 18 := ⟨(of_sheet (f:=18) (c:=0) (l:=1) (n:=90) f18c0s0),
    (of_sheet (f:=18) (c:=1) (l:=1) (n:=18) f18c1s0),
    (of_sheet (f:=18) (c:=2) (l:=1) (n:=18) f18c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit18 : check (fun j ↦ decide (¬ j ∣ 10080)) 19 1=true := by decide +kernel
theorem row18 : Covers 18 20 := skips (t:=20) chunk18 omit18

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk20 : Done 20 := ⟨(of_sheet (f:=20) (c:=0) (l:=1) (n:=100) f20c0s0),
    (of_sheet (f:=20) (c:=1) (l:=1) (n:=20) f20c1s0),
    (of_sheet (f:=20) (c:=2) (l:=1) (n:=20) f20c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit20 : check (fun j ↦ decide (¬ j ∣ 10080)) 21 0=true := by decide +kernel
theorem row20 : Covers 20 21 := skips (t:=21) chunk20 omit20

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk21 : Done 21 := ⟨(of_sheet (f:=21) (c:=0) (l:=1) (n:=105) f21c0s0),
    (of_sheet (f:=21) (c:=1) (l:=1) (n:=21) f21c1s0),
    (of_sheet (f:=21) (c:=2) (l:=1) (n:=21) f21c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit21 : check (fun j ↦ decide (¬ j ∣ 10080)) 22 2=true := by decide +kernel
theorem row21 : Covers 21 24 := skips (t:=24) chunk21 omit21

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk24 : Done 24 := ⟨(of_sheet (f:=24) (c:=0) (l:=1) (n:=120) f24c0s0),
    (of_sheet (f:=24) (c:=1) (l:=1) (n:=24) f24c1s0),
    (of_sheet (f:=24) (c:=2) (l:=1) (n:=24) f24c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit24 : check (fun j ↦ decide (¬ j ∣ 10080)) 25 3=true := by decide +kernel
theorem row24 : Covers 24 28 := skips (t:=28) chunk24 omit24

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk28 : Done 28 := ⟨(of_sheet (f:=28) (c:=0) (l:=1) (n:=140) f28c0s0),
    (of_sheet (f:=28) (c:=1) (l:=1) (n:=28) f28c1s0),
    (of_sheet (f:=28) (c:=2) (l:=1) (n:=28) f28c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit28 : check (fun j ↦ decide (¬ j ∣ 10080)) 29 1=true := by decide +kernel
theorem row28 : Covers 28 30 := skips (t:=30) chunk28 omit28

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk30 : Done 30 := ⟨(of_sheet (f:=30) (c:=0) (l:=1) (n:=150) f30c0s0),
    (of_sheet (f:=30) (c:=1) (l:=1) (n:=30) f30c1s0),
    (of_sheet (f:=30) (c:=2) (l:=1) (n:=30) f30c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit30 : check (fun j ↦ decide (¬ j ∣ 10080)) 31 1=true := by decide +kernel
theorem row30 : Covers 30 32 := skips (t:=32) chunk30 omit30

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk32 : Done 32 := ⟨(of_sheet (f:=32) (c:=0) (l:=1) (n:=160) f32c0s0),
    (of_sheet (f:=32) (c:=1) (l:=1) (n:=32) f32c1s0),
    (of_sheet (f:=32) (c:=2) (l:=1) (n:=32) f32c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit32 : check (fun j ↦ decide (¬ j ∣ 10080)) 33 2=true := by decide +kernel
theorem row32 : Covers 32 35 := skips (t:=35) chunk32 omit32

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk35 : Done 35 := ⟨(of_sheet (f:=35) (c:=0) (l:=1) (n:=175) f35c0s0),
    (of_sheet (f:=35) (c:=1) (l:=1) (n:=35) f35c1s0),
    (of_sheet (f:=35) (c:=2) (l:=1) (n:=35) f35c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit35 : check (fun j ↦ decide (¬ j ∣ 10080)) 36 0=true := by decide +kernel
theorem row35 : Covers 35 36 := skips (t:=36) chunk35 omit35

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk36 : Done 36 := ⟨(of_sheet (f:=36) (c:=0) (l:=1) (n:=180) f36c0s0),
    (of_sheet (f:=36) (c:=1) (l:=1) (n:=36) f36c1s0),
    (of_sheet (f:=36) (c:=2) (l:=1) (n:=36) f36c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit36 : check (fun j ↦ decide (¬ j ∣ 10080)) 37 3=true := by decide +kernel
theorem row36 : Covers 36 40 := skips (t:=40) chunk36 omit36

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk40 : Done 40 := ⟨(of_sheet (f:=40) (c:=0) (l:=1) (n:=200) f40c0s0),
    (of_sheet (f:=40) (c:=1) (l:=1) (n:=40) f40c1s0),
    (of_sheet (f:=40) (c:=2) (l:=1) (n:=40) f40c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit40 : check (fun j ↦ decide (¬ j ∣ 10080)) 41 1=true := by decide +kernel
theorem row40 : Covers 40 42 := skips (t:=42) chunk40 omit40

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk42 : Done 42 := ⟨(of_sheet (f:=42) (c:=0) (l:=1) (n:=210) f42c0s0),
    (of_sheet (f:=42) (c:=1) (l:=1) (n:=42) f42c1s0),
    (of_sheet (f:=42) (c:=2) (l:=1) (n:=42) f42c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit42 : check (fun j ↦ decide (¬ j ∣ 10080)) 43 2=true := by decide +kernel
theorem row42 : Covers 42 45 := skips (t:=45) chunk42 omit42

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk45 : Done 45 := ⟨(of_sheet (f:=45) (c:=0) (l:=1) (n:=225) f45c0s0),
    (of_sheet (f:=45) (c:=1) (l:=1) (n:=45) f45c1s0),
    (of_sheet (f:=45) (c:=2) (l:=1) (n:=45) f45c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit45 : check (fun j ↦ decide (¬ j ∣ 10080)) 46 2=true := by decide +kernel
theorem row45 : Covers 45 48 := skips (t:=48) chunk45 omit45

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk48 : Done 48 := ⟨(of_sheet (f:=48) (c:=0) (l:=1) (n:=240) f48c0s0),
    (of_sheet (f:=48) (c:=1) (l:=1) (n:=48) f48c1s0),
    (of_sheet (f:=48) (c:=2) (l:=1) (n:=48) f48c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit48 : check (fun j ↦ decide (¬ j ∣ 10080)) 49 7=true := by decide +kernel
theorem row48 : Covers 48 56 := skips (t:=56) chunk48 omit48

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk56 : Done 56 := ⟨(of_sheet (f:=56) (c:=0) (l:=1) (n:=280) f56c0s0),
    (of_sheet (f:=56) (c:=1) (l:=1) (n:=56) f56c1s0),
    (of_sheet (f:=56) (c:=2) (l:=1) (n:=56) f56c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit56 : check (fun j ↦ decide (¬ j ∣ 10080)) 57 3=true := by decide +kernel
theorem row56 : Covers 56 60 := skips (t:=60) chunk56 omit56

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk60 : Done 60 := ⟨(of_sheet (f:=60) (c:=0) (l:=1) (n:=300) f60c0s0),
    (of_sheet (f:=60) (c:=1) (l:=1) (n:=60) f60c1s0),
    (of_sheet (f:=60) (c:=2) (l:=1) (n:=60) f60c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit60 : check (fun j ↦ decide (¬ j ∣ 10080)) 61 2=true := by decide +kernel
theorem row60 : Covers 60 63 := skips (t:=63) chunk60 omit60

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk63 : Done 63 := ⟨(of_sheet (f:=63) (c:=0) (l:=1) (n:=315) f63c0s0),
    (of_sheet (f:=63) (c:=1) (l:=1) (n:=63) f63c1s0),
    (of_sheet (f:=63) (c:=2) (l:=1) (n:=63) f63c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit63 : check (fun j ↦ decide (¬ j ∣ 10080)) 64 6=true := by decide +kernel
theorem row63 : Covers 63 70 := skips (t:=70) chunk63 omit63

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk70 : Done 70 := ⟨(of_sheet (f:=70) (c:=0) (l:=1) (n:=350) f70c0s0),
    (of_sheet (f:=70) (c:=1) (l:=1) (n:=70) f70c1s0),
    (of_sheet (f:=70) (c:=2) (l:=1) (n:=70) f70c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit70 : check (fun j ↦ decide (¬ j ∣ 10080)) 71 1=true := by decide +kernel
theorem row70 : Covers 70 72 := skips (t:=72) chunk70 omit70

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk72 : Done 72 := ⟨(of_sheet (f:=72) (c:=0) (l:=1) (n:=360) f72c0s0),
    (of_sheet (f:=72) (c:=1) (l:=1) (n:=72) f72c1s0),
    (of_sheet (f:=72) (c:=2) (l:=1) (n:=72) f72c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit72 : check (fun j ↦ decide (¬ j ∣ 10080)) 73 7=true := by decide +kernel
theorem row72 : Covers 72 80 := skips (t:=80) chunk72 omit72

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk80 : Done 80 := ⟨(of_sheet (f:=80) (c:=0) (l:=1) (n:=400) f80c0s0),
    (of_sheet (f:=80) (c:=1) (l:=1) (n:=80) f80c1s0),
    (of_sheet (f:=80) (c:=2) (l:=1) (n:=80) f80c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit80 : check (fun j ↦ decide (¬ j ∣ 10080)) 81 3=true := by decide +kernel
theorem row80 : Covers 80 84 := skips (t:=84) chunk80 omit80

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk84 : Done 84 := ⟨(of_sheet (f:=84) (c:=0) (l:=1) (n:=420) f84c0s0),
    (of_sheet (f:=84) (c:=1) (l:=1) (n:=84) f84c1s0),
    (of_sheet (f:=84) (c:=2) (l:=1) (n:=84) f84c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit84 : check (fun j ↦ decide (¬ j ∣ 10080)) 85 5=true := by decide +kernel
theorem row84 : Covers 84 90 := skips (t:=90) chunk84 omit84

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk90 : Done 90 := ⟨(of_sheet (f:=90) (c:=0) (l:=1) (n:=450) f90c0s0),
    (of_sheet (f:=90) (c:=1) (l:=1) (n:=90) f90c1s0),
    (of_sheet (f:=90) (c:=2) (l:=1) (n:=90) f90c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit90 : check (fun j ↦ decide (¬ j ∣ 10080)) 91 5=true := by decide +kernel
theorem row90 : Covers 90 96 := skips (t:=96) chunk90 omit90

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk96 : Done 96 := ⟨(of_sheet (f:=96) (c:=0) (l:=1) (n:=480) f96c0s0),
    (of_sheet (f:=96) (c:=1) (l:=1) (n:=96) f96c1s0),
    (of_sheet (f:=96) (c:=2) (l:=1) (n:=96) f96c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit96 : check (fun j ↦ decide (¬ j ∣ 10080)) 97 8=true := by decide +kernel
theorem row96 : Covers 96 105 := skips (t:=105) chunk96 omit96

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk105 : Done 105 := ⟨(of_sheet (f:=105) (c:=0) (l:=1) (n:=525) f105c0s0),
    (of_sheet (f:=105) (c:=1) (l:=1) (n:=105) f105c1s0),
    (of_sheet (f:=105) (c:=2) (l:=1) (n:=105) f105c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit105 : check (fun j ↦ decide (¬ j ∣ 10080)) 106 6=true := by decide +kernel
theorem row105 : Covers 105 112 := skips (t:=112) chunk105 omit105

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk112 : Done 112 := ⟨(of_sheet (f:=112) (c:=0) (l:=1) (n:=560) f112c0s0),
    (of_sheet (f:=112) (c:=1) (l:=1) (n:=112) f112c1s0),
    (of_sheet (f:=112) (c:=2) (l:=1) (n:=112) f112c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit112 : check (fun j ↦ decide (¬ j ∣ 10080)) 113 7=true := by decide +kernel
theorem row112 : Covers 112 120 := skips (t:=120) chunk112 omit112

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk120 : Done 120 := ⟨(of_sheet (f:=120) (c:=0) (l:=1) (n:=600) f120c0s0),
    (of_sheet (f:=120) (c:=1) (l:=1) (n:=120) f120c1s0),
    (of_sheet (f:=120) (c:=2) (l:=1) (n:=120) f120c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit120 : check (fun j ↦ decide (¬ j ∣ 10080)) 121 5=true := by decide +kernel
theorem row120 : Covers 120 126 := skips (t:=126) chunk120 omit120

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk126 : Done 126 := ⟨(of_sheet (f:=126) (c:=0) (l:=1) (n:=630) f126c0s0),
    (of_sheet (f:=126) (c:=1) (l:=1) (n:=126) f126c1s0),
    (of_sheet (f:=126) (c:=2) (l:=1) (n:=126) f126c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit126 : check (fun j ↦ decide (¬ j ∣ 10080)) 127 13=true := by decide +kernel
theorem row126 : Covers 126 140 := skips (t:=140) chunk126 omit126

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk140 : Done 140 := ⟨(of_sheet (f:=140) (c:=0) (l:=1) (n:=700) f140c0s0),
    (of_sheet (f:=140) (c:=1) (l:=1) (n:=140) f140c1s0),
    (of_sheet (f:=140) (c:=2) (l:=1) (n:=140) f140c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit140 : check (fun j ↦ decide (¬ j ∣ 10080)) 141 3=true := by decide +kernel
theorem row140 : Covers 140 144 := skips (t:=144) chunk140 omit140

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk144 : Done 144 := ⟨(of_sheet (f:=144) (c:=0) (l:=1) (n:=720) f144c0s0),
    (of_sheet (f:=144) (c:=1) (l:=1) (n:=144) f144c1s0),
    (of_sheet (f:=144) (c:=2) (l:=1) (n:=144) f144c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit144 : check (fun j ↦ decide (¬ j ∣ 10080)) 145 15=true := by decide +kernel
theorem row144 : Covers 144 160 := skips (t:=160) chunk144 omit144

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk160 : Done 160 := ⟨(of_sheet (f:=160) (c:=0) (l:=1) (n:=800) f160c0s0),
    (of_sheet (f:=160) (c:=1) (l:=1) (n:=160) f160c1s0),
    (of_sheet (f:=160) (c:=2) (l:=1) (n:=160) f160c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit160 : check (fun j ↦ decide (¬ j ∣ 10080)) 161 7=true := by decide +kernel
theorem row160 : Covers 160 168 := skips (t:=168) chunk160 omit160

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk168 : Done 168 := ⟨(of_sheet (f:=168) (c:=0) (l:=1) (n:=840) f168c0s0),
    (of_sheet (f:=168) (c:=1) (l:=1) (n:=168) f168c1s0),
    (of_sheet (f:=168) (c:=2) (l:=1) (n:=168) f168c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit168 : check (fun j ↦ decide (¬ j ∣ 10080)) 169 11=true := by decide +kernel
theorem row168 : Covers 168 180 := skips (t:=180) chunk168 omit168

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk180 : Done 180 := ⟨(of_sheet (f:=180) (c:=0) (l:=1) (n:=900) f180c0s0),
    (of_sheet (f:=180) (c:=1) (l:=1) (n:=180) f180c1s0),
    (of_sheet (f:=180) (c:=2) (l:=1) (n:=180) f180c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit180 : check (fun j ↦ decide (¬ j ∣ 10080)) 181 29=true := by decide +kernel
theorem row180 : Covers 180 210 := skips (t:=210) chunk180 omit180

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk210 : Done 210 := ⟨(of_sheet (f:=210) (c:=0) (l:=1) (n:=1050) f210c0s0),
    (of_sheet (f:=210) (c:=1) (l:=1) (n:=210) f210c1s0),
    (of_sheet (f:=210) (c:=2) (l:=1) (n:=210) f210c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit210 : check (fun j ↦ decide (¬ j ∣ 10080)) 211 13=true := by decide +kernel
theorem row210 : Covers 210 224 := skips (t:=224) chunk210 omit210

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk224 : Done 224 := ⟨(of_sheet (f:=224) (c:=0) (l:=1) (n:=1120) f224c0s0),
    (of_sheet (f:=224) (c:=1) (l:=1) (n:=224) f224c1s0),
    (of_sheet (f:=224) (c:=2) (l:=1) (n:=224) f224c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit224 : check (fun j ↦ decide (¬ j ∣ 10080)) 225 15=true := by decide +kernel
theorem row224 : Covers 224 240 := skips (t:=240) chunk224 omit224

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk240 : Done 240 := ⟨(of_sheet (f:=240) (c:=0) (l:=1) (n:=1200) f240c0s0),
    (of_sheet (f:=240) (c:=1) (l:=1) (n:=240) f240c1s0),
    (of_sheet (f:=240) (c:=2) (l:=1) (n:=240) f240c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit240 : check (fun j ↦ decide (¬ j ∣ 10080)) 241 11=true := by decide +kernel
theorem row240 : Covers 240 252 := skips (t:=252) chunk240 omit240

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk252 : Done 252 := ⟨(blend (f:=252) (c:=0) (l:=1) (n:=1008) (t:=1009) (b:=252) (of_sheet (f:=252) (c:=0) (l:=1) (n:=1008) f252c0s0)
    (of_sheet (f:=252) (c:=0) (l:=1009) (n:=252) f252c0s1) (by decide)),
    (of_sheet (f:=252) (c:=1) (l:=1) (n:=252) f252c1s0),
    (of_sheet (f:=252) (c:=2) (l:=1) (n:=252) f252c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit252 : check (fun j ↦ decide (¬ j ∣ 10080)) 253 27=true := by decide +kernel
theorem row252 : Covers 252 280 := skips (t:=280) chunk252 omit252

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk280 : Done 280 := ⟨(blend (f:=280) (c:=0) (l:=1) (n:=892) (t:=893) (b:=508) (of_sheet (f:=280) (c:=0) (l:=1) (n:=892) f280c0s0)
    (of_sheet (f:=280) (c:=0) (l:=893) (n:=508) f280c0s1) (by decide)),
    (of_sheet (f:=280) (c:=1) (l:=1) (n:=280) f280c1s0),
    (of_sheet (f:=280) (c:=2) (l:=1) (n:=280) f280c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit280 : check (fun j ↦ decide (¬ j ∣ 10080)) 281 7=true := by decide +kernel
theorem row280 : Covers 280 288 := skips (t:=288) chunk280 omit280

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk288 : Done 288 := ⟨(of_sheet (f:=288) (c:=0) (l:=1) (n:=1440) f288c0s0),
    (of_sheet (f:=288) (c:=1) (l:=1) (n:=288) f288c1s0),
    (of_sheet (f:=288) (c:=2) (l:=1) (n:=288) f288c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit288 : check (fun j ↦ decide (¬ j ∣ 10080)) 289 26=true := by decide +kernel
theorem row288 : Covers 288 315 := skips (t:=315) chunk288 omit288

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk315 : Done 315 := ⟨(blend (f:=315) (c:=0) (l:=1) (n:=778) (t:=779) (b:=797) (of_sheet (f:=315) (c:=0) (l:=1) (n:=778) f315c0s0)
    (blend (f:=315) (c:=0) (l:=779) (n:=564) (t:=1343) (b:=233) (of_sheet (f:=315) (c:=0) (l:=779) (n:=564) f315c0s1)
    (of_sheet (f:=315) (c:=0) (l:=1343) (n:=233) f315c0s2) (by decide)) (by decide)),
    (of_sheet (f:=315) (c:=1) (l:=1) (n:=315) f315c1s0),
    (of_sheet (f:=315) (c:=2) (l:=1) (n:=315) f315c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit315 : check (fun j ↦ decide (¬ j ∣ 10080)) 316 20=true := by decide +kernel
theorem row315 : Covers 315 336 := skips (t:=336) chunk315 omit315

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk336 : Done 336 := ⟨(blend (f:=336) (c:=0) (l:=1) (n:=1206) (t:=1207) (b:=474) (of_sheet (f:=336) (c:=0) (l:=1) (n:=1206) f336c0s0)
    (of_sheet (f:=336) (c:=0) (l:=1207) (n:=474) f336c0s1) (by decide)),
    (of_sheet (f:=336) (c:=1) (l:=1) (n:=336) f336c1s0),
    (of_sheet (f:=336) (c:=2) (l:=1) (n:=336) f336c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit336 : check (fun j ↦ decide (¬ j ∣ 10080)) 337 23=true := by decide +kernel
theorem row336 : Covers 336 360 := skips (t:=360) chunk336 omit336

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk360 : Done 360 := ⟨(blend (f:=360) (c:=0) (l:=1) (n:=1300) (t:=1301) (b:=500) (of_sheet (f:=360) (c:=0) (l:=1) (n:=1300) f360c0s0)
    (of_sheet (f:=360) (c:=0) (l:=1301) (n:=500) f360c0s1) (by decide)),
    (of_sheet (f:=360) (c:=1) (l:=1) (n:=360) f360c1s0),
    (of_sheet (f:=360) (c:=2) (l:=1) (n:=360) f360c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit360 : check (fun j ↦ decide (¬ j ∣ 10080)) 361 59=true := by decide +kernel
theorem row360 : Covers 360 420 := skips (t:=420) chunk360 omit360

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk420 : Done 420 := ⟨(blend (f:=420) (c:=0) (l:=1) (n:=1326) (t:=1327) (b:=774) (of_sheet (f:=420) (c:=0) (l:=1) (n:=1326) f420c0s0)
    (of_sheet (f:=420) (c:=0) (l:=1327) (n:=774) f420c0s1) (by decide)),
    (of_sheet (f:=420) (c:=1) (l:=1) (n:=420) f420c1s0),
    (of_sheet (f:=420) (c:=2) (l:=1) (n:=420) f420c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit420 : check (fun j ↦ decide (¬ j ∣ 10080)) 421 59=true := by decide +kernel
theorem row420 : Covers 420 480 := skips (t:=480) chunk420 omit420

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk480 : Done 480 := ⟨(of_sheet (f:=480) (c:=0) (l:=1) (n:=2400) f480c0s0),
    (of_sheet (f:=480) (c:=1) (l:=1) (n:=480) f480c1s0),
    (of_sheet (f:=480) (c:=2) (l:=1) (n:=480) f480c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit480 : check (fun j ↦ decide (¬ j ∣ 10080)) 481 23=true := by decide +kernel
theorem row480 : Covers 480 504 := skips (t:=504) chunk480 omit480

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk504 : Done 504 := ⟨(blend (f:=504) (c:=0) (l:=1) (n:=1302) (t:=1303) (b:=1218) (of_sheet (f:=504) (c:=0) (l:=1) (n:=1302) f504c0s0)
    (of_sheet (f:=504) (c:=0) (l:=1303) (n:=1218) f504c0s1) (by decide)),
    (of_sheet (f:=504) (c:=1) (l:=1) (n:=504) f504c1s0),
    (of_sheet (f:=504) (c:=2) (l:=1) (n:=504) f504c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit504 : check (fun j ↦ decide (¬ j ∣ 10080)) 505 55=true := by decide +kernel
theorem row504 : Covers 504 560 := skips (t:=560) chunk504 omit504

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk560 : Done 560 := ⟨(blend (f:=560) (c:=0) (l:=1) (n:=1258) (t:=1259) (b:=1542) (of_sheet (f:=560) (c:=0) (l:=1) (n:=1258) f560c0s0)
    (blend (f:=560) (c:=0) (l:=1259) (n:=894) (t:=2153) (b:=648) (of_sheet (f:=560) (c:=0) (l:=1259) (n:=894) f560c0s1)
    (of_sheet (f:=560) (c:=0) (l:=2153) (n:=648) f560c0s2) (by decide)) (by decide)),
    (of_sheet (f:=560) (c:=1) (l:=1) (n:=560) f560c1s0),
    (of_sheet (f:=560) (c:=2) (l:=1) (n:=560) f560c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit560 : check (fun j ↦ decide (¬ j ∣ 10080)) 561 69=true := by decide +kernel
theorem row560 : Covers 560 630 := skips (t:=630) chunk560 omit560

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk630 : Done 630 := ⟨(blend (f:=630) (c:=0) (l:=1) (n:=1626) (t:=1627) (b:=1524) (of_sheet (f:=630) (c:=0) (l:=1) (n:=1626) f630c0s0)
    (of_sheet (f:=630) (c:=0) (l:=1627) (n:=1524) f630c0s1) (by decide)),
    (of_sheet (f:=630) (c:=1) (l:=1) (n:=630) f630c1s0),
    (of_sheet (f:=630) (c:=2) (l:=1) (n:=630) f630c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit630 : check (fun j ↦ decide (¬ j ∣ 10080)) 631 41=true := by decide +kernel
theorem row630 : Covers 630 672 := skips (t:=672) chunk630 omit630

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk672 : Done 672 := ⟨(blend (f:=672) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=960) (of_sheet (f:=672) (c:=0) (l:=1) (n:=2400) f672c0s0)
    (of_sheet (f:=672) (c:=0) (l:=2401) (n:=960) f672c0s1) (by decide)),
    (of_sheet (f:=672) (c:=1) (l:=1) (n:=672) f672c1s0),
    (of_sheet (f:=672) (c:=2) (l:=1) (n:=672) f672c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit672 : check (fun j ↦ decide (¬ j ∣ 10080)) 673 47=true := by decide +kernel
theorem row672 : Covers 672 720 := skips (t:=720) chunk672 omit672

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk720 : Done 720 := ⟨(blend (f:=720) (c:=0) (l:=1) (n:=1750) (t:=1751) (b:=1850) (of_sheet (f:=720) (c:=0) (l:=1) (n:=1750) f720c0s0)
    (blend (f:=720) (c:=0) (l:=1751) (n:=1218) (t:=2969) (b:=632) (of_sheet (f:=720) (c:=0) (l:=1751) (n:=1218) f720c0s1)
    (of_sheet (f:=720) (c:=0) (l:=2969) (n:=632) f720c0s2) (by decide)) (by decide)),
    (of_sheet (f:=720) (c:=1) (l:=1) (n:=720) f720c1s0),
    (of_sheet (f:=720) (c:=2) (l:=1) (n:=720) f720c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit720 : check (fun j ↦ decide (¬ j ∣ 10080)) 721 119=true := by decide +kernel
theorem row720 : Covers 720 840 := skips (t:=840) chunk720 omit720

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk840 : Done 840 := ⟨(blend (f:=840) (c:=0) (l:=1) (n:=1708) (t:=1709) (b:=2492) (of_sheet (f:=840) (c:=0) (l:=1) (n:=1708) f840c0s0)
    (blend (f:=840) (c:=0) (l:=1709) (n:=1254) (t:=2963) (b:=1238) (of_sheet (f:=840) (c:=0) (l:=1709) (n:=1254) f840c0s1)
    (of_sheet (f:=840) (c:=0) (l:=2963) (n:=1238) f840c0s2) (by decide)) (by decide)),
    (of_sheet (f:=840) (c:=1) (l:=1) (n:=840) f840c1s0),
    (of_sheet (f:=840) (c:=2) (l:=1) (n:=840) f840c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit840 : check (fun j ↦ decide (¬ j ∣ 10080)) 841 167=true := by decide +kernel
theorem row840 : Covers 840 1008 := skips (t:=1008) chunk840 omit840

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk1008 : Done 1008 := ⟨(blend (f:=1008) (c:=0) (l:=1) (n:=3036) (t:=3037) (b:=2004) (blend (f:=1008) (c:=0) (l:=1) (n:=1776) (t:=1777) (b:=1260) (of_sheet (f:=1008) (c:=0) (l:=1) (n:=1776) f1008c0s0)
    (of_sheet (f:=1008) (c:=0) (l:=1777) (n:=1260) f1008c0s1) (by decide))
    (blend (f:=1008) (c:=0) (l:=3037) (n:=1098) (t:=4135) (b:=906) (of_sheet (f:=1008) (c:=0) (l:=3037) (n:=1098) f1008c0s2)
    (of_sheet (f:=1008) (c:=0) (l:=4135) (n:=906) f1008c0s3) (by decide)) (by decide)),
    (of_sheet (f:=1008) (c:=1) (l:=1) (n:=1008) f1008c1s0),
    (of_sheet (f:=1008) (c:=2) (l:=1) (n:=1008) f1008c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit1008 : check (fun j ↦ decide (¬ j ∣ 10080)) 1009 111=true := by decide +kernel
theorem row1008 : Covers 1008 1120 := skips (t:=1120) chunk1008 omit1008

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk1120 : Done 1120 := ⟨(blend (f:=1120) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=3200) (of_sheet (f:=1120) (c:=0) (l:=1) (n:=2400) f1120c0s0)
    (blend (f:=1120) (c:=0) (l:=2401) (n:=2400) (t:=4801) (b:=800) (of_sheet (f:=1120) (c:=0) (l:=2401) (n:=2400) f1120c0s1)
    (of_sheet (f:=1120) (c:=0) (l:=4801) (n:=800) f1120c0s2) (by decide)) (by decide)),
    (of_sheet (f:=1120) (c:=1) (l:=1) (n:=1120) f1120c1s0),
    (of_sheet (f:=1120) (c:=2) (l:=1) (n:=1120) f1120c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit1120 : check (fun j ↦ decide (¬ j ∣ 10080)) 1121 139=true := by decide +kernel
theorem row1120 : Covers 1120 1260 := skips (t:=1260) chunk1120 omit1120

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk1260 : Done 1260 := ⟨(blend (f:=1260) (c:=0) (l:=1) (n:=3448) (t:=3449) (b:=2852) (blend (f:=1260) (c:=0) (l:=1) (n:=1990) (t:=1991) (b:=1458) (of_sheet (f:=1260) (c:=0) (l:=1) (n:=1990) f1260c0s0)
    (of_sheet (f:=1260) (c:=0) (l:=1991) (n:=1458) f1260c0s1) (by decide))
    (blend (f:=1260) (c:=0) (l:=3449) (n:=1292) (t:=4741) (b:=1560) (of_sheet (f:=1260) (c:=0) (l:=3449) (n:=1292) f1260c0s2)
    (of_sheet (f:=1260) (c:=0) (l:=4741) (n:=1560) f1260c0s3) (by decide)) (by decide)),
    (of_sheet (f:=1260) (c:=1) (l:=1) (n:=1260) f1260c1s0),
    (of_sheet (f:=1260) (c:=2) (l:=1) (n:=1260) f1260c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit1260 : check (fun j ↦ decide (¬ j ∣ 10080)) 1261 179=true := by decide +kernel
theorem row1260 : Covers 1260 1440 := skips (t:=1440) chunk1260 omit1260

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk1440 : Done 1440 := ⟨(blend (f:=1440) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=4800) (of_sheet (f:=1440) (c:=0) (l:=1) (n:=2400) f1440c0s0)
    (blend (f:=1440) (c:=0) (l:=2401) (n:=2400) (t:=4801) (b:=2400) (of_sheet (f:=1440) (c:=0) (l:=2401) (n:=2400) f1440c0s1)
    (of_sheet (f:=1440) (c:=0) (l:=4801) (n:=2400) f1440c0s2) (by decide)) (by decide)),
    (of_sheet (f:=1440) (c:=1) (l:=1) (n:=1440) f1440c1s0),
    (of_sheet (f:=1440) (c:=2) (l:=1) (n:=1440) f1440c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit1440 : check (fun j ↦ decide (¬ j ∣ 10080)) 1441 239=true := by decide +kernel
theorem row1440 : Covers 1440 1680 := skips (t:=1680) chunk1440 omit1440

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk1680 : Done 1680 := ⟨(blend (f:=1680) (c:=0) (l:=1) (n:=3998) (t:=3999) (b:=4402) (blend (f:=1680) (c:=0) (l:=1) (n:=2320) (t:=2321) (b:=1678) (of_sheet (f:=1680) (c:=0) (l:=1) (n:=2320) f1680c0s0)
    (of_sheet (f:=1680) (c:=0) (l:=2321) (n:=1678) f1680c0s1) (by decide))
    (blend (f:=1680) (c:=0) (l:=3999) (n:=1472) (t:=5471) (b:=2930) (of_sheet (f:=1680) (c:=0) (l:=3999) (n:=1472) f1680c0s2)
    (blend (f:=1680) (c:=0) (l:=5471) (n:=1346) (t:=6817) (b:=1584) (of_sheet (f:=1680) (c:=0) (l:=5471) (n:=1346) f1680c0s3)
    (of_sheet (f:=1680) (c:=0) (l:=6817) (n:=1584) f1680c0s4) (by decide)) (by decide)) (by decide)),
    (of_sheet (f:=1680) (c:=1) (l:=1) (n:=1680) f1680c1s0),
    (of_sheet (f:=1680) (c:=2) (l:=1) (n:=1680) f1680c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit1680 : check (fun j ↦ decide (¬ j ∣ 10080)) 1681 335=true := by decide +kernel
theorem row1680 : Covers 1680 2016 := skips (t:=2016) chunk1680 omit1680

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk2016 : Done 2016 := ⟨(blend (f:=2016) (c:=0) (l:=1) (n:=4800) (t:=4801) (b:=5280) (blend (f:=2016) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=2400) (of_sheet (f:=2016) (c:=0) (l:=1) (n:=2400) f2016c0s0)
    (of_sheet (f:=2016) (c:=0) (l:=2401) (n:=2400) f2016c0s1) (by decide))
    (blend (f:=2016) (c:=0) (l:=4801) (n:=2400) (t:=7201) (b:=2880) (of_sheet (f:=2016) (c:=0) (l:=4801) (n:=2400) f2016c0s2)
    (blend (f:=2016) (c:=0) (l:=7201) (n:=2400) (t:=9601) (b:=480) (of_sheet (f:=2016) (c:=0) (l:=7201) (n:=2400) f2016c0s3)
    (of_sheet (f:=2016) (c:=0) (l:=9601) (n:=480) f2016c0s4) (by decide)) (by decide)) (by decide)),
    (of_sheet (f:=2016) (c:=1) (l:=1) (n:=2016) f2016c1s0),
    (of_sheet (f:=2016) (c:=2) (l:=1) (n:=2016) f2016c2s0)⟩

set_option maxRecDepth 22000 in
theorem omit2016 : check (fun j ↦ decide (¬ j ∣ 10080)) 2017 503=true := by decide +kernel
theorem row2016 : Covers 2016 2520 := skips (t:=2520) chunk2016 omit2016

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk2520 : Done 2520 := ⟨(blend (f:=2520) (c:=0) (l:=1) (n:=7378) (t:=7379) (b:=5222) (blend (f:=2520) (c:=0) (l:=1) (n:=4252) (t:=4253) (b:=3126) (blend (f:=2520) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=1852) (of_sheet (f:=2520) (c:=0) (l:=1) (n:=2400) f2520c0s0)
    (of_sheet (f:=2520) (c:=0) (l:=2401) (n:=1852) f2520c0s1) (by decide))
    (blend (f:=2520) (c:=0) (l:=4253) (n:=1638) (t:=5891) (b:=1488) (of_sheet (f:=2520) (c:=0) (l:=4253) (n:=1638) f2520c0s2)
    (of_sheet (f:=2520) (c:=0) (l:=5891) (n:=1488) f2520c0s3) (by decide)) (by decide))
    (blend (f:=2520) (c:=0) (l:=7379) (n:=2724) (t:=10103) (b:=2498) (blend (f:=2520) (c:=0) (l:=7379) (n:=1400) (t:=8779) (b:=1324) (of_sheet (f:=2520) (c:=0) (l:=7379) (n:=1400) f2520c0s4)
    (of_sheet (f:=2520) (c:=0) (l:=8779) (n:=1324) f2520c0s5) (by decide))
    (blend (f:=2520) (c:=0) (l:=10103) (n:=2400) (t:=12503) (b:=98) (of_sheet (f:=2520) (c:=0) (l:=10103) (n:=2400) f2520c0s6)
    (of_sheet (f:=2520) (c:=0) (l:=12503) (n:=98) f2520c0s7) (by decide)) (by decide)) (by decide)),
    (blend (f:=2520) (c:=1) (l:=1) (n:=2400) (t:=2401) (b:=120) (of_sheet (f:=2520) (c:=1) (l:=1) (n:=2400) f2520c1s0)
    (of_sheet (f:=2520) (c:=1) (l:=2401) (n:=120) f2520c1s1) (by decide)),
    (blend (f:=2520) (c:=2) (l:=1) (n:=2400) (t:=2401) (b:=120) (of_sheet (f:=2520) (c:=2) (l:=1) (n:=2400) f2520c2s0)
    (of_sheet (f:=2520) (c:=2) (l:=2401) (n:=120) f2520c2s1) (by decide))⟩

set_option maxRecDepth 22000 in
theorem omit2520 : check (fun j ↦ decide (¬ j ∣ 10080)) 2521 839=true := by decide +kernel
theorem row2520 : Covers 2520 3360 := skips (t:=3360) chunk2520 omit2520

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk3360 : Done 3360 := ⟨(blend (f:=3360) (c:=0) (l:=1) (n:=7200) (t:=7201) (b:=9600) (blend (f:=3360) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=4800) (of_sheet (f:=3360) (c:=0) (l:=1) (n:=2400) f3360c0s0)
    (blend (f:=3360) (c:=0) (l:=2401) (n:=2400) (t:=4801) (b:=2400) (of_sheet (f:=3360) (c:=0) (l:=2401) (n:=2400) f3360c0s1)
    (of_sheet (f:=3360) (c:=0) (l:=4801) (n:=2400) f3360c0s2) (by decide)) (by decide))
    (blend (f:=3360) (c:=0) (l:=7201) (n:=4800) (t:=12001) (b:=4800) (blend (f:=3360) (c:=0) (l:=7201) (n:=2400) (t:=9601) (b:=2400) (of_sheet (f:=3360) (c:=0) (l:=7201) (n:=2400) f3360c0s3)
    (of_sheet (f:=3360) (c:=0) (l:=9601) (n:=2400) f3360c0s4) (by decide))
    (blend (f:=3360) (c:=0) (l:=12001) (n:=2400) (t:=14401) (b:=2400) (of_sheet (f:=3360) (c:=0) (l:=12001) (n:=2400) f3360c0s5)
    (of_sheet (f:=3360) (c:=0) (l:=14401) (n:=2400) f3360c0s6) (by decide)) (by decide)) (by decide)),
    (blend (f:=3360) (c:=1) (l:=1) (n:=2400) (t:=2401) (b:=960) (of_sheet (f:=3360) (c:=1) (l:=1) (n:=2400) f3360c1s0)
    (of_sheet (f:=3360) (c:=1) (l:=2401) (n:=960) f3360c1s1) (by decide)),
    (blend (f:=3360) (c:=2) (l:=1) (n:=2400) (t:=2401) (b:=960) (of_sheet (f:=3360) (c:=2) (l:=1) (n:=2400) f3360c2s0)
    (of_sheet (f:=3360) (c:=2) (l:=2401) (n:=960) f3360c2s1) (by decide))⟩

set_option maxRecDepth 22000 in
theorem omit3360 : check (fun j ↦ decide (¬ j ∣ 10080)) 3361 1679=true := by decide +kernel
theorem row3360 : Covers 3360 5040 := skips (t:=5040) chunk3360 omit3360

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk5040 : Done 5040 := ⟨(blend (f:=5040) (c:=0) (l:=1) (n:=14172) (t:=14173) (b:=11028) (blend (f:=5040) (c:=0) (l:=1) (n:=6972) (t:=6973) (b:=7200) (blend (f:=5040) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=4572) (of_sheet (f:=5040) (c:=0) (l:=1) (n:=2400) f5040c0s0)
    (blend (f:=5040) (c:=0) (l:=2401) (n:=2400) (t:=4801) (b:=2172) (of_sheet (f:=5040) (c:=0) (l:=2401) (n:=2400) f5040c0s1)
    (of_sheet (f:=5040) (c:=0) (l:=4801) (n:=2172) f5040c0s2) (by decide)) (by decide))
    (blend (f:=5040) (c:=0) (l:=6973) (n:=3810) (t:=10783) (b:=3390) (blend (f:=5040) (c:=0) (l:=6973) (n:=1978) (t:=8951) (b:=1832) (of_sheet (f:=5040) (c:=0) (l:=6973) (n:=1978) f5040c0s3)
    (of_sheet (f:=5040) (c:=0) (l:=8951) (n:=1832) f5040c0s4) (by decide))
    (blend (f:=5040) (c:=0) (l:=10783) (n:=1738) (t:=12521) (b:=1652) (of_sheet (f:=5040) (c:=0) (l:=10783) (n:=1738) f5040c0s5)
    (of_sheet (f:=5040) (c:=0) (l:=12521) (n:=1652) f5040c0s6) (by decide)) (by decide)) (by decide))
    (blend (f:=5040) (c:=0) (l:=14173) (n:=4600) (t:=18773) (b:=6428) (blend (f:=5040) (c:=0) (l:=14173) (n:=1590) (t:=15763) (b:=3010) (of_sheet (f:=5040) (c:=0) (l:=14173) (n:=1590) f5040c0s7)
    (blend (f:=5040) (c:=0) (l:=15763) (n:=1528) (t:=17291) (b:=1482) (of_sheet (f:=5040) (c:=0) (l:=15763) (n:=1528) f5040c0s8)
    (of_sheet (f:=5040) (c:=0) (l:=17291) (n:=1482) f5040c0s9) (by decide)) (by decide))
    (blend (f:=5040) (c:=0) (l:=18773) (n:=2840) (t:=21613) (b:=3588) (blend (f:=5040) (c:=0) (l:=18773) (n:=1440) (t:=20213) (b:=1400) (of_sheet (f:=5040) (c:=0) (l:=18773) (n:=1440) f5040c0s10)
    (of_sheet (f:=5040) (c:=0) (l:=20213) (n:=1400) f5040c0s11) (by decide))
    (blend (f:=5040) (c:=0) (l:=21613) (n:=2400) (t:=24013) (b:=1188) (of_sheet (f:=5040) (c:=0) (l:=21613) (n:=2400) f5040c0s12)
    (of_sheet (f:=5040) (c:=0) (l:=24013) (n:=1188) f5040c0s13) (by decide)) (by decide)) (by decide)) (by decide)),
    (blend (f:=5040) (c:=1) (l:=1) (n:=2400) (t:=2401) (b:=2640) (of_sheet (f:=5040) (c:=1) (l:=1) (n:=2400) f5040c1s0)
    (blend (f:=5040) (c:=1) (l:=2401) (n:=2400) (t:=4801) (b:=240) (of_sheet (f:=5040) (c:=1) (l:=2401) (n:=2400) f5040c1s1)
    (of_sheet (f:=5040) (c:=1) (l:=4801) (n:=240) f5040c1s2) (by decide)) (by decide)),
    (blend (f:=5040) (c:=2) (l:=1) (n:=2400) (t:=2401) (b:=2640) (of_sheet (f:=5040) (c:=2) (l:=1) (n:=2400) f5040c2s0)
    (blend (f:=5040) (c:=2) (l:=2401) (n:=2400) (t:=4801) (b:=240) (of_sheet (f:=5040) (c:=2) (l:=2401) (n:=2400) f5040c2s1)
    (of_sheet (f:=5040) (c:=2) (l:=4801) (n:=240) f5040c2s2) (by decide)) (by decide))⟩

set_option maxRecDepth 22000 in
theorem omit5040 : check (fun j ↦ decide (¬ j ∣ 10080)) 5041 5039=true := by decide +kernel
theorem row5040 : Covers 5040 10080 := skips (t:=10080) chunk5040 omit5040

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 22000 in
theorem chunk10080 : Done 10080 := ⟨(blend (f:=10080) (c:=0) (l:=1) (n:=24000) (t:=24001) (b:=26400) (blend (f:=10080) (c:=0) (l:=1) (n:=12000) (t:=12001) (b:=12000) (blend (f:=10080) (c:=0) (l:=1) (n:=4800) (t:=4801) (b:=7200) (blend (f:=10080) (c:=0) (l:=1) (n:=2400) (t:=2401) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=1) (n:=2400) f10080c0s0)
    (of_sheet (f:=10080) (c:=0) (l:=2401) (n:=2400) f10080c0s1) (by decide))
    (blend (f:=10080) (c:=0) (l:=4801) (n:=2400) (t:=7201) (b:=4800) (of_sheet (f:=10080) (c:=0) (l:=4801) (n:=2400) f10080c0s2)
    (blend (f:=10080) (c:=0) (l:=7201) (n:=2400) (t:=9601) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=7201) (n:=2400) f10080c0s3)
    (of_sheet (f:=10080) (c:=0) (l:=9601) (n:=2400) f10080c0s4) (by decide)) (by decide)) (by decide))
    (blend (f:=10080) (c:=0) (l:=12001) (n:=4800) (t:=16801) (b:=7200) (blend (f:=10080) (c:=0) (l:=12001) (n:=2400) (t:=14401) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=12001) (n:=2400) f10080c0s5)
    (of_sheet (f:=10080) (c:=0) (l:=14401) (n:=2400) f10080c0s6) (by decide))
    (blend (f:=10080) (c:=0) (l:=16801) (n:=2400) (t:=19201) (b:=4800) (of_sheet (f:=10080) (c:=0) (l:=16801) (n:=2400) f10080c0s7)
    (blend (f:=10080) (c:=0) (l:=19201) (n:=2400) (t:=21601) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=19201) (n:=2400) f10080c0s8)
    (of_sheet (f:=10080) (c:=0) (l:=21601) (n:=2400) f10080c0s9) (by decide)) (by decide)) (by decide)) (by decide))
    (blend (f:=10080) (c:=0) (l:=24001) (n:=12000) (t:=36001) (b:=14400) (blend (f:=10080) (c:=0) (l:=24001) (n:=4800) (t:=28801) (b:=7200) (blend (f:=10080) (c:=0) (l:=24001) (n:=2400) (t:=26401) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=24001) (n:=2400) f10080c0s10)
    (of_sheet (f:=10080) (c:=0) (l:=26401) (n:=2400) f10080c0s11) (by decide))
    (blend (f:=10080) (c:=0) (l:=28801) (n:=2400) (t:=31201) (b:=4800) (of_sheet (f:=10080) (c:=0) (l:=28801) (n:=2400) f10080c0s12)
    (blend (f:=10080) (c:=0) (l:=31201) (n:=2400) (t:=33601) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=31201) (n:=2400) f10080c0s13)
    (of_sheet (f:=10080) (c:=0) (l:=33601) (n:=2400) f10080c0s14) (by decide)) (by decide)) (by decide))
    (blend (f:=10080) (c:=0) (l:=36001) (n:=7200) (t:=43201) (b:=7200) (blend (f:=10080) (c:=0) (l:=36001) (n:=2400) (t:=38401) (b:=4800) (of_sheet (f:=10080) (c:=0) (l:=36001) (n:=2400) f10080c0s15)
    (blend (f:=10080) (c:=0) (l:=38401) (n:=2400) (t:=40801) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=38401) (n:=2400) f10080c0s16)
    (of_sheet (f:=10080) (c:=0) (l:=40801) (n:=2400) f10080c0s17) (by decide)) (by decide))
    (blend (f:=10080) (c:=0) (l:=43201) (n:=2400) (t:=45601) (b:=4800) (of_sheet (f:=10080) (c:=0) (l:=43201) (n:=2400) f10080c0s18)
    (blend (f:=10080) (c:=0) (l:=45601) (n:=2400) (t:=48001) (b:=2400) (of_sheet (f:=10080) (c:=0) (l:=45601) (n:=2400) f10080c0s19)
    (of_sheet (f:=10080) (c:=0) (l:=48001) (n:=2400) f10080c0s20) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)),
    (blend (f:=10080) (c:=1) (l:=1) (n:=4800) (t:=4801) (b:=5280) (blend (f:=10080) (c:=1) (l:=1) (n:=2400) (t:=2401) (b:=2400) (of_sheet (f:=10080) (c:=1) (l:=1) (n:=2400) f10080c1s0)
    (of_sheet (f:=10080) (c:=1) (l:=2401) (n:=2400) f10080c1s1) (by decide))
    (blend (f:=10080) (c:=1) (l:=4801) (n:=2400) (t:=7201) (b:=2880) (of_sheet (f:=10080) (c:=1) (l:=4801) (n:=2400) f10080c1s2)
    (blend (f:=10080) (c:=1) (l:=7201) (n:=2400) (t:=9601) (b:=480) (of_sheet (f:=10080) (c:=1) (l:=7201) (n:=2400) f10080c1s3)
    (of_sheet (f:=10080) (c:=1) (l:=9601) (n:=480) f10080c1s4) (by decide)) (by decide)) (by decide)),
    (blend (f:=10080) (c:=2) (l:=1) (n:=4800) (t:=4801) (b:=5280) (blend (f:=10080) (c:=2) (l:=1) (n:=2400) (t:=2401) (b:=2400) (of_sheet (f:=10080) (c:=2) (l:=1) (n:=2400) f10080c2s0)
    (of_sheet (f:=10080) (c:=2) (l:=2401) (n:=2400) f10080c2s1) (by decide))
    (blend (f:=10080) (c:=2) (l:=4801) (n:=2400) (t:=7201) (b:=2880) (of_sheet (f:=10080) (c:=2) (l:=4801) (n:=2400) f10080c2s2)
    (blend (f:=10080) (c:=2) (l:=7201) (n:=2400) (t:=9601) (b:=480) (of_sheet (f:=10080) (c:=2) (l:=7201) (n:=2400) f10080c2s3)
    (of_sheet (f:=10080) (c:=2) (l:=9601) (n:=480) f10080c2s4) (by decide)) (by decide)) (by decide))⟩

set_option maxRecDepth 22000 in
theorem omit10080 : check (fun j ↦ decide (¬ j ∣ 10080)) 10081 0=true := by decide +kernel
theorem row10080 : Covers 10080 10081 := skips (t:=10081) chunk10080 omit10080

theorem all : Covers 1 10081 :=
  (union (union (union (union (union (union row1
    row2)
    (union row3
    row4))
    (union (union row5
    row6)
    (union row7
    (union row8
    row9))))
    (union (union (union row10
    row12)
    (union row14
    row15))
    (union (union row16
    row18)
    (union row20
    (union row21
    row24)))))
    (union (union (union (union row28
    row30)
    (union row32
    row35))
    (union (union row36
    row40)
    (union row42
    (union row45
    row48))))
    (union (union (union row56
    row60)
    (union row63
    row70))
    (union (union row72
    row80)
    (union row84
    (union row90
    row96))))))
    (union (union (union (union (union row105
    row112)
    (union row120
    row126))
    (union (union row140
    row144)
    (union row160
    (union row168
    row180))))
    (union (union (union row210
    row224)
    (union row240
    row252))
    (union (union row280
    row288)
    (union row315
    (union row336
    row360)))))
    (union (union (union (union row420
    row480)
    (union row504
    row560))
    (union (union row630
    row672)
    (union row720
    (union row840
    row1008))))
    (union (union (union row1120
    row1260)
    (union row1440
    row1680))
    (union (union row2016
    row2520)
    (union row3360
    (union row5040
    row10080)))))))

end A366724.Fresh
#print axioms A366724.Fresh.all

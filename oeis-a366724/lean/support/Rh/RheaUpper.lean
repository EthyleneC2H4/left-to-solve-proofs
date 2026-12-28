import RheaAt111
import RheaAt112
import RheaAt113
import RheaAt114
import RheaAt115
import RheaAt116
import RheaAt117
import RheaAt118
import RheaAt119
import RheaAt120
import RheaAt121
import RheaAt122
import RheaAt123
import RheaAt124
import RheaAt125
import RheaAt126
import RheaAt127
import RheaAt128
import RheaAt129
import RheaAt130
import RheaAt131
import RheaAt132
import RheaAt133
import RheaAt134
import RheaAt135
import RheaAt136
import RheaAt137
import RheaAt138
import RheaAt139
import RheaAt140
import RheaAt141
import RheaAt142
import RheaAt143
import RheaAt144
import RheaAt145
import RheaAt146
import RheaAt147
import RheaAt148
import RheaAt149
import RheaAt150
import RheaAt151
import RheaAt152
import RheaAt153
import RheaAt154
import RheaAt155
import RheaAt156
import RheaAt157
import RheaAt158
import RheaAt159
import RheaAt160
import RheaAt161
import RheaAt162
import RheaAt163
import RheaAt164
import RheaAt165
import RheaAt166
import RheaAt167
import RheaAt168
import RheaAt169
import RheaAt170
import RheaAt171
import RheaAt172
import RheaAt173
import RheaAt174
import RheaAt175
import RheaAt176
import RheaAt177
import RheaAt178
import RheaTail
namespace A366724.Rhea

def Upper (n : ℕ) := ∀ v : ℕ, n ≤ v → v < 179 → Linn.Approved v ∨ Done v
theorem Upper_step {n : ℕ} (a : Linn.Approved n ∨ Done n) (b : Upper (n+1)) : Upper n := by
  intro v l u
  rcases eq_or_lt_of_le l with e|e
  · rwa [← e]
  exact b v e u

theorem Upper_end : Upper 179 := by intro v t u;omega

set_option maxRecDepth 12000 in
set_option maxHeartbeats 4000000 in
theorem Upper_full : Upper 111 :=
  Upper_step (n:=111) (Or.inr done111) <|
  Upper_step (n:=112) (Or.inr done112) <|
  Upper_step (n:=113) (Or.inr done113) <|
  Upper_step (n:=114) (Or.inr done114) <|
  Upper_step (n:=115) (Or.inr done115) <|
  Upper_step (n:=116) (Or.inr done116) <|
  Upper_step (n:=117) (Or.inr done117) <|
  Upper_step (n:=118) (Or.inr done118) <|
  Upper_step (n:=119) (Or.inr done119) <|
  Upper_step (n:=120) (Or.inr done120) <|
  Upper_step (n:=121) (Or.inr done121) <|
  Upper_step (n:=122) (Or.inr done122) <|
  Upper_step (n:=123) (Or.inr done123) <|
  Upper_step (n:=124) (Or.inr done124) <|
  Upper_step (n:=125) (Or.inr done125) <|
  Upper_step (n:=126) (Or.inr done126) <|
  Upper_step (n:=127) (Or.inr done127) <|
  Upper_step (n:=128) (Or.inr done128) <|
  Upper_step (n:=129) (Or.inr done129) <|
  Upper_step (n:=130) (Or.inr done130) <|
  Upper_step (n:=131) (Or.inr done131) <|
  Upper_step (n:=132) (Or.inr done132) <|
  Upper_step (n:=133) (Or.inr done133) <|
  Upper_step (n:=134) (Or.inr done134) <|
  Upper_step (n:=135) (Or.inr done135) <|
  Upper_step (n:=136) (Or.inr done136) <|
  Upper_step (n:=137) (Or.inr done137) <|
  Upper_step (n:=138) (Or.inr done138) <|
  Upper_step (n:=139) (Or.inr done139) <|
  Upper_step (n:=140) (Or.inr done140) <|
  Upper_step (n:=141) (Or.inr done141) <|
  Upper_step (n:=142) (Or.inr done142) <|
  Upper_step (n:=143) (Or.inr done143) <|
  Upper_step (n:=144) (Or.inr done144) <|
  Upper_step (n:=145) (Or.inr done145) <|
  Upper_step (n:=146) (Or.inr done146) <|
  Upper_step (n:=147) (Or.inr done147) <|
  Upper_step (n:=148) (Or.inr done148) <|
  Upper_step (n:=149) (Or.inr done149) <|
  Upper_step (n:=150) (Or.inr done150) <|
  Upper_step (n:=151) (Or.inr done151) <|
  Upper_step (n:=152) (Or.inr done152) <|
  Upper_step (n:=153) (Or.inr done153) <|
  Upper_step (n:=154) (Or.inr done154) <|
  Upper_step (n:=155) (Or.inr done155) <|
  Upper_step (n:=156) (Or.inr done156) <|
  Upper_step (n:=157) (Or.inr done157) <|
  Upper_step (n:=158) (Or.inr done158) <|
  Upper_step (n:=159) (Or.inr done159) <|
  Upper_step (n:=160) (Or.inr done160) <|
  Upper_step (n:=161) (Or.inr done161) <|
  Upper_step (n:=162) (Or.inr done162) <|
  Upper_step (n:=163) (Or.inr done163) <|
  Upper_step (n:=164) (Or.inr done164) <|
  Upper_step (n:=165) (Or.inr done165) <|
  Upper_step (n:=166) (Or.inr done166) <|
  Upper_step (n:=167) (Or.inr done167) <|
  Upper_step (n:=168) (Or.inr done168) <|
  Upper_step (n:=169) (Or.inr done169) <|
  Upper_step (n:=170) (Or.inr done170) <|
  Upper_step (n:=171) (Or.inr done171) <|
  Upper_step (n:=172) (Or.inr done172) <|
  Upper_step (n:=173) (Or.inr done173) <|
  Upper_step (n:=174) (Or.inr done174) <|
  Upper_step (n:=175) (Or.inr done175) <|
  Upper_step (n:=176) (Or.inr done176) <|
  Upper_step (n:=177) (Or.inr done177) <|
  Upper_step (n:=178) (Or.inr done178) <|
  Upper_end
end A366724.Rhea
#print axioms A366724.Rhea.Upper_full

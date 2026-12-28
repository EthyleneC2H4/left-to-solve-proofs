import ValePage192p6
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p6i0 : (stored192p6.take 14).all (genuine 192 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p6i1 : ((stored192p6.drop 14).take 3).all (genuine 192 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p6i2 : ((stored192p6.drop 17).take 2).all (genuine 192 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p6i3 : ((stored192p6.drop 19).take 2).all (genuine 192 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p6i4 : ((stored192p6.drop 21).take 1).all (genuine 192 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p6i5 : (stored192p6.drop 22).all (genuine 192 6)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested192p6 : Valid 192 6 stored192p6 :=
  convert (combine (n:=14) portion192p6i0 (combine (n:=3) portion192p6i1 (combine (n:=2) portion192p6i2 (combine (n:=2) portion192p6i3 (combine (n:=1) portion192p6i4 portion192p6i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested192p6

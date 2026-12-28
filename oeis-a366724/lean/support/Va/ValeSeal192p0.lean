import ValePage192p0
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p0i0 : (stored192p0.take 14).all (genuine 192 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p0i1 : ((stored192p0.drop 14).take 3).all (genuine 192 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p0i2 : ((stored192p0.drop 17).take 2).all (genuine 192 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p0i3 : ((stored192p0.drop 19).take 2).all (genuine 192 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p0i4 : ((stored192p0.drop 21).take 1).all (genuine 192 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192p0i5 : (stored192p0.drop 22).all (genuine 192 0)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested192p0 : Valid 192 0 stored192p0 :=
  convert (combine (n:=14) portion192p0i0 (combine (n:=3) portion192p0i1 (combine (n:=2) portion192p0i2 (combine (n:=2) portion192p0i3 (combine (n:=1) portion192p0i4 portion192p0i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested192p0

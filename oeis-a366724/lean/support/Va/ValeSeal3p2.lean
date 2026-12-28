import ValePage3p2
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p2i0 : (stored3p2.take 14).all (genuine 3 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p2i1 : ((stored3p2.drop 14).take 3).all (genuine 3 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p2i2 : ((stored3p2.drop 17).take 2).all (genuine 3 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p2i3 : ((stored3p2.drop 19).take 2).all (genuine 3 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p2i4 : ((stored3p2.drop 21).take 1).all (genuine 3 2)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p2i5 : (stored3p2.drop 22).all (genuine 3 2)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p2 : Valid 3 2 stored3p2 :=
  convert (combine (n:=14) portion3p2i0 (combine (n:=3) portion3p2i1 (combine (n:=2) portion3p2i2 (combine (n:=2) portion3p2i3 (combine (n:=1) portion3p2i4 portion3p2i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3p2

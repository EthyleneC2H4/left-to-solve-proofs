import ValePage3p20
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p20i0 : (stored3p20.take 14).all (genuine 3 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p20i1 : ((stored3p20.drop 14).take 3).all (genuine 3 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p20i2 : ((stored3p20.drop 17).take 2).all (genuine 3 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p20i3 : ((stored3p20.drop 19).take 2).all (genuine 3 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p20i4 : ((stored3p20.drop 21).take 1).all (genuine 3 20)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p20i5 : (stored3p20.drop 22).all (genuine 3 20)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p20 : Valid 3 20 stored3p20 :=
  convert (combine (n:=14) portion3p20i0 (combine (n:=3) portion3p20i1 (combine (n:=2) portion3p20i2 (combine (n:=2) portion3p20i3 (combine (n:=1) portion3p20i4 portion3p20i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3p20

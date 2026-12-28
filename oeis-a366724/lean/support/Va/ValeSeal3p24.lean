import ValePage3p24
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p24i0 : (stored3p24.take 14).all (genuine 3 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p24i1 : ((stored3p24.drop 14).take 3).all (genuine 3 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p24i2 : ((stored3p24.drop 17).take 2).all (genuine 3 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p24i3 : ((stored3p24.drop 19).take 2).all (genuine 3 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p24i4 : ((stored3p24.drop 21).take 1).all (genuine 3 24)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p24i5 : (stored3p24.drop 22).all (genuine 3 24)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p24 : Valid 3 24 stored3p24 :=
  convert (combine (n:=14) portion3p24i0 (combine (n:=3) portion3p24i1 (combine (n:=2) portion3p24i2 (combine (n:=2) portion3p24i3 (combine (n:=1) portion3p24i4 portion3p24i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3p24

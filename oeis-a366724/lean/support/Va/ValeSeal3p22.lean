import ValePage3p22
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p22i0 : (stored3p22.take 14).all (genuine 3 22)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p22i1 : ((stored3p22.drop 14).take 3).all (genuine 3 22)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p22i2 : ((stored3p22.drop 17).take 2).all (genuine 3 22)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p22i3 : ((stored3p22.drop 19).take 2).all (genuine 3 22)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p22i4 : ((stored3p22.drop 21).take 1).all (genuine 3 22)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p22i5 : (stored3p22.drop 22).all (genuine 3 22)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p22 : Valid 3 22 stored3p22 :=
  convert (combine (n:=14) portion3p22i0 (combine (n:=3) portion3p22i1 (combine (n:=2) portion3p22i2 (combine (n:=2) portion3p22i3 (combine (n:=1) portion3p22i4 portion3p22i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3p22

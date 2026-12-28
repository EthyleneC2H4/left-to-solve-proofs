import ValePage3p27
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p27i0 : (stored3p27.take 14).all (genuine 3 27)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p27i1 : ((stored3p27.drop 14).take 3).all (genuine 3 27)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p27i2 : ((stored3p27.drop 17).take 2).all (genuine 3 27)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p27i3 : ((stored3p27.drop 19).take 2).all (genuine 3 27)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p27i4 : ((stored3p27.drop 21).take 1).all (genuine 3 27)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3p27i5 : (stored3p27.drop 22).all (genuine 3 27)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3p27 : Valid 3 27 stored3p27 :=
  convert (combine (n:=14) portion3p27i0 (combine (n:=3) portion3p27i1 (combine (n:=2) portion3p27i2 (combine (n:=2) portion3p27i3 (combine (n:=1) portion3p27i4 portion3p27i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3p27

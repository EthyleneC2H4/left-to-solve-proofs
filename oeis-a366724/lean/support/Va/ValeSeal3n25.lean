import ValePage3n25
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n25i0 : (stored3n25.take 14).all (genuine 3 (-25))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n25i1 : ((stored3n25.drop 14).take 3).all (genuine 3 (-25))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n25i2 : ((stored3n25.drop 17).take 2).all (genuine 3 (-25))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n25i3 : ((stored3n25.drop 19).take 2).all (genuine 3 (-25))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n25i4 : ((stored3n25.drop 21).take 1).all (genuine 3 (-25))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n25i5 : (stored3n25.drop 22).all (genuine 3 (-25))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n25 : Valid 3 (-25) stored3n25 :=
  convert (combine (n:=14) portion3n25i0 (combine (n:=3) portion3n25i1 (combine (n:=2) portion3n25i2 (combine (n:=2) portion3n25i3 (combine (n:=1) portion3n25i4 portion3n25i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3n25

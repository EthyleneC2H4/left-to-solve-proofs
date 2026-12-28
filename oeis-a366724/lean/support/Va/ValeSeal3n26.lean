import ValePage3n26
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n26i0 : (stored3n26.take 14).all (genuine 3 (-26))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n26i1 : ((stored3n26.drop 14).take 3).all (genuine 3 (-26))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n26i2 : ((stored3n26.drop 17).take 2).all (genuine 3 (-26))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n26i3 : ((stored3n26.drop 19).take 2).all (genuine 3 (-26))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n26i4 : ((stored3n26.drop 21).take 1).all (genuine 3 (-26))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n26i5 : (stored3n26.drop 22).all (genuine 3 (-26))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n26 : Valid 3 (-26) stored3n26 :=
  convert (combine (n:=14) portion3n26i0 (combine (n:=3) portion3n26i1 (combine (n:=2) portion3n26i2 (combine (n:=2) portion3n26i3 (combine (n:=1) portion3n26i4 portion3n26i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested3n26

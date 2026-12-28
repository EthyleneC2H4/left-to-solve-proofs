import ValePage768n4
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768n4i0 : (stored768n4.take 14).all (genuine 768 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768n4i1 : ((stored768n4.drop 14).take 3).all (genuine 768 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768n4i2 : ((stored768n4.drop 17).take 2).all (genuine 768 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768n4i3 : ((stored768n4.drop 19).take 2).all (genuine 768 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768n4i4 : ((stored768n4.drop 21).take 1).all (genuine 768 (-4))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768n4i5 : (stored768n4.drop 22).all (genuine 768 (-4))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested768n4 : Valid 768 (-4) stored768n4 :=
  convert (combine (n:=14) portion768n4i0 (combine (n:=3) portion768n4i1 (combine (n:=2) portion768n4i2 (combine (n:=2) portion768n4i3 (combine (n:=1) portion768n4i4 portion768n4i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested768n4

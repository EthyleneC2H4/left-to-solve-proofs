import ValePage192n1
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192n1i0 : (stored192n1.take 14).all (genuine 192 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192n1i1 : ((stored192n1.drop 14).take 3).all (genuine 192 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192n1i2 : ((stored192n1.drop 17).take 2).all (genuine 192 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192n1i3 : ((stored192n1.drop 19).take 2).all (genuine 192 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192n1i4 : ((stored192n1.drop 21).take 1).all (genuine 192 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion192n1i5 : (stored192n1.drop 22).all (genuine 192 (-1))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested192n1 : Valid 192 (-1) stored192n1 :=
  convert (combine (n:=14) portion192n1i0 (combine (n:=3) portion192n1i1 (combine (n:=2) portion192n1i2 (combine (n:=2) portion192n1i3 (combine (n:=1) portion192n1i4 portion192n1i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested192n1

import ValePage1n28
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n28i0 : (stored1n28.take 14).all (genuine 1 (-28))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n28i1 : ((stored1n28.drop 14).take 3).all (genuine 1 (-28))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n28i2 : ((stored1n28.drop 17).take 2).all (genuine 1 (-28))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n28i3 : ((stored1n28.drop 19).take 2).all (genuine 1 (-28))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n28i4 : ((stored1n28.drop 21).take 1).all (genuine 1 (-28))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n28i5 : (stored1n28.drop 22).all (genuine 1 (-28))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n28 : Valid 1 (-28) stored1n28 :=
  convert (combine (n:=14) portion1n28i0 (combine (n:=3) portion1n28i1 (combine (n:=2) portion1n28i2 (combine (n:=2) portion1n28i3 (combine (n:=1) portion1n28i4 portion1n28i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1n28

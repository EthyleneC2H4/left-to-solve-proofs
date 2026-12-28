import ValePage1n23
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n23i0 : (stored1n23.take 14).all (genuine 1 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n23i1 : ((stored1n23.drop 14).take 3).all (genuine 1 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n23i2 : ((stored1n23.drop 17).take 2).all (genuine 1 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n23i3 : ((stored1n23.drop 19).take 2).all (genuine 1 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n23i4 : ((stored1n23.drop 21).take 1).all (genuine 1 (-23))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n23i5 : (stored1n23.drop 22).all (genuine 1 (-23))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n23 : Valid 1 (-23) stored1n23 :=
  convert (combine (n:=14) portion1n23i0 (combine (n:=3) portion1n23i1 (combine (n:=2) portion1n23i2 (combine (n:=2) portion1n23i3 (combine (n:=1) portion1n23i4 portion1n23i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1n23

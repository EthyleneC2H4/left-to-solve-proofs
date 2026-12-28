import ValePage1n14
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n14i0 : (stored1n14.take 14).all (genuine 1 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n14i1 : ((stored1n14.drop 14).take 3).all (genuine 1 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n14i2 : ((stored1n14.drop 17).take 2).all (genuine 1 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n14i3 : ((stored1n14.drop 19).take 2).all (genuine 1 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n14i4 : ((stored1n14.drop 21).take 1).all (genuine 1 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n14i5 : (stored1n14.drop 22).all (genuine 1 (-14))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n14 : Valid 1 (-14) stored1n14 :=
  convert (combine (n:=14) portion1n14i0 (combine (n:=3) portion1n14i1 (combine (n:=2) portion1n14i2 (combine (n:=2) portion1n14i3 (combine (n:=1) portion1n14i4 portion1n14i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1n14

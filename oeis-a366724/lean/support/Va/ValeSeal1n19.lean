import ValePage1n19
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n19i0 : (stored1n19.take 14).all (genuine 1 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n19i1 : ((stored1n19.drop 14).take 3).all (genuine 1 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n19i2 : ((stored1n19.drop 17).take 2).all (genuine 1 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n19i3 : ((stored1n19.drop 19).take 2).all (genuine 1 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n19i4 : ((stored1n19.drop 21).take 1).all (genuine 1 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n19i5 : (stored1n19.drop 22).all (genuine 1 (-19))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n19 : Valid 1 (-19) stored1n19 :=
  convert (combine (n:=14) portion1n19i0 (combine (n:=3) portion1n19i1 (combine (n:=2) portion1n19i2 (combine (n:=2) portion1n19i3 (combine (n:=1) portion1n19i4 portion1n19i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1n19

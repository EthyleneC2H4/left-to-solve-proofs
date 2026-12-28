import ValePage4n19
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n19i0 : (stored4n19.take 14).all (genuine 4 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n19i1 : ((stored4n19.drop 14).take 3).all (genuine 4 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n19i2 : ((stored4n19.drop 17).take 2).all (genuine 4 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n19i3 : ((stored4n19.drop 19).take 2).all (genuine 4 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n19i4 : ((stored4n19.drop 21).take 1).all (genuine 4 (-19))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n19i5 : (stored4n19.drop 22).all (genuine 4 (-19))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4n19 : Valid 4 (-19) stored4n19 :=
  convert (combine (n:=14) portion4n19i0 (combine (n:=3) portion4n19i1 (combine (n:=2) portion4n19i2 (combine (n:=2) portion4n19i3 (combine (n:=1) portion4n19i4 portion4n19i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested4n19

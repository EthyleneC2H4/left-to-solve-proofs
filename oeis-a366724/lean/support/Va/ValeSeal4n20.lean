import ValePage4n20
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n20i0 : (stored4n20.take 14).all (genuine 4 (-20))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n20i1 : ((stored4n20.drop 14).take 3).all (genuine 4 (-20))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n20i2 : ((stored4n20.drop 17).take 2).all (genuine 4 (-20))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n20i3 : ((stored4n20.drop 19).take 2).all (genuine 4 (-20))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n20i4 : ((stored4n20.drop 21).take 1).all (genuine 4 (-20))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n20i5 : (stored4n20.drop 22).all (genuine 4 (-20))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4n20 : Valid 4 (-20) stored4n20 :=
  convert (combine (n:=14) portion4n20i0 (combine (n:=3) portion4n20i1 (combine (n:=2) portion4n20i2 (combine (n:=2) portion4n20i3 (combine (n:=1) portion4n20i4 portion4n20i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested4n20

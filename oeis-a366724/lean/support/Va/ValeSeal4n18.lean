import ValePage4n18
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n18i0 : (stored4n18.take 14).all (genuine 4 (-18))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n18i1 : ((stored4n18.drop 14).take 3).all (genuine 4 (-18))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n18i2 : ((stored4n18.drop 17).take 2).all (genuine 4 (-18))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n18i3 : ((stored4n18.drop 19).take 2).all (genuine 4 (-18))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n18i4 : ((stored4n18.drop 21).take 1).all (genuine 4 (-18))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n18i5 : (stored4n18.drop 22).all (genuine 4 (-18))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4n18 : Valid 4 (-18) stored4n18 :=
  convert (combine (n:=14) portion4n18i0 (combine (n:=3) portion4n18i1 (combine (n:=2) portion4n18i2 (combine (n:=2) portion4n18i3 (combine (n:=1) portion4n18i4 portion4n18i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested4n18

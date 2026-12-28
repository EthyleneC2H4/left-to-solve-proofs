import ValePage1n37
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n37i0 : (stored1n37.take 14).all (genuine 1 (-37))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n37i1 : ((stored1n37.drop 14).take 3).all (genuine 1 (-37))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n37i2 : ((stored1n37.drop 17).take 2).all (genuine 1 (-37))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n37i3 : ((stored1n37.drop 19).take 2).all (genuine 1 (-37))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n37i4 : ((stored1n37.drop 21).take 1).all (genuine 1 (-37))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion1n37i5 : (stored1n37.drop 22).all (genuine 1 (-37))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested1n37 : Valid 1 (-37) stored1n37 :=
  convert (combine (n:=14) portion1n37i0 (combine (n:=3) portion1n37i1 (combine (n:=2) portion1n37i2 (combine (n:=2) portion1n37i3 (combine (n:=1) portion1n37i4 portion1n37i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested1n37

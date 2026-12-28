import SpanBlock
namespace A366724.Beam

set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1469 : part 1469 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1485 : part 1485 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1501 : part 1501 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1517 : part 1517 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1533 : part 1533 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1549 : part 1549 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1565 : part 1565 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1581 : part 1581 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1597 : part 1597 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1613 : part 1613 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1629 : part 1629 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1645 : part 1645 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1661 : part 1661 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1677 : part 1677 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1693 : part 1693 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1709 : part 1709 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1725 : part 1725 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1741 : part 1741 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1757 : part 1757 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1773 : part 1773 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1789 : part 1789 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1805 : part 1805 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1821 : part 1821 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1837 : part 1837 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1853 : part 1853 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1869 : part 1869 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1885 : part 1885 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1901 : part 1901 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1917 : part 1917 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1933 : part 1933 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1949 : part 1949 16=true := by decide +kernel
set_option maxRecDepth 20000 in
set_option maxHeartbeats 24000000 in
theorem check1965 : part 1965 16=true := by decide +kernel

theorem seg1469 : Ready 1469 512 :=
  (concat (i:=1469) (l:=256) (j:=1725) (r:=256) (concat (i:=1469) (l:=128) (j:=1597) (r:=128) (concat (i:=1469) (l:=64) (j:=1533) (r:=64) (concat (i:=1469) (l:=32) (j:=1501) (r:=32) (concat (i:=1469) (l:=16) (j:=1485) (r:=16) (verify_part (i:=1469) (n:=16) check1469)
    (verify_part (i:=1485) (n:=16) check1485) (by decide))
    (concat (i:=1501) (l:=16) (j:=1517) (r:=16) (verify_part (i:=1501) (n:=16) check1501)
    (verify_part (i:=1517) (n:=16) check1517) (by decide)) (by decide))
    (concat (i:=1533) (l:=32) (j:=1565) (r:=32) (concat (i:=1533) (l:=16) (j:=1549) (r:=16) (verify_part (i:=1533) (n:=16) check1533)
    (verify_part (i:=1549) (n:=16) check1549) (by decide))
    (concat (i:=1565) (l:=16) (j:=1581) (r:=16) (verify_part (i:=1565) (n:=16) check1565)
    (verify_part (i:=1581) (n:=16) check1581) (by decide)) (by decide)) (by decide))
    (concat (i:=1597) (l:=64) (j:=1661) (r:=64) (concat (i:=1597) (l:=32) (j:=1629) (r:=32) (concat (i:=1597) (l:=16) (j:=1613) (r:=16) (verify_part (i:=1597) (n:=16) check1597)
    (verify_part (i:=1613) (n:=16) check1613) (by decide))
    (concat (i:=1629) (l:=16) (j:=1645) (r:=16) (verify_part (i:=1629) (n:=16) check1629)
    (verify_part (i:=1645) (n:=16) check1645) (by decide)) (by decide))
    (concat (i:=1661) (l:=32) (j:=1693) (r:=32) (concat (i:=1661) (l:=16) (j:=1677) (r:=16) (verify_part (i:=1661) (n:=16) check1661)
    (verify_part (i:=1677) (n:=16) check1677) (by decide))
    (concat (i:=1693) (l:=16) (j:=1709) (r:=16) (verify_part (i:=1693) (n:=16) check1693)
    (verify_part (i:=1709) (n:=16) check1709) (by decide)) (by decide)) (by decide)) (by decide))
    (concat (i:=1725) (l:=128) (j:=1853) (r:=128) (concat (i:=1725) (l:=64) (j:=1789) (r:=64) (concat (i:=1725) (l:=32) (j:=1757) (r:=32) (concat (i:=1725) (l:=16) (j:=1741) (r:=16) (verify_part (i:=1725) (n:=16) check1725)
    (verify_part (i:=1741) (n:=16) check1741) (by decide))
    (concat (i:=1757) (l:=16) (j:=1773) (r:=16) (verify_part (i:=1757) (n:=16) check1757)
    (verify_part (i:=1773) (n:=16) check1773) (by decide)) (by decide))
    (concat (i:=1789) (l:=32) (j:=1821) (r:=32) (concat (i:=1789) (l:=16) (j:=1805) (r:=16) (verify_part (i:=1789) (n:=16) check1789)
    (verify_part (i:=1805) (n:=16) check1805) (by decide))
    (concat (i:=1821) (l:=16) (j:=1837) (r:=16) (verify_part (i:=1821) (n:=16) check1821)
    (verify_part (i:=1837) (n:=16) check1837) (by decide)) (by decide)) (by decide))
    (concat (i:=1853) (l:=64) (j:=1917) (r:=64) (concat (i:=1853) (l:=32) (j:=1885) (r:=32) (concat (i:=1853) (l:=16) (j:=1869) (r:=16) (verify_part (i:=1853) (n:=16) check1853)
    (verify_part (i:=1869) (n:=16) check1869) (by decide))
    (concat (i:=1885) (l:=16) (j:=1901) (r:=16) (verify_part (i:=1885) (n:=16) check1885)
    (verify_part (i:=1901) (n:=16) check1901) (by decide)) (by decide))
    (concat (i:=1917) (l:=32) (j:=1949) (r:=32) (concat (i:=1917) (l:=16) (j:=1933) (r:=16) (verify_part (i:=1917) (n:=16) check1917)
    (verify_part (i:=1933) (n:=16) check1933) (by decide))
    (concat (i:=1949) (l:=16) (j:=1965) (r:=16) (verify_part (i:=1949) (n:=16) check1949)
    (verify_part (i:=1965) (n:=16) check1965) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Beam
#print axioms A366724.Beam.seg1469

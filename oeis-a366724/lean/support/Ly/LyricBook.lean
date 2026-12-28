import LyricRangeCore
import LyricAt5
import LyricAt6Short
import LyricAt6
import LyricAt7Short
import LyricAt7
import LyricAt8Short
import LyricAt8
import LyricAt9Short
import LyricAt9
import LyricAt10Short
import LyricAt10
import LyricAt11Short
import LyricAt11
import LyricAt12Short
import LyricAt12
import LyricAt14Short
import LyricAt16Short
import LyricAt18Short

namespace A366724.Lyric

def ValidAt (n k H : ℕ) : Prop := ∃ s, Fits k n H s

def catalog :=
  ValidAt 4 7 (10^24) ∧
  ValidAt 5 9 (10^24) ∧
  ValidAt 5 10 (10^32) ∧
  ValidAt 6 12 (10^24) ∧
  ValidAt 6 14 (10^76) ∧
  ValidAt 7 14 (10^24) ∧
  ValidAt 7 18 (10^136) ∧
  ValidAt 8 17 (10^30) ∧
  ValidAt 8 23 (10^227) ∧
  ValidAt 9 21 (10^37) ∧
  ValidAt 9 28 (10^373) ∧
  ValidAt 10 24 (10^42) ∧
  ValidAt 10 34 (10^596) ∧
  ValidAt 11 27 (10^47) ∧
  ValidAt 11 40 (10^891) ∧
  ValidAt 13 34 (10^60) ∧
  ValidAt 15 41 (10^72) ∧
  ValidAt 17 49 (10^87)

theorem verified : catalog :=
  ⟨At5.exists_check,
   At6Short.exists_check,
   At6.exists_check,
   At7Short.exists_check,
   At7.exists_check,
   At8Short.exists_check,
   At8.exists_check,
   At9Short.exists_check,
   At9.exists_check,
   At10Short.exists_check,
   At10.exists_check,
   At11Short.exists_check,
   At11.exists_check,
   At12Short.exists_check,
   At12.exists_check,
   At14Short.exists_check,
   At16Short.exists_check,
   At18Short.exists_check⟩

end A366724.Lyric
#print axioms A366724.Lyric.verified

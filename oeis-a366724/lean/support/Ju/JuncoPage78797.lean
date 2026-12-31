import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at78797 : batch kept 78797 3 = true := by decide +kernel
theorem tested78797 : Done 78797 78800 := lane at78797
theorem at78800 : job kept 78800 = true := by decide +kernel
theorem tested78800 : Done 78800 78801 := one at78800
theorem at78801p0 : part 78801 0 = true := by decide +kernel
theorem at78801p1 : part 78801 1 = true := by decide +kernel
theorem at78801p2 : part 78801 2 = true := by decide +kernel
theorem at78801p3 : part 78801 3 = true := by decide +kernel
theorem tested78801 : Done 78801 78802 := one (join at78801p0 at78801p1 at78801p2 at78801p3)
theorem at78802 : batch kept 78802 2 = true := by decide +kernel
theorem tested78802 : Done 78802 78804 := lane at78802
theorem at78804 : job kept 78804 = true := by decide +kernel
theorem tested78804 : Done 78804 78805 := one at78804
theorem at78805 : batch kept 78805 2 = true := by decide +kernel
theorem tested78805 : Done 78805 78807 := lane at78805
theorem at78807 : job kept 78807 = true := by decide +kernel
theorem tested78807 : Done 78807 78808 := one at78807
theorem at78808 : job kept 78808 = true := by decide +kernel
theorem tested78808 : Done 78808 78809 := one at78808
theorem at78809 : batch kept 78809 2 = true := by decide +kernel
theorem tested78809 : Done 78809 78811 := lane at78809
theorem at78811 : batch kept 78811 3 = true := by decide +kernel
theorem tested78811 : Done 78811 78814 := lane at78811
theorem at78814 : job kept 78814 = true := by decide +kernel
theorem tested78814 : Done 78814 78815 := one at78814
theorem at78815 : batch kept 78815 2 = true := by decide +kernel
theorem tested78815 : Done 78815 78817 := lane at78815
theorem at78817 : job kept 78817 = true := by decide +kernel
theorem tested78817 : Done 78817 78818 := one at78817
theorem at78818 : batch kept 78818 2 = true := by decide +kernel
theorem tested78818 : Done 78818 78820 := lane at78818
theorem at78820 : job kept 78820 = true := by decide +kernel
theorem tested78820 : Done 78820 78821 := one at78820
theorem at78821 : batch kept 78821 3 = true := by decide +kernel
theorem tested78821 : Done 78821 78824 := lane at78821
theorem at78824 : job kept 78824 = true := by decide +kernel
theorem tested78824 : Done 78824 78825 := one at78824
theorem at78825 : job kept 78825 = true := by decide +kernel
theorem tested78825 : Done 78825 78826 := one at78825
theorem at78826 : job kept 78826 = true := by decide +kernel
theorem tested78826 : Done 78826 78827 := one at78826
theorem at78827 : batch kept 78827 2 = true := by decide +kernel
theorem tested78827 : Done 78827 78829 := lane at78827
theorem at78829 : batch kept 78829 2 = true := by decide +kernel
theorem tested78829 : Done 78829 78831 := lane at78829
theorem at78831 : job kept 78831 = true := by decide +kernel
theorem tested78831 : Done 78831 78832 := one at78831
theorem at78832 : job kept 78832 = true := by decide +kernel
theorem tested78832 : Done 78832 78833 := one at78832
theorem at78833 : batch kept 78833 2 = true := by decide +kernel
theorem tested78833 : Done 78833 78835 := lane at78833
theorem at78835 : job kept 78835 = true := by decide +kernel
theorem tested78835 : Done 78835 78836 := one at78835
theorem at78836 : batch kept 78836 2 = true := by decide +kernel
theorem tested78836 : Done 78836 78838 := lane at78836
theorem at78838 : batch kept 78838 2 = true := by decide +kernel
theorem tested78838 : Done 78838 78840 := lane at78838
theorem at78840 : job kept 78840 = true := by decide +kernel
theorem tested78840 : Done 78840 78841 := one at78840
theorem at78841p0 : part 78841 0 = true := by decide +kernel
theorem at78841p1 : part 78841 1 = true := by decide +kernel
theorem at78841p2 : part 78841 2 = true := by decide +kernel
theorem at78841p3 : part 78841 3 = true := by decide +kernel
theorem tested78841 : Done 78841 78842 := one (join at78841p0 at78841p1 at78841p2 at78841p3)
theorem at78842 : batch kept 78842 2 = true := by decide +kernel
theorem tested78842 : Done 78842 78844 := lane at78842
theorem at78844 : job kept 78844 = true := by decide +kernel
theorem tested78844 : Done 78844 78845 := one at78844
theorem at78845 : batch kept 78845 2 = true := by decide +kernel
theorem tested78845 : Done 78845 78847 := lane at78845
theorem at78847 : batch kept 78847 2 = true := by decide +kernel
theorem tested78847 : Done 78847 78849 := lane at78847
theorem at78849 : job kept 78849 = true := by decide +kernel
theorem tested78849 : Done 78849 78850 := one at78849
theorem at78850 : job kept 78850 = true := by decide +kernel
theorem tested78850 : Done 78850 78851 := one at78850
theorem at78851 : batch kept 78851 3 = true := by decide +kernel
theorem tested78851 : Done 78851 78854 := lane at78851
theorem at78854 : batch kept 78854 2 = true := by decide +kernel
theorem tested78854 : Done 78854 78856 := lane at78854
theorem at78856p0 : part 78856 0 = true := by decide +kernel
theorem at78856p1 : part 78856 1 = true := by decide +kernel
theorem at78856p2 : part 78856 2 = true := by decide +kernel
theorem at78856p3 : part 78856 3 = true := by decide +kernel
theorem tested78856 : Done 78856 78857 := one (join at78856p0 at78856p1 at78856p2 at78856p3)
theorem at78857 : batch kept 78857 2 = true := by decide +kernel
theorem tested78857 : Done 78857 78859 := lane at78857
theorem at78859 : batch kept 78859 2 = true := by decide +kernel
theorem tested78859 : Done 78859 78861 := lane at78859
theorem at78861 : batch kept 78861 2 = true := by decide +kernel
theorem tested78861 : Done 78861 78863 := lane at78861
theorem at78863 : job kept 78863 = true := by decide +kernel
theorem tested78863 : Done 78863 78864 := one at78863
theorem at78864 : job kept 78864 = true := by decide +kernel
theorem tested78864 : Done 78864 78865 := one at78864
theorem at78865 : job kept 78865 = true := by decide +kernel
theorem tested78865 : Done 78865 78866 := one at78865
theorem at78866 : batch kept 78866 2 = true := by decide +kernel
theorem tested78866 : Done 78866 78868 := lane at78866
theorem at78868 : job kept 78868 = true := by decide +kernel
theorem tested78868 : Done 78868 78869 := one at78868
theorem at78869 : batch kept 78869 2 = true := by decide +kernel
theorem tested78869 : Done 78869 78871 := lane at78869
theorem at78871 : batch kept 78871 2 = true := by decide +kernel
theorem tested78871 : Done 78871 78873 := lane at78871
theorem at78873 : job kept 78873 = true := by decide +kernel
theorem tested78873 : Done 78873 78874 := one at78873
theorem at78874 : job kept 78874 = true := by decide +kernel
theorem tested78874 : Done 78874 78875 := one at78874
theorem at78875 : batch kept 78875 2 = true := by decide +kernel
theorem tested78875 : Done 78875 78877 := lane at78875
theorem at78877 : batch kept 78877 3 = true := by decide +kernel
theorem tested78877 : Done 78877 78880 := lane at78877
theorem at78880 : job kept 78880 = true := by decide +kernel
theorem tested78880 : Done 78880 78881 := one at78880
theorem at78881 : batch kept 78881 2 = true := by decide +kernel
theorem tested78881 : Done 78881 78883 := lane at78881
theorem at78883 : batch kept 78883 2 = true := by decide +kernel
theorem tested78883 : Done 78883 78885 := lane at78883
theorem at78885 : job kept 78885 = true := by decide +kernel
theorem tested78885 : Done 78885 78886 := one at78885
theorem at78886 : job kept 78886 = true := by decide +kernel
theorem tested78886 : Done 78886 78887 := one at78886
theorem at78887 : batch kept 78887 2 = true := by decide +kernel
theorem tested78887 : Done 78887 78889 := lane at78887
theorem at78889p0 : part 78889 0 = true := by decide +kernel
theorem at78889p1 : part 78889 1 = true := by decide +kernel
theorem at78889p2 : part 78889 2 = true := by decide +kernel
theorem at78889p3 : part 78889 3 = true := by decide +kernel
theorem tested78889 : Done 78889 78890 := one (join at78889p0 at78889p1 at78889p2 at78889p3)
theorem at78890 : batch kept 78890 2 = true := by decide +kernel
theorem tested78890 : Done 78890 78892 := lane at78890
theorem at78892 : job kept 78892 = true := by decide +kernel
theorem tested78892 : Done 78892 78893 := one at78892
theorem at78893 : batch kept 78893 3 = true := by decide +kernel
theorem tested78893 : Done 78893 78896 := lane at78893
theorem at78896 : batch kept 78896 2 = true := by decide +kernel
theorem tested78896 : Done 78896 78898 := lane at78896
theorem at78898 : job kept 78898 = true := by decide +kernel
theorem tested78898 : Done 78898 78899 := one at78898
theorem at78899 : job kept 78899 = true := by decide +kernel
theorem tested78899 : Done 78899 78900 := one at78899
theorem at78900 : job kept 78900 = true := by decide +kernel
theorem tested78900 : Done 78900 78901 := one at78900
theorem at78901 : batch kept 78901 3 = true := by decide +kernel
theorem tested78901 : Done 78901 78904 := lane at78901
theorem at78904 : job kept 78904 = true := by decide +kernel
theorem tested78904 : Done 78904 78905 := one at78904
theorem at78905 : job kept 78905 = true := by decide +kernel
theorem tested78905 : Done 78905 78906 := one at78905
theorem at78906 : job kept 78906 = true := by decide +kernel
theorem tested78906 : Done 78906 78907 := one at78906
theorem at78907 : batch kept 78907 3 = true := by decide +kernel
theorem tested78907 : Done 78907 78910 := lane at78907
theorem at78910 : job kept 78910 = true := by decide +kernel
theorem tested78910 : Done 78910 78911 := one at78910
theorem at78911 : batch kept 78911 2 = true := by decide +kernel
theorem tested78911 : Done 78911 78913 := lane at78911
theorem at78913 : job kept 78913 = true := by decide +kernel
theorem tested78913 : Done 78913 78914 := one at78913
theorem at78914 : batch kept 78914 2 = true := by decide +kernel
theorem tested78914 : Done 78914 78916 := lane at78914
theorem at78916 : job kept 78916 = true := by decide +kernel
theorem tested78916 : Done 78916 78917 := one at78916
theorem at78917 : batch kept 78917 2 = true := by decide +kernel
theorem tested78917 : Done 78917 78919 := lane at78917
theorem at78919 : job kept 78919 = true := by decide +kernel
theorem tested78919 : Done 78919 78920 := one at78919
theorem at78920 : job kept 78920 = true := by decide +kernel
theorem tested78920 : Done 78920 78921 := one at78920
theorem at78921 : job kept 78921 = true := by decide +kernel
theorem tested78921 : Done 78921 78922 := one at78921
theorem at78922 : batch kept 78922 2 = true := by decide +kernel
theorem tested78922 : Done 78922 78924 := lane at78922
theorem at78924 : job kept 78924 = true := by decide +kernel
theorem tested78924 : Done 78924 78925 := one at78924
theorem at78925 : batch kept 78925 3 = true := by decide +kernel
theorem tested78925 : Done 78925 78928 := lane at78925
theorem at78928 : job kept 78928 = true := by decide +kernel
theorem tested78928 : Done 78928 78929 := one at78928
theorem at78929 : batch kept 78929 2 = true := by decide +kernel
theorem tested78929 : Done 78929 78931 := lane at78929
theorem at78931 : job kept 78931 = true := by decide +kernel
theorem tested78931 : Done 78931 78932 := one at78931
theorem at78932 : batch kept 78932 2 = true := by decide +kernel
theorem tested78932 : Done 78932 78934 := lane at78932
theorem at78934 : job kept 78934 = true := by decide +kernel
theorem tested78934 : Done 78934 78935 := one at78934
theorem at78935 : job kept 78935 = true := by decide +kernel
theorem tested78935 : Done 78935 78936 := one at78935
theorem at78936 : job kept 78936 = true := by decide +kernel
theorem tested78936 : Done 78936 78937 := one at78936
theorem at78937 : job kept 78937 = true := by decide +kernel
theorem tested78937 : Done 78937 78938 := one at78937
theorem at78938 : batch kept 78938 2 = true := by decide +kernel
theorem tested78938 : Done 78938 78940 := lane at78938
theorem at78940 : job kept 78940 = true := by decide +kernel
theorem tested78940 : Done 78940 78941 := one at78940
theorem at78941 : batch kept 78941 4 = true := by decide +kernel
theorem tested78941 : Done 78941 78945 := lane at78941
theorem at78945 : job kept 78945 = true := by decide +kernel
theorem tested78945 : Done 78945 78946 := one at78945
theorem at78946 : job kept 78946 = true := by decide +kernel
theorem tested78946 : Done 78946 78947 := one at78946
theorem at78947 : batch kept 78947 2 = true := by decide +kernel
theorem tested78947 : Done 78947 78949 := lane at78947
theorem at78949 : batch kept 78949 3 = true := by decide +kernel
theorem tested78949 : Done 78949 78952 := lane at78949
theorem at78952 : job kept 78952 = true := by decide +kernel
theorem tested78952 : Done 78952 78953 := one at78952
theorem at78953 : job kept 78953 = true := by decide +kernel
theorem tested78953 : Done 78953 78954 := one at78953
theorem at78954 : job kept 78954 = true := by decide +kernel
theorem tested78954 : Done 78954 78955 := one at78954
theorem at78955 : batch kept 78955 2 = true := by decide +kernel
theorem tested78955 : Done 78955 78957 := lane at78955
theorem at78957 : batch kept 78957 3 = true := by decide +kernel
theorem tested78957 : Done 78957 78960 := lane at78957
theorem at78960 : job kept 78960 = true := by decide +kernel
theorem tested78960 : Done 78960 78961 := one at78960
theorem at78961p0 : part 78961 0 = true := by decide +kernel
theorem at78961p1 : part 78961 1 = true := by decide +kernel
theorem at78961p2 : part 78961 2 = true := by decide +kernel
theorem at78961p3 : part 78961 3 = true := by decide +kernel
theorem tested78961 : Done 78961 78962 := one (join at78961p0 at78961p1 at78961p2 at78961p3)
theorem at78962 : batch kept 78962 2 = true := by decide +kernel
theorem tested78962 : Done 78962 78964 := lane at78962
theorem at78964 : job kept 78964 = true := by decide +kernel
theorem tested78964 : Done 78964 78965 := one at78964
theorem at78965 : batch kept 78965 2 = true := by decide +kernel
theorem tested78965 : Done 78965 78967 := lane at78965
theorem at78967 : batch kept 78967 2 = true := by decide +kernel
theorem tested78967 : Done 78967 78969 := lane at78967
theorem at78969 : job kept 78969 = true := by decide +kernel
theorem tested78969 : Done 78969 78970 := one at78969
theorem at78970 : batch kept 78970 2 = true := by decide +kernel
theorem tested78970 : Done 78970 78972 := lane at78970
theorem at78972 : batch kept 78972 2 = true := by decide +kernel
theorem tested78972 : Done 78972 78974 := lane at78972
theorem at78974 : batch kept 78974 2 = true := by decide +kernel
theorem tested78974 : Done 78974 78976 := lane at78974
theorem at78976p0 : part 78976 0 = true := by decide +kernel
theorem at78976p1 : part 78976 1 = true := by decide +kernel
theorem at78976p2 : part 78976 2 = true := by decide +kernel
theorem at78976p3 : part 78976 3 = true := by decide +kernel
theorem tested78976 : Done 78976 78977 := one (join at78976p0 at78976p1 at78976p2 at78976p3)
theorem at78977 : batch kept 78977 3 = true := by decide +kernel
theorem tested78977 : Done 78977 78980 := lane at78977
theorem at78980 : batch kept 78980 2 = true := by decide +kernel
theorem tested78980 : Done 78980 78982 := lane at78980
theorem at78982 : batch kept 78982 2 = true := by decide +kernel
theorem tested78982 : Done 78982 78984 := lane at78982
theorem at78984 : job kept 78984 = true := by decide +kernel
theorem tested78984 : Done 78984 78985 := one at78984
theorem at78985 : job kept 78985 = true := by decide +kernel
theorem tested78985 : Done 78985 78986 := one at78985
theorem at78986 : batch kept 78986 2 = true := by decide +kernel
theorem tested78986 : Done 78986 78988 := lane at78986
theorem at78988 : batch kept 78988 2 = true := by decide +kernel
theorem tested78988 : Done 78988 78990 := lane at78988
theorem at78990 : job kept 78990 = true := by decide +kernel
theorem tested78990 : Done 78990 78991 := one at78990
theorem at78991 : batch kept 78991 2 = true := by decide +kernel
theorem tested78991 : Done 78991 78993 := lane at78991
theorem at78993 : job kept 78993 = true := by decide +kernel
theorem tested78993 : Done 78993 78994 := one at78993
theorem at78994 : job kept 78994 = true := by decide +kernel
theorem tested78994 : Done 78994 78995 := one at78994
theorem at78995 : job kept 78995 = true := by decide +kernel
theorem tested78995 : Done 78995 78996 := one at78995
theorem at78996 : job kept 78996 = true := by decide +kernel
theorem tested78996 : Done 78996 78997 := one at78996
theorem at78997 : batch kept 78997 3 = true := by decide +kernel
theorem tested78997 : Done 78997 79000 := lane at78997
theorem at79000 : job kept 79000 = true := by decide +kernel
theorem tested79000 : Done 79000 79001 := one at79000
theorem at79001 : batch kept 79001 2 = true := by decide +kernel
theorem tested79001 : Done 79001 79003 := lane at79001
theorem at79003 : batch kept 79003 2 = true := by decide +kernel
theorem tested79003 : Done 79003 79005 := lane at79003
theorem at79005 : job kept 79005 = true := by decide +kernel
theorem tested79005 : Done 79005 79006 := one at79005
theorem at79006 : job kept 79006 = true := by decide +kernel
theorem tested79006 : Done 79006 79007 := one at79006
theorem at79007 : batch kept 79007 2 = true := by decide +kernel
theorem tested79007 : Done 79007 79009 := lane at79007
theorem at79009p0 : part 79009 0 = true := by decide +kernel
theorem at79009p1 : part 79009 1 = true := by decide +kernel
theorem at79009p2 : part 79009 2 = true := by decide +kernel
theorem at79009p3 : part 79009 3 = true := by decide +kernel
theorem tested79009 : Done 79009 79010 := one (join at79009p0 at79009p1 at79009p2 at79009p3)
theorem at79010 : batch kept 79010 2 = true := by decide +kernel
theorem tested79010 : Done 79010 79012 := lane at79010
theorem at79012 : batch kept 79012 2 = true := by decide +kernel
theorem tested79012 : Done 79012 79014 := lane at79012
theorem at79014 : job kept 79014 = true := by decide +kernel
theorem tested79014 : Done 79014 79015 := one at79014
theorem at79015 : batch kept 79015 2 = true := by decide +kernel
theorem tested79015 : Done 79015 79017 := lane at79015
theorem at79017 : job kept 79017 = true := by decide +kernel
theorem tested79017 : Done 79017 79018 := one at79017
theorem at79018 : batch kept 79018 2 = true := by decide +kernel
theorem tested79018 : Done 79018 79020 := lane at79018
theorem at79020 : job kept 79020 = true := by decide +kernel
theorem tested79020 : Done 79020 79021 := one at79020
theorem at79021 : batch kept 79021 3 = true := by decide +kernel
theorem tested79021 : Done 79021 79024 := lane at79021
theorem at79024p0 : part 79024 0 = true := by decide +kernel
theorem at79024p1 : part 79024 1 = true := by decide +kernel
theorem at79024p2 : part 79024 2 = true := by decide +kernel
theorem at79024p3 : part 79024 3 = true := by decide +kernel
theorem tested79024 : Done 79024 79025 := one (join at79024p0 at79024p1 at79024p2 at79024p3)
theorem at79025 : job kept 79025 = true := by decide +kernel
theorem tested79025 : Done 79025 79026 := one at79025
theorem at79026 : batch kept 79026 2 = true := by decide +kernel
theorem tested79026 : Done 79026 79028 := lane at79026
theorem at79028 : batch kept 79028 2 = true := by decide +kernel
theorem tested79028 : Done 79028 79030 := lane at79028
theorem at79030 : batch kept 79030 2 = true := by decide +kernel
theorem tested79030 : Done 79030 79032 := lane at79030
theorem at79032 : job kept 79032 = true := by decide +kernel
theorem tested79032 : Done 79032 79033 := one at79032
theorem at79033 : job kept 79033 = true := by decide +kernel
theorem tested79033 : Done 79033 79034 := one at79033
theorem at79034 : batch kept 79034 2 = true := by decide +kernel
theorem tested79034 : Done 79034 79036 := lane at79034
theorem at79036p0 : part 79036 0 = true := by decide +kernel
theorem at79036p1 : part 79036 1 = true := by decide +kernel
theorem at79036p2 : part 79036 2 = true := by decide +kernel
theorem at79036p3 : part 79036 3 = true := by decide +kernel
theorem tested79036 : Done 79036 79037 := one (join at79036p0 at79036p1 at79036p2 at79036p3)
theorem at79037 : batch kept 79037 2 = true := by decide +kernel
theorem tested79037 : Done 79037 79039 := lane at79037
theorem at79039 : job kept 79039 = true := by decide +kernel
theorem tested79039 : Done 79039 79040 := one at79039
theorem at79040 : job kept 79040 = true := by decide +kernel
theorem tested79040 : Done 79040 79041 := one at79040
theorem at79041 : job kept 79041 = true := by decide +kernel
theorem tested79041 : Done 79041 79042 := one at79041
theorem at79042 : batch kept 79042 2 = true := by decide +kernel
theorem tested79042 : Done 79042 79044 := lane at79042
theorem at79044 : job kept 79044 = true := by decide +kernel
theorem tested79044 : Done 79044 79045 := one at79044
theorem at79045 : batch kept 79045 2 = true := by decide +kernel
theorem tested79045 : Done 79045 79047 := lane at79045
theorem at79047 : batch kept 79047 2 = true := by decide +kernel
theorem tested79047 : Done 79047 79049 := lane at79047
theorem at79049 : job kept 79049 = true := by decide +kernel
theorem tested79049 : Done 79049 79050 := one at79049
theorem at79050 : job kept 79050 = true := by decide +kernel
theorem tested79050 : Done 79050 79051 := one at79050
theorem at79051 : batch kept 79051 2 = true := by decide +kernel
theorem tested79051 : Done 79051 79053 := lane at79051
theorem at79053 : job kept 79053 = true := by decide +kernel
theorem tested79053 : Done 79053 79054 := one at79053
theorem at79054 : job kept 79054 = true := by decide +kernel
theorem tested79054 : Done 79054 79055 := one at79054
theorem at79055 : batch kept 79055 2 = true := by decide +kernel
theorem tested79055 : Done 79055 79057 := lane at79055
theorem at79057 : job kept 79057 = true := by decide +kernel
theorem tested79057 : Done 79057 79058 := one at79057
theorem at79058 : batch kept 79058 2 = true := by decide +kernel
theorem tested79058 : Done 79058 79060 := lane at79058
theorem at79060p0 : part 79060 0 = true := by decide +kernel
theorem at79060p1 : part 79060 1 = true := by decide +kernel
theorem at79060p2 : part 79060 2 = true := by decide +kernel
theorem at79060p3 : part 79060 3 = true := by decide +kernel
theorem tested79060 : Done 79060 79061 := one (join at79060p0 at79060p1 at79060p2 at79060p3)
theorem at79061 : batch kept 79061 3 = true := by decide +kernel
theorem tested79061 : Done 79061 79064 := lane at79061
theorem at79064 : job kept 79064 = true := by decide +kernel
theorem tested79064 : Done 79064 79065 := one at79064
theorem at79065 : job kept 79065 = true := by decide +kernel
theorem tested79065 : Done 79065 79066 := one at79065
theorem at79066 : job kept 79066 = true := by decide +kernel
theorem tested79066 : Done 79066 79067 := one at79066
theorem at79067 : batch kept 79067 3 = true := by decide +kernel
theorem tested79067 : Done 79067 79070 := lane at79067
theorem at79070 : batch kept 79070 2 = true := by decide +kernel
theorem tested79070 : Done 79070 79072 := lane at79070
theorem at79072 : job kept 79072 = true := by decide +kernel
theorem tested79072 : Done 79072 79073 := one at79072
theorem at79073 : job kept 79073 = true := by decide +kernel
theorem tested79073 : Done 79073 79074 := one at79073
theorem at79074 : job kept 79074 = true := by decide +kernel
theorem tested79074 : Done 79074 79075 := one at79074
theorem at79075 : batch kept 79075 3 = true := by decide +kernel
theorem tested79075 : Done 79075 79078 := lane at79075
theorem at79078 : batch kept 79078 2 = true := by decide +kernel
theorem tested79078 : Done 79078 79080 := lane at79078
theorem at79080 : job kept 79080 = true := by decide +kernel
theorem tested79080 : Done 79080 79081 := one at79080
theorem at79081p0 : part 79081 0 = true := by decide +kernel
theorem at79081p1 : part 79081 1 = true := by decide +kernel
theorem at79081p2 : part 79081 2 = true := by decide +kernel
theorem at79081p3 : part 79081 3 = true := by decide +kernel
theorem tested79081 : Done 79081 79082 := one (join at79081p0 at79081p1 at79081p2 at79081p3)
theorem at79082 : batch kept 79082 2 = true := by decide +kernel
theorem tested79082 : Done 79082 79084 := lane at79082
theorem at79084 : job kept 79084 = true := by decide +kernel
theorem tested79084 : Done 79084 79085 := one at79084
theorem at79085 : batch kept 79085 2 = true := by decide +kernel
theorem tested79085 : Done 79085 79087 := lane at79085
theorem at79087 : batch kept 79087 2 = true := by decide +kernel
theorem tested79087 : Done 79087 79089 := lane at79087
theorem at79089 : job kept 79089 = true := by decide +kernel
theorem tested79089 : Done 79089 79090 := one at79089
theorem at79090 : batch kept 79090 2 = true := by decide +kernel
theorem tested79090 : Done 79090 79092 := lane at79090
theorem at79092 : job kept 79092 = true := by decide +kernel
theorem tested79092 : Done 79092 79093 := one at79092
theorem at79093 : batch kept 79093 3 = true := by decide +kernel
theorem tested79093 : Done 79093 79096 := lane at79093
theorem at79096 : job kept 79096 = true := by decide +kernel
theorem tested79096 : Done 79096 79097 := one at79096
theorem at79097 : batch kept 79097 2 = true := by decide +kernel
theorem tested79097 : Done 79097 79099 := lane at79097
theorem at79099 : job kept 79099 = true := by decide +kernel
theorem tested79099 : Done 79099 79100 := one at79099
theorem at79100 : batch kept 79100 2 = true := by decide +kernel
theorem tested79100 : Done 79100 79102 := lane at79100
theorem at79102 : batch kept 79102 2 = true := by decide +kernel
theorem tested79102 : Done 79102 79104 := lane at79102
theorem at79104 : job kept 79104 = true := by decide +kernel
theorem tested79104 : Done 79104 79105 := one at79104
theorem at79105 : job kept 79105 = true := by decide +kernel
theorem tested79105 : Done 79105 79106 := one at79105
theorem at79106 : batch kept 79106 2 = true := by decide +kernel
theorem tested79106 : Done 79106 79108 := lane at79106
theorem at79108 : job kept 79108 = true := by decide +kernel
theorem tested79108 : Done 79108 79109 := one at79108
theorem at79109 : batch kept 79109 2 = true := by decide +kernel
theorem tested79109 : Done 79109 79111 := lane at79109
theorem at79111 : batch kept 79111 2 = true := by decide +kernel
theorem tested79111 : Done 79111 79113 := lane at79111
theorem at79113 : job kept 79113 = true := by decide +kernel
theorem tested79113 : Done 79113 79114 := one at79113
theorem at79114 : job kept 79114 = true := by decide +kernel
theorem tested79114 : Done 79114 79115 := one at79114
theorem at79115 : job kept 79115 = true := by decide +kernel
theorem tested79115 : Done 79115 79116 := one at79115
theorem at79116 : job kept 79116 = true := by decide +kernel
theorem tested79116 : Done 79116 79117 := one at79116
theorem at79117 : batch kept 79117 3 = true := by decide +kernel
theorem tested79117 : Done 79117 79120 := lane at79117
theorem at79120 : job kept 79120 = true := by decide +kernel
theorem tested79120 : Done 79120 79121 := one at79120
theorem at79121 : batch kept 79121 2 = true := by decide +kernel
theorem tested79121 : Done 79121 79123 := lane at79121
theorem at79123 : batch kept 79123 3 = true := by decide +kernel
theorem tested79123 : Done 79123 79126 := lane at79123
theorem at79126 : job kept 79126 = true := by decide +kernel
theorem tested79126 : Done 79126 79127 := one at79126
theorem at79127 : batch kept 79127 2 = true := by decide +kernel
theorem tested79127 : Done 79127 79129 := lane at79127
theorem at79129p0 : part 79129 0 = true := by decide +kernel
theorem at79129p1 : part 79129 1 = true := by decide +kernel
theorem at79129p2 : part 79129 2 = true := by decide +kernel
theorem at79129p3 : part 79129 3 = true := by decide +kernel
theorem tested79129 : Done 79129 79130 := one (join at79129p0 at79129p1 at79129p2 at79129p3)
theorem at79130 : batch kept 79130 2 = true := by decide +kernel
theorem tested79130 : Done 79130 79132 := lane at79130
theorem at79132 : batch kept 79132 2 = true := by decide +kernel
theorem tested79132 : Done 79132 79134 := lane at79132
theorem at79134 : job kept 79134 = true := by decide +kernel
theorem tested79134 : Done 79134 79135 := one at79134
theorem at79135 : batch kept 79135 2 = true := by decide +kernel
theorem tested79135 : Done 79135 79137 := lane at79135
theorem at79137 : job kept 79137 = true := by decide +kernel
theorem tested79137 : Done 79137 79138 := one at79137
theorem at79138 : batch kept 79138 2 = true := by decide +kernel
theorem tested79138 : Done 79138 79140 := lane at79138
theorem at79140 : job kept 79140 = true := by decide +kernel
theorem tested79140 : Done 79140 79141 := one at79140
theorem at79141 : batch kept 79141 2 = true := by decide +kernel
theorem tested79141 : Done 79141 79143 := lane at79141
theorem at79143 : job kept 79143 = true := by decide +kernel
theorem tested79143 : Done 79143 79144 := one at79143
theorem at79144p0 : part 79144 0 = true := by decide +kernel
theorem at79144p1 : part 79144 1 = true := by decide +kernel
theorem at79144p2 : part 79144 2 = true := by decide +kernel
theorem at79144p3 : part 79144 3 = true := by decide +kernel
theorem tested79144 : Done 79144 79145 := one (join at79144p0 at79144p1 at79144p2 at79144p3)
theorem at79145 : batch kept 79145 2 = true := by decide +kernel
theorem tested79145 : Done 79145 79147 := lane at79145
theorem at79147 : batch kept 79147 3 = true := by decide +kernel
theorem tested79147 : Done 79147 79150 := lane at79147
theorem at79150 : job kept 79150 = true := by decide +kernel
theorem tested79150 : Done 79150 79151 := one at79150
theorem at79151 : batch kept 79151 2 = true := by decide +kernel
theorem tested79151 : Done 79151 79153 := lane at79151
theorem at79153 : job kept 79153 = true := by decide +kernel
theorem tested79153 : Done 79153 79154 := one at79153
theorem at79154 : batch kept 79154 2 = true := by decide +kernel
theorem tested79154 : Done 79154 79156 := lane at79154
theorem at79156 : job kept 79156 = true := by decide +kernel
theorem tested79156 : Done 79156 79157 := one at79156
theorem at79157 : batch kept 79157 2 = true := by decide +kernel
theorem tested79157 : Done 79157 79159 := lane at79157
theorem at79159 : batch kept 79159 2 = true := by decide +kernel
theorem tested79159 : Done 79159 79161 := lane at79159
theorem at79161 : job kept 79161 = true := by decide +kernel
theorem tested79161 : Done 79161 79162 := one at79161
theorem at79162 : batch kept 79162 2 = true := by decide +kernel
theorem tested79162 : Done 79162 79164 := lane at79162
theorem at79164 : job kept 79164 = true := by decide +kernel
theorem tested79164 : Done 79164 79165 := one at79164
theorem at79165 : batch kept 79165 3 = true := by decide +kernel
theorem tested79165 : Done 79165 79168 := lane at79165
theorem at79168 : job kept 79168 = true := by decide +kernel
theorem tested79168 : Done 79168 79169 := one at79168
theorem at79169 : job kept 79169 = true := by decide +kernel
theorem tested79169 : Done 79169 79170 := one at79169
theorem at79170 : job kept 79170 = true := by decide +kernel
theorem tested79170 : Done 79170 79171 := one at79170
theorem at79171 : job kept 79171 = true := by decide +kernel
theorem tested79171 : Done 79171 79172 := one at79171
theorem at79172 : batch kept 79172 2 = true := by decide +kernel
theorem tested79172 : Done 79172 79174 := lane at79172
theorem at79174 : job kept 79174 = true := by decide +kernel
theorem tested79174 : Done 79174 79175 := one at79174
theorem at79175 : job kept 79175 = true := by decide +kernel
theorem tested79175 : Done 79175 79176 := one at79175
theorem at79176 : job kept 79176 = true := by decide +kernel
theorem tested79176 : Done 79176 79177 := one at79176
theorem at79177 : job kept 79177 = true := by decide +kernel
theorem tested79177 : Done 79177 79178 := one at79177
theorem at79178 : batch kept 79178 2 = true := by decide +kernel
theorem tested79178 : Done 79178 79180 := lane at79178
theorem at79180 : job kept 79180 = true := by decide +kernel
theorem tested79180 : Done 79180 79181 := one at79180
theorem at79181 : batch kept 79181 3 = true := by decide +kernel
theorem tested79181 : Done 79181 79184 := lane at79181
theorem at79184 : job kept 79184 = true := by decide +kernel
theorem tested79184 : Done 79184 79185 := one at79184
theorem at79185 : job kept 79185 = true := by decide +kernel
theorem tested79185 : Done 79185 79186 := one at79185
theorem at79186 : job kept 79186 = true := by decide +kernel
theorem tested79186 : Done 79186 79187 := one at79186
theorem at79187 : batch kept 79187 2 = true := by decide +kernel
theorem tested79187 : Done 79187 79189 := lane at79187
theorem at79189 : batch kept 79189 3 = true := by decide +kernel
theorem tested79189 : Done 79189 79192 := lane at79189
theorem at79192 : job kept 79192 = true := by decide +kernel
theorem tested79192 : Done 79192 79193 := one at79192
theorem at79193 : batch kept 79193 2 = true := by decide +kernel
theorem tested79193 : Done 79193 79195 := lane at79193
theorem at79195 : batch kept 79195 3 = true := by decide +kernel
theorem tested79195 : Done 79195 79198 := lane at79195
theorem at79198 : batch kept 79198 2 = true := by decide +kernel
theorem tested79198 : Done 79198 79200 := lane at79198
theorem at79200 : job kept 79200 = true := by decide +kernel
theorem tested79200 : Done 79200 79201 := one at79200

theorem page78797 : Done 78797 79201 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested78797 tested78800) (pair tested78801 tested78802)) (pair (pair tested78804 tested78805) (pair tested78807 tested78808))) (pair (pair (pair tested78809 tested78811) (pair tested78814 tested78815)) (pair (pair tested78817 tested78818) (pair tested78820 tested78821)))) (pair (pair (pair (pair tested78824 tested78825) (pair tested78826 tested78827)) (pair (pair tested78829 tested78831) (pair tested78832 tested78833))) (pair (pair (pair tested78835 tested78836) (pair tested78838 tested78840)) (pair (pair tested78841 tested78842) (pair tested78844 tested78845))))) (pair (pair (pair (pair (pair tested78847 tested78849) (pair tested78850 tested78851)) (pair (pair tested78854 tested78856) (pair tested78857 tested78859))) (pair (pair (pair tested78861 tested78863) (pair tested78864 tested78865)) (pair (pair tested78866 tested78868) (pair tested78869 tested78871)))) (pair (pair (pair (pair tested78873 tested78874) (pair tested78875 tested78877)) (pair (pair tested78880 tested78881) (pair tested78883 tested78885))) (pair (pair (pair tested78886 tested78887) (pair tested78889 tested78890)) (pair (pair tested78892 tested78893) (pair tested78896 tested78898)))))) (pair (pair (pair (pair (pair (pair tested78899 tested78900) (pair tested78901 tested78904)) (pair (pair tested78905 tested78906) (pair tested78907 tested78910))) (pair (pair (pair tested78911 tested78913) (pair tested78914 tested78916)) (pair (pair tested78917 tested78919) (pair tested78920 tested78921)))) (pair (pair (pair (pair tested78922 tested78924) (pair tested78925 tested78928)) (pair (pair tested78929 tested78931) (pair tested78932 tested78934))) (pair (pair (pair tested78935 tested78936) (pair tested78937 tested78938)) (pair (pair tested78940 tested78941) (pair tested78945 tested78946))))) (pair (pair (pair (pair (pair tested78947 tested78949) (pair tested78952 tested78953)) (pair (pair tested78954 tested78955) (pair tested78957 tested78960))) (pair (pair (pair tested78961 tested78962) (pair tested78964 tested78965)) (pair (pair tested78967 tested78969) (pair tested78970 tested78972)))) (pair (pair (pair (pair tested78974 tested78976) (pair tested78977 tested78980)) (pair (pair tested78982 tested78984) (pair tested78985 tested78986))) (pair (pair (pair tested78988 tested78990) (pair tested78991 tested78993)) (pair (pair tested78994 tested78995) (pair tested78996 tested78997))))))) (pair (pair (pair (pair (pair (pair (pair tested79000 tested79001) (pair tested79003 tested79005)) (pair (pair tested79006 tested79007) (pair tested79009 tested79010))) (pair (pair (pair tested79012 tested79014) (pair tested79015 tested79017)) (pair (pair tested79018 tested79020) (pair tested79021 tested79024)))) (pair (pair (pair (pair tested79025 tested79026) (pair tested79028 tested79030)) (pair (pair tested79032 tested79033) (pair tested79034 tested79036))) (pair (pair (pair tested79037 tested79039) (pair tested79040 tested79041)) (pair (pair tested79042 tested79044) (pair tested79045 tested79047))))) (pair (pair (pair (pair (pair tested79049 tested79050) (pair tested79051 tested79053)) (pair (pair tested79054 tested79055) (pair tested79057 tested79058))) (pair (pair (pair tested79060 tested79061) (pair tested79064 tested79065)) (pair (pair tested79066 tested79067) (pair tested79070 tested79072)))) (pair (pair (pair (pair tested79073 tested79074) (pair tested79075 tested79078)) (pair (pair tested79080 tested79081) (pair tested79082 tested79084))) (pair (pair (pair tested79085 tested79087) (pair tested79089 tested79090)) (pair (pair tested79092 tested79093) (pair tested79096 tested79097)))))) (pair (pair (pair (pair (pair (pair tested79099 tested79100) (pair tested79102 tested79104)) (pair (pair tested79105 tested79106) (pair tested79108 tested79109))) (pair (pair (pair tested79111 tested79113) (pair tested79114 tested79115)) (pair (pair tested79116 tested79117) (pair tested79120 tested79121)))) (pair (pair (pair (pair tested79123 tested79126) (pair tested79127 tested79129)) (pair (pair tested79130 tested79132) (pair tested79134 tested79135))) (pair (pair (pair tested79137 tested79138) (pair tested79140 tested79141)) (pair (pair tested79143 tested79144) (pair tested79145 tested79147))))) (pair (pair (pair (pair (pair tested79150 tested79151) (pair tested79153 tested79154)) (pair (pair tested79156 tested79157) (pair tested79159 tested79161))) (pair (pair (pair tested79162 tested79164) (pair tested79165 tested79168)) (pair (pair tested79169 tested79170) (pair tested79171 tested79172)))) (pair (pair (pair (pair tested79174 tested79175) (pair tested79176 tested79177)) (pair (pair tested79178 tested79180) (pair tested79181 tested79184))) (pair (pair (pair tested79185 tested79186) (pair tested79187 tested79189)) (pair (pair tested79192 tested79193) (pair tested79195 (pair tested79198 tested79200)))))))))

end A366724.Junco
#print axioms A366724.Junco.page78797

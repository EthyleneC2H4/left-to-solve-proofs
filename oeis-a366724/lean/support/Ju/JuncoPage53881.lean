import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at53881p0 : part 53881 0 = true := by decide +kernel
theorem at53881p1 : part 53881 1 = true := by decide +kernel
theorem at53881p2 : part 53881 2 = true := by decide +kernel
theorem at53881p3 : part 53881 3 = true := by decide +kernel
theorem tested53881 : Done 53881 53882 := one (join at53881p0 at53881p1 at53881p2 at53881p3)
theorem at53882 : batch kept 53882 2 = true := by decide +kernel
theorem tested53882 : Done 53882 53884 := lane at53882
theorem at53884p0 : part 53884 0 = true := by decide +kernel
theorem at53884p1 : part 53884 1 = true := by decide +kernel
theorem at53884p2 : part 53884 2 = true := by decide +kernel
theorem at53884p3 : part 53884 3 = true := by decide +kernel
theorem tested53884 : Done 53884 53885 := one (join at53884p0 at53884p1 at53884p2 at53884p3)
theorem at53885 : job kept 53885 = true := by decide +kernel
theorem tested53885 : Done 53885 53886 := one at53885
theorem at53886 : job kept 53886 = true := by decide +kernel
theorem tested53886 : Done 53886 53887 := one at53886
theorem at53887 : job kept 53887 = true := by decide +kernel
theorem tested53887 : Done 53887 53888 := one at53887
theorem at53888 : job kept 53888 = true := by decide +kernel
theorem tested53888 : Done 53888 53889 := one at53888
theorem at53889p0 : part 53889 0 = true := by decide +kernel
theorem at53889p1 : part 53889 1 = true := by decide +kernel
theorem at53889p2 : part 53889 2 = true := by decide +kernel
theorem at53889p3 : part 53889 3 = true := by decide +kernel
theorem tested53889 : Done 53889 53890 := one (join at53889p0 at53889p1 at53889p2 at53889p3)
theorem at53890 : job kept 53890 = true := by decide +kernel
theorem tested53890 : Done 53890 53891 := one at53890
theorem at53891 : job kept 53891 = true := by decide +kernel
theorem tested53891 : Done 53891 53892 := one at53891
theorem at53892 : job kept 53892 = true := by decide +kernel
theorem tested53892 : Done 53892 53893 := one at53892
theorem at53893 : batch kept 53893 2 = true := by decide +kernel
theorem tested53893 : Done 53893 53895 := lane at53893
theorem at53895 : job kept 53895 = true := by decide +kernel
theorem tested53895 : Done 53895 53896 := one at53895
theorem at53896p0 : part 53896 0 = true := by decide +kernel
theorem at53896p1 : part 53896 1 = true := by decide +kernel
theorem at53896p2 : part 53896 2 = true := by decide +kernel
theorem at53896p3 : part 53896 3 = true := by decide +kernel
theorem tested53896 : Done 53896 53897 := one (join at53896p0 at53896p1 at53896p2 at53896p3)
theorem at53897 : batch kept 53897 2 = true := by decide +kernel
theorem tested53897 : Done 53897 53899 := lane at53897
theorem at53899 : job kept 53899 = true := by decide +kernel
theorem tested53899 : Done 53899 53900 := one at53899
theorem at53900 : job kept 53900 = true := by decide +kernel
theorem tested53900 : Done 53900 53901 := one at53900
theorem at53901 : job kept 53901 = true := by decide +kernel
theorem tested53901 : Done 53901 53902 := one at53901
theorem at53902 : job kept 53902 = true := by decide +kernel
theorem tested53902 : Done 53902 53903 := one at53902
theorem at53903 : job kept 53903 = true := by decide +kernel
theorem tested53903 : Done 53903 53904 := one at53903
theorem at53904 : job kept 53904 = true := by decide +kernel
theorem tested53904 : Done 53904 53905 := one at53904
theorem at53905p0 : part 53905 0 = true := by decide +kernel
theorem at53905p1 : part 53905 1 = true := by decide +kernel
theorem at53905p2 : part 53905 2 = true := by decide +kernel
theorem at53905p3 : part 53905 3 = true := by decide +kernel
theorem tested53905 : Done 53905 53906 := one (join at53905p0 at53905p1 at53905p2 at53905p3)
theorem at53906 : batch kept 53906 2 = true := by decide +kernel
theorem tested53906 : Done 53906 53908 := lane at53906
theorem at53908p0 : part 53908 0 = true := by decide +kernel
theorem at53908p1 : part 53908 1 = true := by decide +kernel
theorem at53908p2 : part 53908 2 = true := by decide +kernel
theorem at53908p3 : part 53908 3 = true := by decide +kernel
theorem tested53908 : Done 53908 53909 := one (join at53908p0 at53908p1 at53908p2 at53908p3)
theorem at53909 : batch kept 53909 2 = true := by decide +kernel
theorem tested53909 : Done 53909 53911 := lane at53909
theorem at53911 : job kept 53911 = true := by decide +kernel
theorem tested53911 : Done 53911 53912 := one at53911
theorem at53912 : job kept 53912 = true := by decide +kernel
theorem tested53912 : Done 53912 53913 := one at53912
theorem at53913 : job kept 53913 = true := by decide +kernel
theorem tested53913 : Done 53913 53914 := one at53913
theorem at53914 : job kept 53914 = true := by decide +kernel
theorem tested53914 : Done 53914 53915 := one at53914
theorem at53915 : job kept 53915 = true := by decide +kernel
theorem tested53915 : Done 53915 53916 := one at53915
theorem at53916p0 : part 53916 0 = true := by decide +kernel
theorem at53916p1 : part 53916 1 = true := by decide +kernel
theorem at53916p2 : part 53916 2 = true := by decide +kernel
theorem at53916p3 : part 53916 3 = true := by decide +kernel
theorem tested53916 : Done 53916 53917 := one (join at53916p0 at53916p1 at53916p2 at53916p3)
theorem at53917 : batch kept 53917 2 = true := by decide +kernel
theorem tested53917 : Done 53917 53919 := lane at53917
theorem at53919 : job kept 53919 = true := by decide +kernel
theorem tested53919 : Done 53919 53920 := one at53919
theorem at53920p0 : part 53920 0 = true := by decide +kernel
theorem at53920p1 : part 53920 1 = true := by decide +kernel
theorem at53920p2 : part 53920 2 = true := by decide +kernel
theorem at53920p3 : part 53920 3 = true := by decide +kernel
theorem tested53920 : Done 53920 53921 := one (join at53920p0 at53920p1 at53920p2 at53920p3)
theorem at53921 : job kept 53921 = true := by decide +kernel
theorem tested53921 : Done 53921 53922 := one at53921
theorem at53922 : job kept 53922 = true := by decide +kernel
theorem tested53922 : Done 53922 53923 := one at53922
theorem at53923 : job kept 53923 = true := by decide +kernel
theorem tested53923 : Done 53923 53924 := one at53923
theorem at53924 : batch kept 53924 2 = true := by decide +kernel
theorem tested53924 : Done 53924 53926 := lane at53924
theorem at53926 : job kept 53926 = true := by decide +kernel
theorem tested53926 : Done 53926 53927 := one at53926
theorem at53927 : batch kept 53927 2 = true := by decide +kernel
theorem tested53927 : Done 53927 53929 := lane at53927
theorem at53929p0 : part 53929 0 = true := by decide +kernel
theorem at53929p1 : part 53929 1 = true := by decide +kernel
theorem at53929p2 : part 53929 2 = true := by decide +kernel
theorem at53929p3 : part 53929 3 = true := by decide +kernel
theorem tested53929 : Done 53929 53930 := one (join at53929p0 at53929p1 at53929p2 at53929p3)
theorem at53930 : batch kept 53930 2 = true := by decide +kernel
theorem tested53930 : Done 53930 53932 := lane at53930
theorem at53932 : job kept 53932 = true := by decide +kernel
theorem tested53932 : Done 53932 53933 := one at53932
theorem at53933 : job kept 53933 = true := by decide +kernel
theorem tested53933 : Done 53933 53934 := one at53933
theorem at53934 : job kept 53934 = true := by decide +kernel
theorem tested53934 : Done 53934 53935 := one at53934
theorem at53935 : job kept 53935 = true := by decide +kernel
theorem tested53935 : Done 53935 53936 := one at53935
theorem at53936 : job kept 53936 = true := by decide +kernel
theorem tested53936 : Done 53936 53937 := one at53936
theorem at53937 : job kept 53937 = true := by decide +kernel
theorem tested53937 : Done 53937 53938 := one at53937
theorem at53938 : job kept 53938 = true := by decide +kernel
theorem tested53938 : Done 53938 53939 := one at53938
theorem at53939 : job kept 53939 = true := by decide +kernel
theorem tested53939 : Done 53939 53940 := one at53939
theorem at53940 : job kept 53940 = true := by decide +kernel
theorem tested53940 : Done 53940 53941 := one at53940
theorem at53941 : job kept 53941 = true := by decide +kernel
theorem tested53941 : Done 53941 53942 := one at53941
theorem at53942 : batch kept 53942 2 = true := by decide +kernel
theorem tested53942 : Done 53942 53944 := lane at53942
theorem at53944p0 : part 53944 0 = true := by decide +kernel
theorem at53944p1 : part 53944 1 = true := by decide +kernel
theorem at53944p2 : part 53944 2 = true := by decide +kernel
theorem at53944p3 : part 53944 3 = true := by decide +kernel
theorem tested53944 : Done 53944 53945 := one (join at53944p0 at53944p1 at53944p2 at53944p3)
theorem at53945 : job kept 53945 = true := by decide +kernel
theorem tested53945 : Done 53945 53946 := one at53945
theorem at53946 : job kept 53946 = true := by decide +kernel
theorem tested53946 : Done 53946 53947 := one at53946
theorem at53947 : batch kept 53947 2 = true := by decide +kernel
theorem tested53947 : Done 53947 53949 := lane at53947
theorem at53949 : job kept 53949 = true := by decide +kernel
theorem tested53949 : Done 53949 53950 := one at53949
theorem at53950p0 : part 53950 0 = true := by decide +kernel
theorem at53950p1 : part 53950 1 = true := by decide +kernel
theorem at53950p2 : part 53950 2 = true := by decide +kernel
theorem at53950p3 : part 53950 3 = true := by decide +kernel
theorem tested53950 : Done 53950 53951 := one (join at53950p0 at53950p1 at53950p2 at53950p3)
theorem at53951 : job kept 53951 = true := by decide +kernel
theorem tested53951 : Done 53951 53952 := one at53951
theorem at53952 : job kept 53952 = true := by decide +kernel
theorem tested53952 : Done 53952 53953 := one at53952
theorem at53953 : job kept 53953 = true := by decide +kernel
theorem tested53953 : Done 53953 53954 := one at53953
theorem at53954 : batch kept 53954 2 = true := by decide +kernel
theorem tested53954 : Done 53954 53956 := lane at53954
theorem at53956p0 : part 53956 0 = true := by decide +kernel
theorem at53956p1 : part 53956 1 = true := by decide +kernel
theorem at53956p2 : part 53956 2 = true := by decide +kernel
theorem at53956p3 : part 53956 3 = true := by decide +kernel
theorem tested53956 : Done 53956 53957 := one (join at53956p0 at53956p1 at53956p2 at53956p3)
theorem at53957 : batch kept 53957 2 = true := by decide +kernel
theorem tested53957 : Done 53957 53959 := lane at53957
theorem at53959 : job kept 53959 = true := by decide +kernel
theorem tested53959 : Done 53959 53960 := one at53959
theorem at53960 : job kept 53960 = true := by decide +kernel
theorem tested53960 : Done 53960 53961 := one at53960
theorem at53961p0 : part 53961 0 = true := by decide +kernel
theorem at53961p1 : part 53961 1 = true := by decide +kernel
theorem at53961p2 : part 53961 2 = true := by decide +kernel
theorem at53961p3 : part 53961 3 = true := by decide +kernel
theorem tested53961 : Done 53961 53962 := one (join at53961p0 at53961p1 at53961p2 at53961p3)
theorem at53962 : job kept 53962 = true := by decide +kernel
theorem tested53962 : Done 53962 53963 := one at53962
theorem at53963 : job kept 53963 = true := by decide +kernel
theorem tested53963 : Done 53963 53964 := one at53963
theorem at53964p0 : part 53964 0 = true := by decide +kernel
theorem at53964p1 : part 53964 1 = true := by decide +kernel
theorem at53964p2 : part 53964 2 = true := by decide +kernel
theorem at53964p3 : part 53964 3 = true := by decide +kernel
theorem tested53964 : Done 53964 53965 := one (join at53964p0 at53964p1 at53964p2 at53964p3)
theorem at53965 : job kept 53965 = true := by decide +kernel
theorem tested53965 : Done 53965 53966 := one at53965
theorem at53966 : batch kept 53966 2 = true := by decide +kernel
theorem tested53966 : Done 53966 53968 := lane at53966
theorem at53968 : job kept 53968 = true := by decide +kernel
theorem tested53968 : Done 53968 53969 := one at53968
theorem at53969 : job kept 53969 = true := by decide +kernel
theorem tested53969 : Done 53969 53970 := one at53969
theorem at53970 : job kept 53970 = true := by decide +kernel
theorem tested53970 : Done 53970 53971 := one at53970
theorem at53971 : job kept 53971 = true := by decide +kernel
theorem tested53971 : Done 53971 53972 := one at53971
theorem at53972 : batch kept 53972 2 = true := by decide +kernel
theorem tested53972 : Done 53972 53974 := lane at53972
theorem at53974 : job kept 53974 = true := by decide +kernel
theorem tested53974 : Done 53974 53975 := one at53974
theorem at53975 : job kept 53975 = true := by decide +kernel
theorem tested53975 : Done 53975 53976 := one at53975
theorem at53976p0 : part 53976 0 = true := by decide +kernel
theorem at53976p1 : part 53976 1 = true := by decide +kernel
theorem at53976p2 : part 53976 2 = true := by decide +kernel
theorem at53976p3 : part 53976 3 = true := by decide +kernel
theorem tested53976 : Done 53976 53977 := one (join at53976p0 at53976p1 at53976p2 at53976p3)
theorem at53977 : job kept 53977 = true := by decide +kernel
theorem tested53977 : Done 53977 53978 := one at53977
theorem at53978 : job kept 53978 = true := by decide +kernel
theorem tested53978 : Done 53978 53979 := one at53978
theorem at53979 : job kept 53979 = true := by decide +kernel
theorem tested53979 : Done 53979 53980 := one at53979
theorem at53980 : job kept 53980 = true := by decide +kernel
theorem tested53980 : Done 53980 53981 := one at53980
theorem at53981 : batch kept 53981 2 = true := by decide +kernel
theorem tested53981 : Done 53981 53983 := lane at53981
theorem at53983 : job kept 53983 = true := by decide +kernel
theorem tested53983 : Done 53983 53984 := one at53983
theorem at53984 : job kept 53984 = true := by decide +kernel
theorem tested53984 : Done 53984 53985 := one at53984
theorem at53985p0 : part 53985 0 = true := by decide +kernel
theorem at53985p1 : part 53985 1 = true := by decide +kernel
theorem at53985p2 : part 53985 2 = true := by decide +kernel
theorem at53985p3 : part 53985 3 = true := by decide +kernel
theorem tested53985 : Done 53985 53986 := one (join at53985p0 at53985p1 at53985p2 at53985p3)
theorem at53986p0 : part 53986 0 = true := by decide +kernel
theorem at53986p1 : part 53986 1 = true := by decide +kernel
theorem at53986p2 : part 53986 2 = true := by decide +kernel
theorem at53986p3 : part 53986 3 = true := by decide +kernel
theorem tested53986 : Done 53986 53987 := one (join at53986p0 at53986p1 at53986p2 at53986p3)
theorem at53987 : job kept 53987 = true := by decide +kernel
theorem tested53987 : Done 53987 53988 := one at53987
theorem at53988 : job kept 53988 = true := by decide +kernel
theorem tested53988 : Done 53988 53989 := one at53988
theorem at53989 : job kept 53989 = true := by decide +kernel
theorem tested53989 : Done 53989 53990 := one at53989
theorem at53990 : batch kept 53990 2 = true := by decide +kernel
theorem tested53990 : Done 53990 53992 := lane at53990
theorem at53992p0 : part 53992 0 = true := by decide +kernel
theorem at53992p1 : part 53992 1 = true := by decide +kernel
theorem at53992p2 : part 53992 2 = true := by decide +kernel
theorem at53992p3 : part 53992 3 = true := by decide +kernel
theorem tested53992 : Done 53992 53993 := one (join at53992p0 at53992p1 at53992p2 at53992p3)
theorem at53993 : job kept 53993 = true := by decide +kernel
theorem tested53993 : Done 53993 53994 := one at53993
theorem at53994 : job kept 53994 = true := by decide +kernel
theorem tested53994 : Done 53994 53995 := one at53994
theorem at53995 : job kept 53995 = true := by decide +kernel
theorem tested53995 : Done 53995 53996 := one at53995
theorem at53996 : batch kept 53996 2 = true := by decide +kernel
theorem tested53996 : Done 53996 53998 := lane at53996
theorem at53998 : job kept 53998 = true := by decide +kernel
theorem tested53998 : Done 53998 53999 := one at53998
theorem at53999 : job kept 53999 = true := by decide +kernel
theorem tested53999 : Done 53999 54000 := one at53999
theorem at54000 : job kept 54000 = true := by decide +kernel
theorem tested54000 : Done 54000 54001 := one at54000
theorem at54001p0 : part 54001 0 = true := by decide +kernel
theorem at54001p1 : part 54001 1 = true := by decide +kernel
theorem at54001p2 : part 54001 2 = true := by decide +kernel
theorem at54001p3 : part 54001 3 = true := by decide +kernel
theorem tested54001 : Done 54001 54002 := one (join at54001p0 at54001p1 at54001p2 at54001p3)
theorem at54002 : batch kept 54002 2 = true := by decide +kernel
theorem tested54002 : Done 54002 54004 := lane at54002
theorem at54004p0 : part 54004 0 = true := by decide +kernel
theorem at54004p1 : part 54004 1 = true := by decide +kernel
theorem at54004p2 : part 54004 2 = true := by decide +kernel
theorem at54004p3 : part 54004 3 = true := by decide +kernel
theorem tested54004 : Done 54004 54005 := one (join at54004p0 at54004p1 at54004p2 at54004p3)
theorem at54005 : job kept 54005 = true := by decide +kernel
theorem tested54005 : Done 54005 54006 := one at54005
theorem at54006 : job kept 54006 = true := by decide +kernel
theorem tested54006 : Done 54006 54007 := one at54006
theorem at54007 : batch kept 54007 2 = true := by decide +kernel
theorem tested54007 : Done 54007 54009 := lane at54007
theorem at54009 : job kept 54009 = true := by decide +kernel
theorem tested54009 : Done 54009 54010 := one at54009
theorem at54010 : job kept 54010 = true := by decide +kernel
theorem tested54010 : Done 54010 54011 := one at54010
theorem at54011 : batch kept 54011 2 = true := by decide +kernel
theorem tested54011 : Done 54011 54013 := lane at54011
theorem at54013 : job kept 54013 = true := by decide +kernel
theorem tested54013 : Done 54013 54014 := one at54013
theorem at54014 : batch kept 54014 2 = true := by decide +kernel
theorem tested54014 : Done 54014 54016 := lane at54014
theorem at54016p0 : part 54016 0 = true := by decide +kernel
theorem at54016p1 : part 54016 1 = true := by decide +kernel
theorem at54016p2 : part 54016 2 = true := by decide +kernel
theorem at54016p3 : part 54016 3 = true := by decide +kernel
theorem tested54016 : Done 54016 54017 := one (join at54016p0 at54016p1 at54016p2 at54016p3)
theorem at54017 : job kept 54017 = true := by decide +kernel
theorem tested54017 : Done 54017 54018 := one at54017
theorem at54018 : job kept 54018 = true := by decide +kernel
theorem tested54018 : Done 54018 54019 := one at54018
theorem at54019 : job kept 54019 = true := by decide +kernel
theorem tested54019 : Done 54019 54020 := one at54019
theorem at54020 : job kept 54020 = true := by decide +kernel
theorem tested54020 : Done 54020 54021 := one at54020
theorem at54021 : job kept 54021 = true := by decide +kernel
theorem tested54021 : Done 54021 54022 := one at54021
theorem at54022 : batch kept 54022 2 = true := by decide +kernel
theorem tested54022 : Done 54022 54024 := lane at54022
theorem at54024 : job kept 54024 = true := by decide +kernel
theorem tested54024 : Done 54024 54025 := one at54024
theorem at54025p0 : part 54025 0 = true := by decide +kernel
theorem at54025p1 : part 54025 1 = true := by decide +kernel
theorem at54025p2 : part 54025 2 = true := by decide +kernel
theorem at54025p3 : part 54025 3 = true := by decide +kernel
theorem tested54025 : Done 54025 54026 := one (join at54025p0 at54025p1 at54025p2 at54025p3)
theorem at54026 : batch kept 54026 2 = true := by decide +kernel
theorem tested54026 : Done 54026 54028 := lane at54026
theorem at54028p0 : part 54028 0 = true := by decide +kernel
theorem at54028p1 : part 54028 1 = true := by decide +kernel
theorem at54028p2 : part 54028 2 = true := by decide +kernel
theorem at54028p3 : part 54028 3 = true := by decide +kernel
theorem tested54028 : Done 54028 54029 := one (join at54028p0 at54028p1 at54028p2 at54028p3)
theorem at54029 : batch kept 54029 2 = true := by decide +kernel
theorem tested54029 : Done 54029 54031 := lane at54029
theorem at54031 : job kept 54031 = true := by decide +kernel
theorem tested54031 : Done 54031 54032 := one at54031
theorem at54032 : job kept 54032 = true := by decide +kernel
theorem tested54032 : Done 54032 54033 := one at54032
theorem at54033 : job kept 54033 = true := by decide +kernel
theorem tested54033 : Done 54033 54034 := one at54033
theorem at54034p0 : part 54034 0 = true := by decide +kernel
theorem at54034p1 : part 54034 1 = true := by decide +kernel
theorem at54034p2 : part 54034 2 = true := by decide +kernel
theorem at54034p3 : part 54034 3 = true := by decide +kernel
theorem tested54034 : Done 54034 54035 := one (join at54034p0 at54034p1 at54034p2 at54034p3)
theorem at54035 : job kept 54035 = true := by decide +kernel
theorem tested54035 : Done 54035 54036 := one at54035
theorem at54036 : job kept 54036 = true := by decide +kernel
theorem tested54036 : Done 54036 54037 := one at54036
theorem at54037 : batch kept 54037 2 = true := by decide +kernel
theorem tested54037 : Done 54037 54039 := lane at54037
theorem at54039 : job kept 54039 = true := by decide +kernel
theorem tested54039 : Done 54039 54040 := one at54039
theorem at54040 : job kept 54040 = true := by decide +kernel
theorem tested54040 : Done 54040 54041 := one at54040
theorem at54041 : job kept 54041 = true := by decide +kernel
theorem tested54041 : Done 54041 54042 := one at54041
theorem at54042 : job kept 54042 = true := by decide +kernel
theorem tested54042 : Done 54042 54043 := one at54042
theorem at54043 : batch kept 54043 2 = true := by decide +kernel
theorem tested54043 : Done 54043 54045 := lane at54043
theorem at54045 : job kept 54045 = true := by decide +kernel
theorem tested54045 : Done 54045 54046 := one at54045
theorem at54046p0 : part 54046 0 = true := by decide +kernel
theorem at54046p1 : part 54046 1 = true := by decide +kernel
theorem at54046p2 : part 54046 2 = true := by decide +kernel
theorem at54046p3 : part 54046 3 = true := by decide +kernel
theorem tested54046 : Done 54046 54047 := one (join at54046p0 at54046p1 at54046p2 at54046p3)
theorem at54047 : job kept 54047 = true := by decide +kernel
theorem tested54047 : Done 54047 54048 := one at54047
theorem at54048 : job kept 54048 = true := by decide +kernel
theorem tested54048 : Done 54048 54049 := one at54048
theorem at54049p0 : part 54049 0 = true := by decide +kernel
theorem at54049p1 : part 54049 1 = true := by decide +kernel
theorem at54049p2 : part 54049 2 = true := by decide +kernel
theorem at54049p3 : part 54049 3 = true := by decide +kernel
theorem tested54049 : Done 54049 54050 := one (join at54049p0 at54049p1 at54049p2 at54049p3)
theorem at54050 : batch kept 54050 2 = true := by decide +kernel
theorem tested54050 : Done 54050 54052 := lane at54050
theorem at54052 : job kept 54052 = true := by decide +kernel
theorem tested54052 : Done 54052 54053 := one at54052
theorem at54053 : job kept 54053 = true := by decide +kernel
theorem tested54053 : Done 54053 54054 := one at54053
theorem at54054 : job kept 54054 = true := by decide +kernel
theorem tested54054 : Done 54054 54055 := one at54054
theorem at54055 : job kept 54055 = true := by decide +kernel
theorem tested54055 : Done 54055 54056 := one at54055
theorem at54056 : job kept 54056 = true := by decide +kernel
theorem tested54056 : Done 54056 54057 := one at54056
theorem at54057 : job kept 54057 = true := by decide +kernel
theorem tested54057 : Done 54057 54058 := one at54057
theorem at54058 : job kept 54058 = true := by decide +kernel
theorem tested54058 : Done 54058 54059 := one at54058
theorem at54059 : job kept 54059 = true := by decide +kernel
theorem tested54059 : Done 54059 54060 := one at54059
theorem at54060p0 : part 54060 0 = true := by decide +kernel
theorem at54060p1 : part 54060 1 = true := by decide +kernel
theorem at54060p2 : part 54060 2 = true := by decide +kernel
theorem at54060p3 : part 54060 3 = true := by decide +kernel
theorem tested54060 : Done 54060 54061 := one (join at54060p0 at54060p1 at54060p2 at54060p3)
theorem at54061 : job kept 54061 = true := by decide +kernel
theorem tested54061 : Done 54061 54062 := one at54061
theorem at54062 : batch kept 54062 2 = true := by decide +kernel
theorem tested54062 : Done 54062 54064 := lane at54062
theorem at54064p0 : part 54064 0 = true := by decide +kernel
theorem at54064p1 : part 54064 1 = true := by decide +kernel
theorem at54064p2 : part 54064 2 = true := by decide +kernel
theorem at54064p3 : part 54064 3 = true := by decide +kernel
theorem tested54064 : Done 54064 54065 := one (join at54064p0 at54064p1 at54064p2 at54064p3)
theorem at54065 : job kept 54065 = true := by decide +kernel
theorem tested54065 : Done 54065 54066 := one at54065
theorem at54066 : job kept 54066 = true := by decide +kernel
theorem tested54066 : Done 54066 54067 := one at54066
theorem at54067 : batch kept 54067 2 = true := by decide +kernel
theorem tested54067 : Done 54067 54069 := lane at54067
theorem at54069 : job kept 54069 = true := by decide +kernel
theorem tested54069 : Done 54069 54070 := one at54069
theorem at54070p0 : part 54070 0 = true := by decide +kernel
theorem at54070p1 : part 54070 1 = true := by decide +kernel
theorem at54070p2 : part 54070 2 = true := by decide +kernel
theorem at54070p3 : part 54070 3 = true := by decide +kernel
theorem tested54070 : Done 54070 54071 := one (join at54070p0 at54070p1 at54070p2 at54070p3)
theorem at54071 : batch kept 54071 2 = true := by decide +kernel
theorem tested54071 : Done 54071 54073 := lane at54071
theorem at54073 : job kept 54073 = true := by decide +kernel
theorem tested54073 : Done 54073 54074 := one at54073
theorem at54074 : batch kept 54074 2 = true := by decide +kernel
theorem tested54074 : Done 54074 54076 := lane at54074
theorem at54076p0 : part 54076 0 = true := by decide +kernel
theorem at54076p1 : part 54076 1 = true := by decide +kernel
theorem at54076p2 : part 54076 2 = true := by decide +kernel
theorem at54076p3 : part 54076 3 = true := by decide +kernel
theorem tested54076 : Done 54076 54077 := one (join at54076p0 at54076p1 at54076p2 at54076p3)
theorem at54077 : batch kept 54077 2 = true := by decide +kernel
theorem tested54077 : Done 54077 54079 := lane at54077
theorem at54079 : job kept 54079 = true := by decide +kernel
theorem tested54079 : Done 54079 54080 := one at54079
theorem at54080 : job kept 54080 = true := by decide +kernel
theorem tested54080 : Done 54080 54081 := one at54080
theorem at54081p0 : part 54081 0 = true := by decide +kernel
theorem at54081p1 : part 54081 1 = true := by decide +kernel
theorem at54081p2 : part 54081 2 = true := by decide +kernel
theorem at54081p3 : part 54081 3 = true := by decide +kernel
theorem tested54081 : Done 54081 54082 := one (join at54081p0 at54081p1 at54081p2 at54081p3)
theorem at54082 : job kept 54082 = true := by decide +kernel
theorem tested54082 : Done 54082 54083 := one at54082
theorem at54083 : job kept 54083 = true := by decide +kernel
theorem tested54083 : Done 54083 54084 := one at54083
theorem at54084p0 : part 54084 0 = true := by decide +kernel
theorem at54084p1 : part 54084 1 = true := by decide +kernel
theorem at54084p2 : part 54084 2 = true := by decide +kernel
theorem at54084p3 : part 54084 3 = true := by decide +kernel
theorem tested54084 : Done 54084 54085 := one (join at54084p0 at54084p1 at54084p2 at54084p3)
theorem at54085 : batch kept 54085 2 = true := by decide +kernel
theorem tested54085 : Done 54085 54087 := lane at54085
theorem at54087 : job kept 54087 = true := by decide +kernel
theorem tested54087 : Done 54087 54088 := one at54087
theorem at54088p0 : part 54088 0 = true := by decide +kernel
theorem at54088p1 : part 54088 1 = true := by decide +kernel
theorem at54088p2 : part 54088 2 = true := by decide +kernel
theorem at54088p3 : part 54088 3 = true := by decide +kernel
theorem tested54088 : Done 54088 54089 := one (join at54088p0 at54088p1 at54088p2 at54088p3)
theorem at54089 : job kept 54089 = true := by decide +kernel
theorem tested54089 : Done 54089 54090 := one at54089
theorem at54090 : job kept 54090 = true := by decide +kernel
theorem tested54090 : Done 54090 54091 := one at54090
theorem at54091 : job kept 54091 = true := by decide +kernel
theorem tested54091 : Done 54091 54092 := one at54091
theorem at54092 : batch kept 54092 2 = true := by decide +kernel
theorem tested54092 : Done 54092 54094 := lane at54092
theorem at54094 : job kept 54094 = true := by decide +kernel
theorem tested54094 : Done 54094 54095 := one at54094
theorem at54095 : job kept 54095 = true := by decide +kernel
theorem tested54095 : Done 54095 54096 := one at54095
theorem at54096 : job kept 54096 = true := by decide +kernel
theorem tested54096 : Done 54096 54097 := one at54096
theorem at54097p0 : part 54097 0 = true := by decide +kernel
theorem at54097p1 : part 54097 1 = true := by decide +kernel
theorem at54097p2 : part 54097 2 = true := by decide +kernel
theorem at54097p3 : part 54097 3 = true := by decide +kernel
theorem tested54097 : Done 54097 54098 := one (join at54097p0 at54097p1 at54097p2 at54097p3)
theorem at54098 : batch kept 54098 2 = true := by decide +kernel
theorem tested54098 : Done 54098 54100 := lane at54098
theorem at54100p0 : part 54100 0 = true := by decide +kernel
theorem at54100p1 : part 54100 1 = true := by decide +kernel
theorem at54100p2 : part 54100 2 = true := by decide +kernel
theorem at54100p3 : part 54100 3 = true := by decide +kernel
theorem tested54100 : Done 54100 54101 := one (join at54100p0 at54100p1 at54100p2 at54100p3)
theorem at54101 : batch kept 54101 2 = true := by decide +kernel
theorem tested54101 : Done 54101 54103 := lane at54101
theorem at54103 : job kept 54103 = true := by decide +kernel
theorem tested54103 : Done 54103 54104 := one at54103
theorem at54104 : job kept 54104 = true := by decide +kernel
theorem tested54104 : Done 54104 54105 := one at54104
theorem at54105p0 : part 54105 0 = true := by decide +kernel
theorem at54105p1 : part 54105 1 = true := by decide +kernel
theorem at54105p2 : part 54105 2 = true := by decide +kernel
theorem at54105p3 : part 54105 3 = true := by decide +kernel
theorem tested54105 : Done 54105 54106 := one (join at54105p0 at54105p1 at54105p2 at54105p3)
theorem at54106 : job kept 54106 = true := by decide +kernel
theorem tested54106 : Done 54106 54107 := one at54106
theorem at54107 : batch kept 54107 2 = true := by decide +kernel
theorem tested54107 : Done 54107 54109 := lane at54107
theorem at54109 : job kept 54109 = true := by decide +kernel
theorem tested54109 : Done 54109 54110 := one at54109
theorem at54110 : batch kept 54110 2 = true := by decide +kernel
theorem tested54110 : Done 54110 54112 := lane at54110
theorem at54112p0 : part 54112 0 = true := by decide +kernel
theorem at54112p1 : part 54112 1 = true := by decide +kernel
theorem at54112p2 : part 54112 2 = true := by decide +kernel
theorem at54112p3 : part 54112 3 = true := by decide +kernel
theorem tested54112 : Done 54112 54113 := one (join at54112p0 at54112p1 at54112p2 at54112p3)

theorem page53881 : Done 53881 54113 :=
  (pair (pair (pair (pair (pair (pair (pair tested53881 (pair tested53882 tested53884)) (pair tested53885 (pair tested53886 tested53887))) (pair (pair tested53888 (pair tested53889 tested53890)) (pair tested53891 (pair tested53892 tested53893)))) (pair (pair (pair tested53895 (pair tested53896 tested53897)) (pair tested53899 (pair tested53900 tested53901))) (pair (pair tested53902 (pair tested53903 tested53904)) (pair tested53905 (pair tested53906 tested53908))))) (pair (pair (pair (pair tested53909 (pair tested53911 tested53912)) (pair tested53913 (pair tested53914 tested53915))) (pair (pair tested53916 (pair tested53917 tested53919)) (pair tested53920 (pair tested53921 tested53922)))) (pair (pair (pair tested53923 (pair tested53924 tested53926)) (pair tested53927 (pair tested53929 tested53930))) (pair (pair tested53932 (pair tested53933 tested53934)) (pair tested53935 (pair tested53936 tested53937)))))) (pair (pair (pair (pair (pair tested53938 (pair tested53939 tested53940)) (pair tested53941 (pair tested53942 tested53944))) (pair (pair tested53945 (pair tested53946 tested53947)) (pair tested53949 (pair tested53950 tested53951)))) (pair (pair (pair tested53952 (pair tested53953 tested53954)) (pair tested53956 (pair tested53957 tested53959))) (pair (pair tested53960 (pair tested53961 tested53962)) (pair tested53963 (pair tested53964 tested53965))))) (pair (pair (pair (pair tested53966 (pair tested53968 tested53969)) (pair tested53970 (pair tested53971 tested53972))) (pair (pair tested53974 (pair tested53975 tested53976)) (pair tested53977 (pair tested53978 tested53979)))) (pair (pair (pair tested53980 (pair tested53981 tested53983)) (pair tested53984 (pair tested53985 tested53986))) (pair (pair tested53987 (pair tested53988 tested53989)) (pair tested53990 (pair tested53992 tested53993))))))) (pair (pair (pair (pair (pair (pair tested53994 (pair tested53995 tested53996)) (pair tested53998 (pair tested53999 tested54000))) (pair (pair tested54001 (pair tested54002 tested54004)) (pair tested54005 (pair tested54006 tested54007)))) (pair (pair (pair tested54009 (pair tested54010 tested54011)) (pair tested54013 (pair tested54014 tested54016))) (pair (pair tested54017 (pair tested54018 tested54019)) (pair tested54020 (pair tested54021 tested54022))))) (pair (pair (pair (pair tested54024 (pair tested54025 tested54026)) (pair tested54028 (pair tested54029 tested54031))) (pair (pair tested54032 (pair tested54033 tested54034)) (pair tested54035 (pair tested54036 tested54037)))) (pair (pair (pair tested54039 (pair tested54040 tested54041)) (pair tested54042 (pair tested54043 tested54045))) (pair (pair tested54046 (pair tested54047 tested54048)) (pair tested54049 (pair tested54050 tested54052)))))) (pair (pair (pair (pair (pair tested54053 (pair tested54054 tested54055)) (pair tested54056 (pair tested54057 tested54058))) (pair (pair tested54059 (pair tested54060 tested54061)) (pair tested54062 (pair tested54064 tested54065)))) (pair (pair (pair tested54066 (pair tested54067 tested54069)) (pair tested54070 (pair tested54071 tested54073))) (pair (pair tested54074 (pair tested54076 tested54077)) (pair tested54079 (pair tested54080 tested54081))))) (pair (pair (pair (pair tested54082 (pair tested54083 tested54084)) (pair tested54085 (pair tested54087 tested54088))) (pair (pair tested54089 (pair tested54090 tested54091)) (pair tested54092 (pair tested54094 tested54095)))) (pair (pair (pair tested54096 (pair tested54097 tested54098)) (pair tested54100 (pair tested54101 tested54103))) (pair (pair tested54104 (pair tested54105 tested54106)) (pair (pair tested54107 tested54109) (pair tested54110 tested54112))))))))

end A366724.Junco
#print axioms A366724.Junco.page53881

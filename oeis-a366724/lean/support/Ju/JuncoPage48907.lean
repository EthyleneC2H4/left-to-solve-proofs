import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at48907 : batch kept 48907 2 = true := by decide +kernel
theorem tested48907 : Done 48907 48909 := lane at48907
theorem at48909 : job kept 48909 = true := by decide +kernel
theorem tested48909 : Done 48909 48910 := one at48909
theorem at48910p0 : part 48910 0 = true := by decide +kernel
theorem at48910p1 : part 48910 1 = true := by decide +kernel
theorem at48910p2 : part 48910 2 = true := by decide +kernel
theorem at48910p3 : part 48910 3 = true := by decide +kernel
theorem tested48910 : Done 48910 48911 := one (join at48910p0 at48910p1 at48910p2 at48910p3)
theorem at48911 : job kept 48911 = true := by decide +kernel
theorem tested48911 : Done 48911 48912 := one at48911
theorem at48912 : job kept 48912 = true := by decide +kernel
theorem tested48912 : Done 48912 48913 := one at48912
theorem at48913 : job kept 48913 = true := by decide +kernel
theorem tested48913 : Done 48913 48914 := one at48913
theorem at48914 : batch kept 48914 2 = true := by decide +kernel
theorem tested48914 : Done 48914 48916 := lane at48914
theorem at48916p0 : part 48916 0 = true := by decide +kernel
theorem at48916p1 : part 48916 1 = true := by decide +kernel
theorem at48916p2 : part 48916 2 = true := by decide +kernel
theorem at48916p3 : part 48916 3 = true := by decide +kernel
theorem tested48916 : Done 48916 48917 := one (join at48916p0 at48916p1 at48916p2 at48916p3)
theorem at48917 : batch kept 48917 2 = true := by decide +kernel
theorem tested48917 : Done 48917 48919 := lane at48917
theorem at48919 : job kept 48919 = true := by decide +kernel
theorem tested48919 : Done 48919 48920 := one at48919
theorem at48920 : job kept 48920 = true := by decide +kernel
theorem tested48920 : Done 48920 48921 := one at48920
theorem at48921p0 : part 48921 0 = true := by decide +kernel
theorem at48921p1 : part 48921 1 = true := by decide +kernel
theorem at48921p2 : part 48921 2 = true := by decide +kernel
theorem at48921p3 : part 48921 3 = true := by decide +kernel
theorem tested48921 : Done 48921 48922 := one (join at48921p0 at48921p1 at48921p2 at48921p3)
theorem at48922 : job kept 48922 = true := by decide +kernel
theorem tested48922 : Done 48922 48923 := one at48922
theorem at48923 : job kept 48923 = true := by decide +kernel
theorem tested48923 : Done 48923 48924 := one at48923
theorem at48924p0 : part 48924 0 = true := by decide +kernel
theorem at48924p1 : part 48924 1 = true := by decide +kernel
theorem at48924p2 : part 48924 2 = true := by decide +kernel
theorem at48924p3 : part 48924 3 = true := by decide +kernel
theorem tested48924 : Done 48924 48925 := one (join at48924p0 at48924p1 at48924p2 at48924p3)
theorem at48925 : job kept 48925 = true := by decide +kernel
theorem tested48925 : Done 48925 48926 := one at48925
theorem at48926 : batch kept 48926 2 = true := by decide +kernel
theorem tested48926 : Done 48926 48928 := lane at48926
theorem at48928 : job kept 48928 = true := by decide +kernel
theorem tested48928 : Done 48928 48929 := one at48928
theorem at48929 : job kept 48929 = true := by decide +kernel
theorem tested48929 : Done 48929 48930 := one at48929
theorem at48930 : job kept 48930 = true := by decide +kernel
theorem tested48930 : Done 48930 48931 := one at48930
theorem at48931 : job kept 48931 = true := by decide +kernel
theorem tested48931 : Done 48931 48932 := one at48931
theorem at48932 : batch kept 48932 2 = true := by decide +kernel
theorem tested48932 : Done 48932 48934 := lane at48932
theorem at48934 : job kept 48934 = true := by decide +kernel
theorem tested48934 : Done 48934 48935 := one at48934
theorem at48935 : job kept 48935 = true := by decide +kernel
theorem tested48935 : Done 48935 48936 := one at48935
theorem at48936p0 : part 48936 0 = true := by decide +kernel
theorem at48936p1 : part 48936 1 = true := by decide +kernel
theorem at48936p2 : part 48936 2 = true := by decide +kernel
theorem at48936p3 : part 48936 3 = true := by decide +kernel
theorem tested48936 : Done 48936 48937 := one (join at48936p0 at48936p1 at48936p2 at48936p3)
theorem at48937 : job kept 48937 = true := by decide +kernel
theorem tested48937 : Done 48937 48938 := one at48937
theorem at48938 : job kept 48938 = true := by decide +kernel
theorem tested48938 : Done 48938 48939 := one at48938
theorem at48939 : job kept 48939 = true := by decide +kernel
theorem tested48939 : Done 48939 48940 := one at48939
theorem at48940p0 : part 48940 0 = true := by decide +kernel
theorem at48940p1 : part 48940 1 = true := by decide +kernel
theorem at48940p2 : part 48940 2 = true := by decide +kernel
theorem at48940p3 : part 48940 3 = true := by decide +kernel
theorem tested48940 : Done 48940 48941 := one (join at48940p0 at48940p1 at48940p2 at48940p3)
theorem at48941 : batch kept 48941 2 = true := by decide +kernel
theorem tested48941 : Done 48941 48943 := lane at48941
theorem at48943 : job kept 48943 = true := by decide +kernel
theorem tested48943 : Done 48943 48944 := one at48943
theorem at48944 : job kept 48944 = true := by decide +kernel
theorem tested48944 : Done 48944 48945 := one at48944
theorem at48945p0 : part 48945 0 = true := by decide +kernel
theorem at48945p1 : part 48945 1 = true := by decide +kernel
theorem at48945p2 : part 48945 2 = true := by decide +kernel
theorem at48945p3 : part 48945 3 = true := by decide +kernel
theorem tested48945 : Done 48945 48946 := one (join at48945p0 at48945p1 at48945p2 at48945p3)
theorem at48946p0 : part 48946 0 = true := by decide +kernel
theorem at48946p1 : part 48946 1 = true := by decide +kernel
theorem at48946p2 : part 48946 2 = true := by decide +kernel
theorem at48946p3 : part 48946 3 = true := by decide +kernel
theorem tested48946 : Done 48946 48947 := one (join at48946p0 at48946p1 at48946p2 at48946p3)
theorem at48947 : job kept 48947 = true := by decide +kernel
theorem tested48947 : Done 48947 48948 := one at48947
theorem at48948 : job kept 48948 = true := by decide +kernel
theorem tested48948 : Done 48948 48949 := one at48948
theorem at48949 : job kept 48949 = true := by decide +kernel
theorem tested48949 : Done 48949 48950 := one at48949
theorem at48950 : batch kept 48950 2 = true := by decide +kernel
theorem tested48950 : Done 48950 48952 := lane at48950
theorem at48952p0 : part 48952 0 = true := by decide +kernel
theorem at48952p1 : part 48952 1 = true := by decide +kernel
theorem at48952p2 : part 48952 2 = true := by decide +kernel
theorem at48952p3 : part 48952 3 = true := by decide +kernel
theorem tested48952 : Done 48952 48953 := one (join at48952p0 at48952p1 at48952p2 at48952p3)
theorem at48953 : job kept 48953 = true := by decide +kernel
theorem tested48953 : Done 48953 48954 := one at48953
theorem at48954 : job kept 48954 = true := by decide +kernel
theorem tested48954 : Done 48954 48955 := one at48954
theorem at48955 : job kept 48955 = true := by decide +kernel
theorem tested48955 : Done 48955 48956 := one at48955
theorem at48956 : job kept 48956 = true := by decide +kernel
theorem tested48956 : Done 48956 48957 := one at48956
theorem at48957 : job kept 48957 = true := by decide +kernel
theorem tested48957 : Done 48957 48958 := one at48957
theorem at48958 : job kept 48958 = true := by decide +kernel
theorem tested48958 : Done 48958 48959 := one at48958
theorem at48959 : job kept 48959 = true := by decide +kernel
theorem tested48959 : Done 48959 48960 := one at48959
theorem at48960 : job kept 48960 = true := by decide +kernel
theorem tested48960 : Done 48960 48961 := one at48960
theorem at48961p0 : part 48961 0 = true := by decide +kernel
theorem at48961p1 : part 48961 1 = true := by decide +kernel
theorem at48961p2 : part 48961 2 = true := by decide +kernel
theorem at48961p3 : part 48961 3 = true := by decide +kernel
theorem tested48961 : Done 48961 48962 := one (join at48961p0 at48961p1 at48961p2 at48961p3)
theorem at48962 : batch kept 48962 2 = true := by decide +kernel
theorem tested48962 : Done 48962 48964 := lane at48962
theorem at48964p0 : part 48964 0 = true := by decide +kernel
theorem at48964p1 : part 48964 1 = true := by decide +kernel
theorem at48964p2 : part 48964 2 = true := by decide +kernel
theorem at48964p3 : part 48964 3 = true := by decide +kernel
theorem tested48964 : Done 48964 48965 := one (join at48964p0 at48964p1 at48964p2 at48964p3)
theorem at48965 : job kept 48965 = true := by decide +kernel
theorem tested48965 : Done 48965 48966 := one at48965
theorem at48966p0 : part 48966 0 = true := by decide +kernel
theorem at48966p1 : part 48966 1 = true := by decide +kernel
theorem at48966p2 : part 48966 2 = true := by decide +kernel
theorem at48966p3 : part 48966 3 = true := by decide +kernel
theorem tested48966 : Done 48966 48967 := one (join at48966p0 at48966p1 at48966p2 at48966p3)
theorem at48967 : job kept 48967 = true := by decide +kernel
theorem tested48967 : Done 48967 48968 := one at48967
theorem at48968 : job kept 48968 = true := by decide +kernel
theorem tested48968 : Done 48968 48969 := one at48968
theorem at48969 : job kept 48969 = true := by decide +kernel
theorem tested48969 : Done 48969 48970 := one at48969
theorem at48970 : job kept 48970 = true := by decide +kernel
theorem tested48970 : Done 48970 48971 := one at48970
theorem at48971 : batch kept 48971 2 = true := by decide +kernel
theorem tested48971 : Done 48971 48973 := lane at48971
theorem at48973 : job kept 48973 = true := by decide +kernel
theorem tested48973 : Done 48973 48974 := one at48973
theorem at48974 : job kept 48974 = true := by decide +kernel
theorem tested48974 : Done 48974 48975 := one at48974
theorem at48975 : job kept 48975 = true := by decide +kernel
theorem tested48975 : Done 48975 48976 := one at48975
theorem at48976p0 : part 48976 0 = true := by decide +kernel
theorem at48976p1 : part 48976 1 = true := by decide +kernel
theorem at48976p2 : part 48976 2 = true := by decide +kernel
theorem at48976p3 : part 48976 3 = true := by decide +kernel
theorem tested48976 : Done 48976 48977 := one (join at48976p0 at48976p1 at48976p2 at48976p3)
theorem at48977 : job kept 48977 = true := by decide +kernel
theorem tested48977 : Done 48977 48978 := one at48977
theorem at48978 : job kept 48978 = true := by decide +kernel
theorem tested48978 : Done 48978 48979 := one at48978
theorem at48979 : job kept 48979 = true := by decide +kernel
theorem tested48979 : Done 48979 48980 := one at48979
theorem at48980 : job kept 48980 = true := by decide +kernel
theorem tested48980 : Done 48980 48981 := one at48980
theorem at48981 : job kept 48981 = true := by decide +kernel
theorem tested48981 : Done 48981 48982 := one at48981
theorem at48982 : job kept 48982 = true := by decide +kernel
theorem tested48982 : Done 48982 48983 := one at48982
theorem at48983 : job kept 48983 = true := by decide +kernel
theorem tested48983 : Done 48983 48984 := one at48983
theorem at48984 : job kept 48984 = true := by decide +kernel
theorem tested48984 : Done 48984 48985 := one at48984
theorem at48985p0 : part 48985 0 = true := by decide +kernel
theorem at48985p1 : part 48985 1 = true := by decide +kernel
theorem at48985p2 : part 48985 2 = true := by decide +kernel
theorem at48985p3 : part 48985 3 = true := by decide +kernel
theorem tested48985 : Done 48985 48986 := one (join at48985p0 at48985p1 at48985p2 at48985p3)
theorem at48986 : batch kept 48986 2 = true := by decide +kernel
theorem tested48986 : Done 48986 48988 := lane at48986
theorem at48988p0 : part 48988 0 = true := by decide +kernel
theorem at48988p1 : part 48988 1 = true := by decide +kernel
theorem at48988p2 : part 48988 2 = true := by decide +kernel
theorem at48988p3 : part 48988 3 = true := by decide +kernel
theorem tested48988 : Done 48988 48989 := one (join at48988p0 at48988p1 at48988p2 at48988p3)
theorem at48989 : batch kept 48989 2 = true := by decide +kernel
theorem tested48989 : Done 48989 48991 := lane at48989
theorem at48991 : job kept 48991 = true := by decide +kernel
theorem tested48991 : Done 48991 48992 := one at48991
theorem at48992 : job kept 48992 = true := by decide +kernel
theorem tested48992 : Done 48992 48993 := one at48992
theorem at48993 : job kept 48993 = true := by decide +kernel
theorem tested48993 : Done 48993 48994 := one at48993
theorem at48994p0 : part 48994 0 = true := by decide +kernel
theorem at48994p1 : part 48994 1 = true := by decide +kernel
theorem at48994p2 : part 48994 2 = true := by decide +kernel
theorem at48994p3 : part 48994 3 = true := by decide +kernel
theorem tested48994 : Done 48994 48995 := one (join at48994p0 at48994p1 at48994p2 at48994p3)
theorem at48995 : job kept 48995 = true := by decide +kernel
theorem tested48995 : Done 48995 48996 := one at48995
theorem at48996 : job kept 48996 = true := by decide +kernel
theorem tested48996 : Done 48996 48997 := one at48996
theorem at48997 : batch kept 48997 2 = true := by decide +kernel
theorem tested48997 : Done 48997 48999 := lane at48997
theorem at48999 : job kept 48999 = true := by decide +kernel
theorem tested48999 : Done 48999 49000 := one at48999
theorem at49000p0 : part 49000 0 = true := by decide +kernel
theorem at49000p1 : part 49000 1 = true := by decide +kernel
theorem at49000p2 : part 49000 2 = true := by decide +kernel
theorem at49000p3 : part 49000 3 = true := by decide +kernel
theorem tested49000 : Done 49000 49001 := one (join at49000p0 at49000p1 at49000p2 at49000p3)
theorem at49001 : job kept 49001 = true := by decide +kernel
theorem tested49001 : Done 49001 49002 := one at49001
theorem at49002 : job kept 49002 = true := by decide +kernel
theorem tested49002 : Done 49002 49003 := one at49002
theorem at49003 : batch kept 49003 2 = true := by decide +kernel
theorem tested49003 : Done 49003 49005 := lane at49003
theorem at49005 : job kept 49005 = true := by decide +kernel
theorem tested49005 : Done 49005 49006 := one at49005
theorem at49006p0 : part 49006 0 = true := by decide +kernel
theorem at49006p1 : part 49006 1 = true := by decide +kernel
theorem at49006p2 : part 49006 2 = true := by decide +kernel
theorem at49006p3 : part 49006 3 = true := by decide +kernel
theorem tested49006 : Done 49006 49007 := one (join at49006p0 at49006p1 at49006p2 at49006p3)
theorem at49007 : job kept 49007 = true := by decide +kernel
theorem tested49007 : Done 49007 49008 := one at49007
theorem at49008 : job kept 49008 = true := by decide +kernel
theorem tested49008 : Done 49008 49009 := one at49008
theorem at49009p0 : part 49009 0 = true := by decide +kernel
theorem at49009p1 : part 49009 1 = true := by decide +kernel
theorem at49009p2 : part 49009 2 = true := by decide +kernel
theorem at49009p3 : part 49009 3 = true := by decide +kernel
theorem tested49009 : Done 49009 49010 := one (join at49009p0 at49009p1 at49009p2 at49009p3)
theorem at49010 : batch kept 49010 2 = true := by decide +kernel
theorem tested49010 : Done 49010 49012 := lane at49010
theorem at49012 : job kept 49012 = true := by decide +kernel
theorem tested49012 : Done 49012 49013 := one at49012
theorem at49013 : job kept 49013 = true := by decide +kernel
theorem tested49013 : Done 49013 49014 := one at49013
theorem at49014 : job kept 49014 = true := by decide +kernel
theorem tested49014 : Done 49014 49015 := one at49014
theorem at49015 : job kept 49015 = true := by decide +kernel
theorem tested49015 : Done 49015 49016 := one at49015
theorem at49016 : job kept 49016 = true := by decide +kernel
theorem tested49016 : Done 49016 49017 := one at49016
theorem at49017 : job kept 49017 = true := by decide +kernel
theorem tested49017 : Done 49017 49018 := one at49017
theorem at49018 : job kept 49018 = true := by decide +kernel
theorem tested49018 : Done 49018 49019 := one at49018
theorem at49019 : job kept 49019 = true := by decide +kernel
theorem tested49019 : Done 49019 49020 := one at49019
theorem at49020p0 : part 49020 0 = true := by decide +kernel
theorem at49020p1 : part 49020 1 = true := by decide +kernel
theorem at49020p2 : part 49020 2 = true := by decide +kernel
theorem at49020p3 : part 49020 3 = true := by decide +kernel
theorem tested49020 : Done 49020 49021 := one (join at49020p0 at49020p1 at49020p2 at49020p3)
theorem at49021 : job kept 49021 = true := by decide +kernel
theorem tested49021 : Done 49021 49022 := one at49021
theorem at49022 : batch kept 49022 2 = true := by decide +kernel
theorem tested49022 : Done 49022 49024 := lane at49022
theorem at49024p0 : part 49024 0 = true := by decide +kernel
theorem at49024p1 : part 49024 1 = true := by decide +kernel
theorem at49024p2 : part 49024 2 = true := by decide +kernel
theorem at49024p3 : part 49024 3 = true := by decide +kernel
theorem tested49024 : Done 49024 49025 := one (join at49024p0 at49024p1 at49024p2 at49024p3)
theorem at49025 : job kept 49025 = true := by decide +kernel
theorem tested49025 : Done 49025 49026 := one at49025
theorem at49026 : job kept 49026 = true := by decide +kernel
theorem tested49026 : Done 49026 49027 := one at49026
theorem at49027 : job kept 49027 = true := by decide +kernel
theorem tested49027 : Done 49027 49028 := one at49027
theorem at49028 : job kept 49028 = true := by decide +kernel
theorem tested49028 : Done 49028 49029 := one at49028
theorem at49029 : job kept 49029 = true := by decide +kernel
theorem tested49029 : Done 49029 49030 := one at49029
theorem at49030p0 : part 49030 0 = true := by decide +kernel
theorem at49030p1 : part 49030 1 = true := by decide +kernel
theorem at49030p2 : part 49030 2 = true := by decide +kernel
theorem at49030p3 : part 49030 3 = true := by decide +kernel
theorem tested49030 : Done 49030 49031 := one (join at49030p0 at49030p1 at49030p2 at49030p3)
theorem at49031 : batch kept 49031 2 = true := by decide +kernel
theorem tested49031 : Done 49031 49033 := lane at49031
theorem at49033 : job kept 49033 = true := by decide +kernel
theorem tested49033 : Done 49033 49034 := one at49033
theorem at49034 : batch kept 49034 2 = true := by decide +kernel
theorem tested49034 : Done 49034 49036 := lane at49034
theorem at49036p0 : part 49036 0 = true := by decide +kernel
theorem at49036p1 : part 49036 1 = true := by decide +kernel
theorem at49036p2 : part 49036 2 = true := by decide +kernel
theorem at49036p3 : part 49036 3 = true := by decide +kernel
theorem tested49036 : Done 49036 49037 := one (join at49036p0 at49036p1 at49036p2 at49036p3)
theorem at49037 : batch kept 49037 2 = true := by decide +kernel
theorem tested49037 : Done 49037 49039 := lane at49037
theorem at49039 : job kept 49039 = true := by decide +kernel
theorem tested49039 : Done 49039 49040 := one at49039
theorem at49040 : job kept 49040 = true := by decide +kernel
theorem tested49040 : Done 49040 49041 := one at49040
theorem at49041p0 : part 49041 0 = true := by decide +kernel
theorem at49041p1 : part 49041 1 = true := by decide +kernel
theorem at49041p2 : part 49041 2 = true := by decide +kernel
theorem at49041p3 : part 49041 3 = true := by decide +kernel
theorem tested49041 : Done 49041 49042 := one (join at49041p0 at49041p1 at49041p2 at49041p3)
theorem at49042 : job kept 49042 = true := by decide +kernel
theorem tested49042 : Done 49042 49043 := one at49042
theorem at49043 : job kept 49043 = true := by decide +kernel
theorem tested49043 : Done 49043 49044 := one at49043
theorem at49044p0 : part 49044 0 = true := by decide +kernel
theorem at49044p1 : part 49044 1 = true := by decide +kernel
theorem at49044p2 : part 49044 2 = true := by decide +kernel
theorem at49044p3 : part 49044 3 = true := by decide +kernel
theorem tested49044 : Done 49044 49045 := one (join at49044p0 at49044p1 at49044p2 at49044p3)
theorem at49045 : job kept 49045 = true := by decide +kernel
theorem tested49045 : Done 49045 49046 := one at49045
theorem at49046 : batch kept 49046 2 = true := by decide +kernel
theorem tested49046 : Done 49046 49048 := lane at49046
theorem at49048p0 : part 49048 0 = true := by decide +kernel
theorem at49048p1 : part 49048 1 = true := by decide +kernel
theorem at49048p2 : part 49048 2 = true := by decide +kernel
theorem at49048p3 : part 49048 3 = true := by decide +kernel
theorem tested49048 : Done 49048 49049 := one (join at49048p0 at49048p1 at49048p2 at49048p3)
theorem at49049 : job kept 49049 = true := by decide +kernel
theorem tested49049 : Done 49049 49050 := one at49049
theorem at49050 : job kept 49050 = true := by decide +kernel
theorem tested49050 : Done 49050 49051 := one at49050
theorem at49051 : job kept 49051 = true := by decide +kernel
theorem tested49051 : Done 49051 49052 := one at49051
theorem at49052 : batch kept 49052 2 = true := by decide +kernel
theorem tested49052 : Done 49052 49054 := lane at49052
theorem at49054 : job kept 49054 = true := by decide +kernel
theorem tested49054 : Done 49054 49055 := one at49054
theorem at49055 : job kept 49055 = true := by decide +kernel
theorem tested49055 : Done 49055 49056 := one at49055
theorem at49056 : job kept 49056 = true := by decide +kernel
theorem tested49056 : Done 49056 49057 := one at49056
theorem at49057p0 : part 49057 0 = true := by decide +kernel
theorem at49057p1 : part 49057 1 = true := by decide +kernel
theorem at49057p2 : part 49057 2 = true := by decide +kernel
theorem at49057p3 : part 49057 3 = true := by decide +kernel
theorem tested49057 : Done 49057 49058 := one (join at49057p0 at49057p1 at49057p2 at49057p3)
theorem at49058 : batch kept 49058 2 = true := by decide +kernel
theorem tested49058 : Done 49058 49060 := lane at49058
theorem at49060p0 : part 49060 0 = true := by decide +kernel
theorem at49060p1 : part 49060 1 = true := by decide +kernel
theorem at49060p2 : part 49060 2 = true := by decide +kernel
theorem at49060p3 : part 49060 3 = true := by decide +kernel
theorem tested49060 : Done 49060 49061 := one (join at49060p0 at49060p1 at49060p2 at49060p3)
theorem at49061 : batch kept 49061 2 = true := by decide +kernel
theorem tested49061 : Done 49061 49063 := lane at49061
theorem at49063 : job kept 49063 = true := by decide +kernel
theorem tested49063 : Done 49063 49064 := one at49063
theorem at49064 : job kept 49064 = true := by decide +kernel
theorem tested49064 : Done 49064 49065 := one at49064
theorem at49065p0 : part 49065 0 = true := by decide +kernel
theorem at49065p1 : part 49065 1 = true := by decide +kernel
theorem at49065p2 : part 49065 2 = true := by decide +kernel
theorem at49065p3 : part 49065 3 = true := by decide +kernel
theorem tested49065 : Done 49065 49066 := one (join at49065p0 at49065p1 at49065p2 at49065p3)
theorem at49066 : job kept 49066 = true := by decide +kernel
theorem tested49066 : Done 49066 49067 := one at49066
theorem at49067 : batch kept 49067 2 = true := by decide +kernel
theorem tested49067 : Done 49067 49069 := lane at49067
theorem at49069 : job kept 49069 = true := by decide +kernel
theorem tested49069 : Done 49069 49070 := one at49069
theorem at49070 : job kept 49070 = true := by decide +kernel
theorem tested49070 : Done 49070 49071 := one at49070
theorem at49071 : job kept 49071 = true := by decide +kernel
theorem tested49071 : Done 49071 49072 := one at49071
theorem at49072p0 : part 49072 0 = true := by decide +kernel
theorem at49072p1 : part 49072 1 = true := by decide +kernel
theorem at49072p2 : part 49072 2 = true := by decide +kernel
theorem at49072p3 : part 49072 3 = true := by decide +kernel
theorem tested49072 : Done 49072 49073 := one (join at49072p0 at49072p1 at49072p2 at49072p3)
theorem at49073 : job kept 49073 = true := by decide +kernel
theorem tested49073 : Done 49073 49074 := one at49073
theorem at49074 : job kept 49074 = true := by decide +kernel
theorem tested49074 : Done 49074 49075 := one at49074
theorem at49075 : job kept 49075 = true := by decide +kernel
theorem tested49075 : Done 49075 49076 := one at49075
theorem at49076 : job kept 49076 = true := by decide +kernel
theorem tested49076 : Done 49076 49077 := one at49076
theorem at49077 : job kept 49077 = true := by decide +kernel
theorem tested49077 : Done 49077 49078 := one at49077
theorem at49078 : job kept 49078 = true := by decide +kernel
theorem tested49078 : Done 49078 49079 := one at49078
theorem at49079 : job kept 49079 = true := by decide +kernel
theorem tested49079 : Done 49079 49080 := one at49079
theorem at49080 : job kept 49080 = true := by decide +kernel
theorem tested49080 : Done 49080 49081 := one at49080
theorem at49081p0 : part 49081 0 = true := by decide +kernel
theorem at49081p1 : part 49081 1 = true := by decide +kernel
theorem at49081p2 : part 49081 2 = true := by decide +kernel
theorem at49081p3 : part 49081 3 = true := by decide +kernel
theorem tested49081 : Done 49081 49082 := one (join at49081p0 at49081p1 at49081p2 at49081p3)
theorem at49082 : batch kept 49082 2 = true := by decide +kernel
theorem tested49082 : Done 49082 49084 := lane at49082
theorem at49084p0 : part 49084 0 = true := by decide +kernel
theorem at49084p1 : part 49084 1 = true := by decide +kernel
theorem at49084p2 : part 49084 2 = true := by decide +kernel
theorem at49084p3 : part 49084 3 = true := by decide +kernel
theorem tested49084 : Done 49084 49085 := one (join at49084p0 at49084p1 at49084p2 at49084p3)
theorem at49085 : job kept 49085 = true := by decide +kernel
theorem tested49085 : Done 49085 49086 := one at49085
theorem at49086 : job kept 49086 = true := by decide +kernel
theorem tested49086 : Done 49086 49087 := one at49086
theorem at49087 : batch kept 49087 2 = true := by decide +kernel
theorem tested49087 : Done 49087 49089 := lane at49087
theorem at49089 : job kept 49089 = true := by decide +kernel
theorem tested49089 : Done 49089 49090 := one at49089
theorem at49090p0 : part 49090 0 = true := by decide +kernel
theorem at49090p1 : part 49090 1 = true := by decide +kernel
theorem at49090p2 : part 49090 2 = true := by decide +kernel
theorem at49090p3 : part 49090 3 = true := by decide +kernel
theorem tested49090 : Done 49090 49091 := one (join at49090p0 at49090p1 at49090p2 at49090p3)
theorem at49091 : job kept 49091 = true := by decide +kernel
theorem tested49091 : Done 49091 49092 := one at49091
theorem at49092 : job kept 49092 = true := by decide +kernel
theorem tested49092 : Done 49092 49093 := one at49092
theorem at49093 : job kept 49093 = true := by decide +kernel
theorem tested49093 : Done 49093 49094 := one at49093
theorem at49094 : batch kept 49094 2 = true := by decide +kernel
theorem tested49094 : Done 49094 49096 := lane at49094
theorem at49096p0 : part 49096 0 = true := by decide +kernel
theorem at49096p1 : part 49096 1 = true := by decide +kernel
theorem at49096p2 : part 49096 2 = true := by decide +kernel
theorem at49096p3 : part 49096 3 = true := by decide +kernel
theorem tested49096 : Done 49096 49097 := one (join at49096p0 at49096p1 at49096p2 at49096p3)
theorem at49097 : job kept 49097 = true := by decide +kernel
theorem tested49097 : Done 49097 49098 := one at49097
theorem at49098 : job kept 49098 = true := by decide +kernel
theorem tested49098 : Done 49098 49099 := one at49098
theorem at49099 : job kept 49099 = true := by decide +kernel
theorem tested49099 : Done 49099 49100 := one at49099
theorem at49100 : job kept 49100 = true := by decide +kernel
theorem tested49100 : Done 49100 49101 := one at49100
theorem at49101 : job kept 49101 = true := by decide +kernel
theorem tested49101 : Done 49101 49102 := one at49101
theorem at49102 : job kept 49102 = true := by decide +kernel
theorem tested49102 : Done 49102 49103 := one at49102
theorem at49103 : job kept 49103 = true := by decide +kernel
theorem tested49103 : Done 49103 49104 := one at49103
theorem at49104p0 : part 49104 0 = true := by decide +kernel
theorem at49104p1 : part 49104 1 = true := by decide +kernel
theorem at49104p2 : part 49104 2 = true := by decide +kernel
theorem at49104p3 : part 49104 3 = true := by decide +kernel
theorem tested49104 : Done 49104 49105 := one (join at49104p0 at49104p1 at49104p2 at49104p3)
theorem at49105p0 : part 49105 0 = true := by decide +kernel
theorem at49105p1 : part 49105 1 = true := by decide +kernel
theorem at49105p2 : part 49105 2 = true := by decide +kernel
theorem at49105p3 : part 49105 3 = true := by decide +kernel
theorem tested49105 : Done 49105 49106 := one (join at49105p0 at49105p1 at49105p2 at49105p3)
theorem at49106 : batch kept 49106 2 = true := by decide +kernel
theorem tested49106 : Done 49106 49108 := lane at49106
theorem at49108 : job kept 49108 = true := by decide +kernel
theorem tested49108 : Done 49108 49109 := one at49108
theorem at49109 : job kept 49109 = true := by decide +kernel
theorem tested49109 : Done 49109 49110 := one at49109
theorem at49110 : job kept 49110 = true := by decide +kernel
theorem tested49110 : Done 49110 49111 := one at49110
theorem at49111 : job kept 49111 = true := by decide +kernel
theorem tested49111 : Done 49111 49112 := one at49111
theorem at49112 : job kept 49112 = true := by decide +kernel
theorem tested49112 : Done 49112 49113 := one at49112
theorem at49113 : job kept 49113 = true := by decide +kernel
theorem tested49113 : Done 49113 49114 := one at49113
theorem at49114p0 : part 49114 0 = true := by decide +kernel
theorem at49114p1 : part 49114 1 = true := by decide +kernel
theorem at49114p2 : part 49114 2 = true := by decide +kernel
theorem at49114p3 : part 49114 3 = true := by decide +kernel
theorem tested49114 : Done 49114 49115 := one (join at49114p0 at49114p1 at49114p2 at49114p3)
theorem at49115 : job kept 49115 = true := by decide +kernel
theorem tested49115 : Done 49115 49116 := one at49115
theorem at49116 : job kept 49116 = true := by decide +kernel
theorem tested49116 : Done 49116 49117 := one at49116
theorem at49117 : batch kept 49117 2 = true := by decide +kernel
theorem tested49117 : Done 49117 49119 := lane at49117
theorem at49119 : job kept 49119 = true := by decide +kernel
theorem tested49119 : Done 49119 49120 := one at49119
theorem at49120p0 : part 49120 0 = true := by decide +kernel
theorem at49120p1 : part 49120 1 = true := by decide +kernel
theorem at49120p2 : part 49120 2 = true := by decide +kernel
theorem at49120p3 : part 49120 3 = true := by decide +kernel
theorem tested49120 : Done 49120 49121 := one (join at49120p0 at49120p1 at49120p2 at49120p3)
theorem at49121 : job kept 49121 = true := by decide +kernel
theorem tested49121 : Done 49121 49122 := one at49121
theorem at49122 : batch kept 49122 2 = true := by decide +kernel
theorem tested49122 : Done 49122 49124 := lane at49122
theorem at49124 : job kept 49124 = true := by decide +kernel
theorem tested49124 : Done 49124 49125 := one at49124
theorem at49125 : job kept 49125 = true := by decide +kernel
theorem tested49125 : Done 49125 49126 := one at49125
theorem at49126 : job kept 49126 = true := by decide +kernel
theorem tested49126 : Done 49126 49127 := one at49126
theorem at49127 : job kept 49127 = true := by decide +kernel
theorem tested49127 : Done 49127 49128 := one at49127
theorem at49128 : job kept 49128 = true := by decide +kernel
theorem tested49128 : Done 49128 49129 := one at49128

theorem page48907 : Done 48907 49129 :=
  (pair (pair (pair (pair (pair (pair (pair tested48907 (pair tested48909 tested48910)) (pair tested48911 (pair tested48912 tested48913))) (pair (pair tested48914 (pair tested48916 tested48917)) (pair tested48919 (pair tested48920 tested48921)))) (pair (pair (pair tested48922 (pair tested48923 tested48924)) (pair tested48925 (pair tested48926 tested48928))) (pair (pair tested48929 (pair tested48930 tested48931)) (pair tested48932 (pair tested48934 tested48935))))) (pair (pair (pair (pair tested48936 (pair tested48937 tested48938)) (pair tested48939 (pair tested48940 tested48941))) (pair (pair tested48943 (pair tested48944 tested48945)) (pair tested48946 (pair tested48947 tested48948)))) (pair (pair (pair tested48949 (pair tested48950 tested48952)) (pair tested48953 (pair tested48954 tested48955))) (pair (pair tested48956 (pair tested48957 tested48958)) (pair tested48959 (pair tested48960 tested48961)))))) (pair (pair (pair (pair (pair tested48962 (pair tested48964 tested48965)) (pair tested48966 (pair tested48967 tested48968))) (pair (pair tested48969 (pair tested48970 tested48971)) (pair tested48973 (pair tested48974 tested48975)))) (pair (pair (pair tested48976 (pair tested48977 tested48978)) (pair tested48979 (pair tested48980 tested48981))) (pair (pair tested48982 (pair tested48983 tested48984)) (pair tested48985 (pair tested48986 tested48988))))) (pair (pair (pair (pair tested48989 (pair tested48991 tested48992)) (pair tested48993 (pair tested48994 tested48995))) (pair (pair tested48996 (pair tested48997 tested48999)) (pair tested49000 (pair tested49001 tested49002)))) (pair (pair (pair tested49003 (pair tested49005 tested49006)) (pair tested49007 (pair tested49008 tested49009))) (pair (pair tested49010 (pair tested49012 tested49013)) (pair tested49014 (pair tested49015 tested49016))))))) (pair (pair (pair (pair (pair (pair tested49017 (pair tested49018 tested49019)) (pair tested49020 (pair tested49021 tested49022))) (pair (pair tested49024 (pair tested49025 tested49026)) (pair tested49027 (pair tested49028 tested49029)))) (pair (pair (pair tested49030 (pair tested49031 tested49033)) (pair tested49034 (pair tested49036 tested49037))) (pair (pair tested49039 (pair tested49040 tested49041)) (pair tested49042 (pair tested49043 tested49044))))) (pair (pair (pair (pair tested49045 (pair tested49046 tested49048)) (pair tested49049 (pair tested49050 tested49051))) (pair (pair tested49052 (pair tested49054 tested49055)) (pair tested49056 (pair tested49057 tested49058)))) (pair (pair (pair tested49060 (pair tested49061 tested49063)) (pair tested49064 (pair tested49065 tested49066))) (pair (pair tested49067 (pair tested49069 tested49070)) (pair tested49071 (pair tested49072 tested49073)))))) (pair (pair (pair (pair (pair tested49074 (pair tested49075 tested49076)) (pair tested49077 (pair tested49078 tested49079))) (pair (pair tested49080 (pair tested49081 tested49082)) (pair tested49084 (pair tested49085 tested49086)))) (pair (pair (pair tested49087 (pair tested49089 tested49090)) (pair tested49091 (pair tested49092 tested49093))) (pair (pair tested49094 (pair tested49096 tested49097)) (pair tested49098 (pair tested49099 tested49100))))) (pair (pair (pair (pair tested49101 (pair tested49102 tested49103)) (pair tested49104 (pair tested49105 tested49106))) (pair (pair tested49108 (pair tested49109 tested49110)) (pair tested49111 (pair tested49112 tested49113)))) (pair (pair (pair tested49114 (pair tested49115 tested49116)) (pair tested49117 (pair tested49119 tested49120))) (pair (pair tested49121 (pair tested49122 tested49124)) (pair (pair tested49125 tested49126) (pair tested49127 tested49128))))))))

end A366724.Junco
#print axioms A366724.Junco.page48907

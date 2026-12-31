import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at9922 : job kept 9922 = true := by decide +kernel
theorem tested9922 : Done 9922 9923 := one at9922
theorem at9923 : job kept 9923 = true := by decide +kernel
theorem tested9923 : Done 9923 9924 := one at9923
theorem at9924p0 : part 9924 0 = true := by decide +kernel
theorem at9924p1 : part 9924 1 = true := by decide +kernel
theorem at9924p2 : part 9924 2 = true := by decide +kernel
theorem at9924p3 : part 9924 3 = true := by decide +kernel
theorem tested9924 : Done 9924 9925 := one (join at9924p0 at9924p1 at9924p2 at9924p3)
theorem at9925 : job kept 9925 = true := by decide +kernel
theorem tested9925 : Done 9925 9926 := one at9925
theorem at9926 : batch kept 9926 2 = true := by decide +kernel
theorem tested9926 : Done 9926 9928 := lane at9926
theorem at9928p0 : part 9928 0 = true := by decide +kernel
theorem at9928p1 : part 9928 1 = true := by decide +kernel
theorem at9928p2 : part 9928 2 = true := by decide +kernel
theorem at9928p3 : part 9928 3 = true := by decide +kernel
theorem tested9928 : Done 9928 9929 := one (join at9928p0 at9928p1 at9928p2 at9928p3)
theorem at9929 : job kept 9929 = true := by decide +kernel
theorem tested9929 : Done 9929 9930 := one at9929
theorem at9930 : job kept 9930 = true := by decide +kernel
theorem tested9930 : Done 9930 9931 := one at9930
theorem at9931 : job kept 9931 = true := by decide +kernel
theorem tested9931 : Done 9931 9932 := one at9931
theorem at9932 : batch kept 9932 2 = true := by decide +kernel
theorem tested9932 : Done 9932 9934 := lane at9932
theorem at9934p0 : part 9934 0 = true := by decide +kernel
theorem at9934p1 : part 9934 1 = true := by decide +kernel
theorem at9934p2 : part 9934 2 = true := by decide +kernel
theorem at9934p3 : part 9934 3 = true := by decide +kernel
theorem tested9934 : Done 9934 9935 := one (join at9934p0 at9934p1 at9934p2 at9934p3)
theorem at9935 : job kept 9935 = true := by decide +kernel
theorem tested9935 : Done 9935 9936 := one at9935
theorem at9936 : job kept 9936 = true := by decide +kernel
theorem tested9936 : Done 9936 9937 := one at9936
theorem at9937p0 : part 9937 0 = true := by decide +kernel
theorem at9937p1 : part 9937 1 = true := by decide +kernel
theorem at9937p2 : part 9937 2 = true := by decide +kernel
theorem at9937p3 : part 9937 3 = true := by decide +kernel
theorem tested9937 : Done 9937 9938 := one (join at9937p0 at9937p1 at9937p2 at9937p3)
theorem at9938 : job kept 9938 = true := by decide +kernel
theorem tested9938 : Done 9938 9939 := one at9938
theorem at9939 : job kept 9939 = true := by decide +kernel
theorem tested9939 : Done 9939 9940 := one at9939
theorem at9940p0 : part 9940 0 = true := by decide +kernel
theorem at9940p1 : part 9940 1 = true := by decide +kernel
theorem at9940p2 : part 9940 2 = true := by decide +kernel
theorem at9940p3 : part 9940 3 = true := by decide +kernel
theorem tested9940 : Done 9940 9941 := one (join at9940p0 at9940p1 at9940p2 at9940p3)
theorem at9941 : job kept 9941 = true := by decide +kernel
theorem tested9941 : Done 9941 9942 := one at9941
theorem at9942 : job kept 9942 = true := by decide +kernel
theorem tested9942 : Done 9942 9943 := one at9942
theorem at9943 : job kept 9943 = true := by decide +kernel
theorem tested9943 : Done 9943 9944 := one at9943
theorem at9944 : job kept 9944 = true := by decide +kernel
theorem tested9944 : Done 9944 9945 := one at9944
theorem at9945 : job kept 9945 = true := by decide +kernel
theorem tested9945 : Done 9945 9946 := one at9945
theorem at9946p0 : part 9946 0 = true := by decide +kernel
theorem at9946p1 : part 9946 1 = true := by decide +kernel
theorem at9946p2 : part 9946 2 = true := by decide +kernel
theorem at9946p3 : part 9946 3 = true := by decide +kernel
theorem tested9946 : Done 9946 9947 := one (join at9946p0 at9946p1 at9946p2 at9946p3)
theorem at9947 : job kept 9947 = true := by decide +kernel
theorem tested9947 : Done 9947 9948 := one at9947
theorem at9948 : job kept 9948 = true := by decide +kernel
theorem tested9948 : Done 9948 9949 := one at9948
theorem at9949 : job kept 9949 = true := by decide +kernel
theorem tested9949 : Done 9949 9950 := one at9949
theorem at9950 : job kept 9950 = true := by decide +kernel
theorem tested9950 : Done 9950 9951 := one at9950
theorem at9951 : job kept 9951 = true := by decide +kernel
theorem tested9951 : Done 9951 9952 := one at9951
theorem at9952 : job kept 9952 = true := by decide +kernel
theorem tested9952 : Done 9952 9953 := one at9952
theorem at9953 : job kept 9953 = true := by decide +kernel
theorem tested9953 : Done 9953 9954 := one at9953
theorem at9954 : job kept 9954 = true := by decide +kernel
theorem tested9954 : Done 9954 9955 := one at9954
theorem at9955 : job kept 9955 = true := by decide +kernel
theorem tested9955 : Done 9955 9956 := one at9955
theorem at9956 : job kept 9956 = true := by decide +kernel
theorem tested9956 : Done 9956 9957 := one at9956
theorem at9957 : job kept 9957 = true := by decide +kernel
theorem tested9957 : Done 9957 9958 := one at9957
theorem at9958 : job kept 9958 = true := by decide +kernel
theorem tested9958 : Done 9958 9959 := one at9958
theorem at9959 : job kept 9959 = true := by decide +kernel
theorem tested9959 : Done 9959 9960 := one at9959
theorem at9960p0 : part 9960 0 = true := by decide +kernel
theorem at9960p1 : part 9960 1 = true := by decide +kernel
theorem at9960p2 : part 9960 2 = true := by decide +kernel
theorem at9960p3 : part 9960 3 = true := by decide +kernel
theorem tested9960 : Done 9960 9961 := one (join at9960p0 at9960p1 at9960p2 at9960p3)
theorem at9961p0 : part 9961 0 = true := by decide +kernel
theorem at9961p1 : part 9961 1 = true := by decide +kernel
theorem at9961p2 : part 9961 2 = true := by decide +kernel
theorem at9961p3 : part 9961 3 = true := by decide +kernel
theorem tested9961 : Done 9961 9962 := one (join at9961p0 at9961p1 at9961p2 at9961p3)
theorem at9962 : batch kept 9962 2 = true := by decide +kernel
theorem tested9962 : Done 9962 9964 := lane at9962
theorem at9964p0 : part 9964 0 = true := by decide +kernel
theorem at9964p1 : part 9964 1 = true := by decide +kernel
theorem at9964p2 : part 9964 2 = true := by decide +kernel
theorem at9964p3 : part 9964 3 = true := by decide +kernel
theorem tested9964 : Done 9964 9965 := one (join at9964p0 at9964p1 at9964p2 at9964p3)
theorem at9965 : job kept 9965 = true := by decide +kernel
theorem tested9965 : Done 9965 9966 := one at9965
theorem at9966 : job kept 9966 = true := by decide +kernel
theorem tested9966 : Done 9966 9967 := one at9966
theorem at9967 : job kept 9967 = true := by decide +kernel
theorem tested9967 : Done 9967 9968 := one at9967
theorem at9968 : job kept 9968 = true := by decide +kernel
theorem tested9968 : Done 9968 9969 := one at9968
theorem at9969p0 : part 9969 0 = true := by decide +kernel
theorem at9969p1 : part 9969 1 = true := by decide +kernel
theorem at9969p2 : part 9969 2 = true := by decide +kernel
theorem at9969p3 : part 9969 3 = true := by decide +kernel
theorem tested9969 : Done 9969 9970 := one (join at9969p0 at9969p1 at9969p2 at9969p3)
theorem at9970p0 : part 9970 0 = true := by decide +kernel
theorem at9970p1 : part 9970 1 = true := by decide +kernel
theorem at9970p2 : part 9970 2 = true := by decide +kernel
theorem at9970p3 : part 9970 3 = true := by decide +kernel
theorem tested9970 : Done 9970 9971 := one (join at9970p0 at9970p1 at9970p2 at9970p3)
theorem at9971 : job kept 9971 = true := by decide +kernel
theorem tested9971 : Done 9971 9972 := one at9971
theorem at9972 : job kept 9972 = true := by decide +kernel
theorem tested9972 : Done 9972 9973 := one at9972
theorem at9973 : job kept 9973 = true := by decide +kernel
theorem tested9973 : Done 9973 9974 := one at9973
theorem at9974 : job kept 9974 = true := by decide +kernel
theorem tested9974 : Done 9974 9975 := one at9974
theorem at9975 : job kept 9975 = true := by decide +kernel
theorem tested9975 : Done 9975 9976 := one at9975
theorem at9976p0 : part 9976 0 = true := by decide +kernel
theorem at9976p1 : part 9976 1 = true := by decide +kernel
theorem at9976p2 : part 9976 2 = true := by decide +kernel
theorem at9976p3 : part 9976 3 = true := by decide +kernel
theorem tested9976 : Done 9976 9977 := one (join at9976p0 at9976p1 at9976p2 at9976p3)
theorem at9977 : job kept 9977 = true := by decide +kernel
theorem tested9977 : Done 9977 9978 := one at9977
theorem at9978 : job kept 9978 = true := by decide +kernel
theorem tested9978 : Done 9978 9979 := one at9978
theorem at9979 : job kept 9979 = true := by decide +kernel
theorem tested9979 : Done 9979 9980 := one at9979
theorem at9980 : job kept 9980 = true := by decide +kernel
theorem tested9980 : Done 9980 9981 := one at9980
theorem at9981 : job kept 9981 = true := by decide +kernel
theorem tested9981 : Done 9981 9982 := one at9981
theorem at9982 : job kept 9982 = true := by decide +kernel
theorem tested9982 : Done 9982 9983 := one at9982
theorem at9983 : job kept 9983 = true := by decide +kernel
theorem tested9983 : Done 9983 9984 := one at9983
theorem at9984p0 : part 9984 0 = true := by decide +kernel
theorem at9984p1 : part 9984 1 = true := by decide +kernel
theorem at9984p2 : part 9984 2 = true := by decide +kernel
theorem at9984p3 : part 9984 3 = true := by decide +kernel
theorem tested9984 : Done 9984 9985 := one (join at9984p0 at9984p1 at9984p2 at9984p3)
theorem at9985p0 : part 9985 0 = true := by decide +kernel
theorem at9985p1 : part 9985 1 = true := by decide +kernel
theorem at9985p2 : part 9985 2 = true := by decide +kernel
theorem at9985p3 : part 9985 3 = true := by decide +kernel
theorem tested9985 : Done 9985 9986 := one (join at9985p0 at9985p1 at9985p2 at9985p3)
theorem at9986 : batch kept 9986 2 = true := by decide +kernel
theorem tested9986 : Done 9986 9988 := lane at9986
theorem at9988p0 : part 9988 0 = true := by decide +kernel
theorem at9988p1 : part 9988 1 = true := by decide +kernel
theorem at9988p2 : part 9988 2 = true := by decide +kernel
theorem at9988p3 : part 9988 3 = true := by decide +kernel
theorem tested9988 : Done 9988 9989 := one (join at9988p0 at9988p1 at9988p2 at9988p3)
theorem at9989 : job kept 9989 = true := by decide +kernel
theorem tested9989 : Done 9989 9990 := one at9989
theorem at9990 : job kept 9990 = true := by decide +kernel
theorem tested9990 : Done 9990 9991 := one at9990
theorem at9991 : job kept 9991 = true := by decide +kernel
theorem tested9991 : Done 9991 9992 := one at9991
theorem at9992 : job kept 9992 = true := by decide +kernel
theorem tested9992 : Done 9992 9993 := one at9992
theorem at9993 : job kept 9993 = true := by decide +kernel
theorem tested9993 : Done 9993 9994 := one at9993
theorem at9994p0 : part 9994 0 = true := by decide +kernel
theorem at9994p1 : part 9994 1 = true := by decide +kernel
theorem at9994p2 : part 9994 2 = true := by decide +kernel
theorem at9994p3 : part 9994 3 = true := by decide +kernel
theorem tested9994 : Done 9994 9995 := one (join at9994p0 at9994p1 at9994p2 at9994p3)
theorem at9995 : job kept 9995 = true := by decide +kernel
theorem tested9995 : Done 9995 9996 := one at9995
theorem at9996p0 : part 9996 0 = true := by decide +kernel
theorem at9996p1 : part 9996 1 = true := by decide +kernel
theorem at9996p2 : part 9996 2 = true := by decide +kernel
theorem at9996p3 : part 9996 3 = true := by decide +kernel
theorem tested9996 : Done 9996 9997 := one (join at9996p0 at9996p1 at9996p2 at9996p3)
theorem at9997 : job kept 9997 = true := by decide +kernel
theorem tested9997 : Done 9997 9998 := one at9997
theorem at9998 : batch kept 9998 2 = true := by decide +kernel
theorem tested9998 : Done 9998 10000 := lane at9998
theorem at10000p0 : part 10000 0 = true := by decide +kernel
theorem at10000p1 : part 10000 1 = true := by decide +kernel
theorem at10000p2 : part 10000 2 = true := by decide +kernel
theorem at10000p3 : part 10000 3 = true := by decide +kernel
theorem tested10000 : Done 10000 10001 := one (join at10000p0 at10000p1 at10000p2 at10000p3)
theorem at10001 : job kept 10001 = true := by decide +kernel
theorem tested10001 : Done 10001 10002 := one at10001
theorem at10002 : job kept 10002 = true := by decide +kernel
theorem tested10002 : Done 10002 10003 := one at10002
theorem at10003 : job kept 10003 = true := by decide +kernel
theorem tested10003 : Done 10003 10004 := one at10003
theorem at10004 : job kept 10004 = true := by decide +kernel
theorem tested10004 : Done 10004 10005 := one at10004
theorem at10005 : job kept 10005 = true := by decide +kernel
theorem tested10005 : Done 10005 10006 := one at10005
theorem at10006p0 : part 10006 0 = true := by decide +kernel
theorem at10006p1 : part 10006 1 = true := by decide +kernel
theorem at10006p2 : part 10006 2 = true := by decide +kernel
theorem at10006p3 : part 10006 3 = true := by decide +kernel
theorem tested10006 : Done 10006 10007 := one (join at10006p0 at10006p1 at10006p2 at10006p3)
theorem at10007 : job kept 10007 = true := by decide +kernel
theorem tested10007 : Done 10007 10008 := one at10007
theorem at10008 : job kept 10008 = true := by decide +kernel
theorem tested10008 : Done 10008 10009 := one at10008
theorem at10009p0 : part 10009 0 = true := by decide +kernel
theorem at10009p1 : part 10009 1 = true := by decide +kernel
theorem at10009p2 : part 10009 2 = true := by decide +kernel
theorem at10009p3 : part 10009 3 = true := by decide +kernel
theorem tested10009 : Done 10009 10010 := one (join at10009p0 at10009p1 at10009p2 at10009p3)
theorem at10010 : job kept 10010 = true := by decide +kernel
theorem tested10010 : Done 10010 10011 := one at10010
theorem at10011 : job kept 10011 = true := by decide +kernel
theorem tested10011 : Done 10011 10012 := one at10011
theorem at10012p0 : part 10012 0 = true := by decide +kernel
theorem at10012p1 : part 10012 1 = true := by decide +kernel
theorem at10012p2 : part 10012 2 = true := by decide +kernel
theorem at10012p3 : part 10012 3 = true := by decide +kernel
theorem tested10012 : Done 10012 10013 := one (join at10012p0 at10012p1 at10012p2 at10012p3)
theorem at10013 : job kept 10013 = true := by decide +kernel
theorem tested10013 : Done 10013 10014 := one at10013
theorem at10014 : job kept 10014 = true := by decide +kernel
theorem tested10014 : Done 10014 10015 := one at10014
theorem at10015 : job kept 10015 = true := by decide +kernel
theorem tested10015 : Done 10015 10016 := one at10015
theorem at10016 : job kept 10016 = true := by decide +kernel
theorem tested10016 : Done 10016 10017 := one at10016
theorem at10017 : job kept 10017 = true := by decide +kernel
theorem tested10017 : Done 10017 10018 := one at10017
theorem at10018 : job kept 10018 = true := by decide +kernel
theorem tested10018 : Done 10018 10019 := one at10018
theorem at10019 : job kept 10019 = true := by decide +kernel
theorem tested10019 : Done 10019 10020 := one at10019
theorem at10020 : job kept 10020 = true := by decide +kernel
theorem tested10020 : Done 10020 10021 := one at10020
theorem at10021 : job kept 10021 = true := by decide +kernel
theorem tested10021 : Done 10021 10022 := one at10021
theorem at10022 : batch kept 10022 2 = true := by decide +kernel
theorem tested10022 : Done 10022 10024 := lane at10022
theorem at10024p0 : part 10024 0 = true := by decide +kernel
theorem at10024p1 : part 10024 1 = true := by decide +kernel
theorem at10024p2 : part 10024 2 = true := by decide +kernel
theorem at10024p3 : part 10024 3 = true := by decide +kernel
theorem tested10024 : Done 10024 10025 := one (join at10024p0 at10024p1 at10024p2 at10024p3)
theorem at10025 : job kept 10025 = true := by decide +kernel
theorem tested10025 : Done 10025 10026 := one at10025
theorem at10026 : job kept 10026 = true := by decide +kernel
theorem tested10026 : Done 10026 10027 := one at10026
theorem at10027 : batch kept 10027 2 = true := by decide +kernel
theorem tested10027 : Done 10027 10029 := lane at10027
theorem at10029 : job kept 10029 = true := by decide +kernel
theorem tested10029 : Done 10029 10030 := one at10029
theorem at10030p0 : part 10030 0 = true := by decide +kernel
theorem at10030p1 : part 10030 1 = true := by decide +kernel
theorem at10030p2 : part 10030 2 = true := by decide +kernel
theorem at10030p3 : part 10030 3 = true := by decide +kernel
theorem tested10030 : Done 10030 10031 := one (join at10030p0 at10030p1 at10030p2 at10030p3)
theorem at10031 : job kept 10031 = true := by decide +kernel
theorem tested10031 : Done 10031 10032 := one at10031
theorem at10032 : job kept 10032 = true := by decide +kernel
theorem tested10032 : Done 10032 10033 := one at10032
theorem at10033p0 : part 10033 0 = true := by decide +kernel
theorem at10033p1 : part 10033 1 = true := by decide +kernel
theorem at10033p2 : part 10033 2 = true := by decide +kernel
theorem at10033p3 : part 10033 3 = true := by decide +kernel
theorem tested10033 : Done 10033 10034 := one (join at10033p0 at10033p1 at10033p2 at10033p3)
theorem at10034 : batch kept 10034 2 = true := by decide +kernel
theorem tested10034 : Done 10034 10036 := lane at10034
theorem at10036p0 : part 10036 0 = true := by decide +kernel
theorem at10036p1 : part 10036 1 = true := by decide +kernel
theorem at10036p2 : part 10036 2 = true := by decide +kernel
theorem at10036p3 : part 10036 3 = true := by decide +kernel
theorem tested10036 : Done 10036 10037 := one (join at10036p0 at10036p1 at10036p2 at10036p3)
theorem at10037 : batch kept 10037 2 = true := by decide +kernel
theorem tested10037 : Done 10037 10039 := lane at10037
theorem at10039 : job kept 10039 = true := by decide +kernel
theorem tested10039 : Done 10039 10040 := one at10039
theorem at10040 : job kept 10040 = true := by decide +kernel
theorem tested10040 : Done 10040 10041 := one at10040
theorem at10041p0 : part 10041 0 = true := by decide +kernel
theorem at10041p1 : part 10041 1 = true := by decide +kernel
theorem at10041p2 : part 10041 2 = true := by decide +kernel
theorem at10041p3 : part 10041 3 = true := by decide +kernel
theorem tested10041 : Done 10041 10042 := one (join at10041p0 at10041p1 at10041p2 at10041p3)
theorem at10042 : job kept 10042 = true := by decide +kernel
theorem tested10042 : Done 10042 10043 := one at10042
theorem at10043 : job kept 10043 = true := by decide +kernel
theorem tested10043 : Done 10043 10044 := one at10043
theorem at10044p0 : part 10044 0 = true := by decide +kernel
theorem at10044p1 : part 10044 1 = true := by decide +kernel
theorem at10044p2 : part 10044 2 = true := by decide +kernel
theorem at10044p3 : part 10044 3 = true := by decide +kernel
theorem tested10044 : Done 10044 10045 := one (join at10044p0 at10044p1 at10044p2 at10044p3)
theorem at10045 : job kept 10045 = true := by decide +kernel
theorem tested10045 : Done 10045 10046 := one at10045
theorem at10046 : job kept 10046 = true := by decide +kernel
theorem tested10046 : Done 10046 10047 := one at10046
theorem at10047 : job kept 10047 = true := by decide +kernel
theorem tested10047 : Done 10047 10048 := one at10047
theorem at10048 : job kept 10048 = true := by decide +kernel
theorem tested10048 : Done 10048 10049 := one at10048
theorem at10049 : job kept 10049 = true := by decide +kernel
theorem tested10049 : Done 10049 10050 := one at10049
theorem at10050 : job kept 10050 = true := by decide +kernel
theorem tested10050 : Done 10050 10051 := one at10050
theorem at10051 : job kept 10051 = true := by decide +kernel
theorem tested10051 : Done 10051 10052 := one at10051
theorem at10052 : batch kept 10052 2 = true := by decide +kernel
theorem tested10052 : Done 10052 10054 := lane at10052
theorem at10054p0 : part 10054 0 = true := by decide +kernel
theorem at10054p1 : part 10054 1 = true := by decide +kernel
theorem at10054p2 : part 10054 2 = true := by decide +kernel
theorem at10054p3 : part 10054 3 = true := by decide +kernel
theorem tested10054 : Done 10054 10055 := one (join at10054p0 at10054p1 at10054p2 at10054p3)
theorem at10055 : job kept 10055 = true := by decide +kernel
theorem tested10055 : Done 10055 10056 := one at10055
theorem at10056 : job kept 10056 = true := by decide +kernel
theorem tested10056 : Done 10056 10057 := one at10056
theorem at10057p0 : part 10057 0 = true := by decide +kernel
theorem at10057p1 : part 10057 1 = true := by decide +kernel
theorem at10057p2 : part 10057 2 = true := by decide +kernel
theorem at10057p3 : part 10057 3 = true := by decide +kernel
theorem tested10057 : Done 10057 10058 := one (join at10057p0 at10057p1 at10057p2 at10057p3)
theorem at10058 : job kept 10058 = true := by decide +kernel
theorem tested10058 : Done 10058 10059 := one at10058
theorem at10059 : job kept 10059 = true := by decide +kernel
theorem tested10059 : Done 10059 10060 := one at10059
theorem at10060p0 : part 10060 0 = true := by decide +kernel
theorem at10060p1 : part 10060 1 = true := by decide +kernel
theorem at10060p2 : part 10060 2 = true := by decide +kernel
theorem at10060p3 : part 10060 3 = true := by decide +kernel
theorem tested10060 : Done 10060 10061 := one (join at10060p0 at10060p1 at10060p2 at10060p3)
theorem at10061 : batch kept 10061 2 = true := by decide +kernel
theorem tested10061 : Done 10061 10063 := lane at10061
theorem at10063 : job kept 10063 = true := by decide +kernel
theorem tested10063 : Done 10063 10064 := one at10063
theorem at10064 : job kept 10064 = true := by decide +kernel
theorem tested10064 : Done 10064 10065 := one at10064
theorem at10065p0 : part 10065 0 = true := by decide +kernel
theorem at10065p1 : part 10065 1 = true := by decide +kernel
theorem at10065p2 : part 10065 2 = true := by decide +kernel
theorem at10065p3 : part 10065 3 = true := by decide +kernel
theorem tested10065 : Done 10065 10066 := one (join at10065p0 at10065p1 at10065p2 at10065p3)
theorem at10066p0 : part 10066 0 = true := by decide +kernel
theorem at10066p1 : part 10066 1 = true := by decide +kernel
theorem at10066p2 : part 10066 2 = true := by decide +kernel
theorem at10066p3 : part 10066 3 = true := by decide +kernel
theorem tested10066 : Done 10066 10067 := one (join at10066p0 at10066p1 at10066p2 at10066p3)
theorem at10067 : job kept 10067 = true := by decide +kernel
theorem tested10067 : Done 10067 10068 := one at10067
theorem at10068p0 : part 10068 0 = true := by decide +kernel
theorem at10068p1 : part 10068 1 = true := by decide +kernel
theorem at10068p2 : part 10068 2 = true := by decide +kernel
theorem at10068p3 : part 10068 3 = true := by decide +kernel
theorem tested10068 : Done 10068 10069 := one (join at10068p0 at10068p1 at10068p2 at10068p3)
theorem at10069 : job kept 10069 = true := by decide +kernel
theorem tested10069 : Done 10069 10070 := one at10069
theorem at10070 : batch kept 10070 2 = true := by decide +kernel
theorem tested10070 : Done 10070 10072 := lane at10070
theorem at10072p0 : part 10072 0 = true := by decide +kernel
theorem at10072p1 : part 10072 1 = true := by decide +kernel
theorem at10072p2 : part 10072 2 = true := by decide +kernel
theorem at10072p3 : part 10072 3 = true := by decide +kernel
theorem tested10072 : Done 10072 10073 := one (join at10072p0 at10072p1 at10072p2 at10072p3)
theorem at10073 : job kept 10073 = true := by decide +kernel
theorem tested10073 : Done 10073 10074 := one at10073
theorem at10074 : job kept 10074 = true := by decide +kernel
theorem tested10074 : Done 10074 10075 := one at10074
theorem at10075 : job kept 10075 = true := by decide +kernel
theorem tested10075 : Done 10075 10076 := one at10075
theorem at10076 : job kept 10076 = true := by decide +kernel
theorem tested10076 : Done 10076 10077 := one at10076
theorem at10077 : job kept 10077 = true := by decide +kernel
theorem tested10077 : Done 10077 10078 := one at10077
theorem at10078 : job kept 10078 = true := by decide +kernel
theorem tested10078 : Done 10078 10079 := one at10078
theorem at10079 : job kept 10079 = true := by decide +kernel
theorem tested10079 : Done 10079 10080 := one at10079
theorem at10080 : job kept 10080 = true := by decide +kernel
theorem tested10080 : Done 10080 10081 := one at10080
theorem at10081p0 : part 10081 0 = true := by decide +kernel
theorem at10081p1 : part 10081 1 = true := by decide +kernel
theorem at10081p2 : part 10081 2 = true := by decide +kernel
theorem at10081p3 : part 10081 3 = true := by decide +kernel
theorem tested10081 : Done 10081 10082 := one (join at10081p0 at10081p1 at10081p2 at10081p3)
theorem at10082 : batch kept 10082 2 = true := by decide +kernel
theorem tested10082 : Done 10082 10084 := lane at10082
theorem at10084p0 : part 10084 0 = true := by decide +kernel
theorem at10084p1 : part 10084 1 = true := by decide +kernel
theorem at10084p2 : part 10084 2 = true := by decide +kernel
theorem at10084p3 : part 10084 3 = true := by decide +kernel
theorem tested10084 : Done 10084 10085 := one (join at10084p0 at10084p1 at10084p2 at10084p3)
theorem at10085 : job kept 10085 = true := by decide +kernel
theorem tested10085 : Done 10085 10086 := one at10085
theorem at10086p0 : part 10086 0 = true := by decide +kernel
theorem at10086p1 : part 10086 1 = true := by decide +kernel
theorem at10086p2 : part 10086 2 = true := by decide +kernel
theorem at10086p3 : part 10086 3 = true := by decide +kernel
theorem tested10086 : Done 10086 10087 := one (join at10086p0 at10086p1 at10086p2 at10086p3)
theorem at10087 : job kept 10087 = true := by decide +kernel
theorem tested10087 : Done 10087 10088 := one at10087
theorem at10088 : job kept 10088 = true := by decide +kernel
theorem tested10088 : Done 10088 10089 := one at10088
theorem at10089p0 : part 10089 0 = true := by decide +kernel
theorem at10089p1 : part 10089 1 = true := by decide +kernel
theorem at10089p2 : part 10089 2 = true := by decide +kernel
theorem at10089p3 : part 10089 3 = true := by decide +kernel
theorem tested10089 : Done 10089 10090 := one (join at10089p0 at10089p1 at10089p2 at10089p3)

theorem page9922 : Done 9922 10090 :=
  (pair (pair (pair (pair (pair (pair (pair tested9922 tested9923) (pair tested9924 tested9925)) (pair (pair tested9926 tested9928) (pair tested9929 (pair tested9930 tested9931)))) (pair (pair (pair tested9932 tested9934) (pair tested9935 (pair tested9936 tested9937))) (pair (pair tested9938 tested9939) (pair tested9940 (pair tested9941 tested9942))))) (pair (pair (pair (pair tested9943 tested9944) (pair tested9945 tested9946)) (pair (pair tested9947 tested9948) (pair tested9949 (pair tested9950 tested9951)))) (pair (pair (pair tested9952 tested9953) (pair tested9954 (pair tested9955 tested9956))) (pair (pair tested9957 tested9958) (pair tested9959 (pair tested9960 tested9961)))))) (pair (pair (pair (pair (pair tested9962 tested9964) (pair tested9965 tested9966)) (pair (pair tested9967 tested9968) (pair tested9969 (pair tested9970 tested9971)))) (pair (pair (pair tested9972 tested9973) (pair tested9974 (pair tested9975 tested9976))) (pair (pair tested9977 tested9978) (pair tested9979 (pair tested9980 tested9981))))) (pair (pair (pair (pair tested9982 tested9983) (pair tested9984 (pair tested9985 tested9986))) (pair (pair tested9988 tested9989) (pair tested9990 (pair tested9991 tested9992)))) (pair (pair (pair tested9993 tested9994) (pair tested9995 (pair tested9996 tested9997))) (pair (pair tested9998 tested10000) (pair tested10001 (pair tested10002 tested10003))))))) (pair (pair (pair (pair (pair (pair tested10004 tested10005) (pair tested10006 tested10007)) (pair (pair tested10008 tested10009) (pair tested10010 (pair tested10011 tested10012)))) (pair (pair (pair tested10013 tested10014) (pair tested10015 (pair tested10016 tested10017))) (pair (pair tested10018 tested10019) (pair tested10020 (pair tested10021 tested10022))))) (pair (pair (pair (pair tested10024 tested10025) (pair tested10026 (pair tested10027 tested10029))) (pair (pair tested10030 tested10031) (pair tested10032 (pair tested10033 tested10034)))) (pair (pair (pair tested10036 tested10037) (pair tested10039 (pair tested10040 tested10041))) (pair (pair tested10042 tested10043) (pair tested10044 (pair tested10045 tested10046)))))) (pair (pair (pair (pair (pair tested10047 tested10048) (pair tested10049 tested10050)) (pair (pair tested10051 tested10052) (pair tested10054 (pair tested10055 tested10056)))) (pair (pair (pair tested10057 tested10058) (pair tested10059 (pair tested10060 tested10061))) (pair (pair tested10063 tested10064) (pair tested10065 (pair tested10066 tested10067))))) (pair (pair (pair (pair tested10068 tested10069) (pair tested10070 (pair tested10072 tested10073))) (pair (pair tested10074 tested10075) (pair tested10076 (pair tested10077 tested10078)))) (pair (pair (pair tested10079 tested10080) (pair tested10081 (pair tested10082 tested10084))) (pair (pair tested10085 tested10086) (pair tested10087 (pair tested10088 tested10089))))))))

end A366724.Junco
#print axioms A366724.Junco.page9922

import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at5962 : job kept 5962 = true := by decide +kernel
theorem tested5962 : Done 5962 5963 := one at5962
theorem at5963 : job kept 5963 = true := by decide +kernel
theorem tested5963 : Done 5963 5964 := one at5963
theorem at5964 : job kept 5964 = true := by decide +kernel
theorem tested5964 : Done 5964 5965 := one at5964
theorem at5965 : job kept 5965 = true := by decide +kernel
theorem tested5965 : Done 5965 5966 := one at5965
theorem at5966 : batch kept 5966 2 = true := by decide +kernel
theorem tested5966 : Done 5966 5968 := lane at5966
theorem at5968 : job kept 5968 = true := by decide +kernel
theorem tested5968 : Done 5968 5969 := one at5968
theorem at5969 : job kept 5969 = true := by decide +kernel
theorem tested5969 : Done 5969 5970 := one at5969
theorem at5970 : job kept 5970 = true := by decide +kernel
theorem tested5970 : Done 5970 5971 := one at5970
theorem at5971 : job kept 5971 = true := by decide +kernel
theorem tested5971 : Done 5971 5972 := one at5971
theorem at5972 : batch kept 5972 2 = true := by decide +kernel
theorem tested5972 : Done 5972 5974 := lane at5972
theorem at5974 : job kept 5974 = true := by decide +kernel
theorem tested5974 : Done 5974 5975 := one at5974
theorem at5975 : job kept 5975 = true := by decide +kernel
theorem tested5975 : Done 5975 5976 := one at5975
theorem at5976 : job kept 5976 = true := by decide +kernel
theorem tested5976 : Done 5976 5977 := one at5976
theorem at5977p0 : part 5977 0 = true := by decide +kernel
theorem at5977p1 : part 5977 1 = true := by decide +kernel
theorem at5977p2 : part 5977 2 = true := by decide +kernel
theorem at5977p3 : part 5977 3 = true := by decide +kernel
theorem tested5977 : Done 5977 5978 := one (join at5977p0 at5977p1 at5977p2 at5977p3)
theorem at5978 : batch kept 5978 2 = true := by decide +kernel
theorem tested5978 : Done 5978 5980 := lane at5978
theorem at5980p0 : part 5980 0 = true := by decide +kernel
theorem at5980p1 : part 5980 1 = true := by decide +kernel
theorem at5980p2 : part 5980 2 = true := by decide +kernel
theorem at5980p3 : part 5980 3 = true := by decide +kernel
theorem tested5980 : Done 5980 5981 := one (join at5980p0 at5980p1 at5980p2 at5980p3)
theorem at5981 : batch kept 5981 2 = true := by decide +kernel
theorem tested5981 : Done 5981 5983 := lane at5981
theorem at5983 : job kept 5983 = true := by decide +kernel
theorem tested5983 : Done 5983 5984 := one at5983
theorem at5984 : job kept 5984 = true := by decide +kernel
theorem tested5984 : Done 5984 5985 := one at5984
theorem at5985 : job kept 5985 = true := by decide +kernel
theorem tested5985 : Done 5985 5986 := one at5985
theorem at5986p0 : part 5986 0 = true := by decide +kernel
theorem at5986p1 : part 5986 1 = true := by decide +kernel
theorem at5986p2 : part 5986 2 = true := by decide +kernel
theorem at5986p3 : part 5986 3 = true := by decide +kernel
theorem tested5986 : Done 5986 5987 := one (join at5986p0 at5986p1 at5986p2 at5986p3)
theorem at5987 : batch kept 5987 2 = true := by decide +kernel
theorem tested5987 : Done 5987 5989 := lane at5987
theorem at5989 : job kept 5989 = true := by decide +kernel
theorem tested5989 : Done 5989 5990 := one at5989
theorem at5990 : job kept 5990 = true := by decide +kernel
theorem tested5990 : Done 5990 5991 := one at5990
theorem at5991 : job kept 5991 = true := by decide +kernel
theorem tested5991 : Done 5991 5992 := one at5991
theorem at5992 : job kept 5992 = true := by decide +kernel
theorem tested5992 : Done 5992 5993 := one at5992
theorem at5993 : job kept 5993 = true := by decide +kernel
theorem tested5993 : Done 5993 5994 := one at5993
theorem at5994 : job kept 5994 = true := by decide +kernel
theorem tested5994 : Done 5994 5995 := one at5994
theorem at5995 : job kept 5995 = true := by decide +kernel
theorem tested5995 : Done 5995 5996 := one at5995
theorem at5996 : batch kept 5996 2 = true := by decide +kernel
theorem tested5996 : Done 5996 5998 := lane at5996
theorem at5998 : job kept 5998 = true := by decide +kernel
theorem tested5998 : Done 5998 5999 := one at5998
theorem at5999 : job kept 5999 = true := by decide +kernel
theorem tested5999 : Done 5999 6000 := one at5999
theorem at6000p0 : part 6000 0 = true := by decide +kernel
theorem at6000p1 : part 6000 1 = true := by decide +kernel
theorem at6000p2 : part 6000 2 = true := by decide +kernel
theorem at6000p3 : part 6000 3 = true := by decide +kernel
theorem tested6000 : Done 6000 6001 := one (join at6000p0 at6000p1 at6000p2 at6000p3)
theorem at6001p0 : part 6001 0 = true := by decide +kernel
theorem at6001p1 : part 6001 1 = true := by decide +kernel
theorem at6001p2 : part 6001 2 = true := by decide +kernel
theorem at6001p3 : part 6001 3 = true := by decide +kernel
theorem tested6001 : Done 6001 6002 := one (join at6001p0 at6001p1 at6001p2 at6001p3)
theorem at6002 : batch kept 6002 2 = true := by decide +kernel
theorem tested6002 : Done 6002 6004 := lane at6002
theorem at6004p0 : part 6004 0 = true := by decide +kernel
theorem at6004p1 : part 6004 1 = true := by decide +kernel
theorem at6004p2 : part 6004 2 = true := by decide +kernel
theorem at6004p3 : part 6004 3 = true := by decide +kernel
theorem tested6004 : Done 6004 6005 := one (join at6004p0 at6004p1 at6004p2 at6004p3)
theorem at6005 : job kept 6005 = true := by decide +kernel
theorem tested6005 : Done 6005 6006 := one at6005
theorem at6006 : job kept 6006 = true := by decide +kernel
theorem tested6006 : Done 6006 6007 := one at6006
theorem at6007 : job kept 6007 = true := by decide +kernel
theorem tested6007 : Done 6007 6008 := one at6007
theorem at6008 : job kept 6008 = true := by decide +kernel
theorem tested6008 : Done 6008 6009 := one at6008
theorem at6009p0 : part 6009 0 = true := by decide +kernel
theorem at6009p1 : part 6009 1 = true := by decide +kernel
theorem at6009p2 : part 6009 2 = true := by decide +kernel
theorem at6009p3 : part 6009 3 = true := by decide +kernel
theorem tested6009 : Done 6009 6010 := one (join at6009p0 at6009p1 at6009p2 at6009p3)
theorem at6010 : job kept 6010 = true := by decide +kernel
theorem tested6010 : Done 6010 6011 := one at6010
theorem at6011 : job kept 6011 = true := by decide +kernel
theorem tested6011 : Done 6011 6012 := one at6011
theorem at6012 : job kept 6012 = true := by decide +kernel
theorem tested6012 : Done 6012 6013 := one at6012
theorem at6013 : job kept 6013 = true := by decide +kernel
theorem tested6013 : Done 6013 6014 := one at6013
theorem at6014 : job kept 6014 = true := by decide +kernel
theorem tested6014 : Done 6014 6015 := one at6014
theorem at6015 : job kept 6015 = true := by decide +kernel
theorem tested6015 : Done 6015 6016 := one at6015
theorem at6016p0 : part 6016 0 = true := by decide +kernel
theorem at6016p1 : part 6016 1 = true := by decide +kernel
theorem at6016p2 : part 6016 2 = true := by decide +kernel
theorem at6016p3 : part 6016 3 = true := by decide +kernel
theorem tested6016 : Done 6016 6017 := one (join at6016p0 at6016p1 at6016p2 at6016p3)
theorem at6017 : batch kept 6017 2 = true := by decide +kernel
theorem tested6017 : Done 6017 6019 := lane at6017
theorem at6019 : job kept 6019 = true := by decide +kernel
theorem tested6019 : Done 6019 6020 := one at6019
theorem at6020 : job kept 6020 = true := by decide +kernel
theorem tested6020 : Done 6020 6021 := one at6020
theorem at6021 : job kept 6021 = true := by decide +kernel
theorem tested6021 : Done 6021 6022 := one at6021
theorem at6022 : job kept 6022 = true := by decide +kernel
theorem tested6022 : Done 6022 6023 := one at6022
theorem at6023 : job kept 6023 = true := by decide +kernel
theorem tested6023 : Done 6023 6024 := one at6023
theorem at6024 : job kept 6024 = true := by decide +kernel
theorem tested6024 : Done 6024 6025 := one at6024
theorem at6025p0 : part 6025 0 = true := by decide +kernel
theorem at6025p1 : part 6025 1 = true := by decide +kernel
theorem at6025p2 : part 6025 2 = true := by decide +kernel
theorem at6025p3 : part 6025 3 = true := by decide +kernel
theorem tested6025 : Done 6025 6026 := one (join at6025p0 at6025p1 at6025p2 at6025p3)
theorem at6026 : batch kept 6026 2 = true := by decide +kernel
theorem tested6026 : Done 6026 6028 := lane at6026
theorem at6028p0 : part 6028 0 = true := by decide +kernel
theorem at6028p1 : part 6028 1 = true := by decide +kernel
theorem at6028p2 : part 6028 2 = true := by decide +kernel
theorem at6028p3 : part 6028 3 = true := by decide +kernel
theorem tested6028 : Done 6028 6029 := one (join at6028p0 at6028p1 at6028p2 at6028p3)
theorem at6029 : batch kept 6029 2 = true := by decide +kernel
theorem tested6029 : Done 6029 6031 := lane at6029
theorem at6031 : job kept 6031 = true := by decide +kernel
theorem tested6031 : Done 6031 6032 := one at6031
theorem at6032 : job kept 6032 = true := by decide +kernel
theorem tested6032 : Done 6032 6033 := one at6032
theorem at6033 : job kept 6033 = true := by decide +kernel
theorem tested6033 : Done 6033 6034 := one at6033
theorem at6034 : job kept 6034 = true := by decide +kernel
theorem tested6034 : Done 6034 6035 := one at6034
theorem at6035 : job kept 6035 = true := by decide +kernel
theorem tested6035 : Done 6035 6036 := one at6035
theorem at6036p0 : part 6036 0 = true := by decide +kernel
theorem at6036p1 : part 6036 1 = true := by decide +kernel
theorem at6036p2 : part 6036 2 = true := by decide +kernel
theorem at6036p3 : part 6036 3 = true := by decide +kernel
theorem tested6036 : Done 6036 6037 := one (join at6036p0 at6036p1 at6036p2 at6036p3)
theorem at6037 : batch kept 6037 2 = true := by decide +kernel
theorem tested6037 : Done 6037 6039 := lane at6037
theorem at6039 : job kept 6039 = true := by decide +kernel
theorem tested6039 : Done 6039 6040 := one at6039
theorem at6040p0 : part 6040 0 = true := by decide +kernel
theorem at6040p1 : part 6040 1 = true := by decide +kernel
theorem at6040p2 : part 6040 2 = true := by decide +kernel
theorem at6040p3 : part 6040 3 = true := by decide +kernel
theorem tested6040 : Done 6040 6041 := one (join at6040p0 at6040p1 at6040p2 at6040p3)
theorem at6041 : job kept 6041 = true := by decide +kernel
theorem tested6041 : Done 6041 6042 := one at6041
theorem at6042 : job kept 6042 = true := by decide +kernel
theorem tested6042 : Done 6042 6043 := one at6042
theorem at6043 : job kept 6043 = true := by decide +kernel
theorem tested6043 : Done 6043 6044 := one at6043
theorem at6044 : batch kept 6044 2 = true := by decide +kernel
theorem tested6044 : Done 6044 6046 := lane at6044
theorem at6046 : job kept 6046 = true := by decide +kernel
theorem tested6046 : Done 6046 6047 := one at6046
theorem at6047 : batch kept 6047 2 = true := by decide +kernel
theorem tested6047 : Done 6047 6049 := lane at6047
theorem at6049p0 : part 6049 0 = true := by decide +kernel
theorem at6049p1 : part 6049 1 = true := by decide +kernel
theorem at6049p2 : part 6049 2 = true := by decide +kernel
theorem at6049p3 : part 6049 3 = true := by decide +kernel
theorem tested6049 : Done 6049 6050 := one (join at6049p0 at6049p1 at6049p2 at6049p3)
theorem at6050 : batch kept 6050 2 = true := by decide +kernel
theorem tested6050 : Done 6050 6052 := lane at6050
theorem at6052 : job kept 6052 = true := by decide +kernel
theorem tested6052 : Done 6052 6053 := one at6052
theorem at6053 : job kept 6053 = true := by decide +kernel
theorem tested6053 : Done 6053 6054 := one at6053
theorem at6054p0 : part 6054 0 = true := by decide +kernel
theorem at6054p1 : part 6054 1 = true := by decide +kernel
theorem at6054p2 : part 6054 2 = true := by decide +kernel
theorem at6054p3 : part 6054 3 = true := by decide +kernel
theorem tested6054 : Done 6054 6055 := one (join at6054p0 at6054p1 at6054p2 at6054p3)
theorem at6055 : job kept 6055 = true := by decide +kernel
theorem tested6055 : Done 6055 6056 := one at6055
theorem at6056 : job kept 6056 = true := by decide +kernel
theorem tested6056 : Done 6056 6057 := one at6056
theorem at6057 : job kept 6057 = true := by decide +kernel
theorem tested6057 : Done 6057 6058 := one at6057
theorem at6058 : job kept 6058 = true := by decide +kernel
theorem tested6058 : Done 6058 6059 := one at6058
theorem at6059 : job kept 6059 = true := by decide +kernel
theorem tested6059 : Done 6059 6060 := one at6059
theorem at6060 : job kept 6060 = true := by decide +kernel
theorem tested6060 : Done 6060 6061 := one at6060
theorem at6061 : job kept 6061 = true := by decide +kernel
theorem tested6061 : Done 6061 6062 := one at6061
theorem at6062 : batch kept 6062 2 = true := by decide +kernel
theorem tested6062 : Done 6062 6064 := lane at6062
theorem at6064p0 : part 6064 0 = true := by decide +kernel
theorem at6064p1 : part 6064 1 = true := by decide +kernel
theorem at6064p2 : part 6064 2 = true := by decide +kernel
theorem at6064p3 : part 6064 3 = true := by decide +kernel
theorem tested6064 : Done 6064 6065 := one (join at6064p0 at6064p1 at6064p2 at6064p3)
theorem at6065 : job kept 6065 = true := by decide +kernel
theorem tested6065 : Done 6065 6066 := one at6065
theorem at6066 : job kept 6066 = true := by decide +kernel
theorem tested6066 : Done 6066 6067 := one at6066
theorem at6067 : batch kept 6067 2 = true := by decide +kernel
theorem tested6067 : Done 6067 6069 := lane at6067
theorem at6069 : job kept 6069 = true := by decide +kernel
theorem tested6069 : Done 6069 6070 := one at6069
theorem at6070p0 : part 6070 0 = true := by decide +kernel
theorem at6070p1 : part 6070 1 = true := by decide +kernel
theorem at6070p2 : part 6070 2 = true := by decide +kernel
theorem at6070p3 : part 6070 3 = true := by decide +kernel
theorem tested6070 : Done 6070 6071 := one (join at6070p0 at6070p1 at6070p2 at6070p3)
theorem at6071 : job kept 6071 = true := by decide +kernel
theorem tested6071 : Done 6071 6072 := one at6071
theorem at6072 : job kept 6072 = true := by decide +kernel
theorem tested6072 : Done 6072 6073 := one at6072
theorem at6073 : job kept 6073 = true := by decide +kernel
theorem tested6073 : Done 6073 6074 := one at6073
theorem at6074 : batch kept 6074 2 = true := by decide +kernel
theorem tested6074 : Done 6074 6076 := lane at6074
theorem at6076p0 : part 6076 0 = true := by decide +kernel
theorem at6076p1 : part 6076 1 = true := by decide +kernel
theorem at6076p2 : part 6076 2 = true := by decide +kernel
theorem at6076p3 : part 6076 3 = true := by decide +kernel
theorem tested6076 : Done 6076 6077 := one (join at6076p0 at6076p1 at6076p2 at6076p3)
theorem at6077 : batch kept 6077 2 = true := by decide +kernel
theorem tested6077 : Done 6077 6079 := lane at6077
theorem at6079 : job kept 6079 = true := by decide +kernel
theorem tested6079 : Done 6079 6080 := one at6079
theorem at6080 : job kept 6080 = true := by decide +kernel
theorem tested6080 : Done 6080 6081 := one at6080
theorem at6081p0 : part 6081 0 = true := by decide +kernel
theorem at6081p1 : part 6081 1 = true := by decide +kernel
theorem at6081p2 : part 6081 2 = true := by decide +kernel
theorem at6081p3 : part 6081 3 = true := by decide +kernel
theorem tested6081 : Done 6081 6082 := one (join at6081p0 at6081p1 at6081p2 at6081p3)
theorem at6082 : job kept 6082 = true := by decide +kernel
theorem tested6082 : Done 6082 6083 := one at6082
theorem at6083 : job kept 6083 = true := by decide +kernel
theorem tested6083 : Done 6083 6084 := one at6083
theorem at6084p0 : part 6084 0 = true := by decide +kernel
theorem at6084p1 : part 6084 1 = true := by decide +kernel
theorem at6084p2 : part 6084 2 = true := by decide +kernel
theorem at6084p3 : part 6084 3 = true := by decide +kernel
theorem tested6084 : Done 6084 6085 := one (join at6084p0 at6084p1 at6084p2 at6084p3)
theorem at6085 : job kept 6085 = true := by decide +kernel
theorem tested6085 : Done 6085 6086 := one at6085
theorem at6086 : batch kept 6086 2 = true := by decide +kernel
theorem tested6086 : Done 6086 6088 := lane at6086
theorem at6088 : job kept 6088 = true := by decide +kernel
theorem tested6088 : Done 6088 6089 := one at6088
theorem at6089 : job kept 6089 = true := by decide +kernel
theorem tested6089 : Done 6089 6090 := one at6089
theorem at6090 : job kept 6090 = true := by decide +kernel
theorem tested6090 : Done 6090 6091 := one at6090
theorem at6091 : job kept 6091 = true := by decide +kernel
theorem tested6091 : Done 6091 6092 := one at6091
theorem at6092 : batch kept 6092 2 = true := by decide +kernel
theorem tested6092 : Done 6092 6094 := lane at6092
theorem at6094 : job kept 6094 = true := by decide +kernel
theorem tested6094 : Done 6094 6095 := one at6094
theorem at6095 : job kept 6095 = true := by decide +kernel
theorem tested6095 : Done 6095 6096 := one at6095
theorem at6096p0 : part 6096 0 = true := by decide +kernel
theorem at6096p1 : part 6096 1 = true := by decide +kernel
theorem at6096p2 : part 6096 2 = true := by decide +kernel
theorem at6096p3 : part 6096 3 = true := by decide +kernel
theorem tested6096 : Done 6096 6097 := one (join at6096p0 at6096p1 at6096p2 at6096p3)
theorem at6097 : job kept 6097 = true := by decide +kernel
theorem tested6097 : Done 6097 6098 := one at6097
theorem at6098 : job kept 6098 = true := by decide +kernel
theorem tested6098 : Done 6098 6099 := one at6098
theorem at6099 : job kept 6099 = true := by decide +kernel
theorem tested6099 : Done 6099 6100 := one at6099
theorem at6100p0 : part 6100 0 = true := by decide +kernel
theorem at6100p1 : part 6100 1 = true := by decide +kernel
theorem at6100p2 : part 6100 2 = true := by decide +kernel
theorem at6100p3 : part 6100 3 = true := by decide +kernel
theorem tested6100 : Done 6100 6101 := one (join at6100p0 at6100p1 at6100p2 at6100p3)
theorem at6101 : batch kept 6101 2 = true := by decide +kernel
theorem tested6101 : Done 6101 6103 := lane at6101
theorem at6103 : job kept 6103 = true := by decide +kernel
theorem tested6103 : Done 6103 6104 := one at6103
theorem at6104 : job kept 6104 = true := by decide +kernel
theorem tested6104 : Done 6104 6105 := one at6104
theorem at6105p0 : part 6105 0 = true := by decide +kernel
theorem at6105p1 : part 6105 1 = true := by decide +kernel
theorem at6105p2 : part 6105 2 = true := by decide +kernel
theorem at6105p3 : part 6105 3 = true := by decide +kernel
theorem tested6105 : Done 6105 6106 := one (join at6105p0 at6105p1 at6105p2 at6105p3)
theorem at6106p0 : part 6106 0 = true := by decide +kernel
theorem at6106p1 : part 6106 1 = true := by decide +kernel
theorem at6106p2 : part 6106 2 = true := by decide +kernel
theorem at6106p3 : part 6106 3 = true := by decide +kernel
theorem tested6106 : Done 6106 6107 := one (join at6106p0 at6106p1 at6106p2 at6106p3)
theorem at6107 : job kept 6107 = true := by decide +kernel
theorem tested6107 : Done 6107 6108 := one at6107
theorem at6108 : job kept 6108 = true := by decide +kernel
theorem tested6108 : Done 6108 6109 := one at6108
theorem at6109 : job kept 6109 = true := by decide +kernel
theorem tested6109 : Done 6109 6110 := one at6109
theorem at6110 : batch kept 6110 2 = true := by decide +kernel
theorem tested6110 : Done 6110 6112 := lane at6110
theorem at6112p0 : part 6112 0 = true := by decide +kernel
theorem at6112p1 : part 6112 1 = true := by decide +kernel
theorem at6112p2 : part 6112 2 = true := by decide +kernel
theorem at6112p3 : part 6112 3 = true := by decide +kernel
theorem tested6112 : Done 6112 6113 := one (join at6112p0 at6112p1 at6112p2 at6112p3)
theorem at6113 : job kept 6113 = true := by decide +kernel
theorem tested6113 : Done 6113 6114 := one at6113
theorem at6114 : job kept 6114 = true := by decide +kernel
theorem tested6114 : Done 6114 6115 := one at6114
theorem at6115 : job kept 6115 = true := by decide +kernel
theorem tested6115 : Done 6115 6116 := one at6115
theorem at6116 : job kept 6116 = true := by decide +kernel
theorem tested6116 : Done 6116 6117 := one at6116
theorem at6117 : job kept 6117 = true := by decide +kernel
theorem tested6117 : Done 6117 6118 := one at6117
theorem at6118 : job kept 6118 = true := by decide +kernel
theorem tested6118 : Done 6118 6119 := one at6118
theorem at6119 : job kept 6119 = true := by decide +kernel
theorem tested6119 : Done 6119 6120 := one at6119
theorem at6120 : job kept 6120 = true := by decide +kernel
theorem tested6120 : Done 6120 6121 := one at6120
theorem at6121p0 : part 6121 0 = true := by decide +kernel
theorem at6121p1 : part 6121 1 = true := by decide +kernel
theorem at6121p2 : part 6121 2 = true := by decide +kernel
theorem at6121p3 : part 6121 3 = true := by decide +kernel
theorem tested6121 : Done 6121 6122 := one (join at6121p0 at6121p1 at6121p2 at6121p3)
theorem at6122 : batch kept 6122 2 = true := by decide +kernel
theorem tested6122 : Done 6122 6124 := lane at6122
theorem at6124p0 : part 6124 0 = true := by decide +kernel
theorem at6124p1 : part 6124 1 = true := by decide +kernel
theorem at6124p2 : part 6124 2 = true := by decide +kernel
theorem at6124p3 : part 6124 3 = true := by decide +kernel
theorem tested6124 : Done 6124 6125 := one (join at6124p0 at6124p1 at6124p2 at6124p3)
theorem at6125 : job kept 6125 = true := by decide +kernel
theorem tested6125 : Done 6125 6126 := one at6125
theorem at6126p0 : part 6126 0 = true := by decide +kernel
theorem at6126p1 : part 6126 1 = true := by decide +kernel
theorem at6126p2 : part 6126 2 = true := by decide +kernel
theorem at6126p3 : part 6126 3 = true := by decide +kernel
theorem tested6126 : Done 6126 6127 := one (join at6126p0 at6126p1 at6126p2 at6126p3)
theorem at6127 : job kept 6127 = true := by decide +kernel
theorem tested6127 : Done 6127 6128 := one at6127
theorem at6128 : job kept 6128 = true := by decide +kernel
theorem tested6128 : Done 6128 6129 := one at6128
theorem at6129 : job kept 6129 = true := by decide +kernel
theorem tested6129 : Done 6129 6130 := one at6129
theorem at6130 : job kept 6130 = true := by decide +kernel
theorem tested6130 : Done 6130 6131 := one at6130
theorem at6131 : job kept 6131 = true := by decide +kernel
theorem tested6131 : Done 6131 6132 := one at6131
theorem at6132 : job kept 6132 = true := by decide +kernel
theorem tested6132 : Done 6132 6133 := one at6132
theorem at6133 : job kept 6133 = true := by decide +kernel
theorem tested6133 : Done 6133 6134 := one at6133
theorem at6134 : job kept 6134 = true := by decide +kernel
theorem tested6134 : Done 6134 6135 := one at6134
theorem at6135 : job kept 6135 = true := by decide +kernel
theorem tested6135 : Done 6135 6136 := one at6135
theorem at6136p0 : part 6136 0 = true := by decide +kernel
theorem at6136p1 : part 6136 1 = true := by decide +kernel
theorem at6136p2 : part 6136 2 = true := by decide +kernel
theorem at6136p3 : part 6136 3 = true := by decide +kernel
theorem tested6136 : Done 6136 6137 := one (join at6136p0 at6136p1 at6136p2 at6136p3)
theorem at6137 : job kept 6137 = true := by decide +kernel
theorem tested6137 : Done 6137 6138 := one at6137
theorem at6138 : job kept 6138 = true := by decide +kernel
theorem tested6138 : Done 6138 6139 := one at6138
theorem at6139 : job kept 6139 = true := by decide +kernel
theorem tested6139 : Done 6139 6140 := one at6139
theorem at6140 : job kept 6140 = true := by decide +kernel
theorem tested6140 : Done 6140 6141 := one at6140
theorem at6141 : job kept 6141 = true := by decide +kernel
theorem tested6141 : Done 6141 6142 := one at6141
theorem at6142 : job kept 6142 = true := by decide +kernel
theorem tested6142 : Done 6142 6143 := one at6142
theorem at6143 : job kept 6143 = true := by decide +kernel
theorem tested6143 : Done 6143 6144 := one at6143
theorem at6144 : job kept 6144 = true := by decide +kernel
theorem tested6144 : Done 6144 6145 := one at6144
theorem at6145p0 : part 6145 0 = true := by decide +kernel
theorem at6145p1 : part 6145 1 = true := by decide +kernel
theorem at6145p2 : part 6145 2 = true := by decide +kernel
theorem at6145p3 : part 6145 3 = true := by decide +kernel
theorem tested6145 : Done 6145 6146 := one (join at6145p0 at6145p1 at6145p2 at6145p3)
theorem at6146 : batch kept 6146 2 = true := by decide +kernel
theorem tested6146 : Done 6146 6148 := lane at6146
theorem at6148p0 : part 6148 0 = true := by decide +kernel
theorem at6148p1 : part 6148 1 = true := by decide +kernel
theorem at6148p2 : part 6148 2 = true := by decide +kernel
theorem at6148p3 : part 6148 3 = true := by decide +kernel
theorem tested6148 : Done 6148 6149 := one (join at6148p0 at6148p1 at6148p2 at6148p3)
theorem at6149 : batch kept 6149 2 = true := by decide +kernel
theorem tested6149 : Done 6149 6151 := lane at6149
theorem at6151 : job kept 6151 = true := by decide +kernel
theorem tested6151 : Done 6151 6152 := one at6151
theorem at6152 : job kept 6152 = true := by decide +kernel
theorem tested6152 : Done 6152 6153 := one at6152
theorem at6153 : job kept 6153 = true := by decide +kernel
theorem tested6153 : Done 6153 6154 := one at6153
theorem at6154p0 : part 6154 0 = true := by decide +kernel
theorem at6154p1 : part 6154 1 = true := by decide +kernel
theorem at6154p2 : part 6154 2 = true := by decide +kernel
theorem at6154p3 : part 6154 3 = true := by decide +kernel
theorem tested6154 : Done 6154 6155 := one (join at6154p0 at6154p1 at6154p2 at6154p3)
theorem at6155 : job kept 6155 = true := by decide +kernel
theorem tested6155 : Done 6155 6156 := one at6155
theorem at6156 : job kept 6156 = true := by decide +kernel
theorem tested6156 : Done 6156 6157 := one at6156
theorem at6157 : batch kept 6157 2 = true := by decide +kernel
theorem tested6157 : Done 6157 6159 := lane at6157
theorem at6159 : job kept 6159 = true := by decide +kernel
theorem tested6159 : Done 6159 6160 := one at6159
theorem at6160p0 : part 6160 0 = true := by decide +kernel
theorem at6160p1 : part 6160 1 = true := by decide +kernel
theorem at6160p2 : part 6160 2 = true := by decide +kernel
theorem at6160p3 : part 6160 3 = true := by decide +kernel
theorem tested6160 : Done 6160 6161 := one (join at6160p0 at6160p1 at6160p2 at6160p3)
theorem at6161 : job kept 6161 = true := by decide +kernel
theorem tested6161 : Done 6161 6162 := one at6161
theorem at6162 : job kept 6162 = true := by decide +kernel
theorem tested6162 : Done 6162 6163 := one at6162
theorem at6163 : job kept 6163 = true := by decide +kernel
theorem tested6163 : Done 6163 6164 := one at6163
theorem at6164 : batch kept 6164 2 = true := by decide +kernel
theorem tested6164 : Done 6164 6166 := lane at6164
theorem at6166p0 : part 6166 0 = true := by decide +kernel
theorem at6166p1 : part 6166 1 = true := by decide +kernel
theorem at6166p2 : part 6166 2 = true := by decide +kernel
theorem at6166p3 : part 6166 3 = true := by decide +kernel
theorem tested6166 : Done 6166 6167 := one (join at6166p0 at6166p1 at6166p2 at6166p3)
theorem at6167 : job kept 6167 = true := by decide +kernel
theorem tested6167 : Done 6167 6168 := one at6167
theorem at6168 : job kept 6168 = true := by decide +kernel
theorem tested6168 : Done 6168 6169 := one at6168
theorem at6169p0 : part 6169 0 = true := by decide +kernel
theorem at6169p1 : part 6169 1 = true := by decide +kernel
theorem at6169p2 : part 6169 2 = true := by decide +kernel
theorem at6169p3 : part 6169 3 = true := by decide +kernel
theorem tested6169 : Done 6169 6170 := one (join at6169p0 at6169p1 at6169p2 at6169p3)
theorem at6170 : batch kept 6170 2 = true := by decide +kernel
theorem tested6170 : Done 6170 6172 := lane at6170
theorem at6172 : job kept 6172 = true := by decide +kernel
theorem tested6172 : Done 6172 6173 := one at6172
theorem at6173 : job kept 6173 = true := by decide +kernel
theorem tested6173 : Done 6173 6174 := one at6173
theorem at6174 : job kept 6174 = true := by decide +kernel
theorem tested6174 : Done 6174 6175 := one at6174
theorem at6175 : job kept 6175 = true := by decide +kernel
theorem tested6175 : Done 6175 6176 := one at6175

theorem page5962 : Done 5962 6176 :=
  (pair (pair (pair (pair (pair (pair (pair tested5962 tested5963) (pair tested5964 (pair tested5965 tested5966))) (pair (pair tested5968 (pair tested5969 tested5970)) (pair tested5971 (pair tested5972 tested5974)))) (pair (pair (pair tested5975 (pair tested5976 tested5977)) (pair tested5978 (pair tested5980 tested5981))) (pair (pair tested5983 (pair tested5984 tested5985)) (pair tested5986 (pair tested5987 tested5989))))) (pair (pair (pair (pair tested5990 tested5991) (pair tested5992 (pair tested5993 tested5994))) (pair (pair tested5995 (pair tested5996 tested5998)) (pair tested5999 (pair tested6000 tested6001)))) (pair (pair (pair tested6002 (pair tested6004 tested6005)) (pair tested6006 (pair tested6007 tested6008))) (pair (pair tested6009 (pair tested6010 tested6011)) (pair tested6012 (pair tested6013 tested6014)))))) (pair (pair (pair (pair (pair tested6015 tested6016) (pair tested6017 (pair tested6019 tested6020))) (pair (pair tested6021 (pair tested6022 tested6023)) (pair tested6024 (pair tested6025 tested6026)))) (pair (pair (pair tested6028 (pair tested6029 tested6031)) (pair tested6032 (pair tested6033 tested6034))) (pair (pair tested6035 (pair tested6036 tested6037)) (pair tested6039 (pair tested6040 tested6041))))) (pair (pair (pair (pair tested6042 (pair tested6043 tested6044)) (pair tested6046 (pair tested6047 tested6049))) (pair (pair tested6050 (pair tested6052 tested6053)) (pair tested6054 (pair tested6055 tested6056)))) (pair (pair (pair tested6057 (pair tested6058 tested6059)) (pair tested6060 (pair tested6061 tested6062))) (pair (pair tested6064 (pair tested6065 tested6066)) (pair tested6067 (pair tested6069 tested6070))))))) (pair (pair (pair (pair (pair (pair tested6071 tested6072) (pair tested6073 (pair tested6074 tested6076))) (pair (pair tested6077 (pair tested6079 tested6080)) (pair tested6081 (pair tested6082 tested6083)))) (pair (pair (pair tested6084 (pair tested6085 tested6086)) (pair tested6088 (pair tested6089 tested6090))) (pair (pair tested6091 (pair tested6092 tested6094)) (pair tested6095 (pair tested6096 tested6097))))) (pair (pair (pair (pair tested6098 tested6099) (pair tested6100 (pair tested6101 tested6103))) (pair (pair tested6104 (pair tested6105 tested6106)) (pair tested6107 (pair tested6108 tested6109)))) (pair (pair (pair tested6110 (pair tested6112 tested6113)) (pair tested6114 (pair tested6115 tested6116))) (pair (pair tested6117 (pair tested6118 tested6119)) (pair tested6120 (pair tested6121 tested6122)))))) (pair (pair (pair (pair (pair tested6124 tested6125) (pair tested6126 (pair tested6127 tested6128))) (pair (pair tested6129 (pair tested6130 tested6131)) (pair tested6132 (pair tested6133 tested6134)))) (pair (pair (pair tested6135 (pair tested6136 tested6137)) (pair tested6138 (pair tested6139 tested6140))) (pair (pair tested6141 (pair tested6142 tested6143)) (pair tested6144 (pair tested6145 tested6146))))) (pair (pair (pair (pair tested6148 (pair tested6149 tested6151)) (pair tested6152 (pair tested6153 tested6154))) (pair (pair tested6155 (pair tested6156 tested6157)) (pair tested6159 (pair tested6160 tested6161)))) (pair (pair (pair tested6162 (pair tested6163 tested6164)) (pair tested6166 (pair tested6167 tested6168))) (pair (pair tested6169 (pair tested6170 tested6172)) (pair tested6173 (pair tested6174 tested6175))))))))

end A366724.Junco
#print axioms A366724.Junco.page5962

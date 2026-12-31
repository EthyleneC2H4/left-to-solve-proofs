import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at57991 : job kept 57991 = true := by decide +kernel
theorem tested57991 : Done 57991 57992 := one at57991
theorem at57992 : job kept 57992 = true := by decide +kernel
theorem tested57992 : Done 57992 57993 := one at57992
theorem at57993 : job kept 57993 = true := by decide +kernel
theorem tested57993 : Done 57993 57994 := one at57993
theorem at57994p0 : part 57994 0 = true := by decide +kernel
theorem at57994p1 : part 57994 1 = true := by decide +kernel
theorem at57994p2 : part 57994 2 = true := by decide +kernel
theorem at57994p3 : part 57994 3 = true := by decide +kernel
theorem tested57994 : Done 57994 57995 := one (join at57994p0 at57994p1 at57994p2 at57994p3)
theorem at57995 : job kept 57995 = true := by decide +kernel
theorem tested57995 : Done 57995 57996 := one at57995
theorem at57996 : job kept 57996 = true := by decide +kernel
theorem tested57996 : Done 57996 57997 := one at57996
theorem at57997 : batch kept 57997 2 = true := by decide +kernel
theorem tested57997 : Done 57997 57999 := lane at57997
theorem at57999 : job kept 57999 = true := by decide +kernel
theorem tested57999 : Done 57999 58000 := one at57999
theorem at58000 : job kept 58000 = true := by decide +kernel
theorem tested58000 : Done 58000 58001 := one at58000
theorem at58001 : job kept 58001 = true := by decide +kernel
theorem tested58001 : Done 58001 58002 := one at58001
theorem at58002 : job kept 58002 = true := by decide +kernel
theorem tested58002 : Done 58002 58003 := one at58002
theorem at58003 : job kept 58003 = true := by decide +kernel
theorem tested58003 : Done 58003 58004 := one at58003
theorem at58004 : job kept 58004 = true := by decide +kernel
theorem tested58004 : Done 58004 58005 := one at58004
theorem at58005 : job kept 58005 = true := by decide +kernel
theorem tested58005 : Done 58005 58006 := one at58005
theorem at58006 : job kept 58006 = true := by decide +kernel
theorem tested58006 : Done 58006 58007 := one at58006
theorem at58007 : job kept 58007 = true := by decide +kernel
theorem tested58007 : Done 58007 58008 := one at58007
theorem at58008 : job kept 58008 = true := by decide +kernel
theorem tested58008 : Done 58008 58009 := one at58008
theorem at58009p0 : part 58009 0 = true := by decide +kernel
theorem at58009p1 : part 58009 1 = true := by decide +kernel
theorem at58009p2 : part 58009 2 = true := by decide +kernel
theorem at58009p3 : part 58009 3 = true := by decide +kernel
theorem tested58009 : Done 58009 58010 := one (join at58009p0 at58009p1 at58009p2 at58009p3)
theorem at58010 : job kept 58010 = true := by decide +kernel
theorem tested58010 : Done 58010 58011 := one at58010
theorem at58011 : job kept 58011 = true := by decide +kernel
theorem tested58011 : Done 58011 58012 := one at58011
theorem at58012 : job kept 58012 = true := by decide +kernel
theorem tested58012 : Done 58012 58013 := one at58012
theorem at58013 : batch kept 58013 2 = true := by decide +kernel
theorem tested58013 : Done 58013 58015 := lane at58013
theorem at58015 : job kept 58015 = true := by decide +kernel
theorem tested58015 : Done 58015 58016 := one at58015
theorem at58016 : job kept 58016 = true := by decide +kernel
theorem tested58016 : Done 58016 58017 := one at58016
theorem at58017 : job kept 58017 = true := by decide +kernel
theorem tested58017 : Done 58017 58018 := one at58017
theorem at58018 : job kept 58018 = true := by decide +kernel
theorem tested58018 : Done 58018 58019 := one at58018
theorem at58019 : job kept 58019 = true := by decide +kernel
theorem tested58019 : Done 58019 58020 := one at58019
theorem at58020 : job kept 58020 = true := by decide +kernel
theorem tested58020 : Done 58020 58021 := one at58020
theorem at58021 : job kept 58021 = true := by decide +kernel
theorem tested58021 : Done 58021 58022 := one at58021
theorem at58022 : batch kept 58022 2 = true := by decide +kernel
theorem tested58022 : Done 58022 58024 := lane at58022
theorem at58024p0 : part 58024 0 = true := by decide +kernel
theorem at58024p1 : part 58024 1 = true := by decide +kernel
theorem at58024p2 : part 58024 2 = true := by decide +kernel
theorem at58024p3 : part 58024 3 = true := by decide +kernel
theorem tested58024 : Done 58024 58025 := one (join at58024p0 at58024p1 at58024p2 at58024p3)
theorem at58025 : job kept 58025 = true := by decide +kernel
theorem tested58025 : Done 58025 58026 := one at58025
theorem at58026 : job kept 58026 = true := by decide +kernel
theorem tested58026 : Done 58026 58027 := one at58026
theorem at58027 : batch kept 58027 2 = true := by decide +kernel
theorem tested58027 : Done 58027 58029 := lane at58027
theorem at58029 : job kept 58029 = true := by decide +kernel
theorem tested58029 : Done 58029 58030 := one at58029
theorem at58030 : job kept 58030 = true := by decide +kernel
theorem tested58030 : Done 58030 58031 := one at58030
theorem at58031 : job kept 58031 = true := by decide +kernel
theorem tested58031 : Done 58031 58032 := one at58031
theorem at58032 : job kept 58032 = true := by decide +kernel
theorem tested58032 : Done 58032 58033 := one at58032
theorem at58033 : job kept 58033 = true := by decide +kernel
theorem tested58033 : Done 58033 58034 := one at58033
theorem at58034 : batch kept 58034 2 = true := by decide +kernel
theorem tested58034 : Done 58034 58036 := lane at58034
theorem at58036p0 : part 58036 0 = true := by decide +kernel
theorem at58036p1 : part 58036 1 = true := by decide +kernel
theorem at58036p2 : part 58036 2 = true := by decide +kernel
theorem at58036p3 : part 58036 3 = true := by decide +kernel
theorem tested58036 : Done 58036 58037 := one (join at58036p0 at58036p1 at58036p2 at58036p3)
theorem at58037 : batch kept 58037 2 = true := by decide +kernel
theorem tested58037 : Done 58037 58039 := lane at58037
theorem at58039 : job kept 58039 = true := by decide +kernel
theorem tested58039 : Done 58039 58040 := one at58039
theorem at58040 : job kept 58040 = true := by decide +kernel
theorem tested58040 : Done 58040 58041 := one at58040
theorem at58041 : job kept 58041 = true := by decide +kernel
theorem tested58041 : Done 58041 58042 := one at58041
theorem at58042 : batch kept 58042 2 = true := by decide +kernel
theorem tested58042 : Done 58042 58044 := lane at58042
theorem at58044 : job kept 58044 = true := by decide +kernel
theorem tested58044 : Done 58044 58045 := one at58044
theorem at58045 : job kept 58045 = true := by decide +kernel
theorem tested58045 : Done 58045 58046 := one at58045
theorem at58046 : batch kept 58046 2 = true := by decide +kernel
theorem tested58046 : Done 58046 58048 := lane at58046
theorem at58048 : job kept 58048 = true := by decide +kernel
theorem tested58048 : Done 58048 58049 := one at58048
theorem at58049 : job kept 58049 = true := by decide +kernel
theorem tested58049 : Done 58049 58050 := one at58049
theorem at58050 : job kept 58050 = true := by decide +kernel
theorem tested58050 : Done 58050 58051 := one at58050
theorem at58051 : job kept 58051 = true := by decide +kernel
theorem tested58051 : Done 58051 58052 := one at58051
theorem at58052 : batch kept 58052 2 = true := by decide +kernel
theorem tested58052 : Done 58052 58054 := lane at58052
theorem at58054 : job kept 58054 = true := by decide +kernel
theorem tested58054 : Done 58054 58055 := one at58054
theorem at58055 : job kept 58055 = true := by decide +kernel
theorem tested58055 : Done 58055 58056 := one at58055
theorem at58056 : job kept 58056 = true := by decide +kernel
theorem tested58056 : Done 58056 58057 := one at58056
theorem at58057p0 : part 58057 0 = true := by decide +kernel
theorem at58057p1 : part 58057 1 = true := by decide +kernel
theorem at58057p2 : part 58057 2 = true := by decide +kernel
theorem at58057p3 : part 58057 3 = true := by decide +kernel
theorem tested58057 : Done 58057 58058 := one (join at58057p0 at58057p1 at58057p2 at58057p3)
theorem at58058 : batch kept 58058 2 = true := by decide +kernel
theorem tested58058 : Done 58058 58060 := lane at58058
theorem at58060p0 : part 58060 0 = true := by decide +kernel
theorem at58060p1 : part 58060 1 = true := by decide +kernel
theorem at58060p2 : part 58060 2 = true := by decide +kernel
theorem at58060p3 : part 58060 3 = true := by decide +kernel
theorem tested58060 : Done 58060 58061 := one (join at58060p0 at58060p1 at58060p2 at58060p3)
theorem at58061 : batch kept 58061 3 = true := by decide +kernel
theorem tested58061 : Done 58061 58064 := lane at58061
theorem at58064 : job kept 58064 = true := by decide +kernel
theorem tested58064 : Done 58064 58065 := one at58064
theorem at58065 : job kept 58065 = true := by decide +kernel
theorem tested58065 : Done 58065 58066 := one at58065
theorem at58066p0 : part 58066 0 = true := by decide +kernel
theorem at58066p1 : part 58066 1 = true := by decide +kernel
theorem at58066p2 : part 58066 2 = true := by decide +kernel
theorem at58066p3 : part 58066 3 = true := by decide +kernel
theorem tested58066 : Done 58066 58067 := one (join at58066p0 at58066p1 at58066p2 at58066p3)
theorem at58067 : batch kept 58067 2 = true := by decide +kernel
theorem tested58067 : Done 58067 58069 := lane at58067
theorem at58069 : job kept 58069 = true := by decide +kernel
theorem tested58069 : Done 58069 58070 := one at58069
theorem at58070 : batch kept 58070 2 = true := by decide +kernel
theorem tested58070 : Done 58070 58072 := lane at58070
theorem at58072 : job kept 58072 = true := by decide +kernel
theorem tested58072 : Done 58072 58073 := one at58072
theorem at58073 : job kept 58073 = true := by decide +kernel
theorem tested58073 : Done 58073 58074 := one at58073
theorem at58074 : job kept 58074 = true := by decide +kernel
theorem tested58074 : Done 58074 58075 := one at58074
theorem at58075 : job kept 58075 = true := by decide +kernel
theorem tested58075 : Done 58075 58076 := one at58075
theorem at58076 : batch kept 58076 2 = true := by decide +kernel
theorem tested58076 : Done 58076 58078 := lane at58076
theorem at58078 : job kept 58078 = true := by decide +kernel
theorem tested58078 : Done 58078 58079 := one at58078
theorem at58079 : job kept 58079 = true := by decide +kernel
theorem tested58079 : Done 58079 58080 := one at58079
theorem at58080 : job kept 58080 = true := by decide +kernel
theorem tested58080 : Done 58080 58081 := one at58080
theorem at58081p0 : part 58081 0 = true := by decide +kernel
theorem at58081p1 : part 58081 1 = true := by decide +kernel
theorem at58081p2 : part 58081 2 = true := by decide +kernel
theorem at58081p3 : part 58081 3 = true := by decide +kernel
theorem tested58081 : Done 58081 58082 := one (join at58081p0 at58081p1 at58081p2 at58081p3)
theorem at58082 : batch kept 58082 2 = true := by decide +kernel
theorem tested58082 : Done 58082 58084 := lane at58082
theorem at58084p0 : part 58084 0 = true := by decide +kernel
theorem at58084p1 : part 58084 1 = true := by decide +kernel
theorem at58084p2 : part 58084 2 = true := by decide +kernel
theorem at58084p3 : part 58084 3 = true := by decide +kernel
theorem tested58084 : Done 58084 58085 := one (join at58084p0 at58084p1 at58084p2 at58084p3)
theorem at58085 : batch kept 58085 2 = true := by decide +kernel
theorem tested58085 : Done 58085 58087 := lane at58085
theorem at58087 : job kept 58087 = true := by decide +kernel
theorem tested58087 : Done 58087 58088 := one at58087
theorem at58088 : job kept 58088 = true := by decide +kernel
theorem tested58088 : Done 58088 58089 := one at58088
theorem at58089 : job kept 58089 = true := by decide +kernel
theorem tested58089 : Done 58089 58090 := one at58089
theorem at58090 : job kept 58090 = true := by decide +kernel
theorem tested58090 : Done 58090 58091 := one at58090
theorem at58091 : job kept 58091 = true := by decide +kernel
theorem tested58091 : Done 58091 58092 := one at58091
theorem at58092 : job kept 58092 = true := by decide +kernel
theorem tested58092 : Done 58092 58093 := one at58092
theorem at58093 : batch kept 58093 2 = true := by decide +kernel
theorem tested58093 : Done 58093 58095 := lane at58093
theorem at58095 : job kept 58095 = true := by decide +kernel
theorem tested58095 : Done 58095 58096 := one at58095
theorem at58096p0 : part 58096 0 = true := by decide +kernel
theorem at58096p1 : part 58096 1 = true := by decide +kernel
theorem at58096p2 : part 58096 2 = true := by decide +kernel
theorem at58096p3 : part 58096 3 = true := by decide +kernel
theorem tested58096 : Done 58096 58097 := one (join at58096p0 at58096p1 at58096p2 at58096p3)
theorem at58097 : batch kept 58097 2 = true := by decide +kernel
theorem tested58097 : Done 58097 58099 := lane at58097
theorem at58099 : job kept 58099 = true := by decide +kernel
theorem tested58099 : Done 58099 58100 := one at58099
theorem at58100 : job kept 58100 = true := by decide +kernel
theorem tested58100 : Done 58100 58101 := one at58100
theorem at58101 : job kept 58101 = true := by decide +kernel
theorem tested58101 : Done 58101 58102 := one at58101
theorem at58102 : job kept 58102 = true := by decide +kernel
theorem tested58102 : Done 58102 58103 := one at58102
theorem at58103 : job kept 58103 = true := by decide +kernel
theorem tested58103 : Done 58103 58104 := one at58103
theorem at58104 : job kept 58104 = true := by decide +kernel
theorem tested58104 : Done 58104 58105 := one at58104
theorem at58105p0 : part 58105 0 = true := by decide +kernel
theorem at58105p1 : part 58105 1 = true := by decide +kernel
theorem at58105p2 : part 58105 2 = true := by decide +kernel
theorem at58105p3 : part 58105 3 = true := by decide +kernel
theorem tested58105 : Done 58105 58106 := one (join at58105p0 at58105p1 at58105p2 at58105p3)
theorem at58106 : batch kept 58106 2 = true := by decide +kernel
theorem tested58106 : Done 58106 58108 := lane at58106
theorem at58108 : job kept 58108 = true := by decide +kernel
theorem tested58108 : Done 58108 58109 := one at58108
theorem at58109 : job kept 58109 = true := by decide +kernel
theorem tested58109 : Done 58109 58110 := one at58109
theorem at58110 : job kept 58110 = true := by decide +kernel
theorem tested58110 : Done 58110 58111 := one at58110
theorem at58111 : job kept 58111 = true := by decide +kernel
theorem tested58111 : Done 58111 58112 := one at58111
theorem at58112 : job kept 58112 = true := by decide +kernel
theorem tested58112 : Done 58112 58113 := one at58112
theorem at58113 : job kept 58113 = true := by decide +kernel
theorem tested58113 : Done 58113 58114 := one at58113
theorem at58114 : job kept 58114 = true := by decide +kernel
theorem tested58114 : Done 58114 58115 := one at58114
theorem at58115 : job kept 58115 = true := by decide +kernel
theorem tested58115 : Done 58115 58116 := one at58115
theorem at58116p0 : part 58116 0 = true := by decide +kernel
theorem at58116p1 : part 58116 1 = true := by decide +kernel
theorem at58116p2 : part 58116 2 = true := by decide +kernel
theorem at58116p3 : part 58116 3 = true := by decide +kernel
theorem tested58116 : Done 58116 58117 := one (join at58116p0 at58116p1 at58116p2 at58116p3)
theorem at58117 : batch kept 58117 2 = true := by decide +kernel
theorem tested58117 : Done 58117 58119 := lane at58117
theorem at58119 : job kept 58119 = true := by decide +kernel
theorem tested58119 : Done 58119 58120 := one at58119
theorem at58120p0 : part 58120 0 = true := by decide +kernel
theorem at58120p1 : part 58120 1 = true := by decide +kernel
theorem at58120p2 : part 58120 2 = true := by decide +kernel
theorem at58120p3 : part 58120 3 = true := by decide +kernel
theorem tested58120 : Done 58120 58121 := one (join at58120p0 at58120p1 at58120p2 at58120p3)
theorem at58121 : job kept 58121 = true := by decide +kernel
theorem tested58121 : Done 58121 58122 := one at58121
theorem at58122 : job kept 58122 = true := by decide +kernel
theorem tested58122 : Done 58122 58123 := one at58122
theorem at58123 : job kept 58123 = true := by decide +kernel
theorem tested58123 : Done 58123 58124 := one at58123
theorem at58124 : batch kept 58124 2 = true := by decide +kernel
theorem tested58124 : Done 58124 58126 := lane at58124
theorem at58126 : job kept 58126 = true := by decide +kernel
theorem tested58126 : Done 58126 58127 := one at58126
theorem at58127 : batch kept 58127 2 = true := by decide +kernel
theorem tested58127 : Done 58127 58129 := lane at58127
theorem at58129p0 : part 58129 0 = true := by decide +kernel
theorem at58129p1 : part 58129 1 = true := by decide +kernel
theorem at58129p2 : part 58129 2 = true := by decide +kernel
theorem at58129p3 : part 58129 3 = true := by decide +kernel
theorem tested58129 : Done 58129 58130 := one (join at58129p0 at58129p1 at58129p2 at58129p3)
theorem at58130 : batch kept 58130 2 = true := by decide +kernel
theorem tested58130 : Done 58130 58132 := lane at58130
theorem at58132 : job kept 58132 = true := by decide +kernel
theorem tested58132 : Done 58132 58133 := one at58132
theorem at58133 : job kept 58133 = true := by decide +kernel
theorem tested58133 : Done 58133 58134 := one at58133
theorem at58134 : job kept 58134 = true := by decide +kernel
theorem tested58134 : Done 58134 58135 := one at58134
theorem at58135 : job kept 58135 = true := by decide +kernel
theorem tested58135 : Done 58135 58136 := one at58135
theorem at58136 : job kept 58136 = true := by decide +kernel
theorem tested58136 : Done 58136 58137 := one at58136
theorem at58137 : job kept 58137 = true := by decide +kernel
theorem tested58137 : Done 58137 58138 := one at58137
theorem at58138 : batch kept 58138 2 = true := by decide +kernel
theorem tested58138 : Done 58138 58140 := lane at58138
theorem at58140 : job kept 58140 = true := by decide +kernel
theorem tested58140 : Done 58140 58141 := one at58140
theorem at58141 : job kept 58141 = true := by decide +kernel
theorem tested58141 : Done 58141 58142 := one at58141
theorem at58142 : batch kept 58142 2 = true := by decide +kernel
theorem tested58142 : Done 58142 58144 := lane at58142
theorem at58144p0 : part 58144 0 = true := by decide +kernel
theorem at58144p1 : part 58144 1 = true := by decide +kernel
theorem at58144p2 : part 58144 2 = true := by decide +kernel
theorem at58144p3 : part 58144 3 = true := by decide +kernel
theorem tested58144 : Done 58144 58145 := one (join at58144p0 at58144p1 at58144p2 at58144p3)
theorem at58145 : job kept 58145 = true := by decide +kernel
theorem tested58145 : Done 58145 58146 := one at58145
theorem at58146 : job kept 58146 = true := by decide +kernel
theorem tested58146 : Done 58146 58147 := one at58146
theorem at58147 : batch kept 58147 2 = true := by decide +kernel
theorem tested58147 : Done 58147 58149 := lane at58147
theorem at58149 : job kept 58149 = true := by decide +kernel
theorem tested58149 : Done 58149 58150 := one at58149
theorem at58150 : job kept 58150 = true := by decide +kernel
theorem tested58150 : Done 58150 58151 := one at58150
theorem at58151 : batch kept 58151 2 = true := by decide +kernel
theorem tested58151 : Done 58151 58153 := lane at58151
theorem at58153 : job kept 58153 = true := by decide +kernel
theorem tested58153 : Done 58153 58154 := one at58153
theorem at58154 : batch kept 58154 2 = true := by decide +kernel
theorem tested58154 : Done 58154 58156 := lane at58154
theorem at58156p0 : part 58156 0 = true := by decide +kernel
theorem at58156p1 : part 58156 1 = true := by decide +kernel
theorem at58156p2 : part 58156 2 = true := by decide +kernel
theorem at58156p3 : part 58156 3 = true := by decide +kernel
theorem tested58156 : Done 58156 58157 := one (join at58156p0 at58156p1 at58156p2 at58156p3)
theorem at58157 : batch kept 58157 2 = true := by decide +kernel
theorem tested58157 : Done 58157 58159 := lane at58157
theorem at58159 : job kept 58159 = true := by decide +kernel
theorem tested58159 : Done 58159 58160 := one at58159
theorem at58160 : job kept 58160 = true := by decide +kernel
theorem tested58160 : Done 58160 58161 := one at58160
theorem at58161 : job kept 58161 = true := by decide +kernel
theorem tested58161 : Done 58161 58162 := one at58161
theorem at58162 : job kept 58162 = true := by decide +kernel
theorem tested58162 : Done 58162 58163 := one at58162
theorem at58163 : job kept 58163 = true := by decide +kernel
theorem tested58163 : Done 58163 58164 := one at58163
theorem at58164p0 : part 58164 0 = true := by decide +kernel
theorem at58164p1 : part 58164 1 = true := by decide +kernel
theorem at58164p2 : part 58164 2 = true := by decide +kernel
theorem at58164p3 : part 58164 3 = true := by decide +kernel
theorem tested58164 : Done 58164 58165 := one (join at58164p0 at58164p1 at58164p2 at58164p3)
theorem at58165 : job kept 58165 = true := by decide +kernel
theorem tested58165 : Done 58165 58166 := one at58165
theorem at58166 : batch kept 58166 2 = true := by decide +kernel
theorem tested58166 : Done 58166 58168 := lane at58166
theorem at58168 : job kept 58168 = true := by decide +kernel
theorem tested58168 : Done 58168 58169 := one at58168
theorem at58169 : job kept 58169 = true := by decide +kernel
theorem tested58169 : Done 58169 58170 := one at58169
theorem at58170 : job kept 58170 = true := by decide +kernel
theorem tested58170 : Done 58170 58171 := one at58170
theorem at58171 : job kept 58171 = true := by decide +kernel
theorem tested58171 : Done 58171 58172 := one at58171
theorem at58172 : batch kept 58172 2 = true := by decide +kernel
theorem tested58172 : Done 58172 58174 := lane at58172
theorem at58174 : job kept 58174 = true := by decide +kernel
theorem tested58174 : Done 58174 58175 := one at58174
theorem at58175 : job kept 58175 = true := by decide +kernel
theorem tested58175 : Done 58175 58176 := one at58175
theorem at58176 : job kept 58176 = true := by decide +kernel
theorem tested58176 : Done 58176 58177 := one at58176
theorem at58177 : job kept 58177 = true := by decide +kernel
theorem tested58177 : Done 58177 58178 := one at58177
theorem at58178 : batch kept 58178 2 = true := by decide +kernel
theorem tested58178 : Done 58178 58180 := lane at58178
theorem at58180p0 : part 58180 0 = true := by decide +kernel
theorem at58180p1 : part 58180 1 = true := by decide +kernel
theorem at58180p2 : part 58180 2 = true := by decide +kernel
theorem at58180p3 : part 58180 3 = true := by decide +kernel
theorem tested58180 : Done 58180 58181 := one (join at58180p0 at58180p1 at58180p2 at58180p3)
theorem at58181 : batch kept 58181 2 = true := by decide +kernel
theorem tested58181 : Done 58181 58183 := lane at58181
theorem at58183 : job kept 58183 = true := by decide +kernel
theorem tested58183 : Done 58183 58184 := one at58183
theorem at58184 : job kept 58184 = true := by decide +kernel
theorem tested58184 : Done 58184 58185 := one at58184
theorem at58185p0 : part 58185 0 = true := by decide +kernel
theorem at58185p1 : part 58185 1 = true := by decide +kernel
theorem at58185p2 : part 58185 2 = true := by decide +kernel
theorem at58185p3 : part 58185 3 = true := by decide +kernel
theorem tested58185 : Done 58185 58186 := one (join at58185p0 at58185p1 at58185p2 at58185p3)
theorem at58186p0 : part 58186 0 = true := by decide +kernel
theorem at58186p1 : part 58186 1 = true := by decide +kernel
theorem at58186p2 : part 58186 2 = true := by decide +kernel
theorem at58186p3 : part 58186 3 = true := by decide +kernel
theorem tested58186 : Done 58186 58187 := one (join at58186p0 at58186p1 at58186p2 at58186p3)
theorem at58187 : batch kept 58187 2 = true := by decide +kernel
theorem tested58187 : Done 58187 58189 := lane at58187
theorem at58189 : job kept 58189 = true := by decide +kernel
theorem tested58189 : Done 58189 58190 := one at58189
theorem at58190 : batch kept 58190 2 = true := by decide +kernel
theorem tested58190 : Done 58190 58192 := lane at58190
theorem at58192 : job kept 58192 = true := by decide +kernel
theorem tested58192 : Done 58192 58193 := one at58192
theorem at58193 : job kept 58193 = true := by decide +kernel
theorem tested58193 : Done 58193 58194 := one at58193
theorem at58194 : job kept 58194 = true := by decide +kernel
theorem tested58194 : Done 58194 58195 := one at58194
theorem at58195 : job kept 58195 = true := by decide +kernel
theorem tested58195 : Done 58195 58196 := one at58195
theorem at58196 : batch kept 58196 2 = true := by decide +kernel
theorem tested58196 : Done 58196 58198 := lane at58196
theorem at58198 : job kept 58198 = true := by decide +kernel
theorem tested58198 : Done 58198 58199 := one at58198
theorem at58199 : job kept 58199 = true := by decide +kernel
theorem tested58199 : Done 58199 58200 := one at58199
theorem at58200 : job kept 58200 = true := by decide +kernel
theorem tested58200 : Done 58200 58201 := one at58200
theorem at58201p0 : part 58201 0 = true := by decide +kernel
theorem at58201p1 : part 58201 1 = true := by decide +kernel
theorem at58201p2 : part 58201 2 = true := by decide +kernel
theorem at58201p3 : part 58201 3 = true := by decide +kernel
theorem tested58201 : Done 58201 58202 := one (join at58201p0 at58201p1 at58201p2 at58201p3)
theorem at58202 : batch kept 58202 2 = true := by decide +kernel
theorem tested58202 : Done 58202 58204 := lane at58202
theorem at58204p0 : part 58204 0 = true := by decide +kernel
theorem at58204p1 : part 58204 1 = true := by decide +kernel
theorem at58204p2 : part 58204 2 = true := by decide +kernel
theorem at58204p3 : part 58204 3 = true := by decide +kernel
theorem tested58204 : Done 58204 58205 := one (join at58204p0 at58204p1 at58204p2 at58204p3)
theorem at58205 : job kept 58205 = true := by decide +kernel
theorem tested58205 : Done 58205 58206 := one at58205
theorem at58206 : job kept 58206 = true := by decide +kernel
theorem tested58206 : Done 58206 58207 := one at58206
theorem at58207 : batch kept 58207 2 = true := by decide +kernel
theorem tested58207 : Done 58207 58209 := lane at58207
theorem at58209p0 : part 58209 0 = true := by decide +kernel
theorem at58209p1 : part 58209 1 = true := by decide +kernel
theorem at58209p2 : part 58209 2 = true := by decide +kernel
theorem at58209p3 : part 58209 3 = true := by decide +kernel
theorem tested58209 : Done 58209 58210 := one (join at58209p0 at58209p1 at58209p2 at58209p3)
theorem at58210 : job kept 58210 = true := by decide +kernel
theorem tested58210 : Done 58210 58211 := one at58210
theorem at58211 : batch kept 58211 2 = true := by decide +kernel
theorem tested58211 : Done 58211 58213 := lane at58211
theorem at58213 : job kept 58213 = true := by decide +kernel
theorem tested58213 : Done 58213 58214 := one at58213
theorem at58214 : batch kept 58214 2 = true := by decide +kernel
theorem tested58214 : Done 58214 58216 := lane at58214
theorem at58216p0 : part 58216 0 = true := by decide +kernel
theorem at58216p1 : part 58216 1 = true := by decide +kernel
theorem at58216p2 : part 58216 2 = true := by decide +kernel
theorem at58216p3 : part 58216 3 = true := by decide +kernel
theorem tested58216 : Done 58216 58217 := one (join at58216p0 at58216p1 at58216p2 at58216p3)
theorem at58217 : job kept 58217 = true := by decide +kernel
theorem tested58217 : Done 58217 58218 := one at58217
theorem at58218 : job kept 58218 = true := by decide +kernel
theorem tested58218 : Done 58218 58219 := one at58218
theorem at58219 : job kept 58219 = true := by decide +kernel
theorem tested58219 : Done 58219 58220 := one at58219
theorem at58220 : job kept 58220 = true := by decide +kernel
theorem tested58220 : Done 58220 58221 := one at58220
theorem at58221 : job kept 58221 = true := by decide +kernel
theorem tested58221 : Done 58221 58222 := one at58221
theorem at58222 : batch kept 58222 2 = true := by decide +kernel
theorem tested58222 : Done 58222 58224 := lane at58222
theorem at58224 : job kept 58224 = true := by decide +kernel
theorem tested58224 : Done 58224 58225 := one at58224
theorem at58225p0 : part 58225 0 = true := by decide +kernel
theorem at58225p1 : part 58225 1 = true := by decide +kernel
theorem at58225p2 : part 58225 2 = true := by decide +kernel
theorem at58225p3 : part 58225 3 = true := by decide +kernel
theorem tested58225 : Done 58225 58226 := one (join at58225p0 at58225p1 at58225p2 at58225p3)
theorem at58226 : batch kept 58226 2 = true := by decide +kernel
theorem tested58226 : Done 58226 58228 := lane at58226
theorem at58228p0 : part 58228 0 = true := by decide +kernel
theorem at58228p1 : part 58228 1 = true := by decide +kernel
theorem at58228p2 : part 58228 2 = true := by decide +kernel
theorem at58228p3 : part 58228 3 = true := by decide +kernel
theorem tested58228 : Done 58228 58229 := one (join at58228p0 at58228p1 at58228p2 at58228p3)
theorem at58229 : batch kept 58229 2 = true := by decide +kernel
theorem tested58229 : Done 58229 58231 := lane at58229
theorem at58231 : job kept 58231 = true := by decide +kernel
theorem tested58231 : Done 58231 58232 := one at58231
theorem at58232 : job kept 58232 = true := by decide +kernel
theorem tested58232 : Done 58232 58233 := one at58232
theorem at58233 : job kept 58233 = true := by decide +kernel
theorem tested58233 : Done 58233 58234 := one at58233
theorem at58234p0 : part 58234 0 = true := by decide +kernel
theorem at58234p1 : part 58234 1 = true := by decide +kernel
theorem at58234p2 : part 58234 2 = true := by decide +kernel
theorem at58234p3 : part 58234 3 = true := by decide +kernel
theorem tested58234 : Done 58234 58235 := one (join at58234p0 at58234p1 at58234p2 at58234p3)
theorem at58235 : job kept 58235 = true := by decide +kernel
theorem tested58235 : Done 58235 58236 := one at58235
theorem at58236 : job kept 58236 = true := by decide +kernel
theorem tested58236 : Done 58236 58237 := one at58236
theorem at58237 : batch kept 58237 2 = true := by decide +kernel
theorem tested58237 : Done 58237 58239 := lane at58237
theorem at58239 : job kept 58239 = true := by decide +kernel
theorem tested58239 : Done 58239 58240 := one at58239
theorem at58240 : job kept 58240 = true := by decide +kernel
theorem tested58240 : Done 58240 58241 := one at58240
theorem at58241 : job kept 58241 = true := by decide +kernel
theorem tested58241 : Done 58241 58242 := one at58241

theorem page57991 : Done 57991 58242 :=
  (pair (pair (pair (pair (pair (pair (pair tested57991 (pair tested57992 tested57993)) (pair tested57994 (pair tested57995 tested57996))) (pair (pair tested57997 (pair tested57999 tested58000)) (pair tested58001 (pair tested58002 tested58003)))) (pair (pair (pair tested58004 (pair tested58005 tested58006)) (pair tested58007 (pair tested58008 tested58009))) (pair (pair tested58010 (pair tested58011 tested58012)) (pair (pair tested58013 tested58015) (pair tested58016 tested58017))))) (pair (pair (pair (pair tested58018 (pair tested58019 tested58020)) (pair tested58021 (pair tested58022 tested58024))) (pair (pair tested58025 (pair tested58026 tested58027)) (pair (pair tested58029 tested58030) (pair tested58031 tested58032)))) (pair (pair (pair tested58033 (pair tested58034 tested58036)) (pair tested58037 (pair tested58039 tested58040))) (pair (pair tested58041 (pair tested58042 tested58044)) (pair (pair tested58045 tested58046) (pair tested58048 tested58049)))))) (pair (pair (pair (pair (pair tested58050 (pair tested58051 tested58052)) (pair tested58054 (pair tested58055 tested58056))) (pair (pair tested58057 (pair tested58058 tested58060)) (pair (pair tested58061 tested58064) (pair tested58065 tested58066)))) (pair (pair (pair tested58067 (pair tested58069 tested58070)) (pair tested58072 (pair tested58073 tested58074))) (pair (pair tested58075 (pair tested58076 tested58078)) (pair (pair tested58079 tested58080) (pair tested58081 tested58082))))) (pair (pair (pair (pair tested58084 (pair tested58085 tested58087)) (pair tested58088 (pair tested58089 tested58090))) (pair (pair tested58091 (pair tested58092 tested58093)) (pair (pair tested58095 tested58096) (pair tested58097 tested58099)))) (pair (pair (pair tested58100 (pair tested58101 tested58102)) (pair tested58103 (pair tested58104 tested58105))) (pair (pair tested58106 (pair tested58108 tested58109)) (pair (pair tested58110 tested58111) (pair tested58112 tested58113))))))) (pair (pair (pair (pair (pair (pair tested58114 (pair tested58115 tested58116)) (pair tested58117 (pair tested58119 tested58120))) (pair (pair tested58121 (pair tested58122 tested58123)) (pair tested58124 (pair tested58126 tested58127)))) (pair (pair (pair tested58129 (pair tested58130 tested58132)) (pair tested58133 (pair tested58134 tested58135))) (pair (pair tested58136 (pair tested58137 tested58138)) (pair (pair tested58140 tested58141) (pair tested58142 tested58144))))) (pair (pair (pair (pair tested58145 (pair tested58146 tested58147)) (pair tested58149 (pair tested58150 tested58151))) (pair (pair tested58153 (pair tested58154 tested58156)) (pair (pair tested58157 tested58159) (pair tested58160 tested58161)))) (pair (pair (pair tested58162 (pair tested58163 tested58164)) (pair tested58165 (pair tested58166 tested58168))) (pair (pair tested58169 (pair tested58170 tested58171)) (pair (pair tested58172 tested58174) (pair tested58175 tested58176)))))) (pair (pair (pair (pair (pair tested58177 (pair tested58178 tested58180)) (pair tested58181 (pair tested58183 tested58184))) (pair (pair tested58185 (pair tested58186 tested58187)) (pair (pair tested58189 tested58190) (pair tested58192 tested58193)))) (pair (pair (pair tested58194 (pair tested58195 tested58196)) (pair tested58198 (pair tested58199 tested58200))) (pair (pair tested58201 (pair tested58202 tested58204)) (pair (pair tested58205 tested58206) (pair tested58207 tested58209))))) (pair (pair (pair (pair tested58210 (pair tested58211 tested58213)) (pair tested58214 (pair tested58216 tested58217))) (pair (pair tested58218 (pair tested58219 tested58220)) (pair (pair tested58221 tested58222) (pair tested58224 tested58225)))) (pair (pair (pair tested58226 (pair tested58228 tested58229)) (pair tested58231 (pair tested58232 tested58233))) (pair (pair tested58234 (pair tested58235 tested58236)) (pair (pair tested58237 tested58239) (pair tested58240 tested58241))))))))

end A366724.Junco
#print axioms A366724.Junco.page57991

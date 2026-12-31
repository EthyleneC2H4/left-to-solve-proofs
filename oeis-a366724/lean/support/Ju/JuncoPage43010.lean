import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at43010 : batch kept 43010 2 = true := by decide +kernel
theorem tested43010 : Done 43010 43012 := lane at43010
theorem at43012 : job kept 43012 = true := by decide +kernel
theorem tested43012 : Done 43012 43013 := one at43012
theorem at43013 : job kept 43013 = true := by decide +kernel
theorem tested43013 : Done 43013 43014 := one at43013
theorem at43014 : job kept 43014 = true := by decide +kernel
theorem tested43014 : Done 43014 43015 := one at43014
theorem at43015 : job kept 43015 = true := by decide +kernel
theorem tested43015 : Done 43015 43016 := one at43015
theorem at43016 : job kept 43016 = true := by decide +kernel
theorem tested43016 : Done 43016 43017 := one at43016
theorem at43017p0 : part 43017 0 = true := by decide +kernel
theorem at43017p1 : part 43017 1 = true := by decide +kernel
theorem at43017p2 : part 43017 2 = true := by decide +kernel
theorem at43017p3 : part 43017 3 = true := by decide +kernel
theorem tested43017 : Done 43017 43018 := one (join at43017p0 at43017p1 at43017p2 at43017p3)
theorem at43018 : job kept 43018 = true := by decide +kernel
theorem tested43018 : Done 43018 43019 := one at43018
theorem at43019 : job kept 43019 = true := by decide +kernel
theorem tested43019 : Done 43019 43020 := one at43019
theorem at43020 : job kept 43020 = true := by decide +kernel
theorem tested43020 : Done 43020 43021 := one at43020
theorem at43021 : job kept 43021 = true := by decide +kernel
theorem tested43021 : Done 43021 43022 := one at43021
theorem at43022 : batch kept 43022 2 = true := by decide +kernel
theorem tested43022 : Done 43022 43024 := lane at43022
theorem at43024p0 : part 43024 0 = true := by decide +kernel
theorem at43024p1 : part 43024 1 = true := by decide +kernel
theorem at43024p2 : part 43024 2 = true := by decide +kernel
theorem at43024p3 : part 43024 3 = true := by decide +kernel
theorem tested43024 : Done 43024 43025 := one (join at43024p0 at43024p1 at43024p2 at43024p3)
theorem at43025 : job kept 43025 = true := by decide +kernel
theorem tested43025 : Done 43025 43026 := one at43025
theorem at43026 : job kept 43026 = true := by decide +kernel
theorem tested43026 : Done 43026 43027 := one at43026
theorem at43027 : job kept 43027 = true := by decide +kernel
theorem tested43027 : Done 43027 43028 := one at43027
theorem at43028 : job kept 43028 = true := by decide +kernel
theorem tested43028 : Done 43028 43029 := one at43028
theorem at43029 : job kept 43029 = true := by decide +kernel
theorem tested43029 : Done 43029 43030 := one at43029
theorem at43030p0 : part 43030 0 = true := by decide +kernel
theorem at43030p1 : part 43030 1 = true := by decide +kernel
theorem at43030p2 : part 43030 2 = true := by decide +kernel
theorem at43030p3 : part 43030 3 = true := by decide +kernel
theorem tested43030 : Done 43030 43031 := one (join at43030p0 at43030p1 at43030p2 at43030p3)
theorem at43031 : job kept 43031 = true := by decide +kernel
theorem tested43031 : Done 43031 43032 := one at43031
theorem at43032 : job kept 43032 = true := by decide +kernel
theorem tested43032 : Done 43032 43033 := one at43032
theorem at43033p0 : part 43033 0 = true := by decide +kernel
theorem at43033p1 : part 43033 1 = true := by decide +kernel
theorem at43033p2 : part 43033 2 = true := by decide +kernel
theorem at43033p3 : part 43033 3 = true := by decide +kernel
theorem tested43033 : Done 43033 43034 := one (join at43033p0 at43033p1 at43033p2 at43033p3)
theorem at43034 : job kept 43034 = true := by decide +kernel
theorem tested43034 : Done 43034 43035 := one at43034
theorem at43035 : job kept 43035 = true := by decide +kernel
theorem tested43035 : Done 43035 43036 := one at43035
theorem at43036p0 : part 43036 0 = true := by decide +kernel
theorem at43036p1 : part 43036 1 = true := by decide +kernel
theorem at43036p2 : part 43036 2 = true := by decide +kernel
theorem at43036p3 : part 43036 3 = true := by decide +kernel
theorem tested43036 : Done 43036 43037 := one (join at43036p0 at43036p1 at43036p2 at43036p3)
theorem at43037 : batch kept 43037 2 = true := by decide +kernel
theorem tested43037 : Done 43037 43039 := lane at43037
theorem at43039 : job kept 43039 = true := by decide +kernel
theorem tested43039 : Done 43039 43040 := one at43039
theorem at43040 : job kept 43040 = true := by decide +kernel
theorem tested43040 : Done 43040 43041 := one at43040
theorem at43041p0 : part 43041 0 = true := by decide +kernel
theorem at43041p1 : part 43041 1 = true := by decide +kernel
theorem at43041p2 : part 43041 2 = true := by decide +kernel
theorem at43041p3 : part 43041 3 = true := by decide +kernel
theorem tested43041 : Done 43041 43042 := one (join at43041p0 at43041p1 at43041p2 at43041p3)
theorem at43042 : job kept 43042 = true := by decide +kernel
theorem tested43042 : Done 43042 43043 := one at43042
theorem at43043 : job kept 43043 = true := by decide +kernel
theorem tested43043 : Done 43043 43044 := one at43043
theorem at43044p0 : part 43044 0 = true := by decide +kernel
theorem at43044p1 : part 43044 1 = true := by decide +kernel
theorem at43044p2 : part 43044 2 = true := by decide +kernel
theorem at43044p3 : part 43044 3 = true := by decide +kernel
theorem tested43044 : Done 43044 43045 := one (join at43044p0 at43044p1 at43044p2 at43044p3)
theorem at43045 : job kept 43045 = true := by decide +kernel
theorem tested43045 : Done 43045 43046 := one at43045
theorem at43046 : batch kept 43046 2 = true := by decide +kernel
theorem tested43046 : Done 43046 43048 := lane at43046
theorem at43048 : job kept 43048 = true := by decide +kernel
theorem tested43048 : Done 43048 43049 := one at43048
theorem at43049 : job kept 43049 = true := by decide +kernel
theorem tested43049 : Done 43049 43050 := one at43049
theorem at43050 : job kept 43050 = true := by decide +kernel
theorem tested43050 : Done 43050 43051 := one at43050
theorem at43051 : job kept 43051 = true := by decide +kernel
theorem tested43051 : Done 43051 43052 := one at43051
theorem at43052 : batch kept 43052 2 = true := by decide +kernel
theorem tested43052 : Done 43052 43054 := lane at43052
theorem at43054 : job kept 43054 = true := by decide +kernel
theorem tested43054 : Done 43054 43055 := one at43054
theorem at43055 : job kept 43055 = true := by decide +kernel
theorem tested43055 : Done 43055 43056 := one at43055
theorem at43056p0 : part 43056 0 = true := by decide +kernel
theorem at43056p1 : part 43056 1 = true := by decide +kernel
theorem at43056p2 : part 43056 2 = true := by decide +kernel
theorem at43056p3 : part 43056 3 = true := by decide +kernel
theorem tested43056 : Done 43056 43057 := one (join at43056p0 at43056p1 at43056p2 at43056p3)
theorem at43057p0 : part 43057 0 = true := by decide +kernel
theorem at43057p1 : part 43057 1 = true := by decide +kernel
theorem at43057p2 : part 43057 2 = true := by decide +kernel
theorem at43057p3 : part 43057 3 = true := by decide +kernel
theorem tested43057 : Done 43057 43058 := one (join at43057p0 at43057p1 at43057p2 at43057p3)
theorem at43058 : job kept 43058 = true := by decide +kernel
theorem tested43058 : Done 43058 43059 := one at43058
theorem at43059 : job kept 43059 = true := by decide +kernel
theorem tested43059 : Done 43059 43060 := one at43059
theorem at43060p0 : part 43060 0 = true := by decide +kernel
theorem at43060p1 : part 43060 1 = true := by decide +kernel
theorem at43060p2 : part 43060 2 = true := by decide +kernel
theorem at43060p3 : part 43060 3 = true := by decide +kernel
theorem tested43060 : Done 43060 43061 := one (join at43060p0 at43060p1 at43060p2 at43060p3)
theorem at43061 : batch kept 43061 2 = true := by decide +kernel
theorem tested43061 : Done 43061 43063 := lane at43061
theorem at43063 : job kept 43063 = true := by decide +kernel
theorem tested43063 : Done 43063 43064 := one at43063
theorem at43064 : job kept 43064 = true := by decide +kernel
theorem tested43064 : Done 43064 43065 := one at43064
theorem at43065p0 : part 43065 0 = true := by decide +kernel
theorem at43065p1 : part 43065 1 = true := by decide +kernel
theorem at43065p2 : part 43065 2 = true := by decide +kernel
theorem at43065p3 : part 43065 3 = true := by decide +kernel
theorem tested43065 : Done 43065 43066 := one (join at43065p0 at43065p1 at43065p2 at43065p3)
theorem at43066p0 : part 43066 0 = true := by decide +kernel
theorem at43066p1 : part 43066 1 = true := by decide +kernel
theorem at43066p2 : part 43066 2 = true := by decide +kernel
theorem at43066p3 : part 43066 3 = true := by decide +kernel
theorem tested43066 : Done 43066 43067 := one (join at43066p0 at43066p1 at43066p2 at43066p3)
theorem at43067 : batch kept 43067 2 = true := by decide +kernel
theorem tested43067 : Done 43067 43069 := lane at43067
theorem at43069 : job kept 43069 = true := by decide +kernel
theorem tested43069 : Done 43069 43070 := one at43069
theorem at43070 : job kept 43070 = true := by decide +kernel
theorem tested43070 : Done 43070 43071 := one at43070
theorem at43071 : job kept 43071 = true := by decide +kernel
theorem tested43071 : Done 43071 43072 := one at43071
theorem at43072p0 : part 43072 0 = true := by decide +kernel
theorem at43072p1 : part 43072 1 = true := by decide +kernel
theorem at43072p2 : part 43072 2 = true := by decide +kernel
theorem at43072p3 : part 43072 3 = true := by decide +kernel
theorem tested43072 : Done 43072 43073 := one (join at43072p0 at43072p1 at43072p2 at43072p3)
theorem at43073 : job kept 43073 = true := by decide +kernel
theorem tested43073 : Done 43073 43074 := one at43073
theorem at43074 : job kept 43074 = true := by decide +kernel
theorem tested43074 : Done 43074 43075 := one at43074
theorem at43075 : job kept 43075 = true := by decide +kernel
theorem tested43075 : Done 43075 43076 := one at43075
theorem at43076 : job kept 43076 = true := by decide +kernel
theorem tested43076 : Done 43076 43077 := one at43076
theorem at43077 : job kept 43077 = true := by decide +kernel
theorem tested43077 : Done 43077 43078 := one at43077
theorem at43078 : job kept 43078 = true := by decide +kernel
theorem tested43078 : Done 43078 43079 := one at43078
theorem at43079 : job kept 43079 = true := by decide +kernel
theorem tested43079 : Done 43079 43080 := one at43079
theorem at43080p0 : part 43080 0 = true := by decide +kernel
theorem at43080p1 : part 43080 1 = true := by decide +kernel
theorem at43080p2 : part 43080 2 = true := by decide +kernel
theorem at43080p3 : part 43080 3 = true := by decide +kernel
theorem tested43080 : Done 43080 43081 := one (join at43080p0 at43080p1 at43080p2 at43080p3)
theorem at43081p0 : part 43081 0 = true := by decide +kernel
theorem at43081p1 : part 43081 1 = true := by decide +kernel
theorem at43081p2 : part 43081 2 = true := by decide +kernel
theorem at43081p3 : part 43081 3 = true := by decide +kernel
theorem tested43081 : Done 43081 43082 := one (join at43081p0 at43081p1 at43081p2 at43081p3)
theorem at43082 : batch kept 43082 2 = true := by decide +kernel
theorem tested43082 : Done 43082 43084 := lane at43082
theorem at43084p0 : part 43084 0 = true := by decide +kernel
theorem at43084p1 : part 43084 1 = true := by decide +kernel
theorem at43084p2 : part 43084 2 = true := by decide +kernel
theorem at43084p3 : part 43084 3 = true := by decide +kernel
theorem tested43084 : Done 43084 43085 := one (join at43084p0 at43084p1 at43084p2 at43084p3)
theorem at43085 : job kept 43085 = true := by decide +kernel
theorem tested43085 : Done 43085 43086 := one at43085
theorem at43086 : job kept 43086 = true := by decide +kernel
theorem tested43086 : Done 43086 43087 := one at43086
theorem at43087 : job kept 43087 = true := by decide +kernel
theorem tested43087 : Done 43087 43088 := one at43087
theorem at43088 : job kept 43088 = true := by decide +kernel
theorem tested43088 : Done 43088 43089 := one at43088
theorem at43089p0 : part 43089 0 = true := by decide +kernel
theorem at43089p1 : part 43089 1 = true := by decide +kernel
theorem at43089p2 : part 43089 2 = true := by decide +kernel
theorem at43089p3 : part 43089 3 = true := by decide +kernel
theorem tested43089 : Done 43089 43090 := one (join at43089p0 at43089p1 at43089p2 at43089p3)
theorem at43090 : job kept 43090 = true := by decide +kernel
theorem tested43090 : Done 43090 43091 := one at43090
theorem at43091 : job kept 43091 = true := by decide +kernel
theorem tested43091 : Done 43091 43092 := one at43091
theorem at43092 : job kept 43092 = true := by decide +kernel
theorem tested43092 : Done 43092 43093 := one at43092
theorem at43093 : job kept 43093 = true := by decide +kernel
theorem tested43093 : Done 43093 43094 := one at43093
theorem at43094 : batch kept 43094 2 = true := by decide +kernel
theorem tested43094 : Done 43094 43096 := lane at43094
theorem at43096p0 : part 43096 0 = true := by decide +kernel
theorem at43096p1 : part 43096 1 = true := by decide +kernel
theorem at43096p2 : part 43096 2 = true := by decide +kernel
theorem at43096p3 : part 43096 3 = true := by decide +kernel
theorem tested43096 : Done 43096 43097 := one (join at43096p0 at43096p1 at43096p2 at43096p3)
theorem at43097 : job kept 43097 = true := by decide +kernel
theorem tested43097 : Done 43097 43098 := one at43097
theorem at43098 : job kept 43098 = true := by decide +kernel
theorem tested43098 : Done 43098 43099 := one at43098
theorem at43099 : job kept 43099 = true := by decide +kernel
theorem tested43099 : Done 43099 43100 := one at43099
theorem at43100 : job kept 43100 = true := by decide +kernel
theorem tested43100 : Done 43100 43101 := one at43100
theorem at43101 : job kept 43101 = true := by decide +kernel
theorem tested43101 : Done 43101 43102 := one at43101
theorem at43102 : job kept 43102 = true := by decide +kernel
theorem tested43102 : Done 43102 43103 := one at43102
theorem at43103 : job kept 43103 = true := by decide +kernel
theorem tested43103 : Done 43103 43104 := one at43103
theorem at43104 : job kept 43104 = true := by decide +kernel
theorem tested43104 : Done 43104 43105 := one at43104
theorem at43105p0 : part 43105 0 = true := by decide +kernel
theorem at43105p1 : part 43105 1 = true := by decide +kernel
theorem at43105p2 : part 43105 2 = true := by decide +kernel
theorem at43105p3 : part 43105 3 = true := by decide +kernel
theorem tested43105 : Done 43105 43106 := one (join at43105p0 at43105p1 at43105p2 at43105p3)
theorem at43106 : batch kept 43106 2 = true := by decide +kernel
theorem tested43106 : Done 43106 43108 := lane at43106
theorem at43108p0 : part 43108 0 = true := by decide +kernel
theorem at43108p1 : part 43108 1 = true := by decide +kernel
theorem at43108p2 : part 43108 2 = true := by decide +kernel
theorem at43108p3 : part 43108 3 = true := by decide +kernel
theorem tested43108 : Done 43108 43109 := one (join at43108p0 at43108p1 at43108p2 at43108p3)
theorem at43109 : batch kept 43109 2 = true := by decide +kernel
theorem tested43109 : Done 43109 43111 := lane at43109
theorem at43111 : job kept 43111 = true := by decide +kernel
theorem tested43111 : Done 43111 43112 := one at43111
theorem at43112 : job kept 43112 = true := by decide +kernel
theorem tested43112 : Done 43112 43113 := one at43112
theorem at43113 : job kept 43113 = true := by decide +kernel
theorem tested43113 : Done 43113 43114 := one at43113
theorem at43114p0 : part 43114 0 = true := by decide +kernel
theorem at43114p1 : part 43114 1 = true := by decide +kernel
theorem at43114p2 : part 43114 2 = true := by decide +kernel
theorem at43114p3 : part 43114 3 = true := by decide +kernel
theorem tested43114 : Done 43114 43115 := one (join at43114p0 at43114p1 at43114p2 at43114p3)
theorem at43115 : job kept 43115 = true := by decide +kernel
theorem tested43115 : Done 43115 43116 := one at43115
theorem at43116 : job kept 43116 = true := by decide +kernel
theorem tested43116 : Done 43116 43117 := one at43116
theorem at43117 : batch kept 43117 2 = true := by decide +kernel
theorem tested43117 : Done 43117 43119 := lane at43117
theorem at43119 : job kept 43119 = true := by decide +kernel
theorem tested43119 : Done 43119 43120 := one at43119
theorem at43120p0 : part 43120 0 = true := by decide +kernel
theorem at43120p1 : part 43120 1 = true := by decide +kernel
theorem at43120p2 : part 43120 2 = true := by decide +kernel
theorem at43120p3 : part 43120 3 = true := by decide +kernel
theorem tested43120 : Done 43120 43121 := one (join at43120p0 at43120p1 at43120p2 at43120p3)
theorem at43121 : job kept 43121 = true := by decide +kernel
theorem tested43121 : Done 43121 43122 := one at43121
theorem at43122 : job kept 43122 = true := by decide +kernel
theorem tested43122 : Done 43122 43123 := one at43122
theorem at43123 : job kept 43123 = true := by decide +kernel
theorem tested43123 : Done 43123 43124 := one at43123
theorem at43124 : job kept 43124 = true := by decide +kernel
theorem tested43124 : Done 43124 43125 := one at43124
theorem at43125 : job kept 43125 = true := by decide +kernel
theorem tested43125 : Done 43125 43126 := one at43125
theorem at43126p0 : part 43126 0 = true := by decide +kernel
theorem at43126p1 : part 43126 1 = true := by decide +kernel
theorem at43126p2 : part 43126 2 = true := by decide +kernel
theorem at43126p3 : part 43126 3 = true := by decide +kernel
theorem tested43126 : Done 43126 43127 := one (join at43126p0 at43126p1 at43126p2 at43126p3)
theorem at43127 : job kept 43127 = true := by decide +kernel
theorem tested43127 : Done 43127 43128 := one at43127
theorem at43128 : job kept 43128 = true := by decide +kernel
theorem tested43128 : Done 43128 43129 := one at43128
theorem at43129p0 : part 43129 0 = true := by decide +kernel
theorem at43129p1 : part 43129 1 = true := by decide +kernel
theorem at43129p2 : part 43129 2 = true := by decide +kernel
theorem at43129p3 : part 43129 3 = true := by decide +kernel
theorem tested43129 : Done 43129 43130 := one (join at43129p0 at43129p1 at43129p2 at43129p3)
theorem at43130 : batch kept 43130 2 = true := by decide +kernel
theorem tested43130 : Done 43130 43132 := lane at43130
theorem at43132 : job kept 43132 = true := by decide +kernel
theorem tested43132 : Done 43132 43133 := one at43132
theorem at43133 : job kept 43133 = true := by decide +kernel
theorem tested43133 : Done 43133 43134 := one at43133
theorem at43134 : job kept 43134 = true := by decide +kernel
theorem tested43134 : Done 43134 43135 := one at43134
theorem at43135 : job kept 43135 = true := by decide +kernel
theorem tested43135 : Done 43135 43136 := one at43135
theorem at43136 : job kept 43136 = true := by decide +kernel
theorem tested43136 : Done 43136 43137 := one at43136
theorem at43137 : job kept 43137 = true := by decide +kernel
theorem tested43137 : Done 43137 43138 := one at43137
theorem at43138 : job kept 43138 = true := by decide +kernel
theorem tested43138 : Done 43138 43139 := one at43138
theorem at43139 : job kept 43139 = true := by decide +kernel
theorem tested43139 : Done 43139 43140 := one at43139
theorem at43140p0 : part 43140 0 = true := by decide +kernel
theorem at43140p1 : part 43140 1 = true := by decide +kernel
theorem at43140p2 : part 43140 2 = true := by decide +kernel
theorem at43140p3 : part 43140 3 = true := by decide +kernel
theorem tested43140 : Done 43140 43141 := one (join at43140p0 at43140p1 at43140p2 at43140p3)
theorem at43141 : job kept 43141 = true := by decide +kernel
theorem tested43141 : Done 43141 43142 := one at43141
theorem at43142 : batch kept 43142 2 = true := by decide +kernel
theorem tested43142 : Done 43142 43144 := lane at43142
theorem at43144p0 : part 43144 0 = true := by decide +kernel
theorem at43144p1 : part 43144 1 = true := by decide +kernel
theorem at43144p2 : part 43144 2 = true := by decide +kernel
theorem at43144p3 : part 43144 3 = true := by decide +kernel
theorem tested43144 : Done 43144 43145 := one (join at43144p0 at43144p1 at43144p2 at43144p3)
theorem at43145 : job kept 43145 = true := by decide +kernel
theorem tested43145 : Done 43145 43146 := one at43145
theorem at43146 : job kept 43146 = true := by decide +kernel
theorem tested43146 : Done 43146 43147 := one at43146
theorem at43147 : job kept 43147 = true := by decide +kernel
theorem tested43147 : Done 43147 43148 := one at43147
theorem at43148 : job kept 43148 = true := by decide +kernel
theorem tested43148 : Done 43148 43149 := one at43148
theorem at43149 : job kept 43149 = true := by decide +kernel
theorem tested43149 : Done 43149 43150 := one at43149
theorem at43150p0 : part 43150 0 = true := by decide +kernel
theorem at43150p1 : part 43150 1 = true := by decide +kernel
theorem at43150p2 : part 43150 2 = true := by decide +kernel
theorem at43150p3 : part 43150 3 = true := by decide +kernel
theorem tested43150 : Done 43150 43151 := one (join at43150p0 at43150p1 at43150p2 at43150p3)
theorem at43151 : job kept 43151 = true := by decide +kernel
theorem tested43151 : Done 43151 43152 := one at43151
theorem at43152 : job kept 43152 = true := by decide +kernel
theorem tested43152 : Done 43152 43153 := one at43152
theorem at43153p0 : part 43153 0 = true := by decide +kernel
theorem at43153p1 : part 43153 1 = true := by decide +kernel
theorem at43153p2 : part 43153 2 = true := by decide +kernel
theorem at43153p3 : part 43153 3 = true := by decide +kernel
theorem tested43153 : Done 43153 43154 := one (join at43153p0 at43153p1 at43153p2 at43153p3)
theorem at43154 : batch kept 43154 2 = true := by decide +kernel
theorem tested43154 : Done 43154 43156 := lane at43154
theorem at43156p0 : part 43156 0 = true := by decide +kernel
theorem at43156p1 : part 43156 1 = true := by decide +kernel
theorem at43156p2 : part 43156 2 = true := by decide +kernel
theorem at43156p3 : part 43156 3 = true := by decide +kernel
theorem tested43156 : Done 43156 43157 := one (join at43156p0 at43156p1 at43156p2 at43156p3)
theorem at43157 : batch kept 43157 2 = true := by decide +kernel
theorem tested43157 : Done 43157 43159 := lane at43157
theorem at43159 : job kept 43159 = true := by decide +kernel
theorem tested43159 : Done 43159 43160 := one at43159
theorem at43160 : job kept 43160 = true := by decide +kernel
theorem tested43160 : Done 43160 43161 := one at43160
theorem at43161p0 : part 43161 0 = true := by decide +kernel
theorem at43161p1 : part 43161 1 = true := by decide +kernel
theorem at43161p2 : part 43161 2 = true := by decide +kernel
theorem at43161p3 : part 43161 3 = true := by decide +kernel
theorem tested43161 : Done 43161 43162 := one (join at43161p0 at43161p1 at43161p2 at43161p3)
theorem at43162 : job kept 43162 = true := by decide +kernel
theorem tested43162 : Done 43162 43163 := one at43162
theorem at43163 : job kept 43163 = true := by decide +kernel
theorem tested43163 : Done 43163 43164 := one at43163
theorem at43164p0 : part 43164 0 = true := by decide +kernel
theorem at43164p1 : part 43164 1 = true := by decide +kernel
theorem at43164p2 : part 43164 2 = true := by decide +kernel
theorem at43164p3 : part 43164 3 = true := by decide +kernel
theorem tested43164 : Done 43164 43165 := one (join at43164p0 at43164p1 at43164p2 at43164p3)
theorem at43165 : job kept 43165 = true := by decide +kernel
theorem tested43165 : Done 43165 43166 := one at43165
theorem at43166 : batch kept 43166 2 = true := by decide +kernel
theorem tested43166 : Done 43166 43168 := lane at43166
theorem at43168p0 : part 43168 0 = true := by decide +kernel
theorem at43168p1 : part 43168 1 = true := by decide +kernel
theorem at43168p2 : part 43168 2 = true := by decide +kernel
theorem at43168p3 : part 43168 3 = true := by decide +kernel
theorem tested43168 : Done 43168 43169 := one (join at43168p0 at43168p1 at43168p2 at43168p3)
theorem at43169 : job kept 43169 = true := by decide +kernel
theorem tested43169 : Done 43169 43170 := one at43169
theorem at43170 : job kept 43170 = true := by decide +kernel
theorem tested43170 : Done 43170 43171 := one at43170
theorem at43171 : job kept 43171 = true := by decide +kernel
theorem tested43171 : Done 43171 43172 := one at43171
theorem at43172 : batch kept 43172 2 = true := by decide +kernel
theorem tested43172 : Done 43172 43174 := lane at43172
theorem at43174 : job kept 43174 = true := by decide +kernel
theorem tested43174 : Done 43174 43175 := one at43174
theorem at43175 : job kept 43175 = true := by decide +kernel
theorem tested43175 : Done 43175 43176 := one at43175
theorem at43176 : job kept 43176 = true := by decide +kernel
theorem tested43176 : Done 43176 43177 := one at43176
theorem at43177p0 : part 43177 0 = true := by decide +kernel
theorem at43177p1 : part 43177 1 = true := by decide +kernel
theorem at43177p2 : part 43177 2 = true := by decide +kernel
theorem at43177p3 : part 43177 3 = true := by decide +kernel
theorem tested43177 : Done 43177 43178 := one (join at43177p0 at43177p1 at43177p2 at43177p3)
theorem at43178 : batch kept 43178 2 = true := by decide +kernel
theorem tested43178 : Done 43178 43180 := lane at43178
theorem at43180p0 : part 43180 0 = true := by decide +kernel
theorem at43180p1 : part 43180 1 = true := by decide +kernel
theorem at43180p2 : part 43180 2 = true := by decide +kernel
theorem at43180p3 : part 43180 3 = true := by decide +kernel
theorem tested43180 : Done 43180 43181 := one (join at43180p0 at43180p1 at43180p2 at43180p3)
theorem at43181 : job kept 43181 = true := by decide +kernel
theorem tested43181 : Done 43181 43182 := one at43181
theorem at43182 : job kept 43182 = true := by decide +kernel
theorem tested43182 : Done 43182 43183 := one at43182
theorem at43183 : job kept 43183 = true := by decide +kernel
theorem tested43183 : Done 43183 43184 := one at43183
theorem at43184 : job kept 43184 = true := by decide +kernel
theorem tested43184 : Done 43184 43185 := one at43184
theorem at43185p0 : part 43185 0 = true := by decide +kernel
theorem at43185p1 : part 43185 1 = true := by decide +kernel
theorem at43185p2 : part 43185 2 = true := by decide +kernel
theorem at43185p3 : part 43185 3 = true := by decide +kernel
theorem tested43185 : Done 43185 43186 := one (join at43185p0 at43185p1 at43185p2 at43185p3)
theorem at43186 : job kept 43186 = true := by decide +kernel
theorem tested43186 : Done 43186 43187 := one at43186
theorem at43187 : job kept 43187 = true := by decide +kernel
theorem tested43187 : Done 43187 43188 := one at43187
theorem at43188 : job kept 43188 = true := by decide +kernel
theorem tested43188 : Done 43188 43189 := one at43188
theorem at43189 : job kept 43189 = true := by decide +kernel
theorem tested43189 : Done 43189 43190 := one at43189
theorem at43190 : job kept 43190 = true := by decide +kernel
theorem tested43190 : Done 43190 43191 := one at43190
theorem at43191 : job kept 43191 = true := by decide +kernel
theorem tested43191 : Done 43191 43192 := one at43191
theorem at43192p0 : part 43192 0 = true := by decide +kernel
theorem at43192p1 : part 43192 1 = true := by decide +kernel
theorem at43192p2 : part 43192 2 = true := by decide +kernel
theorem at43192p3 : part 43192 3 = true := by decide +kernel
theorem tested43192 : Done 43192 43193 := one (join at43192p0 at43192p1 at43192p2 at43192p3)
theorem at43193 : job kept 43193 = true := by decide +kernel
theorem tested43193 : Done 43193 43194 := one at43193
theorem at43194 : job kept 43194 = true := by decide +kernel
theorem tested43194 : Done 43194 43195 := one at43194
theorem at43195 : job kept 43195 = true := by decide +kernel
theorem tested43195 : Done 43195 43196 := one at43195
theorem at43196 : job kept 43196 = true := by decide +kernel
theorem tested43196 : Done 43196 43197 := one at43196
theorem at43197 : job kept 43197 = true := by decide +kernel
theorem tested43197 : Done 43197 43198 := one at43197
theorem at43198 : job kept 43198 = true := by decide +kernel
theorem tested43198 : Done 43198 43199 := one at43198
theorem at43199 : job kept 43199 = true := by decide +kernel
theorem tested43199 : Done 43199 43200 := one at43199
theorem at43200 : job kept 43200 = true := by decide +kernel
theorem tested43200 : Done 43200 43201 := one at43200
theorem at43201p0 : part 43201 0 = true := by decide +kernel
theorem at43201p1 : part 43201 1 = true := by decide +kernel
theorem at43201p2 : part 43201 2 = true := by decide +kernel
theorem at43201p3 : part 43201 3 = true := by decide +kernel
theorem tested43201 : Done 43201 43202 := one (join at43201p0 at43201p1 at43201p2 at43201p3)
theorem at43202 : batch kept 43202 2 = true := by decide +kernel
theorem tested43202 : Done 43202 43204 := lane at43202
theorem at43204p0 : part 43204 0 = true := by decide +kernel
theorem at43204p1 : part 43204 1 = true := by decide +kernel
theorem at43204p2 : part 43204 2 = true := by decide +kernel
theorem at43204p3 : part 43204 3 = true := by decide +kernel
theorem tested43204 : Done 43204 43205 := one (join at43204p0 at43204p1 at43204p2 at43204p3)
theorem at43205 : job kept 43205 = true := by decide +kernel
theorem tested43205 : Done 43205 43206 := one at43205
theorem at43206p0 : part 43206 0 = true := by decide +kernel
theorem at43206p1 : part 43206 1 = true := by decide +kernel
theorem at43206p2 : part 43206 2 = true := by decide +kernel
theorem at43206p3 : part 43206 3 = true := by decide +kernel
theorem tested43206 : Done 43206 43207 := one (join at43206p0 at43206p1 at43206p2 at43206p3)
theorem at43207 : batch kept 43207 2 = true := by decide +kernel
theorem tested43207 : Done 43207 43209 := lane at43207
theorem at43209p0 : part 43209 0 = true := by decide +kernel
theorem at43209p1 : part 43209 1 = true := by decide +kernel
theorem at43209p2 : part 43209 2 = true := by decide +kernel
theorem at43209p3 : part 43209 3 = true := by decide +kernel
theorem tested43209 : Done 43209 43210 := one (join at43209p0 at43209p1 at43209p2 at43209p3)
theorem at43210p0 : part 43210 0 = true := by decide +kernel
theorem at43210p1 : part 43210 1 = true := by decide +kernel
theorem at43210p2 : part 43210 2 = true := by decide +kernel
theorem at43210p3 : part 43210 3 = true := by decide +kernel
theorem tested43210 : Done 43210 43211 := one (join at43210p0 at43210p1 at43210p2 at43210p3)
theorem at43211 : job kept 43211 = true := by decide +kernel
theorem tested43211 : Done 43211 43212 := one at43211
theorem at43212 : job kept 43212 = true := by decide +kernel
theorem tested43212 : Done 43212 43213 := one at43212
theorem at43213 : job kept 43213 = true := by decide +kernel
theorem tested43213 : Done 43213 43214 := one at43213
theorem at43214 : job kept 43214 = true := by decide +kernel
theorem tested43214 : Done 43214 43215 := one at43214

theorem page43010 : Done 43010 43215 :=
  (pair (pair (pair (pair (pair (pair (pair tested43010 tested43012) (pair tested43013 (pair tested43014 tested43015))) (pair (pair tested43016 (pair tested43017 tested43018)) (pair tested43019 (pair tested43020 tested43021)))) (pair (pair (pair tested43022 (pair tested43024 tested43025)) (pair tested43026 (pair tested43027 tested43028))) (pair (pair tested43029 (pair tested43030 tested43031)) (pair tested43032 (pair tested43033 tested43034))))) (pair (pair (pair (pair tested43035 tested43036) (pair tested43037 (pair tested43039 tested43040))) (pair (pair tested43041 (pair tested43042 tested43043)) (pair tested43044 (pair tested43045 tested43046)))) (pair (pair (pair tested43048 (pair tested43049 tested43050)) (pair tested43051 (pair tested43052 tested43054))) (pair (pair tested43055 (pair tested43056 tested43057)) (pair tested43058 (pair tested43059 tested43060)))))) (pair (pair (pair (pair (pair tested43061 tested43063) (pair tested43064 (pair tested43065 tested43066))) (pair (pair tested43067 (pair tested43069 tested43070)) (pair tested43071 (pair tested43072 tested43073)))) (pair (pair (pair tested43074 (pair tested43075 tested43076)) (pair tested43077 (pair tested43078 tested43079))) (pair (pair tested43080 (pair tested43081 tested43082)) (pair tested43084 (pair tested43085 tested43086))))) (pair (pair (pair (pair tested43087 tested43088) (pair tested43089 (pair tested43090 tested43091))) (pair (pair tested43092 (pair tested43093 tested43094)) (pair tested43096 (pair tested43097 tested43098)))) (pair (pair (pair tested43099 (pair tested43100 tested43101)) (pair tested43102 (pair tested43103 tested43104))) (pair (pair tested43105 (pair tested43106 tested43108)) (pair tested43109 (pair tested43111 tested43112))))))) (pair (pair (pair (pair (pair (pair tested43113 tested43114) (pair tested43115 (pair tested43116 tested43117))) (pair (pair tested43119 (pair tested43120 tested43121)) (pair tested43122 (pair tested43123 tested43124)))) (pair (pair (pair tested43125 (pair tested43126 tested43127)) (pair tested43128 (pair tested43129 tested43130))) (pair (pair tested43132 (pair tested43133 tested43134)) (pair tested43135 (pair tested43136 tested43137))))) (pair (pair (pair (pair tested43138 tested43139) (pair tested43140 (pair tested43141 tested43142))) (pair (pair tested43144 (pair tested43145 tested43146)) (pair tested43147 (pair tested43148 tested43149)))) (pair (pair (pair tested43150 (pair tested43151 tested43152)) (pair tested43153 (pair tested43154 tested43156))) (pair (pair tested43157 (pair tested43159 tested43160)) (pair tested43161 (pair tested43162 tested43163)))))) (pair (pair (pair (pair (pair tested43164 tested43165) (pair tested43166 (pair tested43168 tested43169))) (pair (pair tested43170 (pair tested43171 tested43172)) (pair tested43174 (pair tested43175 tested43176)))) (pair (pair (pair tested43177 (pair tested43178 tested43180)) (pair tested43181 (pair tested43182 tested43183))) (pair (pair tested43184 (pair tested43185 tested43186)) (pair tested43187 (pair tested43188 tested43189))))) (pair (pair (pair (pair tested43190 tested43191) (pair tested43192 (pair tested43193 tested43194))) (pair (pair tested43195 (pair tested43196 tested43197)) (pair tested43198 (pair tested43199 tested43200)))) (pair (pair (pair tested43201 (pair tested43202 tested43204)) (pair tested43205 (pair tested43206 tested43207))) (pair (pair tested43209 (pair tested43210 tested43211)) (pair tested43212 (pair tested43213 tested43214))))))))

end A366724.Junco
#print axioms A366724.Junco.page43010

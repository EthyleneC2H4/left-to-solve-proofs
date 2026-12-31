import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at42002 : batch kept 42002 2 = true := by decide +kernel
theorem tested42002 : Done 42002 42004 := lane at42002
theorem at42004p0 : part 42004 0 = true := by decide +kernel
theorem at42004p1 : part 42004 1 = true := by decide +kernel
theorem at42004p2 : part 42004 2 = true := by decide +kernel
theorem at42004p3 : part 42004 3 = true := by decide +kernel
theorem tested42004 : Done 42004 42005 := one (join at42004p0 at42004p1 at42004p2 at42004p3)
theorem at42005 : job kept 42005 = true := by decide +kernel
theorem tested42005 : Done 42005 42006 := one at42005
theorem at42006 : job kept 42006 = true := by decide +kernel
theorem tested42006 : Done 42006 42007 := one at42006
theorem at42007 : batch kept 42007 2 = true := by decide +kernel
theorem tested42007 : Done 42007 42009 := lane at42007
theorem at42009p0 : part 42009 0 = true := by decide +kernel
theorem at42009p1 : part 42009 1 = true := by decide +kernel
theorem at42009p2 : part 42009 2 = true := by decide +kernel
theorem at42009p3 : part 42009 3 = true := by decide +kernel
theorem tested42009 : Done 42009 42010 := one (join at42009p0 at42009p1 at42009p2 at42009p3)
theorem at42010 : job kept 42010 = true := by decide +kernel
theorem tested42010 : Done 42010 42011 := one at42010
theorem at42011 : batch kept 42011 2 = true := by decide +kernel
theorem tested42011 : Done 42011 42013 := lane at42011
theorem at42013 : job kept 42013 = true := by decide +kernel
theorem tested42013 : Done 42013 42014 := one at42013
theorem at42014 : batch kept 42014 2 = true := by decide +kernel
theorem tested42014 : Done 42014 42016 := lane at42014
theorem at42016p0 : part 42016 0 = true := by decide +kernel
theorem at42016p1 : part 42016 1 = true := by decide +kernel
theorem at42016p2 : part 42016 2 = true := by decide +kernel
theorem at42016p3 : part 42016 3 = true := by decide +kernel
theorem tested42016 : Done 42016 42017 := one (join at42016p0 at42016p1 at42016p2 at42016p3)
theorem at42017 : job kept 42017 = true := by decide +kernel
theorem tested42017 : Done 42017 42018 := one at42017
theorem at42018 : job kept 42018 = true := by decide +kernel
theorem tested42018 : Done 42018 42019 := one at42018
theorem at42019 : job kept 42019 = true := by decide +kernel
theorem tested42019 : Done 42019 42020 := one at42019
theorem at42020 : job kept 42020 = true := by decide +kernel
theorem tested42020 : Done 42020 42021 := one at42020
theorem at42021 : job kept 42021 = true := by decide +kernel
theorem tested42021 : Done 42021 42022 := one at42021
theorem at42022 : job kept 42022 = true := by decide +kernel
theorem tested42022 : Done 42022 42023 := one at42022
theorem at42023 : job kept 42023 = true := by decide +kernel
theorem tested42023 : Done 42023 42024 := one at42023
theorem at42024 : job kept 42024 = true := by decide +kernel
theorem tested42024 : Done 42024 42025 := one at42024
theorem at42025p0 : part 42025 0 = true := by decide +kernel
theorem at42025p1 : part 42025 1 = true := by decide +kernel
theorem at42025p2 : part 42025 2 = true := by decide +kernel
theorem at42025p3 : part 42025 3 = true := by decide +kernel
theorem tested42025 : Done 42025 42026 := one (join at42025p0 at42025p1 at42025p2 at42025p3)
theorem at42026 : batch kept 42026 2 = true := by decide +kernel
theorem tested42026 : Done 42026 42028 := lane at42026
theorem at42028 : job kept 42028 = true := by decide +kernel
theorem tested42028 : Done 42028 42029 := one at42028
theorem at42029 : job kept 42029 = true := by decide +kernel
theorem tested42029 : Done 42029 42030 := one at42029
theorem at42030 : job kept 42030 = true := by decide +kernel
theorem tested42030 : Done 42030 42031 := one at42030
theorem at42031 : job kept 42031 = true := by decide +kernel
theorem tested42031 : Done 42031 42032 := one at42031
theorem at42032 : job kept 42032 = true := by decide +kernel
theorem tested42032 : Done 42032 42033 := one at42032
theorem at42033 : job kept 42033 = true := by decide +kernel
theorem tested42033 : Done 42033 42034 := one at42033
theorem at42034p0 : part 42034 0 = true := by decide +kernel
theorem at42034p1 : part 42034 1 = true := by decide +kernel
theorem at42034p2 : part 42034 2 = true := by decide +kernel
theorem at42034p3 : part 42034 3 = true := by decide +kernel
theorem tested42034 : Done 42034 42035 := one (join at42034p0 at42034p1 at42034p2 at42034p3)
theorem at42035 : job kept 42035 = true := by decide +kernel
theorem tested42035 : Done 42035 42036 := one at42035
theorem at42036p0 : part 42036 0 = true := by decide +kernel
theorem at42036p1 : part 42036 1 = true := by decide +kernel
theorem at42036p2 : part 42036 2 = true := by decide +kernel
theorem at42036p3 : part 42036 3 = true := by decide +kernel
theorem tested42036 : Done 42036 42037 := one (join at42036p0 at42036p1 at42036p2 at42036p3)
theorem at42037 : job kept 42037 = true := by decide +kernel
theorem tested42037 : Done 42037 42038 := one at42037
theorem at42038 : batch kept 42038 2 = true := by decide +kernel
theorem tested42038 : Done 42038 42040 := lane at42038
theorem at42040p0 : part 42040 0 = true := by decide +kernel
theorem at42040p1 : part 42040 1 = true := by decide +kernel
theorem at42040p2 : part 42040 2 = true := by decide +kernel
theorem at42040p3 : part 42040 3 = true := by decide +kernel
theorem tested42040 : Done 42040 42041 := one (join at42040p0 at42040p1 at42040p2 at42040p3)
theorem at42041 : job kept 42041 = true := by decide +kernel
theorem tested42041 : Done 42041 42042 := one at42041
theorem at42042 : job kept 42042 = true := by decide +kernel
theorem tested42042 : Done 42042 42043 := one at42042
theorem at42043 : job kept 42043 = true := by decide +kernel
theorem tested42043 : Done 42043 42044 := one at42043
theorem at42044 : job kept 42044 = true := by decide +kernel
theorem tested42044 : Done 42044 42045 := one at42044
theorem at42045 : job kept 42045 = true := by decide +kernel
theorem tested42045 : Done 42045 42046 := one at42045
theorem at42046 : job kept 42046 = true := by decide +kernel
theorem tested42046 : Done 42046 42047 := one at42046
theorem at42047 : job kept 42047 = true := by decide +kernel
theorem tested42047 : Done 42047 42048 := one at42047
theorem at42048 : job kept 42048 = true := by decide +kernel
theorem tested42048 : Done 42048 42049 := one at42048
theorem at42049p0 : part 42049 0 = true := by decide +kernel
theorem at42049p1 : part 42049 1 = true := by decide +kernel
theorem at42049p2 : part 42049 2 = true := by decide +kernel
theorem at42049p3 : part 42049 3 = true := by decide +kernel
theorem tested42049 : Done 42049 42050 := one (join at42049p0 at42049p1 at42049p2 at42049p3)
theorem at42050 : job kept 42050 = true := by decide +kernel
theorem tested42050 : Done 42050 42051 := one at42050
theorem at42051 : job kept 42051 = true := by decide +kernel
theorem tested42051 : Done 42051 42052 := one at42051
theorem at42052 : job kept 42052 = true := by decide +kernel
theorem tested42052 : Done 42052 42053 := one at42052
theorem at42053 : job kept 42053 = true := by decide +kernel
theorem tested42053 : Done 42053 42054 := one at42053
theorem at42054 : job kept 42054 = true := by decide +kernel
theorem tested42054 : Done 42054 42055 := one at42054
theorem at42055 : job kept 42055 = true := by decide +kernel
theorem tested42055 : Done 42055 42056 := one at42055
theorem at42056 : job kept 42056 = true := by decide +kernel
theorem tested42056 : Done 42056 42057 := one at42056
theorem at42057 : job kept 42057 = true := by decide +kernel
theorem tested42057 : Done 42057 42058 := one at42057
theorem at42058 : job kept 42058 = true := by decide +kernel
theorem tested42058 : Done 42058 42059 := one at42058
theorem at42059 : job kept 42059 = true := by decide +kernel
theorem tested42059 : Done 42059 42060 := one at42059
theorem at42060 : job kept 42060 = true := by decide +kernel
theorem tested42060 : Done 42060 42061 := one at42060
theorem at42061 : job kept 42061 = true := by decide +kernel
theorem tested42061 : Done 42061 42062 := one at42061
theorem at42062 : batch kept 42062 2 = true := by decide +kernel
theorem tested42062 : Done 42062 42064 := lane at42062
theorem at42064p0 : part 42064 0 = true := by decide +kernel
theorem at42064p1 : part 42064 1 = true := by decide +kernel
theorem at42064p2 : part 42064 2 = true := by decide +kernel
theorem at42064p3 : part 42064 3 = true := by decide +kernel
theorem tested42064 : Done 42064 42065 := one (join at42064p0 at42064p1 at42064p2 at42064p3)
theorem at42065 : job kept 42065 = true := by decide +kernel
theorem tested42065 : Done 42065 42066 := one at42065
theorem at42066 : job kept 42066 = true := by decide +kernel
theorem tested42066 : Done 42066 42067 := one at42066
theorem at42067 : batch kept 42067 2 = true := by decide +kernel
theorem tested42067 : Done 42067 42069 := lane at42067
theorem at42069 : job kept 42069 = true := by decide +kernel
theorem tested42069 : Done 42069 42070 := one at42069
theorem at42070 : job kept 42070 = true := by decide +kernel
theorem tested42070 : Done 42070 42071 := one at42070
theorem at42071 : job kept 42071 = true := by decide +kernel
theorem tested42071 : Done 42071 42072 := one at42071
theorem at42072 : job kept 42072 = true := by decide +kernel
theorem tested42072 : Done 42072 42073 := one at42072
theorem at42073p0 : part 42073 0 = true := by decide +kernel
theorem at42073p1 : part 42073 1 = true := by decide +kernel
theorem at42073p2 : part 42073 2 = true := by decide +kernel
theorem at42073p3 : part 42073 3 = true := by decide +kernel
theorem tested42073 : Done 42073 42074 := one (join at42073p0 at42073p1 at42073p2 at42073p3)
theorem at42074 : batch kept 42074 2 = true := by decide +kernel
theorem tested42074 : Done 42074 42076 := lane at42074
theorem at42076p0 : part 42076 0 = true := by decide +kernel
theorem at42076p1 : part 42076 1 = true := by decide +kernel
theorem at42076p2 : part 42076 2 = true := by decide +kernel
theorem at42076p3 : part 42076 3 = true := by decide +kernel
theorem tested42076 : Done 42076 42077 := one (join at42076p0 at42076p1 at42076p2 at42076p3)
theorem at42077 : batch kept 42077 2 = true := by decide +kernel
theorem tested42077 : Done 42077 42079 := lane at42077
theorem at42079 : job kept 42079 = true := by decide +kernel
theorem tested42079 : Done 42079 42080 := one at42079
theorem at42080 : job kept 42080 = true := by decide +kernel
theorem tested42080 : Done 42080 42081 := one at42080
theorem at42081p0 : part 42081 0 = true := by decide +kernel
theorem at42081p1 : part 42081 1 = true := by decide +kernel
theorem at42081p2 : part 42081 2 = true := by decide +kernel
theorem at42081p3 : part 42081 3 = true := by decide +kernel
theorem tested42081 : Done 42081 42082 := one (join at42081p0 at42081p1 at42081p2 at42081p3)
theorem at42082 : job kept 42082 = true := by decide +kernel
theorem tested42082 : Done 42082 42083 := one at42082
theorem at42083 : job kept 42083 = true := by decide +kernel
theorem tested42083 : Done 42083 42084 := one at42083
theorem at42084 : job kept 42084 = true := by decide +kernel
theorem tested42084 : Done 42084 42085 := one at42084
theorem at42085 : job kept 42085 = true := by decide +kernel
theorem tested42085 : Done 42085 42086 := one at42085
theorem at42086 : batch kept 42086 2 = true := by decide +kernel
theorem tested42086 : Done 42086 42088 := lane at42086
theorem at42088 : job kept 42088 = true := by decide +kernel
theorem tested42088 : Done 42088 42089 := one at42088
theorem at42089 : job kept 42089 = true := by decide +kernel
theorem tested42089 : Done 42089 42090 := one at42089
theorem at42090 : job kept 42090 = true := by decide +kernel
theorem tested42090 : Done 42090 42091 := one at42090
theorem at42091 : job kept 42091 = true := by decide +kernel
theorem tested42091 : Done 42091 42092 := one at42091
theorem at42092 : batch kept 42092 2 = true := by decide +kernel
theorem tested42092 : Done 42092 42094 := lane at42092
theorem at42094 : job kept 42094 = true := by decide +kernel
theorem tested42094 : Done 42094 42095 := one at42094
theorem at42095 : job kept 42095 = true := by decide +kernel
theorem tested42095 : Done 42095 42096 := one at42095
theorem at42096 : job kept 42096 = true := by decide +kernel
theorem tested42096 : Done 42096 42097 := one at42096
theorem at42097p0 : part 42097 0 = true := by decide +kernel
theorem at42097p1 : part 42097 1 = true := by decide +kernel
theorem at42097p2 : part 42097 2 = true := by decide +kernel
theorem at42097p3 : part 42097 3 = true := by decide +kernel
theorem tested42097 : Done 42097 42098 := one (join at42097p0 at42097p1 at42097p2 at42097p3)
theorem at42098 : job kept 42098 = true := by decide +kernel
theorem tested42098 : Done 42098 42099 := one at42098
theorem at42099 : job kept 42099 = true := by decide +kernel
theorem tested42099 : Done 42099 42100 := one at42099
theorem at42100p0 : part 42100 0 = true := by decide +kernel
theorem at42100p1 : part 42100 1 = true := by decide +kernel
theorem at42100p2 : part 42100 2 = true := by decide +kernel
theorem at42100p3 : part 42100 3 = true := by decide +kernel
theorem tested42100 : Done 42100 42101 := one (join at42100p0 at42100p1 at42100p2 at42100p3)
theorem at42101 : batch kept 42101 2 = true := by decide +kernel
theorem tested42101 : Done 42101 42103 := lane at42101
theorem at42103 : job kept 42103 = true := by decide +kernel
theorem tested42103 : Done 42103 42104 := one at42103
theorem at42104 : job kept 42104 = true := by decide +kernel
theorem tested42104 : Done 42104 42105 := one at42104
theorem at42105 : job kept 42105 = true := by decide +kernel
theorem tested42105 : Done 42105 42106 := one at42105
theorem at42106p0 : part 42106 0 = true := by decide +kernel
theorem at42106p1 : part 42106 1 = true := by decide +kernel
theorem at42106p2 : part 42106 2 = true := by decide +kernel
theorem at42106p3 : part 42106 3 = true := by decide +kernel
theorem tested42106 : Done 42106 42107 := one (join at42106p0 at42106p1 at42106p2 at42106p3)
theorem at42107 : job kept 42107 = true := by decide +kernel
theorem tested42107 : Done 42107 42108 := one at42107
theorem at42108 : job kept 42108 = true := by decide +kernel
theorem tested42108 : Done 42108 42109 := one at42108
theorem at42109 : job kept 42109 = true := by decide +kernel
theorem tested42109 : Done 42109 42110 := one at42109
theorem at42110 : job kept 42110 = true := by decide +kernel
theorem tested42110 : Done 42110 42111 := one at42110
theorem at42111 : job kept 42111 = true := by decide +kernel
theorem tested42111 : Done 42111 42112 := one at42111
theorem at42112 : job kept 42112 = true := by decide +kernel
theorem tested42112 : Done 42112 42113 := one at42112
theorem at42113 : job kept 42113 = true := by decide +kernel
theorem tested42113 : Done 42113 42114 := one at42113
theorem at42114 : job kept 42114 = true := by decide +kernel
theorem tested42114 : Done 42114 42115 := one at42114
theorem at42115 : job kept 42115 = true := by decide +kernel
theorem tested42115 : Done 42115 42116 := one at42115
theorem at42116 : batch kept 42116 2 = true := by decide +kernel
theorem tested42116 : Done 42116 42118 := lane at42116
theorem at42118 : job kept 42118 = true := by decide +kernel
theorem tested42118 : Done 42118 42119 := one at42118
theorem at42119 : job kept 42119 = true := by decide +kernel
theorem tested42119 : Done 42119 42120 := one at42119
theorem at42120 : job kept 42120 = true := by decide +kernel
theorem tested42120 : Done 42120 42121 := one at42120
theorem at42121p0 : part 42121 0 = true := by decide +kernel
theorem at42121p1 : part 42121 1 = true := by decide +kernel
theorem at42121p2 : part 42121 2 = true := by decide +kernel
theorem at42121p3 : part 42121 3 = true := by decide +kernel
theorem tested42121 : Done 42121 42122 := one (join at42121p0 at42121p1 at42121p2 at42121p3)
theorem at42122 : batch kept 42122 2 = true := by decide +kernel
theorem tested42122 : Done 42122 42124 := lane at42122
theorem at42124p0 : part 42124 0 = true := by decide +kernel
theorem at42124p1 : part 42124 1 = true := by decide +kernel
theorem at42124p2 : part 42124 2 = true := by decide +kernel
theorem at42124p3 : part 42124 3 = true := by decide +kernel
theorem tested42124 : Done 42124 42125 := one (join at42124p0 at42124p1 at42124p2 at42124p3)
theorem at42125 : job kept 42125 = true := by decide +kernel
theorem tested42125 : Done 42125 42126 := one at42125
theorem at42126 : job kept 42126 = true := by decide +kernel
theorem tested42126 : Done 42126 42127 := one at42126
theorem at42127 : job kept 42127 = true := by decide +kernel
theorem tested42127 : Done 42127 42128 := one at42127
theorem at42128 : job kept 42128 = true := by decide +kernel
theorem tested42128 : Done 42128 42129 := one at42128
theorem at42129p0 : part 42129 0 = true := by decide +kernel
theorem at42129p1 : part 42129 1 = true := by decide +kernel
theorem at42129p2 : part 42129 2 = true := by decide +kernel
theorem at42129p3 : part 42129 3 = true := by decide +kernel
theorem tested42129 : Done 42129 42130 := one (join at42129p0 at42129p1 at42129p2 at42129p3)
theorem at42130 : job kept 42130 = true := by decide +kernel
theorem tested42130 : Done 42130 42131 := one at42130
theorem at42131 : job kept 42131 = true := by decide +kernel
theorem tested42131 : Done 42131 42132 := one at42131
theorem at42132 : job kept 42132 = true := by decide +kernel
theorem tested42132 : Done 42132 42133 := one at42132
theorem at42133 : job kept 42133 = true := by decide +kernel
theorem tested42133 : Done 42133 42134 := one at42133
theorem at42134 : job kept 42134 = true := by decide +kernel
theorem tested42134 : Done 42134 42135 := one at42134
theorem at42135 : job kept 42135 = true := by decide +kernel
theorem tested42135 : Done 42135 42136 := one at42135
theorem at42136p0 : part 42136 0 = true := by decide +kernel
theorem at42136p1 : part 42136 1 = true := by decide +kernel
theorem at42136p2 : part 42136 2 = true := by decide +kernel
theorem at42136p3 : part 42136 3 = true := by decide +kernel
theorem tested42136 : Done 42136 42137 := one (join at42136p0 at42136p1 at42136p2 at42136p3)
theorem at42137 : batch kept 42137 2 = true := by decide +kernel
theorem tested42137 : Done 42137 42139 := lane at42137
theorem at42139 : job kept 42139 = true := by decide +kernel
theorem tested42139 : Done 42139 42140 := one at42139
theorem at42140 : job kept 42140 = true := by decide +kernel
theorem tested42140 : Done 42140 42141 := one at42140
theorem at42141 : job kept 42141 = true := by decide +kernel
theorem tested42141 : Done 42141 42142 := one at42141
theorem at42142 : job kept 42142 = true := by decide +kernel
theorem tested42142 : Done 42142 42143 := one at42142
theorem at42143 : job kept 42143 = true := by decide +kernel
theorem tested42143 : Done 42143 42144 := one at42143
theorem at42144 : job kept 42144 = true := by decide +kernel
theorem tested42144 : Done 42144 42145 := one at42144
theorem at42145p0 : part 42145 0 = true := by decide +kernel
theorem at42145p1 : part 42145 1 = true := by decide +kernel
theorem at42145p2 : part 42145 2 = true := by decide +kernel
theorem at42145p3 : part 42145 3 = true := by decide +kernel
theorem tested42145 : Done 42145 42146 := one (join at42145p0 at42145p1 at42145p2 at42145p3)
theorem at42146 : batch kept 42146 2 = true := by decide +kernel
theorem tested42146 : Done 42146 42148 := lane at42146
theorem at42148p0 : part 42148 0 = true := by decide +kernel
theorem at42148p1 : part 42148 1 = true := by decide +kernel
theorem at42148p2 : part 42148 2 = true := by decide +kernel
theorem at42148p3 : part 42148 3 = true := by decide +kernel
theorem tested42148 : Done 42148 42149 := one (join at42148p0 at42148p1 at42148p2 at42148p3)
theorem at42149 : job kept 42149 = true := by decide +kernel
theorem tested42149 : Done 42149 42150 := one at42149
theorem at42150 : job kept 42150 = true := by decide +kernel
theorem tested42150 : Done 42150 42151 := one at42150
theorem at42151 : job kept 42151 = true := by decide +kernel
theorem tested42151 : Done 42151 42152 := one at42151
theorem at42152 : job kept 42152 = true := by decide +kernel
theorem tested42152 : Done 42152 42153 := one at42152
theorem at42153p0 : part 42153 0 = true := by decide +kernel
theorem at42153p1 : part 42153 1 = true := by decide +kernel
theorem at42153p2 : part 42153 2 = true := by decide +kernel
theorem at42153p3 : part 42153 3 = true := by decide +kernel
theorem tested42153 : Done 42153 42154 := one (join at42153p0 at42153p1 at42153p2 at42153p3)
theorem at42154 : job kept 42154 = true := by decide +kernel
theorem tested42154 : Done 42154 42155 := one at42154
theorem at42155 : job kept 42155 = true := by decide +kernel
theorem tested42155 : Done 42155 42156 := one at42155
theorem at42156p0 : part 42156 0 = true := by decide +kernel
theorem at42156p1 : part 42156 1 = true := by decide +kernel
theorem at42156p2 : part 42156 2 = true := by decide +kernel
theorem at42156p3 : part 42156 3 = true := by decide +kernel
theorem tested42156 : Done 42156 42157 := one (join at42156p0 at42156p1 at42156p2 at42156p3)
theorem at42157 : batch kept 42157 2 = true := by decide +kernel
theorem tested42157 : Done 42157 42159 := lane at42157
theorem at42159 : job kept 42159 = true := by decide +kernel
theorem tested42159 : Done 42159 42160 := one at42159
theorem at42160p0 : part 42160 0 = true := by decide +kernel
theorem at42160p1 : part 42160 1 = true := by decide +kernel
theorem at42160p2 : part 42160 2 = true := by decide +kernel
theorem at42160p3 : part 42160 3 = true := by decide +kernel
theorem tested42160 : Done 42160 42161 := one (join at42160p0 at42160p1 at42160p2 at42160p3)
theorem at42161 : job kept 42161 = true := by decide +kernel
theorem tested42161 : Done 42161 42162 := one at42161
theorem at42162 : job kept 42162 = true := by decide +kernel
theorem tested42162 : Done 42162 42163 := one at42162
theorem at42163 : job kept 42163 = true := by decide +kernel
theorem tested42163 : Done 42163 42164 := one at42163
theorem at42164 : batch kept 42164 2 = true := by decide +kernel
theorem tested42164 : Done 42164 42166 := lane at42164
theorem at42166 : job kept 42166 = true := by decide +kernel
theorem tested42166 : Done 42166 42167 := one at42166
theorem at42167 : batch kept 42167 2 = true := by decide +kernel
theorem tested42167 : Done 42167 42169 := lane at42167
theorem at42169p0 : part 42169 0 = true := by decide +kernel
theorem at42169p1 : part 42169 1 = true := by decide +kernel
theorem at42169p2 : part 42169 2 = true := by decide +kernel
theorem at42169p3 : part 42169 3 = true := by decide +kernel
theorem tested42169 : Done 42169 42170 := one (join at42169p0 at42169p1 at42169p2 at42169p3)
theorem at42170 : job kept 42170 = true := by decide +kernel
theorem tested42170 : Done 42170 42171 := one at42170
theorem at42171 : job kept 42171 = true := by decide +kernel
theorem tested42171 : Done 42171 42172 := one at42171
theorem at42172 : job kept 42172 = true := by decide +kernel
theorem tested42172 : Done 42172 42173 := one at42172
theorem at42173 : job kept 42173 = true := by decide +kernel
theorem tested42173 : Done 42173 42174 := one at42173
theorem at42174 : job kept 42174 = true := by decide +kernel
theorem tested42174 : Done 42174 42175 := one at42174
theorem at42175 : job kept 42175 = true := by decide +kernel
theorem tested42175 : Done 42175 42176 := one at42175
theorem at42176 : job kept 42176 = true := by decide +kernel
theorem tested42176 : Done 42176 42177 := one at42176
theorem at42177 : job kept 42177 = true := by decide +kernel
theorem tested42177 : Done 42177 42178 := one at42177
theorem at42178 : job kept 42178 = true := by decide +kernel
theorem tested42178 : Done 42178 42179 := one at42178
theorem at42179 : job kept 42179 = true := by decide +kernel
theorem tested42179 : Done 42179 42180 := one at42179
theorem at42180 : job kept 42180 = true := by decide +kernel
theorem tested42180 : Done 42180 42181 := one at42180
theorem at42181 : job kept 42181 = true := by decide +kernel
theorem tested42181 : Done 42181 42182 := one at42181
theorem at42182 : batch kept 42182 2 = true := by decide +kernel
theorem tested42182 : Done 42182 42184 := lane at42182
theorem at42184p0 : part 42184 0 = true := by decide +kernel
theorem at42184p1 : part 42184 1 = true := by decide +kernel
theorem at42184p2 : part 42184 2 = true := by decide +kernel
theorem at42184p3 : part 42184 3 = true := by decide +kernel
theorem tested42184 : Done 42184 42185 := one (join at42184p0 at42184p1 at42184p2 at42184p3)
theorem at42185 : job kept 42185 = true := by decide +kernel
theorem tested42185 : Done 42185 42186 := one at42185
theorem at42186 : job kept 42186 = true := by decide +kernel
theorem tested42186 : Done 42186 42187 := one at42186
theorem at42187 : batch kept 42187 2 = true := by decide +kernel
theorem tested42187 : Done 42187 42189 := lane at42187
theorem at42189 : job kept 42189 = true := by decide +kernel
theorem tested42189 : Done 42189 42190 := one at42189
theorem at42190p0 : part 42190 0 = true := by decide +kernel
theorem at42190p1 : part 42190 1 = true := by decide +kernel
theorem at42190p2 : part 42190 2 = true := by decide +kernel
theorem at42190p3 : part 42190 3 = true := by decide +kernel
theorem tested42190 : Done 42190 42191 := one (join at42190p0 at42190p1 at42190p2 at42190p3)
theorem at42191 : job kept 42191 = true := by decide +kernel
theorem tested42191 : Done 42191 42192 := one at42191
theorem at42192 : job kept 42192 = true := by decide +kernel
theorem tested42192 : Done 42192 42193 := one at42192
theorem at42193p0 : part 42193 0 = true := by decide +kernel
theorem at42193p1 : part 42193 1 = true := by decide +kernel
theorem at42193p2 : part 42193 2 = true := by decide +kernel
theorem at42193p3 : part 42193 3 = true := by decide +kernel
theorem tested42193 : Done 42193 42194 := one (join at42193p0 at42193p1 at42193p2 at42193p3)
theorem at42194 : batch kept 42194 2 = true := by decide +kernel
theorem tested42194 : Done 42194 42196 := lane at42194
theorem at42196p0 : part 42196 0 = true := by decide +kernel
theorem at42196p1 : part 42196 1 = true := by decide +kernel
theorem at42196p2 : part 42196 2 = true := by decide +kernel
theorem at42196p3 : part 42196 3 = true := by decide +kernel
theorem tested42196 : Done 42196 42197 := one (join at42196p0 at42196p1 at42196p2 at42196p3)
theorem at42197 : job kept 42197 = true := by decide +kernel
theorem tested42197 : Done 42197 42198 := one at42197
theorem at42198 : job kept 42198 = true := by decide +kernel
theorem tested42198 : Done 42198 42199 := one at42198
theorem at42199 : job kept 42199 = true := by decide +kernel
theorem tested42199 : Done 42199 42200 := one at42199
theorem at42200 : job kept 42200 = true := by decide +kernel
theorem tested42200 : Done 42200 42201 := one at42200
theorem at42201p0 : part 42201 0 = true := by decide +kernel
theorem at42201p1 : part 42201 1 = true := by decide +kernel
theorem at42201p2 : part 42201 2 = true := by decide +kernel
theorem at42201p3 : part 42201 3 = true := by decide +kernel
theorem tested42201 : Done 42201 42202 := one (join at42201p0 at42201p1 at42201p2 at42201p3)
theorem at42202 : job kept 42202 = true := by decide +kernel
theorem tested42202 : Done 42202 42203 := one at42202

theorem page42002 : Done 42002 42203 :=
  (pair (pair (pair (pair (pair (pair (pair tested42002 tested42004) (pair tested42005 (pair tested42006 tested42007))) (pair (pair tested42009 (pair tested42010 tested42011)) (pair tested42013 (pair tested42014 tested42016)))) (pair (pair (pair tested42017 tested42018) (pair tested42019 (pair tested42020 tested42021))) (pair (pair tested42022 (pair tested42023 tested42024)) (pair tested42025 (pair tested42026 tested42028))))) (pair (pair (pair (pair tested42029 tested42030) (pair tested42031 (pair tested42032 tested42033))) (pair (pair tested42034 (pair tested42035 tested42036)) (pair tested42037 (pair tested42038 tested42040)))) (pair (pair (pair tested42041 tested42042) (pair tested42043 (pair tested42044 tested42045))) (pair (pair tested42046 (pair tested42047 tested42048)) (pair tested42049 (pair tested42050 tested42051)))))) (pair (pair (pair (pair (pair tested42052 tested42053) (pair tested42054 (pair tested42055 tested42056))) (pair (pair tested42057 (pair tested42058 tested42059)) (pair tested42060 (pair tested42061 tested42062)))) (pair (pair (pair tested42064 tested42065) (pair tested42066 (pair tested42067 tested42069))) (pair (pair tested42070 (pair tested42071 tested42072)) (pair tested42073 (pair tested42074 tested42076))))) (pair (pair (pair (pair tested42077 tested42079) (pair tested42080 (pair tested42081 tested42082))) (pair (pair tested42083 (pair tested42084 tested42085)) (pair tested42086 (pair tested42088 tested42089)))) (pair (pair (pair tested42090 (pair tested42091 tested42092)) (pair tested42094 (pair tested42095 tested42096))) (pair (pair tested42097 (pair tested42098 tested42099)) (pair tested42100 (pair tested42101 tested42103))))))) (pair (pair (pair (pair (pair (pair tested42104 tested42105) (pair tested42106 (pair tested42107 tested42108))) (pair (pair tested42109 (pair tested42110 tested42111)) (pair tested42112 (pair tested42113 tested42114)))) (pair (pair (pair tested42115 tested42116) (pair tested42118 (pair tested42119 tested42120))) (pair (pair tested42121 (pair tested42122 tested42124)) (pair tested42125 (pair tested42126 tested42127))))) (pair (pair (pair (pair tested42128 tested42129) (pair tested42130 (pair tested42131 tested42132))) (pair (pair tested42133 (pair tested42134 tested42135)) (pair tested42136 (pair tested42137 tested42139)))) (pair (pair (pair tested42140 tested42141) (pair tested42142 (pair tested42143 tested42144))) (pair (pair tested42145 (pair tested42146 tested42148)) (pair tested42149 (pair tested42150 tested42151)))))) (pair (pair (pair (pair (pair tested42152 tested42153) (pair tested42154 (pair tested42155 tested42156))) (pair (pair tested42157 (pair tested42159 tested42160)) (pair tested42161 (pair tested42162 tested42163)))) (pair (pair (pair tested42164 tested42166) (pair tested42167 (pair tested42169 tested42170))) (pair (pair tested42171 (pair tested42172 tested42173)) (pair tested42174 (pair tested42175 tested42176))))) (pair (pair (pair (pair tested42177 tested42178) (pair tested42179 (pair tested42180 tested42181))) (pair (pair tested42182 (pair tested42184 tested42185)) (pair tested42186 (pair tested42187 tested42189)))) (pair (pair (pair tested42190 (pair tested42191 tested42192)) (pair tested42193 (pair tested42194 tested42196))) (pair (pair tested42197 (pair tested42198 tested42199)) (pair tested42200 (pair tested42201 tested42202))))))))

end A366724.Junco
#print axioms A366724.Junco.page42002

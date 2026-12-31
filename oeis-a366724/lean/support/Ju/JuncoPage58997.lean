import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at58997 : batch kept 58997 2 = true := by decide +kernel
theorem tested58997 : Done 58997 58999 := lane at58997
theorem at58999 : job kept 58999 = true := by decide +kernel
theorem tested58999 : Done 58999 59000 := one at58999
theorem at59000 : job kept 59000 = true := by decide +kernel
theorem tested59000 : Done 59000 59001 := one at59000
theorem at59001p0 : part 59001 0 = true := by decide +kernel
theorem at59001p1 : part 59001 1 = true := by decide +kernel
theorem at59001p2 : part 59001 2 = true := by decide +kernel
theorem at59001p3 : part 59001 3 = true := by decide +kernel
theorem tested59001 : Done 59001 59002 := one (join at59001p0 at59001p1 at59001p2 at59001p3)
theorem at59002 : job kept 59002 = true := by decide +kernel
theorem tested59002 : Done 59002 59003 := one at59002
theorem at59003 : job kept 59003 = true := by decide +kernel
theorem tested59003 : Done 59003 59004 := one at59003
theorem at59004 : job kept 59004 = true := by decide +kernel
theorem tested59004 : Done 59004 59005 := one at59004
theorem at59005 : job kept 59005 = true := by decide +kernel
theorem tested59005 : Done 59005 59006 := one at59005
theorem at59006 : batch kept 59006 2 = true := by decide +kernel
theorem tested59006 : Done 59006 59008 := lane at59006
theorem at59008 : job kept 59008 = true := by decide +kernel
theorem tested59008 : Done 59008 59009 := one at59008
theorem at59009 : job kept 59009 = true := by decide +kernel
theorem tested59009 : Done 59009 59010 := one at59009
theorem at59010 : job kept 59010 = true := by decide +kernel
theorem tested59010 : Done 59010 59011 := one at59010
theorem at59011 : job kept 59011 = true := by decide +kernel
theorem tested59011 : Done 59011 59012 := one at59011
theorem at59012 : batch kept 59012 2 = true := by decide +kernel
theorem tested59012 : Done 59012 59014 := lane at59012
theorem at59014 : job kept 59014 = true := by decide +kernel
theorem tested59014 : Done 59014 59015 := one at59014
theorem at59015 : job kept 59015 = true := by decide +kernel
theorem tested59015 : Done 59015 59016 := one at59015
theorem at59016 : job kept 59016 = true := by decide +kernel
theorem tested59016 : Done 59016 59017 := one at59016
theorem at59017 : job kept 59017 = true := by decide +kernel
theorem tested59017 : Done 59017 59018 := one at59017
theorem at59018 : job kept 59018 = true := by decide +kernel
theorem tested59018 : Done 59018 59019 := one at59018
theorem at59019 : job kept 59019 = true := by decide +kernel
theorem tested59019 : Done 59019 59020 := one at59019
theorem at59020 : job kept 59020 = true := by decide +kernel
theorem tested59020 : Done 59020 59021 := one at59020
theorem at59021 : batch kept 59021 2 = true := by decide +kernel
theorem tested59021 : Done 59021 59023 := lane at59021
theorem at59023 : job kept 59023 = true := by decide +kernel
theorem tested59023 : Done 59023 59024 := one at59023
theorem at59024 : job kept 59024 = true := by decide +kernel
theorem tested59024 : Done 59024 59025 := one at59024
theorem at59025p0 : part 59025 0 = true := by decide +kernel
theorem at59025p1 : part 59025 1 = true := by decide +kernel
theorem at59025p2 : part 59025 2 = true := by decide +kernel
theorem at59025p3 : part 59025 3 = true := by decide +kernel
theorem tested59025 : Done 59025 59026 := one (join at59025p0 at59025p1 at59025p2 at59025p3)
theorem at59026p0 : part 59026 0 = true := by decide +kernel
theorem at59026p1 : part 59026 1 = true := by decide +kernel
theorem at59026p2 : part 59026 2 = true := by decide +kernel
theorem at59026p3 : part 59026 3 = true := by decide +kernel
theorem tested59026 : Done 59026 59027 := one (join at59026p0 at59026p1 at59026p2 at59026p3)
theorem at59027 : job kept 59027 = true := by decide +kernel
theorem tested59027 : Done 59027 59028 := one at59027
theorem at59028 : job kept 59028 = true := by decide +kernel
theorem tested59028 : Done 59028 59029 := one at59028
theorem at59029 : job kept 59029 = true := by decide +kernel
theorem tested59029 : Done 59029 59030 := one at59029
theorem at59030 : batch kept 59030 2 = true := by decide +kernel
theorem tested59030 : Done 59030 59032 := lane at59030
theorem at59032 : job kept 59032 = true := by decide +kernel
theorem tested59032 : Done 59032 59033 := one at59032
theorem at59033 : job kept 59033 = true := by decide +kernel
theorem tested59033 : Done 59033 59034 := one at59033
theorem at59034 : job kept 59034 = true := by decide +kernel
theorem tested59034 : Done 59034 59035 := one at59034
theorem at59035 : job kept 59035 = true := by decide +kernel
theorem tested59035 : Done 59035 59036 := one at59035
theorem at59036 : batch kept 59036 2 = true := by decide +kernel
theorem tested59036 : Done 59036 59038 := lane at59036
theorem at59038 : job kept 59038 = true := by decide +kernel
theorem tested59038 : Done 59038 59039 := one at59038
theorem at59039 : job kept 59039 = true := by decide +kernel
theorem tested59039 : Done 59039 59040 := one at59039
theorem at59040 : job kept 59040 = true := by decide +kernel
theorem tested59040 : Done 59040 59041 := one at59040
theorem at59041p0 : part 59041 0 = true := by decide +kernel
theorem at59041p1 : part 59041 1 = true := by decide +kernel
theorem at59041p2 : part 59041 2 = true := by decide +kernel
theorem at59041p3 : part 59041 3 = true := by decide +kernel
theorem tested59041 : Done 59041 59042 := one (join at59041p0 at59041p1 at59041p2 at59041p3)
theorem at59042 : batch kept 59042 2 = true := by decide +kernel
theorem tested59042 : Done 59042 59044 := lane at59042
theorem at59044p0 : part 59044 0 = true := by decide +kernel
theorem at59044p1 : part 59044 1 = true := by decide +kernel
theorem at59044p2 : part 59044 2 = true := by decide +kernel
theorem at59044p3 : part 59044 3 = true := by decide +kernel
theorem tested59044 : Done 59044 59045 := one (join at59044p0 at59044p1 at59044p2 at59044p3)
theorem at59045 : job kept 59045 = true := by decide +kernel
theorem tested59045 : Done 59045 59046 := one at59045
theorem at59046 : job kept 59046 = true := by decide +kernel
theorem tested59046 : Done 59046 59047 := one at59046
theorem at59047 : batch kept 59047 2 = true := by decide +kernel
theorem tested59047 : Done 59047 59049 := lane at59047
theorem at59049 : job kept 59049 = true := by decide +kernel
theorem tested59049 : Done 59049 59050 := one at59049
theorem at59050 : job kept 59050 = true := by decide +kernel
theorem tested59050 : Done 59050 59051 := one at59050
theorem at59051 : batch kept 59051 2 = true := by decide +kernel
theorem tested59051 : Done 59051 59053 := lane at59051
theorem at59053 : job kept 59053 = true := by decide +kernel
theorem tested59053 : Done 59053 59054 := one at59053
theorem at59054 : batch kept 59054 2 = true := by decide +kernel
theorem tested59054 : Done 59054 59056 := lane at59054
theorem at59056p0 : part 59056 0 = true := by decide +kernel
theorem at59056p1 : part 59056 1 = true := by decide +kernel
theorem at59056p2 : part 59056 2 = true := by decide +kernel
theorem at59056p3 : part 59056 3 = true := by decide +kernel
theorem tested59056 : Done 59056 59057 := one (join at59056p0 at59056p1 at59056p2 at59056p3)
theorem at59057 : batch kept 59057 2 = true := by decide +kernel
theorem tested59057 : Done 59057 59059 := lane at59057
theorem at59059 : job kept 59059 = true := by decide +kernel
theorem tested59059 : Done 59059 59060 := one at59059
theorem at59060 : job kept 59060 = true := by decide +kernel
theorem tested59060 : Done 59060 59061 := one at59060
theorem at59061 : job kept 59061 = true := by decide +kernel
theorem tested59061 : Done 59061 59062 := one at59061
theorem at59062 : batch kept 59062 2 = true := by decide +kernel
theorem tested59062 : Done 59062 59064 := lane at59062
theorem at59064 : job kept 59064 = true := by decide +kernel
theorem tested59064 : Done 59064 59065 := one at59064
theorem at59065p0 : part 59065 0 = true := by decide +kernel
theorem at59065p1 : part 59065 1 = true := by decide +kernel
theorem at59065p2 : part 59065 2 = true := by decide +kernel
theorem at59065p3 : part 59065 3 = true := by decide +kernel
theorem tested59065 : Done 59065 59066 := one (join at59065p0 at59065p1 at59065p2 at59065p3)
theorem at59066 : batch kept 59066 2 = true := by decide +kernel
theorem tested59066 : Done 59066 59068 := lane at59066
theorem at59068 : job kept 59068 = true := by decide +kernel
theorem tested59068 : Done 59068 59069 := one at59068
theorem at59069 : batch kept 59069 2 = true := by decide +kernel
theorem tested59069 : Done 59069 59071 := lane at59069
theorem at59071 : job kept 59071 = true := by decide +kernel
theorem tested59071 : Done 59071 59072 := one at59071
theorem at59072 : job kept 59072 = true := by decide +kernel
theorem tested59072 : Done 59072 59073 := one at59072
theorem at59073 : job kept 59073 = true := by decide +kernel
theorem tested59073 : Done 59073 59074 := one at59073
theorem at59074p0 : part 59074 0 = true := by decide +kernel
theorem at59074p1 : part 59074 1 = true := by decide +kernel
theorem at59074p2 : part 59074 2 = true := by decide +kernel
theorem at59074p3 : part 59074 3 = true := by decide +kernel
theorem tested59074 : Done 59074 59075 := one (join at59074p0 at59074p1 at59074p2 at59074p3)
theorem at59075 : job kept 59075 = true := by decide +kernel
theorem tested59075 : Done 59075 59076 := one at59075
theorem at59076 : job kept 59076 = true := by decide +kernel
theorem tested59076 : Done 59076 59077 := one at59076
theorem at59077 : batch kept 59077 2 = true := by decide +kernel
theorem tested59077 : Done 59077 59079 := lane at59077
theorem at59079 : job kept 59079 = true := by decide +kernel
theorem tested59079 : Done 59079 59080 := one at59079
theorem at59080 : job kept 59080 = true := by decide +kernel
theorem tested59080 : Done 59080 59081 := one at59080
theorem at59081 : job kept 59081 = true := by decide +kernel
theorem tested59081 : Done 59081 59082 := one at59081
theorem at59082 : job kept 59082 = true := by decide +kernel
theorem tested59082 : Done 59082 59083 := one at59082
theorem at59083 : batch kept 59083 2 = true := by decide +kernel
theorem tested59083 : Done 59083 59085 := lane at59083
theorem at59085 : job kept 59085 = true := by decide +kernel
theorem tested59085 : Done 59085 59086 := one at59085
theorem at59086p0 : part 59086 0 = true := by decide +kernel
theorem at59086p1 : part 59086 1 = true := by decide +kernel
theorem at59086p2 : part 59086 2 = true := by decide +kernel
theorem at59086p3 : part 59086 3 = true := by decide +kernel
theorem tested59086 : Done 59086 59087 := one (join at59086p0 at59086p1 at59086p2 at59086p3)
theorem at59087 : job kept 59087 = true := by decide +kernel
theorem tested59087 : Done 59087 59088 := one at59087
theorem at59088 : job kept 59088 = true := by decide +kernel
theorem tested59088 : Done 59088 59089 := one at59088
theorem at59089p0 : part 59089 0 = true := by decide +kernel
theorem at59089p1 : part 59089 1 = true := by decide +kernel
theorem at59089p2 : part 59089 2 = true := by decide +kernel
theorem at59089p3 : part 59089 3 = true := by decide +kernel
theorem tested59089 : Done 59089 59090 := one (join at59089p0 at59089p1 at59089p2 at59089p3)
theorem at59090 : batch kept 59090 2 = true := by decide +kernel
theorem tested59090 : Done 59090 59092 := lane at59090
theorem at59092 : job kept 59092 = true := by decide +kernel
theorem tested59092 : Done 59092 59093 := one at59092
theorem at59093 : batch kept 59093 2 = true := by decide +kernel
theorem tested59093 : Done 59093 59095 := lane at59093
theorem at59095 : job kept 59095 = true := by decide +kernel
theorem tested59095 : Done 59095 59096 := one at59095
theorem at59096 : job kept 59096 = true := by decide +kernel
theorem tested59096 : Done 59096 59097 := one at59096
theorem at59097 : job kept 59097 = true := by decide +kernel
theorem tested59097 : Done 59097 59098 := one at59097
theorem at59098 : batch kept 59098 2 = true := by decide +kernel
theorem tested59098 : Done 59098 59100 := lane at59098
theorem at59100 : job kept 59100 = true := by decide +kernel
theorem tested59100 : Done 59100 59101 := one at59100
theorem at59101 : job kept 59101 = true := by decide +kernel
theorem tested59101 : Done 59101 59102 := one at59101
theorem at59102 : batch kept 59102 2 = true := by decide +kernel
theorem tested59102 : Done 59102 59104 := lane at59102
theorem at59104p0 : part 59104 0 = true := by decide +kernel
theorem at59104p1 : part 59104 1 = true := by decide +kernel
theorem at59104p2 : part 59104 2 = true := by decide +kernel
theorem at59104p3 : part 59104 3 = true := by decide +kernel
theorem tested59104 : Done 59104 59105 := one (join at59104p0 at59104p1 at59104p2 at59104p3)
theorem at59105 : job kept 59105 = true := by decide +kernel
theorem tested59105 : Done 59105 59106 := one at59105
theorem at59106 : job kept 59106 = true := by decide +kernel
theorem tested59106 : Done 59106 59107 := one at59106
theorem at59107 : batch kept 59107 2 = true := by decide +kernel
theorem tested59107 : Done 59107 59109 := lane at59107
theorem at59109 : job kept 59109 = true := by decide +kernel
theorem tested59109 : Done 59109 59110 := one at59109
theorem at59110 : job kept 59110 = true := by decide +kernel
theorem tested59110 : Done 59110 59111 := one at59110
theorem at59111 : batch kept 59111 2 = true := by decide +kernel
theorem tested59111 : Done 59111 59113 := lane at59111
theorem at59113 : job kept 59113 = true := by decide +kernel
theorem tested59113 : Done 59113 59114 := one at59113
theorem at59114 : batch kept 59114 2 = true := by decide +kernel
theorem tested59114 : Done 59114 59116 := lane at59114
theorem at59116p0 : part 59116 0 = true := by decide +kernel
theorem at59116p1 : part 59116 1 = true := by decide +kernel
theorem at59116p2 : part 59116 2 = true := by decide +kernel
theorem at59116p3 : part 59116 3 = true := by decide +kernel
theorem tested59116 : Done 59116 59117 := one (join at59116p0 at59116p1 at59116p2 at59116p3)
theorem at59117 : batch kept 59117 2 = true := by decide +kernel
theorem tested59117 : Done 59117 59119 := lane at59117
theorem at59119 : job kept 59119 = true := by decide +kernel
theorem tested59119 : Done 59119 59120 := one at59119
theorem at59120 : job kept 59120 = true := by decide +kernel
theorem tested59120 : Done 59120 59121 := one at59120
theorem at59121p0 : part 59121 0 = true := by decide +kernel
theorem at59121p1 : part 59121 1 = true := by decide +kernel
theorem at59121p2 : part 59121 2 = true := by decide +kernel
theorem at59121p3 : part 59121 3 = true := by decide +kernel
theorem tested59121 : Done 59121 59122 := one (join at59121p0 at59121p1 at59121p2 at59121p3)
theorem at59122 : batch kept 59122 2 = true := by decide +kernel
theorem tested59122 : Done 59122 59124 := lane at59122
theorem at59124p0 : part 59124 0 = true := by decide +kernel
theorem at59124p1 : part 59124 1 = true := by decide +kernel
theorem at59124p2 : part 59124 2 = true := by decide +kernel
theorem at59124p3 : part 59124 3 = true := by decide +kernel
theorem tested59124 : Done 59124 59125 := one (join at59124p0 at59124p1 at59124p2 at59124p3)
theorem at59125 : batch kept 59125 2 = true := by decide +kernel
theorem tested59125 : Done 59125 59127 := lane at59125
theorem at59127 : job kept 59127 = true := by decide +kernel
theorem tested59127 : Done 59127 59128 := one at59127
theorem at59128 : job kept 59128 = true := by decide +kernel
theorem tested59128 : Done 59128 59129 := one at59128
theorem at59129 : job kept 59129 = true := by decide +kernel
theorem tested59129 : Done 59129 59130 := one at59129
theorem at59130 : job kept 59130 = true := by decide +kernel
theorem tested59130 : Done 59130 59131 := one at59130
theorem at59131 : job kept 59131 = true := by decide +kernel
theorem tested59131 : Done 59131 59132 := one at59131
theorem at59132 : batch kept 59132 2 = true := by decide +kernel
theorem tested59132 : Done 59132 59134 := lane at59132
theorem at59134 : job kept 59134 = true := by decide +kernel
theorem tested59134 : Done 59134 59135 := one at59134
theorem at59135 : job kept 59135 = true := by decide +kernel
theorem tested59135 : Done 59135 59136 := one at59135
theorem at59136 : job kept 59136 = true := by decide +kernel
theorem tested59136 : Done 59136 59137 := one at59136
theorem at59137p0 : part 59137 0 = true := by decide +kernel
theorem at59137p1 : part 59137 1 = true := by decide +kernel
theorem at59137p2 : part 59137 2 = true := by decide +kernel
theorem at59137p3 : part 59137 3 = true := by decide +kernel
theorem tested59137 : Done 59137 59138 := one (join at59137p0 at59137p1 at59137p2 at59137p3)
theorem at59138 : batch kept 59138 2 = true := by decide +kernel
theorem tested59138 : Done 59138 59140 := lane at59138
theorem at59140p0 : part 59140 0 = true := by decide +kernel
theorem at59140p1 : part 59140 1 = true := by decide +kernel
theorem at59140p2 : part 59140 2 = true := by decide +kernel
theorem at59140p3 : part 59140 3 = true := by decide +kernel
theorem tested59140 : Done 59140 59141 := one (join at59140p0 at59140p1 at59140p2 at59140p3)
theorem at59141 : batch kept 59141 2 = true := by decide +kernel
theorem tested59141 : Done 59141 59143 := lane at59141
theorem at59143 : job kept 59143 = true := by decide +kernel
theorem tested59143 : Done 59143 59144 := one at59143
theorem at59144 : job kept 59144 = true := by decide +kernel
theorem tested59144 : Done 59144 59145 := one at59144
theorem at59145p0 : part 59145 0 = true := by decide +kernel
theorem at59145p1 : part 59145 1 = true := by decide +kernel
theorem at59145p2 : part 59145 2 = true := by decide +kernel
theorem at59145p3 : part 59145 3 = true := by decide +kernel
theorem tested59145 : Done 59145 59146 := one (join at59145p0 at59145p1 at59145p2 at59145p3)
theorem at59146 : job kept 59146 = true := by decide +kernel
theorem tested59146 : Done 59146 59147 := one at59146
theorem at59147 : batch kept 59147 2 = true := by decide +kernel
theorem tested59147 : Done 59147 59149 := lane at59147
theorem at59149 : job kept 59149 = true := by decide +kernel
theorem tested59149 : Done 59149 59150 := one at59149
theorem at59150 : batch kept 59150 2 = true := by decide +kernel
theorem tested59150 : Done 59150 59152 := lane at59150
theorem at59152 : job kept 59152 = true := by decide +kernel
theorem tested59152 : Done 59152 59153 := one at59152
theorem at59153 : job kept 59153 = true := by decide +kernel
theorem tested59153 : Done 59153 59154 := one at59153
theorem at59154 : job kept 59154 = true := by decide +kernel
theorem tested59154 : Done 59154 59155 := one at59154
theorem at59155 : job kept 59155 = true := by decide +kernel
theorem tested59155 : Done 59155 59156 := one at59155
theorem at59156 : batch kept 59156 2 = true := by decide +kernel
theorem tested59156 : Done 59156 59158 := lane at59156
theorem at59158 : job kept 59158 = true := by decide +kernel
theorem tested59158 : Done 59158 59159 := one at59158
theorem at59159 : job kept 59159 = true := by decide +kernel
theorem tested59159 : Done 59159 59160 := one at59159
theorem at59160 : job kept 59160 = true := by decide +kernel
theorem tested59160 : Done 59160 59161 := one at59160
theorem at59161p0 : part 59161 0 = true := by decide +kernel
theorem at59161p1 : part 59161 1 = true := by decide +kernel
theorem at59161p2 : part 59161 2 = true := by decide +kernel
theorem at59161p3 : part 59161 3 = true := by decide +kernel
theorem tested59161 : Done 59161 59162 := one (join at59161p0 at59161p1 at59161p2 at59161p3)
theorem at59162 : batch kept 59162 2 = true := by decide +kernel
theorem tested59162 : Done 59162 59164 := lane at59162
theorem at59164p0 : part 59164 0 = true := by decide +kernel
theorem at59164p1 : part 59164 1 = true := by decide +kernel
theorem at59164p2 : part 59164 2 = true := by decide +kernel
theorem at59164p3 : part 59164 3 = true := by decide +kernel
theorem tested59164 : Done 59164 59165 := one (join at59164p0 at59164p1 at59164p2 at59164p3)
theorem at59165 : job kept 59165 = true := by decide +kernel
theorem tested59165 : Done 59165 59166 := one at59165
theorem at59166 : job kept 59166 = true := by decide +kernel
theorem tested59166 : Done 59166 59167 := one at59166
theorem at59167 : batch kept 59167 2 = true := by decide +kernel
theorem tested59167 : Done 59167 59169 := lane at59167
theorem at59169 : job kept 59169 = true := by decide +kernel
theorem tested59169 : Done 59169 59170 := one at59169
theorem at59170 : job kept 59170 = true := by decide +kernel
theorem tested59170 : Done 59170 59171 := one at59170
theorem at59171 : job kept 59171 = true := by decide +kernel
theorem tested59171 : Done 59171 59172 := one at59171
theorem at59172 : job kept 59172 = true := by decide +kernel
theorem tested59172 : Done 59172 59173 := one at59172
theorem at59173 : batch kept 59173 2 = true := by decide +kernel
theorem tested59173 : Done 59173 59175 := lane at59173
theorem at59175 : job kept 59175 = true := by decide +kernel
theorem tested59175 : Done 59175 59176 := one at59175
theorem at59176p0 : part 59176 0 = true := by decide +kernel
theorem at59176p1 : part 59176 1 = true := by decide +kernel
theorem at59176p2 : part 59176 2 = true := by decide +kernel
theorem at59176p3 : part 59176 3 = true := by decide +kernel
theorem tested59176 : Done 59176 59177 := one (join at59176p0 at59176p1 at59176p2 at59176p3)
theorem at59177 : batch kept 59177 2 = true := by decide +kernel
theorem tested59177 : Done 59177 59179 := lane at59177
theorem at59179 : job kept 59179 = true := by decide +kernel
theorem tested59179 : Done 59179 59180 := one at59179
theorem at59180 : job kept 59180 = true := by decide +kernel
theorem tested59180 : Done 59180 59181 := one at59180
theorem at59181 : job kept 59181 = true := by decide +kernel
theorem tested59181 : Done 59181 59182 := one at59181
theorem at59182 : batch kept 59182 2 = true := by decide +kernel
theorem tested59182 : Done 59182 59184 := lane at59182
theorem at59184 : job kept 59184 = true := by decide +kernel
theorem tested59184 : Done 59184 59185 := one at59184
theorem at59185p0 : part 59185 0 = true := by decide +kernel
theorem at59185p1 : part 59185 1 = true := by decide +kernel
theorem at59185p2 : part 59185 2 = true := by decide +kernel
theorem at59185p3 : part 59185 3 = true := by decide +kernel
theorem tested59185 : Done 59185 59186 := one (join at59185p0 at59185p1 at59185p2 at59185p3)
theorem at59186 : batch kept 59186 2 = true := by decide +kernel
theorem tested59186 : Done 59186 59188 := lane at59186
theorem at59188 : job kept 59188 = true := by decide +kernel
theorem tested59188 : Done 59188 59189 := one at59188
theorem at59189 : batch kept 59189 2 = true := by decide +kernel
theorem tested59189 : Done 59189 59191 := lane at59189
theorem at59191 : job kept 59191 = true := by decide +kernel
theorem tested59191 : Done 59191 59192 := one at59191
theorem at59192 : job kept 59192 = true := by decide +kernel
theorem tested59192 : Done 59192 59193 := one at59192
theorem at59193 : job kept 59193 = true := by decide +kernel
theorem tested59193 : Done 59193 59194 := one at59193
theorem at59194p0 : part 59194 0 = true := by decide +kernel
theorem at59194p1 : part 59194 1 = true := by decide +kernel
theorem at59194p2 : part 59194 2 = true := by decide +kernel
theorem at59194p3 : part 59194 3 = true := by decide +kernel
theorem tested59194 : Done 59194 59195 := one (join at59194p0 at59194p1 at59194p2 at59194p3)
theorem at59195 : job kept 59195 = true := by decide +kernel
theorem tested59195 : Done 59195 59196 := one at59195
theorem at59196 : job kept 59196 = true := by decide +kernel
theorem tested59196 : Done 59196 59197 := one at59196
theorem at59197 : batch kept 59197 2 = true := by decide +kernel
theorem tested59197 : Done 59197 59199 := lane at59197
theorem at59199 : job kept 59199 = true := by decide +kernel
theorem tested59199 : Done 59199 59200 := one at59199
theorem at59200p0 : part 59200 0 = true := by decide +kernel
theorem at59200p1 : part 59200 1 = true := by decide +kernel
theorem at59200p2 : part 59200 2 = true := by decide +kernel
theorem at59200p3 : part 59200 3 = true := by decide +kernel
theorem tested59200 : Done 59200 59201 := one (join at59200p0 at59200p1 at59200p2 at59200p3)
theorem at59201 : job kept 59201 = true := by decide +kernel
theorem tested59201 : Done 59201 59202 := one at59201
theorem at59202 : batch kept 59202 2 = true := by decide +kernel
theorem tested59202 : Done 59202 59204 := lane at59202
theorem at59204 : batch kept 59204 2 = true := by decide +kernel
theorem tested59204 : Done 59204 59206 := lane at59204
theorem at59206 : job kept 59206 = true := by decide +kernel
theorem tested59206 : Done 59206 59207 := one at59206
theorem at59207 : job kept 59207 = true := by decide +kernel
theorem tested59207 : Done 59207 59208 := one at59207
theorem at59208 : job kept 59208 = true := by decide +kernel
theorem tested59208 : Done 59208 59209 := one at59208
theorem at59209p0 : part 59209 0 = true := by decide +kernel
theorem at59209p1 : part 59209 1 = true := by decide +kernel
theorem at59209p2 : part 59209 2 = true := by decide +kernel
theorem at59209p3 : part 59209 3 = true := by decide +kernel
theorem tested59209 : Done 59209 59210 := one (join at59209p0 at59209p1 at59209p2 at59209p3)
theorem at59210 : batch kept 59210 2 = true := by decide +kernel
theorem tested59210 : Done 59210 59212 := lane at59210
theorem at59212 : job kept 59212 = true := by decide +kernel
theorem tested59212 : Done 59212 59213 := one at59212
theorem at59213 : job kept 59213 = true := by decide +kernel
theorem tested59213 : Done 59213 59214 := one at59213
theorem at59214 : job kept 59214 = true := by decide +kernel
theorem tested59214 : Done 59214 59215 := one at59214
theorem at59215 : job kept 59215 = true := by decide +kernel
theorem tested59215 : Done 59215 59216 := one at59215
theorem at59216 : job kept 59216 = true := by decide +kernel
theorem tested59216 : Done 59216 59217 := one at59216
theorem at59217 : job kept 59217 = true := by decide +kernel
theorem tested59217 : Done 59217 59218 := one at59217
theorem at59218 : job kept 59218 = true := by decide +kernel
theorem tested59218 : Done 59218 59219 := one at59218
theorem at59219 : job kept 59219 = true := by decide +kernel
theorem tested59219 : Done 59219 59220 := one at59219
theorem at59220 : job kept 59220 = true := by decide +kernel
theorem tested59220 : Done 59220 59221 := one at59220
theorem at59221 : job kept 59221 = true := by decide +kernel
theorem tested59221 : Done 59221 59222 := one at59221
theorem at59222 : batch kept 59222 2 = true := by decide +kernel
theorem tested59222 : Done 59222 59224 := lane at59222
theorem at59224p0 : part 59224 0 = true := by decide +kernel
theorem at59224p1 : part 59224 1 = true := by decide +kernel
theorem at59224p2 : part 59224 2 = true := by decide +kernel
theorem at59224p3 : part 59224 3 = true := by decide +kernel
theorem tested59224 : Done 59224 59225 := one (join at59224p0 at59224p1 at59224p2 at59224p3)
theorem at59225 : job kept 59225 = true := by decide +kernel
theorem tested59225 : Done 59225 59226 := one at59225
theorem at59226 : job kept 59226 = true := by decide +kernel
theorem tested59226 : Done 59226 59227 := one at59226
theorem at59227 : batch kept 59227 2 = true := by decide +kernel
theorem tested59227 : Done 59227 59229 := lane at59227
theorem at59229 : job kept 59229 = true := by decide +kernel
theorem tested59229 : Done 59229 59230 := one at59229
theorem at59230 : job kept 59230 = true := by decide +kernel
theorem tested59230 : Done 59230 59231 := one at59230
theorem at59231 : batch kept 59231 2 = true := by decide +kernel
theorem tested59231 : Done 59231 59233 := lane at59231
theorem at59233p0 : part 59233 0 = true := by decide +kernel
theorem at59233p1 : part 59233 1 = true := by decide +kernel
theorem at59233p2 : part 59233 2 = true := by decide +kernel
theorem at59233p3 : part 59233 3 = true := by decide +kernel
theorem tested59233 : Done 59233 59234 := one (join at59233p0 at59233p1 at59233p2 at59233p3)
theorem at59234 : batch kept 59234 2 = true := by decide +kernel
theorem tested59234 : Done 59234 59236 := lane at59234
theorem at59236p0 : part 59236 0 = true := by decide +kernel
theorem at59236p1 : part 59236 1 = true := by decide +kernel
theorem at59236p2 : part 59236 2 = true := by decide +kernel
theorem at59236p3 : part 59236 3 = true := by decide +kernel
theorem tested59236 : Done 59236 59237 := one (join at59236p0 at59236p1 at59236p2 at59236p3)
theorem at59237 : batch kept 59237 2 = true := by decide +kernel
theorem tested59237 : Done 59237 59239 := lane at59237
theorem at59239 : job kept 59239 = true := by decide +kernel
theorem tested59239 : Done 59239 59240 := one at59239
theorem at59240 : job kept 59240 = true := by decide +kernel
theorem tested59240 : Done 59240 59241 := one at59240
theorem at59241 : job kept 59241 = true := by decide +kernel
theorem tested59241 : Done 59241 59242 := one at59241
theorem at59242 : job kept 59242 = true := by decide +kernel
theorem tested59242 : Done 59242 59243 := one at59242
theorem at59243 : job kept 59243 = true := by decide +kernel
theorem tested59243 : Done 59243 59244 := one at59243
theorem at59244 : job kept 59244 = true := by decide +kernel
theorem tested59244 : Done 59244 59245 := one at59244
theorem at59245 : batch kept 59245 2 = true := by decide +kernel
theorem tested59245 : Done 59245 59247 := lane at59245
theorem at59247 : job kept 59247 = true := by decide +kernel
theorem tested59247 : Done 59247 59248 := one at59247
theorem at59248 : job kept 59248 = true := by decide +kernel
theorem tested59248 : Done 59248 59249 := one at59248
theorem at59249 : job kept 59249 = true := by decide +kernel
theorem tested59249 : Done 59249 59250 := one at59249
theorem at59250 : job kept 59250 = true := by decide +kernel
theorem tested59250 : Done 59250 59251 := one at59250
theorem at59251 : job kept 59251 = true := by decide +kernel
theorem tested59251 : Done 59251 59252 := one at59251
theorem at59252 : batch kept 59252 2 = true := by decide +kernel
theorem tested59252 : Done 59252 59254 := lane at59252
theorem at59254p0 : part 59254 0 = true := by decide +kernel
theorem at59254p1 : part 59254 1 = true := by decide +kernel
theorem at59254p2 : part 59254 2 = true := by decide +kernel
theorem at59254p3 : part 59254 3 = true := by decide +kernel
theorem tested59254 : Done 59254 59255 := one (join at59254p0 at59254p1 at59254p2 at59254p3)

theorem page58997 : Done 58997 59255 :=
  (pair (pair (pair (pair (pair (pair (pair tested58997 (pair tested58999 tested59000)) (pair tested59001 (pair tested59002 tested59003))) (pair (pair tested59004 (pair tested59005 tested59006)) (pair (pair tested59008 tested59009) (pair tested59010 tested59011)))) (pair (pair (pair tested59012 (pair tested59014 tested59015)) (pair tested59016 (pair tested59017 tested59018))) (pair (pair tested59019 (pair tested59020 tested59021)) (pair (pair tested59023 tested59024) (pair tested59025 tested59026))))) (pair (pair (pair (pair tested59027 (pair tested59028 tested59029)) (pair tested59030 (pair tested59032 tested59033))) (pair (pair tested59034 (pair tested59035 tested59036)) (pair (pair tested59038 tested59039) (pair tested59040 tested59041)))) (pair (pair (pair tested59042 (pair tested59044 tested59045)) (pair tested59046 (pair tested59047 tested59049))) (pair (pair tested59050 (pair tested59051 tested59053)) (pair (pair tested59054 tested59056) (pair tested59057 tested59059)))))) (pair (pair (pair (pair (pair tested59060 (pair tested59061 tested59062)) (pair tested59064 (pair tested59065 tested59066))) (pair (pair tested59068 (pair tested59069 tested59071)) (pair (pair tested59072 tested59073) (pair tested59074 tested59075)))) (pair (pair (pair tested59076 (pair tested59077 tested59079)) (pair tested59080 (pair tested59081 tested59082))) (pair (pair tested59083 (pair tested59085 tested59086)) (pair (pair tested59087 tested59088) (pair tested59089 tested59090))))) (pair (pair (pair (pair tested59092 (pair tested59093 tested59095)) (pair tested59096 (pair tested59097 tested59098))) (pair (pair tested59100 (pair tested59101 tested59102)) (pair (pair tested59104 tested59105) (pair tested59106 tested59107)))) (pair (pair (pair tested59109 (pair tested59110 tested59111)) (pair tested59113 (pair tested59114 tested59116))) (pair (pair tested59117 (pair tested59119 tested59120)) (pair (pair tested59121 tested59122) (pair tested59124 tested59125))))))) (pair (pair (pair (pair (pair (pair tested59127 (pair tested59128 tested59129)) (pair tested59130 (pair tested59131 tested59132))) (pair (pair tested59134 (pair tested59135 tested59136)) (pair (pair tested59137 tested59138) (pair tested59140 tested59141)))) (pair (pair (pair tested59143 (pair tested59144 tested59145)) (pair tested59146 (pair tested59147 tested59149))) (pair (pair tested59150 (pair tested59152 tested59153)) (pair (pair tested59154 tested59155) (pair tested59156 tested59158))))) (pair (pair (pair (pair tested59159 (pair tested59160 tested59161)) (pair tested59162 (pair tested59164 tested59165))) (pair (pair tested59166 (pair tested59167 tested59169)) (pair (pair tested59170 tested59171) (pair tested59172 tested59173)))) (pair (pair (pair tested59175 (pair tested59176 tested59177)) (pair tested59179 (pair tested59180 tested59181))) (pair (pair tested59182 (pair tested59184 tested59185)) (pair (pair tested59186 tested59188) (pair tested59189 tested59191)))))) (pair (pair (pair (pair (pair tested59192 (pair tested59193 tested59194)) (pair tested59195 (pair tested59196 tested59197))) (pair (pair tested59199 (pair tested59200 tested59201)) (pair (pair tested59202 tested59204) (pair tested59206 tested59207)))) (pair (pair (pair tested59208 (pair tested59209 tested59210)) (pair tested59212 (pair tested59213 tested59214))) (pair (pair tested59215 (pair tested59216 tested59217)) (pair (pair tested59218 tested59219) (pair tested59220 tested59221))))) (pair (pair (pair (pair tested59222 (pair tested59224 tested59225)) (pair tested59226 (pair tested59227 tested59229))) (pair (pair tested59230 (pair tested59231 tested59233)) (pair (pair tested59234 tested59236) (pair tested59237 tested59239)))) (pair (pair (pair tested59240 (pair tested59241 tested59242)) (pair tested59243 (pair tested59244 tested59245))) (pair (pair tested59247 (pair tested59248 tested59249)) (pair (pair tested59250 tested59251) (pair tested59252 tested59254))))))))

end A366724.Junco
#print axioms A366724.Junco.page58997

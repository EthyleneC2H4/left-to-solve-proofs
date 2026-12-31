import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at9061 : job kept 9061 = true := by decide +kernel
theorem tested9061 : Done 9061 9062 := one at9061
theorem at9062 : batch kept 9062 2 = true := by decide +kernel
theorem tested9062 : Done 9062 9064 := lane at9062
theorem at9064p0 : part 9064 0 = true := by decide +kernel
theorem at9064p1 : part 9064 1 = true := by decide +kernel
theorem at9064p2 : part 9064 2 = true := by decide +kernel
theorem at9064p3 : part 9064 3 = true := by decide +kernel
theorem tested9064 : Done 9064 9065 := one (join at9064p0 at9064p1 at9064p2 at9064p3)
theorem at9065 : job kept 9065 = true := by decide +kernel
theorem tested9065 : Done 9065 9066 := one at9065
theorem at9066 : job kept 9066 = true := by decide +kernel
theorem tested9066 : Done 9066 9067 := one at9066
theorem at9067 : job kept 9067 = true := by decide +kernel
theorem tested9067 : Done 9067 9068 := one at9067
theorem at9068 : job kept 9068 = true := by decide +kernel
theorem tested9068 : Done 9068 9069 := one at9068
theorem at9069 : job kept 9069 = true := by decide +kernel
theorem tested9069 : Done 9069 9070 := one at9069
theorem at9070 : job kept 9070 = true := by decide +kernel
theorem tested9070 : Done 9070 9071 := one at9070
theorem at9071 : job kept 9071 = true := by decide +kernel
theorem tested9071 : Done 9071 9072 := one at9071
theorem at9072 : job kept 9072 = true := by decide +kernel
theorem tested9072 : Done 9072 9073 := one at9072
theorem at9073p0 : part 9073 0 = true := by decide +kernel
theorem at9073p1 : part 9073 1 = true := by decide +kernel
theorem at9073p2 : part 9073 2 = true := by decide +kernel
theorem at9073p3 : part 9073 3 = true := by decide +kernel
theorem tested9073 : Done 9073 9074 := one (join at9073p0 at9073p1 at9073p2 at9073p3)
theorem at9074 : job kept 9074 = true := by decide +kernel
theorem tested9074 : Done 9074 9075 := one at9074
theorem at9075 : job kept 9075 = true := by decide +kernel
theorem tested9075 : Done 9075 9076 := one at9075
theorem at9076p0 : part 9076 0 = true := by decide +kernel
theorem at9076p1 : part 9076 1 = true := by decide +kernel
theorem at9076p2 : part 9076 2 = true := by decide +kernel
theorem at9076p3 : part 9076 3 = true := by decide +kernel
theorem tested9076 : Done 9076 9077 := one (join at9076p0 at9076p1 at9076p2 at9076p3)
theorem at9077 : job kept 9077 = true := by decide +kernel
theorem tested9077 : Done 9077 9078 := one at9077
theorem at9078 : job kept 9078 = true := by decide +kernel
theorem tested9078 : Done 9078 9079 := one at9078
theorem at9079 : job kept 9079 = true := by decide +kernel
theorem tested9079 : Done 9079 9080 := one at9079
theorem at9080 : job kept 9080 = true := by decide +kernel
theorem tested9080 : Done 9080 9081 := one at9080
theorem at9081p0 : part 9081 0 = true := by decide +kernel
theorem at9081p1 : part 9081 1 = true := by decide +kernel
theorem at9081p2 : part 9081 2 = true := by decide +kernel
theorem at9081p3 : part 9081 3 = true := by decide +kernel
theorem tested9081 : Done 9081 9082 := one (join at9081p0 at9081p1 at9081p2 at9081p3)
theorem at9082 : job kept 9082 = true := by decide +kernel
theorem tested9082 : Done 9082 9083 := one at9082
theorem at9083 : job kept 9083 = true := by decide +kernel
theorem tested9083 : Done 9083 9084 := one at9083
theorem at9084 : job kept 9084 = true := by decide +kernel
theorem tested9084 : Done 9084 9085 := one at9084
theorem at9085 : job kept 9085 = true := by decide +kernel
theorem tested9085 : Done 9085 9086 := one at9085
theorem at9086 : job kept 9086 = true := by decide +kernel
theorem tested9086 : Done 9086 9087 := one at9086
theorem at9087 : job kept 9087 = true := by decide +kernel
theorem tested9087 : Done 9087 9088 := one at9087
theorem at9088p0 : part 9088 0 = true := by decide +kernel
theorem at9088p1 : part 9088 1 = true := by decide +kernel
theorem at9088p2 : part 9088 2 = true := by decide +kernel
theorem at9088p3 : part 9088 3 = true := by decide +kernel
theorem tested9088 : Done 9088 9089 := one (join at9088p0 at9088p1 at9088p2 at9088p3)
theorem at9089 : job kept 9089 = true := by decide +kernel
theorem tested9089 : Done 9089 9090 := one at9089
theorem at9090 : job kept 9090 = true := by decide +kernel
theorem tested9090 : Done 9090 9091 := one at9090
theorem at9091 : job kept 9091 = true := by decide +kernel
theorem tested9091 : Done 9091 9092 := one at9091
theorem at9092 : batch kept 9092 2 = true := by decide +kernel
theorem tested9092 : Done 9092 9094 := lane at9092
theorem at9094p0 : part 9094 0 = true := by decide +kernel
theorem at9094p1 : part 9094 1 = true := by decide +kernel
theorem at9094p2 : part 9094 2 = true := by decide +kernel
theorem at9094p3 : part 9094 3 = true := by decide +kernel
theorem tested9094 : Done 9094 9095 := one (join at9094p0 at9094p1 at9094p2 at9094p3)
theorem at9095 : job kept 9095 = true := by decide +kernel
theorem tested9095 : Done 9095 9096 := one at9095
theorem at9096p0 : part 9096 0 = true := by decide +kernel
theorem at9096p1 : part 9096 1 = true := by decide +kernel
theorem at9096p2 : part 9096 2 = true := by decide +kernel
theorem at9096p3 : part 9096 3 = true := by decide +kernel
theorem tested9096 : Done 9096 9097 := one (join at9096p0 at9096p1 at9096p2 at9096p3)
theorem at9097p0 : part 9097 0 = true := by decide +kernel
theorem at9097p1 : part 9097 1 = true := by decide +kernel
theorem at9097p2 : part 9097 2 = true := by decide +kernel
theorem at9097p3 : part 9097 3 = true := by decide +kernel
theorem tested9097 : Done 9097 9098 := one (join at9097p0 at9097p1 at9097p2 at9097p3)
theorem at9098 : job kept 9098 = true := by decide +kernel
theorem tested9098 : Done 9098 9099 := one at9098
theorem at9099 : job kept 9099 = true := by decide +kernel
theorem tested9099 : Done 9099 9100 := one at9099
theorem at9100p0 : part 9100 0 = true := by decide +kernel
theorem at9100p1 : part 9100 1 = true := by decide +kernel
theorem at9100p2 : part 9100 2 = true := by decide +kernel
theorem at9100p3 : part 9100 3 = true := by decide +kernel
theorem tested9100 : Done 9100 9101 := one (join at9100p0 at9100p1 at9100p2 at9100p3)
theorem at9101 : job kept 9101 = true := by decide +kernel
theorem tested9101 : Done 9101 9102 := one at9101
theorem at9102 : job kept 9102 = true := by decide +kernel
theorem tested9102 : Done 9102 9103 := one at9102
theorem at9103 : job kept 9103 = true := by decide +kernel
theorem tested9103 : Done 9103 9104 := one at9103
theorem at9104 : job kept 9104 = true := by decide +kernel
theorem tested9104 : Done 9104 9105 := one at9104
theorem at9105p0 : part 9105 0 = true := by decide +kernel
theorem at9105p1 : part 9105 1 = true := by decide +kernel
theorem at9105p2 : part 9105 2 = true := by decide +kernel
theorem at9105p3 : part 9105 3 = true := by decide +kernel
theorem tested9105 : Done 9105 9106 := one (join at9105p0 at9105p1 at9105p2 at9105p3)
theorem at9106p0 : part 9106 0 = true := by decide +kernel
theorem at9106p1 : part 9106 1 = true := by decide +kernel
theorem at9106p2 : part 9106 2 = true := by decide +kernel
theorem at9106p3 : part 9106 3 = true := by decide +kernel
theorem tested9106 : Done 9106 9107 := one (join at9106p0 at9106p1 at9106p2 at9106p3)
theorem at9107 : job kept 9107 = true := by decide +kernel
theorem tested9107 : Done 9107 9108 := one at9107
theorem at9108 : job kept 9108 = true := by decide +kernel
theorem tested9108 : Done 9108 9109 := one at9108
theorem at9109 : job kept 9109 = true := by decide +kernel
theorem tested9109 : Done 9109 9110 := one at9109
theorem at9110 : batch kept 9110 2 = true := by decide +kernel
theorem tested9110 : Done 9110 9112 := lane at9110
theorem at9112 : job kept 9112 = true := by decide +kernel
theorem tested9112 : Done 9112 9113 := one at9112
theorem at9113 : job kept 9113 = true := by decide +kernel
theorem tested9113 : Done 9113 9114 := one at9113
theorem at9114 : job kept 9114 = true := by decide +kernel
theorem tested9114 : Done 9114 9115 := one at9114
theorem at9115 : job kept 9115 = true := by decide +kernel
theorem tested9115 : Done 9115 9116 := one at9115
theorem at9116 : job kept 9116 = true := by decide +kernel
theorem tested9116 : Done 9116 9117 := one at9116
theorem at9117 : job kept 9117 = true := by decide +kernel
theorem tested9117 : Done 9117 9118 := one at9117
theorem at9118 : job kept 9118 = true := by decide +kernel
theorem tested9118 : Done 9118 9119 := one at9118
theorem at9119 : job kept 9119 = true := by decide +kernel
theorem tested9119 : Done 9119 9120 := one at9119
theorem at9120p0 : part 9120 0 = true := by decide +kernel
theorem at9120p1 : part 9120 1 = true := by decide +kernel
theorem at9120p2 : part 9120 2 = true := by decide +kernel
theorem at9120p3 : part 9120 3 = true := by decide +kernel
theorem tested9120 : Done 9120 9121 := one (join at9120p0 at9120p1 at9120p2 at9120p3)
theorem at9121p0 : part 9121 0 = true := by decide +kernel
theorem at9121p1 : part 9121 1 = true := by decide +kernel
theorem at9121p2 : part 9121 2 = true := by decide +kernel
theorem at9121p3 : part 9121 3 = true := by decide +kernel
theorem tested9121 : Done 9121 9122 := one (join at9121p0 at9121p1 at9121p2 at9121p3)
theorem at9122 : batch kept 9122 2 = true := by decide +kernel
theorem tested9122 : Done 9122 9124 := lane at9122
theorem at9124p0 : part 9124 0 = true := by decide +kernel
theorem at9124p1 : part 9124 1 = true := by decide +kernel
theorem at9124p2 : part 9124 2 = true := by decide +kernel
theorem at9124p3 : part 9124 3 = true := by decide +kernel
theorem tested9124 : Done 9124 9125 := one (join at9124p0 at9124p1 at9124p2 at9124p3)
theorem at9125 : job kept 9125 = true := by decide +kernel
theorem tested9125 : Done 9125 9126 := one at9125
theorem at9126 : job kept 9126 = true := by decide +kernel
theorem tested9126 : Done 9126 9127 := one at9126
theorem at9127 : job kept 9127 = true := by decide +kernel
theorem tested9127 : Done 9127 9128 := one at9127
theorem at9128 : job kept 9128 = true := by decide +kernel
theorem tested9128 : Done 9128 9129 := one at9128
theorem at9129p0 : part 9129 0 = true := by decide +kernel
theorem at9129p1 : part 9129 1 = true := by decide +kernel
theorem at9129p2 : part 9129 2 = true := by decide +kernel
theorem at9129p3 : part 9129 3 = true := by decide +kernel
theorem tested9129 : Done 9129 9130 := one (join at9129p0 at9129p1 at9129p2 at9129p3)
theorem at9130p0 : part 9130 0 = true := by decide +kernel
theorem at9130p1 : part 9130 1 = true := by decide +kernel
theorem at9130p2 : part 9130 2 = true := by decide +kernel
theorem at9130p3 : part 9130 3 = true := by decide +kernel
theorem tested9130 : Done 9130 9131 := one (join at9130p0 at9130p1 at9130p2 at9130p3)
theorem at9131 : job kept 9131 = true := by decide +kernel
theorem tested9131 : Done 9131 9132 := one at9131
theorem at9132 : job kept 9132 = true := by decide +kernel
theorem tested9132 : Done 9132 9133 := one at9132
theorem at9133 : job kept 9133 = true := by decide +kernel
theorem tested9133 : Done 9133 9134 := one at9133
theorem at9134 : job kept 9134 = true := by decide +kernel
theorem tested9134 : Done 9134 9135 := one at9134
theorem at9135 : job kept 9135 = true := by decide +kernel
theorem tested9135 : Done 9135 9136 := one at9135
theorem at9136p0 : part 9136 0 = true := by decide +kernel
theorem at9136p1 : part 9136 1 = true := by decide +kernel
theorem at9136p2 : part 9136 2 = true := by decide +kernel
theorem at9136p3 : part 9136 3 = true := by decide +kernel
theorem tested9136 : Done 9136 9137 := one (join at9136p0 at9136p1 at9136p2 at9136p3)
theorem at9137 : job kept 9137 = true := by decide +kernel
theorem tested9137 : Done 9137 9138 := one at9137
theorem at9138 : job kept 9138 = true := by decide +kernel
theorem tested9138 : Done 9138 9139 := one at9138
theorem at9139 : job kept 9139 = true := by decide +kernel
theorem tested9139 : Done 9139 9140 := one at9139
theorem at9140 : job kept 9140 = true := by decide +kernel
theorem tested9140 : Done 9140 9141 := one at9140
theorem at9141 : job kept 9141 = true := by decide +kernel
theorem tested9141 : Done 9141 9142 := one at9141
theorem at9142 : job kept 9142 = true := by decide +kernel
theorem tested9142 : Done 9142 9143 := one at9142
theorem at9143 : job kept 9143 = true := by decide +kernel
theorem tested9143 : Done 9143 9144 := one at9143
theorem at9144p0 : part 9144 0 = true := by decide +kernel
theorem at9144p1 : part 9144 1 = true := by decide +kernel
theorem at9144p2 : part 9144 2 = true := by decide +kernel
theorem at9144p3 : part 9144 3 = true := by decide +kernel
theorem tested9144 : Done 9144 9145 := one (join at9144p0 at9144p1 at9144p2 at9144p3)
theorem at9145p0 : part 9145 0 = true := by decide +kernel
theorem at9145p1 : part 9145 1 = true := by decide +kernel
theorem at9145p2 : part 9145 2 = true := by decide +kernel
theorem at9145p3 : part 9145 3 = true := by decide +kernel
theorem tested9145 : Done 9145 9146 := one (join at9145p0 at9145p1 at9145p2 at9145p3)
theorem at9146 : batch kept 9146 2 = true := by decide +kernel
theorem tested9146 : Done 9146 9148 := lane at9146
theorem at9148p0 : part 9148 0 = true := by decide +kernel
theorem at9148p1 : part 9148 1 = true := by decide +kernel
theorem at9148p2 : part 9148 2 = true := by decide +kernel
theorem at9148p3 : part 9148 3 = true := by decide +kernel
theorem tested9148 : Done 9148 9149 := one (join at9148p0 at9148p1 at9148p2 at9148p3)
theorem at9149 : job kept 9149 = true := by decide +kernel
theorem tested9149 : Done 9149 9150 := one at9149
theorem at9150 : job kept 9150 = true := by decide +kernel
theorem tested9150 : Done 9150 9151 := one at9150
theorem at9151 : job kept 9151 = true := by decide +kernel
theorem tested9151 : Done 9151 9152 := one at9151
theorem at9152 : job kept 9152 = true := by decide +kernel
theorem tested9152 : Done 9152 9153 := one at9152
theorem at9153 : job kept 9153 = true := by decide +kernel
theorem tested9153 : Done 9153 9154 := one at9153
theorem at9154p0 : part 9154 0 = true := by decide +kernel
theorem at9154p1 : part 9154 1 = true := by decide +kernel
theorem at9154p2 : part 9154 2 = true := by decide +kernel
theorem at9154p3 : part 9154 3 = true := by decide +kernel
theorem tested9154 : Done 9154 9155 := one (join at9154p0 at9154p1 at9154p2 at9154p3)
theorem at9155 : job kept 9155 = true := by decide +kernel
theorem tested9155 : Done 9155 9156 := one at9155
theorem at9156 : job kept 9156 = true := by decide +kernel
theorem tested9156 : Done 9156 9157 := one at9156
theorem at9157 : job kept 9157 = true := by decide +kernel
theorem tested9157 : Done 9157 9158 := one at9157
theorem at9158 : job kept 9158 = true := by decide +kernel
theorem tested9158 : Done 9158 9159 := one at9158
theorem at9159 : job kept 9159 = true := by decide +kernel
theorem tested9159 : Done 9159 9160 := one at9159
theorem at9160p0 : part 9160 0 = true := by decide +kernel
theorem at9160p1 : part 9160 1 = true := by decide +kernel
theorem at9160p2 : part 9160 2 = true := by decide +kernel
theorem at9160p3 : part 9160 3 = true := by decide +kernel
theorem tested9160 : Done 9160 9161 := one (join at9160p0 at9160p1 at9160p2 at9160p3)
theorem at9161 : job kept 9161 = true := by decide +kernel
theorem tested9161 : Done 9161 9162 := one at9161
theorem at9162 : job kept 9162 = true := by decide +kernel
theorem tested9162 : Done 9162 9163 := one at9162
theorem at9163 : job kept 9163 = true := by decide +kernel
theorem tested9163 : Done 9163 9164 := one at9163
theorem at9164 : job kept 9164 = true := by decide +kernel
theorem tested9164 : Done 9164 9165 := one at9164
theorem at9165 : job kept 9165 = true := by decide +kernel
theorem tested9165 : Done 9165 9166 := one at9165
theorem at9166p0 : part 9166 0 = true := by decide +kernel
theorem at9166p1 : part 9166 1 = true := by decide +kernel
theorem at9166p2 : part 9166 2 = true := by decide +kernel
theorem at9166p3 : part 9166 3 = true := by decide +kernel
theorem tested9166 : Done 9166 9167 := one (join at9166p0 at9166p1 at9166p2 at9166p3)
theorem at9167 : job kept 9167 = true := by decide +kernel
theorem tested9167 : Done 9167 9168 := one at9167
theorem at9168 : job kept 9168 = true := by decide +kernel
theorem tested9168 : Done 9168 9169 := one at9168
theorem at9169p0 : part 9169 0 = true := by decide +kernel
theorem at9169p1 : part 9169 1 = true := by decide +kernel
theorem at9169p2 : part 9169 2 = true := by decide +kernel
theorem at9169p3 : part 9169 3 = true := by decide +kernel
theorem tested9169 : Done 9169 9170 := one (join at9169p0 at9169p1 at9169p2 at9169p3)
theorem at9170 : job kept 9170 = true := by decide +kernel
theorem tested9170 : Done 9170 9171 := one at9170
theorem at9171 : job kept 9171 = true := by decide +kernel
theorem tested9171 : Done 9171 9172 := one at9171
theorem at9172p0 : part 9172 0 = true := by decide +kernel
theorem at9172p1 : part 9172 1 = true := by decide +kernel
theorem at9172p2 : part 9172 2 = true := by decide +kernel
theorem at9172p3 : part 9172 3 = true := by decide +kernel
theorem tested9172 : Done 9172 9173 := one (join at9172p0 at9172p1 at9172p2 at9172p3)
theorem at9173 : job kept 9173 = true := by decide +kernel
theorem tested9173 : Done 9173 9174 := one at9173
theorem at9174 : job kept 9174 = true := by decide +kernel
theorem tested9174 : Done 9174 9175 := one at9174
theorem at9175 : job kept 9175 = true := by decide +kernel
theorem tested9175 : Done 9175 9176 := one at9175
theorem at9176 : job kept 9176 = true := by decide +kernel
theorem tested9176 : Done 9176 9177 := one at9176
theorem at9177 : job kept 9177 = true := by decide +kernel
theorem tested9177 : Done 9177 9178 := one at9177
theorem at9178 : job kept 9178 = true := by decide +kernel
theorem tested9178 : Done 9178 9179 := one at9178
theorem at9179 : job kept 9179 = true := by decide +kernel
theorem tested9179 : Done 9179 9180 := one at9179
theorem at9180 : job kept 9180 = true := by decide +kernel
theorem tested9180 : Done 9180 9181 := one at9180
theorem at9181 : job kept 9181 = true := by decide +kernel
theorem tested9181 : Done 9181 9182 := one at9181
theorem at9182 : batch kept 9182 2 = true := by decide +kernel
theorem tested9182 : Done 9182 9184 := lane at9182
theorem at9184p0 : part 9184 0 = true := by decide +kernel
theorem at9184p1 : part 9184 1 = true := by decide +kernel
theorem at9184p2 : part 9184 2 = true := by decide +kernel
theorem at9184p3 : part 9184 3 = true := by decide +kernel
theorem tested9184 : Done 9184 9185 := one (join at9184p0 at9184p1 at9184p2 at9184p3)
theorem at9185 : job kept 9185 = true := by decide +kernel
theorem tested9185 : Done 9185 9186 := one at9185
theorem at9186p0 : part 9186 0 = true := by decide +kernel
theorem at9186p1 : part 9186 1 = true := by decide +kernel
theorem at9186p2 : part 9186 2 = true := by decide +kernel
theorem at9186p3 : part 9186 3 = true := by decide +kernel
theorem tested9186 : Done 9186 9187 := one (join at9186p0 at9186p1 at9186p2 at9186p3)
theorem at9187 : batch kept 9187 2 = true := by decide +kernel
theorem tested9187 : Done 9187 9189 := lane at9187
theorem at9189 : job kept 9189 = true := by decide +kernel
theorem tested9189 : Done 9189 9190 := one at9189
theorem at9190p0 : part 9190 0 = true := by decide +kernel
theorem at9190p1 : part 9190 1 = true := by decide +kernel
theorem at9190p2 : part 9190 2 = true := by decide +kernel
theorem at9190p3 : part 9190 3 = true := by decide +kernel
theorem tested9190 : Done 9190 9191 := one (join at9190p0 at9190p1 at9190p2 at9190p3)
theorem at9191 : job kept 9191 = true := by decide +kernel
theorem tested9191 : Done 9191 9192 := one at9191
theorem at9192 : job kept 9192 = true := by decide +kernel
theorem tested9192 : Done 9192 9193 := one at9192
theorem at9193p0 : part 9193 0 = true := by decide +kernel
theorem at9193p1 : part 9193 1 = true := by decide +kernel
theorem at9193p2 : part 9193 2 = true := by decide +kernel
theorem at9193p3 : part 9193 3 = true := by decide +kernel
theorem tested9193 : Done 9193 9194 := one (join at9193p0 at9193p1 at9193p2 at9193p3)
theorem at9194 : batch kept 9194 2 = true := by decide +kernel
theorem tested9194 : Done 9194 9196 := lane at9194
theorem at9196p0 : part 9196 0 = true := by decide +kernel
theorem at9196p1 : part 9196 1 = true := by decide +kernel
theorem at9196p2 : part 9196 2 = true := by decide +kernel
theorem at9196p3 : part 9196 3 = true := by decide +kernel
theorem tested9196 : Done 9196 9197 := one (join at9196p0 at9196p1 at9196p2 at9196p3)
theorem at9197 : batch kept 9197 2 = true := by decide +kernel
theorem tested9197 : Done 9197 9199 := lane at9197
theorem at9199 : job kept 9199 = true := by decide +kernel
theorem tested9199 : Done 9199 9200 := one at9199
theorem at9200 : job kept 9200 = true := by decide +kernel
theorem tested9200 : Done 9200 9201 := one at9200
theorem at9201p0 : part 9201 0 = true := by decide +kernel
theorem at9201p1 : part 9201 1 = true := by decide +kernel
theorem at9201p2 : part 9201 2 = true := by decide +kernel
theorem at9201p3 : part 9201 3 = true := by decide +kernel
theorem tested9201 : Done 9201 9202 := one (join at9201p0 at9201p1 at9201p2 at9201p3)
theorem at9202 : job kept 9202 = true := by decide +kernel
theorem tested9202 : Done 9202 9203 := one at9202
theorem at9203 : job kept 9203 = true := by decide +kernel
theorem tested9203 : Done 9203 9204 := one at9203
theorem at9204p0 : part 9204 0 = true := by decide +kernel
theorem at9204p1 : part 9204 1 = true := by decide +kernel
theorem at9204p2 : part 9204 2 = true := by decide +kernel
theorem at9204p3 : part 9204 3 = true := by decide +kernel
theorem tested9204 : Done 9204 9205 := one (join at9204p0 at9204p1 at9204p2 at9204p3)
theorem at9205 : job kept 9205 = true := by decide +kernel
theorem tested9205 : Done 9205 9206 := one at9205
theorem at9206 : job kept 9206 = true := by decide +kernel
theorem tested9206 : Done 9206 9207 := one at9206
theorem at9207 : job kept 9207 = true := by decide +kernel
theorem tested9207 : Done 9207 9208 := one at9207
theorem at9208 : job kept 9208 = true := by decide +kernel
theorem tested9208 : Done 9208 9209 := one at9208
theorem at9209 : job kept 9209 = true := by decide +kernel
theorem tested9209 : Done 9209 9210 := one at9209
theorem at9210 : job kept 9210 = true := by decide +kernel
theorem tested9210 : Done 9210 9211 := one at9210
theorem at9211 : job kept 9211 = true := by decide +kernel
theorem tested9211 : Done 9211 9212 := one at9211
theorem at9212 : batch kept 9212 2 = true := by decide +kernel
theorem tested9212 : Done 9212 9214 := lane at9212
theorem at9214p0 : part 9214 0 = true := by decide +kernel
theorem at9214p1 : part 9214 1 = true := by decide +kernel
theorem at9214p2 : part 9214 2 = true := by decide +kernel
theorem at9214p3 : part 9214 3 = true := by decide +kernel
theorem tested9214 : Done 9214 9215 := one (join at9214p0 at9214p1 at9214p2 at9214p3)
theorem at9215 : job kept 9215 = true := by decide +kernel
theorem tested9215 : Done 9215 9216 := one at9215
theorem at9216 : job kept 9216 = true := by decide +kernel
theorem tested9216 : Done 9216 9217 := one at9216
theorem at9217p0 : part 9217 0 = true := by decide +kernel
theorem at9217p1 : part 9217 1 = true := by decide +kernel
theorem at9217p2 : part 9217 2 = true := by decide +kernel
theorem at9217p3 : part 9217 3 = true := by decide +kernel
theorem tested9217 : Done 9217 9218 := one (join at9217p0 at9217p1 at9217p2 at9217p3)
theorem at9218 : batch kept 9218 2 = true := by decide +kernel
theorem tested9218 : Done 9218 9220 := lane at9218
theorem at9220p0 : part 9220 0 = true := by decide +kernel
theorem at9220p1 : part 9220 1 = true := by decide +kernel
theorem at9220p2 : part 9220 2 = true := by decide +kernel
theorem at9220p3 : part 9220 3 = true := by decide +kernel
theorem tested9220 : Done 9220 9221 := one (join at9220p0 at9220p1 at9220p2 at9220p3)
theorem at9221 : job kept 9221 = true := by decide +kernel
theorem tested9221 : Done 9221 9222 := one at9221
theorem at9222 : job kept 9222 = true := by decide +kernel
theorem tested9222 : Done 9222 9223 := one at9222
theorem at9223 : job kept 9223 = true := by decide +kernel
theorem tested9223 : Done 9223 9224 := one at9223
theorem at9224 : job kept 9224 = true := by decide +kernel
theorem tested9224 : Done 9224 9225 := one at9224
theorem at9225p0 : part 9225 0 = true := by decide +kernel
theorem at9225p1 : part 9225 1 = true := by decide +kernel
theorem at9225p2 : part 9225 2 = true := by decide +kernel
theorem at9225p3 : part 9225 3 = true := by decide +kernel
theorem tested9225 : Done 9225 9226 := one (join at9225p0 at9225p1 at9225p2 at9225p3)
theorem at9226p0 : part 9226 0 = true := by decide +kernel
theorem at9226p1 : part 9226 1 = true := by decide +kernel
theorem at9226p2 : part 9226 2 = true := by decide +kernel
theorem at9226p3 : part 9226 3 = true := by decide +kernel
theorem tested9226 : Done 9226 9227 := one (join at9226p0 at9226p1 at9226p2 at9226p3)
theorem at9227 : job kept 9227 = true := by decide +kernel
theorem tested9227 : Done 9227 9228 := one at9227
theorem at9228 : job kept 9228 = true := by decide +kernel
theorem tested9228 : Done 9228 9229 := one at9228
theorem at9229 : job kept 9229 = true := by decide +kernel
theorem tested9229 : Done 9229 9230 := one at9229
theorem at9230 : job kept 9230 = true := by decide +kernel
theorem tested9230 : Done 9230 9231 := one at9230
theorem at9231 : job kept 9231 = true := by decide +kernel
theorem tested9231 : Done 9231 9232 := one at9231
theorem at9232p0 : part 9232 0 = true := by decide +kernel
theorem at9232p1 : part 9232 1 = true := by decide +kernel
theorem at9232p2 : part 9232 2 = true := by decide +kernel
theorem at9232p3 : part 9232 3 = true := by decide +kernel
theorem tested9232 : Done 9232 9233 := one (join at9232p0 at9232p1 at9232p2 at9232p3)
theorem at9233 : job kept 9233 = true := by decide +kernel
theorem tested9233 : Done 9233 9234 := one at9233
theorem at9234 : job kept 9234 = true := by decide +kernel
theorem tested9234 : Done 9234 9235 := one at9234
theorem at9235 : job kept 9235 = true := by decide +kernel
theorem tested9235 : Done 9235 9236 := one at9235
theorem at9236 : batch kept 9236 2 = true := by decide +kernel
theorem tested9236 : Done 9236 9238 := lane at9236
theorem at9238 : job kept 9238 = true := by decide +kernel
theorem tested9238 : Done 9238 9239 := one at9238

theorem page9061 : Done 9061 9239 :=
  (pair (pair (pair (pair (pair (pair (pair tested9061 tested9062) (pair tested9064 (pair tested9065 tested9066))) (pair (pair tested9067 tested9068) (pair tested9069 (pair tested9070 tested9071)))) (pair (pair (pair tested9072 tested9073) (pair tested9074 (pair tested9075 tested9076))) (pair (pair tested9077 tested9078) (pair tested9079 (pair tested9080 tested9081))))) (pair (pair (pair (pair tested9082 tested9083) (pair tested9084 (pair tested9085 tested9086))) (pair (pair tested9087 tested9088) (pair tested9089 (pair tested9090 tested9091)))) (pair (pair (pair tested9092 tested9094) (pair tested9095 (pair tested9096 tested9097))) (pair (pair tested9098 (pair tested9099 tested9100)) (pair tested9101 (pair tested9102 tested9103)))))) (pair (pair (pair (pair (pair tested9104 tested9105) (pair tested9106 (pair tested9107 tested9108))) (pair (pair tested9109 tested9110) (pair tested9112 (pair tested9113 tested9114)))) (pair (pair (pair tested9115 tested9116) (pair tested9117 (pair tested9118 tested9119))) (pair (pair tested9120 (pair tested9121 tested9122)) (pair tested9124 (pair tested9125 tested9126))))) (pair (pair (pair (pair tested9127 tested9128) (pair tested9129 (pair tested9130 tested9131))) (pair (pair tested9132 tested9133) (pair tested9134 (pair tested9135 tested9136)))) (pair (pair (pair tested9137 tested9138) (pair tested9139 (pair tested9140 tested9141))) (pair (pair tested9142 (pair tested9143 tested9144)) (pair tested9145 (pair tested9146 tested9148))))))) (pair (pair (pair (pair (pair (pair tested9149 tested9150) (pair tested9151 (pair tested9152 tested9153))) (pair (pair tested9154 tested9155) (pair tested9156 (pair tested9157 tested9158)))) (pair (pair (pair tested9159 tested9160) (pair tested9161 (pair tested9162 tested9163))) (pair (pair tested9164 tested9165) (pair tested9166 (pair tested9167 tested9168))))) (pair (pair (pair (pair tested9169 tested9170) (pair tested9171 (pair tested9172 tested9173))) (pair (pair tested9174 tested9175) (pair tested9176 (pair tested9177 tested9178)))) (pair (pair (pair tested9179 tested9180) (pair tested9181 (pair tested9182 tested9184))) (pair (pair tested9185 (pair tested9186 tested9187)) (pair tested9189 (pair tested9190 tested9191)))))) (pair (pair (pair (pair (pair tested9192 tested9193) (pair tested9194 (pair tested9196 tested9197))) (pair (pair tested9199 tested9200) (pair tested9201 (pair tested9202 tested9203)))) (pair (pair (pair tested9204 tested9205) (pair tested9206 (pair tested9207 tested9208))) (pair (pair tested9209 (pair tested9210 tested9211)) (pair tested9212 (pair tested9214 tested9215))))) (pair (pair (pair (pair tested9216 tested9217) (pair tested9218 (pair tested9220 tested9221))) (pair (pair tested9222 tested9223) (pair tested9224 (pair tested9225 tested9226)))) (pair (pair (pair tested9227 tested9228) (pair tested9229 (pair tested9230 tested9231))) (pair (pair tested9232 (pair tested9233 tested9234)) (pair tested9235 (pair tested9236 tested9238))))))))

end A366724.Junco
#print axioms A366724.Junco.page9061

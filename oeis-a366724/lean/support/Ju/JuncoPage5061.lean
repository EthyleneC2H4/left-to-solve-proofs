import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at5061 : job kept 5061 = true := by decide +kernel
theorem tested5061 : Done 5061 5062 := one at5061
theorem at5062 : job kept 5062 = true := by decide +kernel
theorem tested5062 : Done 5062 5063 := one at5062
theorem at5063 : job kept 5063 = true := by decide +kernel
theorem tested5063 : Done 5063 5064 := one at5063
theorem at5064 : job kept 5064 = true := by decide +kernel
theorem tested5064 : Done 5064 5065 := one at5064
theorem at5065p0 : part 5065 0 = true := by decide +kernel
theorem at5065p1 : part 5065 1 = true := by decide +kernel
theorem at5065p2 : part 5065 2 = true := by decide +kernel
theorem at5065p3 : part 5065 3 = true := by decide +kernel
theorem tested5065 : Done 5065 5066 := one (join at5065p0 at5065p1 at5065p2 at5065p3)
theorem at5066 : batch kept 5066 2 = true := by decide +kernel
theorem tested5066 : Done 5066 5068 := lane at5066
theorem at5068 : job kept 5068 = true := by decide +kernel
theorem tested5068 : Done 5068 5069 := one at5068
theorem at5069 : job kept 5069 = true := by decide +kernel
theorem tested5069 : Done 5069 5070 := one at5069
theorem at5070 : job kept 5070 = true := by decide +kernel
theorem tested5070 : Done 5070 5071 := one at5070
theorem at5071 : job kept 5071 = true := by decide +kernel
theorem tested5071 : Done 5071 5072 := one at5071
theorem at5072 : job kept 5072 = true := by decide +kernel
theorem tested5072 : Done 5072 5073 := one at5072
theorem at5073 : job kept 5073 = true := by decide +kernel
theorem tested5073 : Done 5073 5074 := one at5073
theorem at5074p0 : part 5074 0 = true := by decide +kernel
theorem at5074p1 : part 5074 1 = true := by decide +kernel
theorem at5074p2 : part 5074 2 = true := by decide +kernel
theorem at5074p3 : part 5074 3 = true := by decide +kernel
theorem tested5074 : Done 5074 5075 := one (join at5074p0 at5074p1 at5074p2 at5074p3)
theorem at5075 : job kept 5075 = true := by decide +kernel
theorem tested5075 : Done 5075 5076 := one at5075
theorem at5076p0 : part 5076 0 = true := by decide +kernel
theorem at5076p1 : part 5076 1 = true := by decide +kernel
theorem at5076p2 : part 5076 2 = true := by decide +kernel
theorem at5076p3 : part 5076 3 = true := by decide +kernel
theorem tested5076 : Done 5076 5077 := one (join at5076p0 at5076p1 at5076p2 at5076p3)
theorem at5077 : batch kept 5077 2 = true := by decide +kernel
theorem tested5077 : Done 5077 5079 := lane at5077
theorem at5079 : job kept 5079 = true := by decide +kernel
theorem tested5079 : Done 5079 5080 := one at5079
theorem at5080 : job kept 5080 = true := by decide +kernel
theorem tested5080 : Done 5080 5081 := one at5080
theorem at5081 : job kept 5081 = true := by decide +kernel
theorem tested5081 : Done 5081 5082 := one at5081
theorem at5082 : job kept 5082 = true := by decide +kernel
theorem tested5082 : Done 5082 5083 := one at5082
theorem at5083 : job kept 5083 = true := by decide +kernel
theorem tested5083 : Done 5083 5084 := one at5083
theorem at5084 : job kept 5084 = true := by decide +kernel
theorem tested5084 : Done 5084 5085 := one at5084
theorem at5085 : job kept 5085 = true := by decide +kernel
theorem tested5085 : Done 5085 5086 := one at5085
theorem at5086 : job kept 5086 = true := by decide +kernel
theorem tested5086 : Done 5086 5087 := one at5086
theorem at5087 : job kept 5087 = true := by decide +kernel
theorem tested5087 : Done 5087 5088 := one at5087
theorem at5088 : job kept 5088 = true := by decide +kernel
theorem tested5088 : Done 5088 5089 := one at5088
theorem at5089p0 : part 5089 0 = true := by decide +kernel
theorem at5089p1 : part 5089 1 = true := by decide +kernel
theorem at5089p2 : part 5089 2 = true := by decide +kernel
theorem at5089p3 : part 5089 3 = true := by decide +kernel
theorem tested5089 : Done 5089 5090 := one (join at5089p0 at5089p1 at5089p2 at5089p3)
theorem at5090 : job kept 5090 = true := by decide +kernel
theorem tested5090 : Done 5090 5091 := one at5090
theorem at5091 : job kept 5091 = true := by decide +kernel
theorem tested5091 : Done 5091 5092 := one at5091
theorem at5092 : job kept 5092 = true := by decide +kernel
theorem tested5092 : Done 5092 5093 := one at5092
theorem at5093 : batch kept 5093 2 = true := by decide +kernel
theorem tested5093 : Done 5093 5095 := lane at5093
theorem at5095 : job kept 5095 = true := by decide +kernel
theorem tested5095 : Done 5095 5096 := one at5095
theorem at5096 : job kept 5096 = true := by decide +kernel
theorem tested5096 : Done 5096 5097 := one at5096
theorem at5097 : job kept 5097 = true := by decide +kernel
theorem tested5097 : Done 5097 5098 := one at5097
theorem at5098 : job kept 5098 = true := by decide +kernel
theorem tested5098 : Done 5098 5099 := one at5098
theorem at5099 : job kept 5099 = true := by decide +kernel
theorem tested5099 : Done 5099 5100 := one at5099
theorem at5100 : job kept 5100 = true := by decide +kernel
theorem tested5100 : Done 5100 5101 := one at5100
theorem at5101 : job kept 5101 = true := by decide +kernel
theorem tested5101 : Done 5101 5102 := one at5101
theorem at5102 : batch kept 5102 2 = true := by decide +kernel
theorem tested5102 : Done 5102 5104 := lane at5102
theorem at5104p0 : part 5104 0 = true := by decide +kernel
theorem at5104p1 : part 5104 1 = true := by decide +kernel
theorem at5104p2 : part 5104 2 = true := by decide +kernel
theorem at5104p3 : part 5104 3 = true := by decide +kernel
theorem tested5104 : Done 5104 5105 := one (join at5104p0 at5104p1 at5104p2 at5104p3)
theorem at5105 : job kept 5105 = true := by decide +kernel
theorem tested5105 : Done 5105 5106 := one at5105
theorem at5106 : job kept 5106 = true := by decide +kernel
theorem tested5106 : Done 5106 5107 := one at5106
theorem at5107 : batch kept 5107 2 = true := by decide +kernel
theorem tested5107 : Done 5107 5109 := lane at5107
theorem at5109 : job kept 5109 = true := by decide +kernel
theorem tested5109 : Done 5109 5110 := one at5109
theorem at5110 : job kept 5110 = true := by decide +kernel
theorem tested5110 : Done 5110 5111 := one at5110
theorem at5111 : job kept 5111 = true := by decide +kernel
theorem tested5111 : Done 5111 5112 := one at5111
theorem at5112 : job kept 5112 = true := by decide +kernel
theorem tested5112 : Done 5112 5113 := one at5112
theorem at5113 : job kept 5113 = true := by decide +kernel
theorem tested5113 : Done 5113 5114 := one at5113
theorem at5114 : batch kept 5114 2 = true := by decide +kernel
theorem tested5114 : Done 5114 5116 := lane at5114
theorem at5116p0 : part 5116 0 = true := by decide +kernel
theorem at5116p1 : part 5116 1 = true := by decide +kernel
theorem at5116p2 : part 5116 2 = true := by decide +kernel
theorem at5116p3 : part 5116 3 = true := by decide +kernel
theorem tested5116 : Done 5116 5117 := one (join at5116p0 at5116p1 at5116p2 at5116p3)
theorem at5117 : job kept 5117 = true := by decide +kernel
theorem tested5117 : Done 5117 5118 := one at5117
theorem at5118 : job kept 5118 = true := by decide +kernel
theorem tested5118 : Done 5118 5119 := one at5118
theorem at5119 : job kept 5119 = true := by decide +kernel
theorem tested5119 : Done 5119 5120 := one at5119
theorem at5120 : job kept 5120 = true := by decide +kernel
theorem tested5120 : Done 5120 5121 := one at5120
theorem at5121 : job kept 5121 = true := by decide +kernel
theorem tested5121 : Done 5121 5122 := one at5121
theorem at5122 : job kept 5122 = true := by decide +kernel
theorem tested5122 : Done 5122 5123 := one at5122
theorem at5123 : job kept 5123 = true := by decide +kernel
theorem tested5123 : Done 5123 5124 := one at5123
theorem at5124 : job kept 5124 = true := by decide +kernel
theorem tested5124 : Done 5124 5125 := one at5124
theorem at5125 : job kept 5125 = true := by decide +kernel
theorem tested5125 : Done 5125 5126 := one at5125
theorem at5126 : batch kept 5126 2 = true := by decide +kernel
theorem tested5126 : Done 5126 5128 := lane at5126
theorem at5128 : job kept 5128 = true := by decide +kernel
theorem tested5128 : Done 5128 5129 := one at5128
theorem at5129 : job kept 5129 = true := by decide +kernel
theorem tested5129 : Done 5129 5130 := one at5129
theorem at5130 : job kept 5130 = true := by decide +kernel
theorem tested5130 : Done 5130 5131 := one at5130
theorem at5131 : job kept 5131 = true := by decide +kernel
theorem tested5131 : Done 5131 5132 := one at5131
theorem at5132 : batch kept 5132 2 = true := by decide +kernel
theorem tested5132 : Done 5132 5134 := lane at5132
theorem at5134 : job kept 5134 = true := by decide +kernel
theorem tested5134 : Done 5134 5135 := one at5134
theorem at5135 : job kept 5135 = true := by decide +kernel
theorem tested5135 : Done 5135 5136 := one at5135
theorem at5136 : job kept 5136 = true := by decide +kernel
theorem tested5136 : Done 5136 5137 := one at5136
theorem at5137p0 : part 5137 0 = true := by decide +kernel
theorem at5137p1 : part 5137 1 = true := by decide +kernel
theorem at5137p2 : part 5137 2 = true := by decide +kernel
theorem at5137p3 : part 5137 3 = true := by decide +kernel
theorem tested5137 : Done 5137 5138 := one (join at5137p0 at5137p1 at5137p2 at5137p3)
theorem at5138 : batch kept 5138 2 = true := by decide +kernel
theorem tested5138 : Done 5138 5140 := lane at5138
theorem at5140p0 : part 5140 0 = true := by decide +kernel
theorem at5140p1 : part 5140 1 = true := by decide +kernel
theorem at5140p2 : part 5140 2 = true := by decide +kernel
theorem at5140p3 : part 5140 3 = true := by decide +kernel
theorem tested5140 : Done 5140 5141 := one (join at5140p0 at5140p1 at5140p2 at5140p3)
theorem at5141 : batch kept 5141 2 = true := by decide +kernel
theorem tested5141 : Done 5141 5143 := lane at5141
theorem at5143 : job kept 5143 = true := by decide +kernel
theorem tested5143 : Done 5143 5144 := one at5143
theorem at5144 : job kept 5144 = true := by decide +kernel
theorem tested5144 : Done 5144 5145 := one at5144
theorem at5145 : job kept 5145 = true := by decide +kernel
theorem tested5145 : Done 5145 5146 := one at5145
theorem at5146p0 : part 5146 0 = true := by decide +kernel
theorem at5146p1 : part 5146 1 = true := by decide +kernel
theorem at5146p2 : part 5146 2 = true := by decide +kernel
theorem at5146p3 : part 5146 3 = true := by decide +kernel
theorem tested5146 : Done 5146 5147 := one (join at5146p0 at5146p1 at5146p2 at5146p3)
theorem at5147 : batch kept 5147 2 = true := by decide +kernel
theorem tested5147 : Done 5147 5149 := lane at5147
theorem at5149 : job kept 5149 = true := by decide +kernel
theorem tested5149 : Done 5149 5150 := one at5149
theorem at5150 : batch kept 5150 2 = true := by decide +kernel
theorem tested5150 : Done 5150 5152 := lane at5150
theorem at5152 : job kept 5152 = true := by decide +kernel
theorem tested5152 : Done 5152 5153 := one at5152
theorem at5153 : job kept 5153 = true := by decide +kernel
theorem tested5153 : Done 5153 5154 := one at5153
theorem at5154 : job kept 5154 = true := by decide +kernel
theorem tested5154 : Done 5154 5155 := one at5154
theorem at5155 : job kept 5155 = true := by decide +kernel
theorem tested5155 : Done 5155 5156 := one at5155
theorem at5156 : batch kept 5156 2 = true := by decide +kernel
theorem tested5156 : Done 5156 5158 := lane at5156
theorem at5158 : job kept 5158 = true := by decide +kernel
theorem tested5158 : Done 5158 5159 := one at5158
theorem at5159 : job kept 5159 = true := by decide +kernel
theorem tested5159 : Done 5159 5160 := one at5159
theorem at5160 : job kept 5160 = true := by decide +kernel
theorem tested5160 : Done 5160 5161 := one at5160
theorem at5161p0 : part 5161 0 = true := by decide +kernel
theorem at5161p1 : part 5161 1 = true := by decide +kernel
theorem at5161p2 : part 5161 2 = true := by decide +kernel
theorem at5161p3 : part 5161 3 = true := by decide +kernel
theorem tested5161 : Done 5161 5162 := one (join at5161p0 at5161p1 at5161p2 at5161p3)
theorem at5162 : batch kept 5162 2 = true := by decide +kernel
theorem tested5162 : Done 5162 5164 := lane at5162
theorem at5164p0 : part 5164 0 = true := by decide +kernel
theorem at5164p1 : part 5164 1 = true := by decide +kernel
theorem at5164p2 : part 5164 2 = true := by decide +kernel
theorem at5164p3 : part 5164 3 = true := by decide +kernel
theorem tested5164 : Done 5164 5165 := one (join at5164p0 at5164p1 at5164p2 at5164p3)
theorem at5165 : job kept 5165 = true := by decide +kernel
theorem tested5165 : Done 5165 5166 := one at5165
theorem at5166 : job kept 5166 = true := by decide +kernel
theorem tested5166 : Done 5166 5167 := one at5166
theorem at5167 : job kept 5167 = true := by decide +kernel
theorem tested5167 : Done 5167 5168 := one at5167
theorem at5168 : job kept 5168 = true := by decide +kernel
theorem tested5168 : Done 5168 5169 := one at5168
theorem at5169 : job kept 5169 = true := by decide +kernel
theorem tested5169 : Done 5169 5170 := one at5169
theorem at5170 : job kept 5170 = true := by decide +kernel
theorem tested5170 : Done 5170 5171 := one at5170
theorem at5171 : job kept 5171 = true := by decide +kernel
theorem tested5171 : Done 5171 5172 := one at5171
theorem at5172 : job kept 5172 = true := by decide +kernel
theorem tested5172 : Done 5172 5173 := one at5172
theorem at5173 : batch kept 5173 2 = true := by decide +kernel
theorem tested5173 : Done 5173 5175 := lane at5173
theorem at5175 : job kept 5175 = true := by decide +kernel
theorem tested5175 : Done 5175 5176 := one at5175
theorem at5176p0 : part 5176 0 = true := by decide +kernel
theorem at5176p1 : part 5176 1 = true := by decide +kernel
theorem at5176p2 : part 5176 2 = true := by decide +kernel
theorem at5176p3 : part 5176 3 = true := by decide +kernel
theorem tested5176 : Done 5176 5177 := one (join at5176p0 at5176p1 at5176p2 at5176p3)
theorem at5177 : batch kept 5177 2 = true := by decide +kernel
theorem tested5177 : Done 5177 5179 := lane at5177
theorem at5179 : job kept 5179 = true := by decide +kernel
theorem tested5179 : Done 5179 5180 := one at5179
theorem at5180 : job kept 5180 = true := by decide +kernel
theorem tested5180 : Done 5180 5181 := one at5180
theorem at5181 : job kept 5181 = true := by decide +kernel
theorem tested5181 : Done 5181 5182 := one at5181
theorem at5182 : job kept 5182 = true := by decide +kernel
theorem tested5182 : Done 5182 5183 := one at5182
theorem at5183 : job kept 5183 = true := by decide +kernel
theorem tested5183 : Done 5183 5184 := one at5183
theorem at5184 : job kept 5184 = true := by decide +kernel
theorem tested5184 : Done 5184 5185 := one at5184
theorem at5185p0 : part 5185 0 = true := by decide +kernel
theorem at5185p1 : part 5185 1 = true := by decide +kernel
theorem at5185p2 : part 5185 2 = true := by decide +kernel
theorem at5185p3 : part 5185 3 = true := by decide +kernel
theorem tested5185 : Done 5185 5186 := one (join at5185p0 at5185p1 at5185p2 at5185p3)
theorem at5186 : batch kept 5186 2 = true := by decide +kernel
theorem tested5186 : Done 5186 5188 := lane at5186
theorem at5188p0 : part 5188 0 = true := by decide +kernel
theorem at5188p1 : part 5188 1 = true := by decide +kernel
theorem at5188p2 : part 5188 2 = true := by decide +kernel
theorem at5188p3 : part 5188 3 = true := by decide +kernel
theorem tested5188 : Done 5188 5189 := one (join at5188p0 at5188p1 at5188p2 at5188p3)
theorem at5189 : job kept 5189 = true := by decide +kernel
theorem tested5189 : Done 5189 5190 := one at5189
theorem at5190 : job kept 5190 = true := by decide +kernel
theorem tested5190 : Done 5190 5191 := one at5190
theorem at5191 : job kept 5191 = true := by decide +kernel
theorem tested5191 : Done 5191 5192 := one at5191
theorem at5192 : job kept 5192 = true := by decide +kernel
theorem tested5192 : Done 5192 5193 := one at5192
theorem at5193 : job kept 5193 = true := by decide +kernel
theorem tested5193 : Done 5193 5194 := one at5193
theorem at5194 : job kept 5194 = true := by decide +kernel
theorem tested5194 : Done 5194 5195 := one at5194
theorem at5195 : job kept 5195 = true := by decide +kernel
theorem tested5195 : Done 5195 5196 := one at5195
theorem at5196p0 : part 5196 0 = true := by decide +kernel
theorem at5196p1 : part 5196 1 = true := by decide +kernel
theorem at5196p2 : part 5196 2 = true := by decide +kernel
theorem at5196p3 : part 5196 3 = true := by decide +kernel
theorem tested5196 : Done 5196 5197 := one (join at5196p0 at5196p1 at5196p2 at5196p3)
theorem at5197 : batch kept 5197 2 = true := by decide +kernel
theorem tested5197 : Done 5197 5199 := lane at5197
theorem at5199 : job kept 5199 = true := by decide +kernel
theorem tested5199 : Done 5199 5200 := one at5199
theorem at5200p0 : part 5200 0 = true := by decide +kernel
theorem at5200p1 : part 5200 1 = true := by decide +kernel
theorem at5200p2 : part 5200 2 = true := by decide +kernel
theorem at5200p3 : part 5200 3 = true := by decide +kernel
theorem tested5200 : Done 5200 5201 := one (join at5200p0 at5200p1 at5200p2 at5200p3)
theorem at5201 : job kept 5201 = true := by decide +kernel
theorem tested5201 : Done 5201 5202 := one at5201
theorem at5202 : job kept 5202 = true := by decide +kernel
theorem tested5202 : Done 5202 5203 := one at5202
theorem at5203 : job kept 5203 = true := by decide +kernel
theorem tested5203 : Done 5203 5204 := one at5203
theorem at5204 : batch kept 5204 2 = true := by decide +kernel
theorem tested5204 : Done 5204 5206 := lane at5204
theorem at5206 : job kept 5206 = true := by decide +kernel
theorem tested5206 : Done 5206 5207 := one at5206
theorem at5207 : job kept 5207 = true := by decide +kernel
theorem tested5207 : Done 5207 5208 := one at5207
theorem at5208 : job kept 5208 = true := by decide +kernel
theorem tested5208 : Done 5208 5209 := one at5208
theorem at5209p0 : part 5209 0 = true := by decide +kernel
theorem at5209p1 : part 5209 1 = true := by decide +kernel
theorem at5209p2 : part 5209 2 = true := by decide +kernel
theorem at5209p3 : part 5209 3 = true := by decide +kernel
theorem tested5209 : Done 5209 5210 := one (join at5209p0 at5209p1 at5209p2 at5209p3)
theorem at5210 : batch kept 5210 2 = true := by decide +kernel
theorem tested5210 : Done 5210 5212 := lane at5210
theorem at5212 : job kept 5212 = true := by decide +kernel
theorem tested5212 : Done 5212 5213 := one at5212
theorem at5213 : job kept 5213 = true := by decide +kernel
theorem tested5213 : Done 5213 5214 := one at5213
theorem at5214 : job kept 5214 = true := by decide +kernel
theorem tested5214 : Done 5214 5215 := one at5214
theorem at5215 : job kept 5215 = true := by decide +kernel
theorem tested5215 : Done 5215 5216 := one at5215
theorem at5216 : job kept 5216 = true := by decide +kernel
theorem tested5216 : Done 5216 5217 := one at5216
theorem at5217p0 : part 5217 0 = true := by decide +kernel
theorem at5217p1 : part 5217 1 = true := by decide +kernel
theorem at5217p2 : part 5217 2 = true := by decide +kernel
theorem at5217p3 : part 5217 3 = true := by decide +kernel
theorem tested5217 : Done 5217 5218 := one (join at5217p0 at5217p1 at5217p2 at5217p3)
theorem at5218 : job kept 5218 = true := by decide +kernel
theorem tested5218 : Done 5218 5219 := one at5218
theorem at5219 : job kept 5219 = true := by decide +kernel
theorem tested5219 : Done 5219 5220 := one at5219
theorem at5220 : job kept 5220 = true := by decide +kernel
theorem tested5220 : Done 5220 5221 := one at5220
theorem at5221 : job kept 5221 = true := by decide +kernel
theorem tested5221 : Done 5221 5222 := one at5221
theorem at5222 : batch kept 5222 2 = true := by decide +kernel
theorem tested5222 : Done 5222 5224 := lane at5222
theorem at5224p0 : part 5224 0 = true := by decide +kernel
theorem at5224p1 : part 5224 1 = true := by decide +kernel
theorem at5224p2 : part 5224 2 = true := by decide +kernel
theorem at5224p3 : part 5224 3 = true := by decide +kernel
theorem tested5224 : Done 5224 5225 := one (join at5224p0 at5224p1 at5224p2 at5224p3)
theorem at5225 : job kept 5225 = true := by decide +kernel
theorem tested5225 : Done 5225 5226 := one at5225
theorem at5226 : job kept 5226 = true := by decide +kernel
theorem tested5226 : Done 5226 5227 := one at5226
theorem at5227 : batch kept 5227 2 = true := by decide +kernel
theorem tested5227 : Done 5227 5229 := lane at5227
theorem at5229 : job kept 5229 = true := by decide +kernel
theorem tested5229 : Done 5229 5230 := one at5229
theorem at5230p0 : part 5230 0 = true := by decide +kernel
theorem at5230p1 : part 5230 1 = true := by decide +kernel
theorem at5230p2 : part 5230 2 = true := by decide +kernel
theorem at5230p3 : part 5230 3 = true := by decide +kernel
theorem tested5230 : Done 5230 5231 := one (join at5230p0 at5230p1 at5230p2 at5230p3)
theorem at5231 : batch kept 5231 2 = true := by decide +kernel
theorem tested5231 : Done 5231 5233 := lane at5231
theorem at5233 : job kept 5233 = true := by decide +kernel
theorem tested5233 : Done 5233 5234 := one at5233
theorem at5234 : job kept 5234 = true := by decide +kernel
theorem tested5234 : Done 5234 5235 := one at5234
theorem at5235 : job kept 5235 = true := by decide +kernel
theorem tested5235 : Done 5235 5236 := one at5235
theorem at5236p0 : part 5236 0 = true := by decide +kernel
theorem at5236p1 : part 5236 1 = true := by decide +kernel
theorem at5236p2 : part 5236 2 = true := by decide +kernel
theorem at5236p3 : part 5236 3 = true := by decide +kernel
theorem tested5236 : Done 5236 5237 := one (join at5236p0 at5236p1 at5236p2 at5236p3)
theorem at5237 : batch kept 5237 2 = true := by decide +kernel
theorem tested5237 : Done 5237 5239 := lane at5237
theorem at5239 : job kept 5239 = true := by decide +kernel
theorem tested5239 : Done 5239 5240 := one at5239
theorem at5240 : job kept 5240 = true := by decide +kernel
theorem tested5240 : Done 5240 5241 := one at5240
theorem at5241 : job kept 5241 = true := by decide +kernel
theorem tested5241 : Done 5241 5242 := one at5241
theorem at5242 : job kept 5242 = true := by decide +kernel
theorem tested5242 : Done 5242 5243 := one at5242
theorem at5243 : job kept 5243 = true := by decide +kernel
theorem tested5243 : Done 5243 5244 := one at5243
theorem at5244p0 : part 5244 0 = true := by decide +kernel
theorem at5244p1 : part 5244 1 = true := by decide +kernel
theorem at5244p2 : part 5244 2 = true := by decide +kernel
theorem at5244p3 : part 5244 3 = true := by decide +kernel
theorem tested5244 : Done 5244 5245 := one (join at5244p0 at5244p1 at5244p2 at5244p3)
theorem at5245 : job kept 5245 = true := by decide +kernel
theorem tested5245 : Done 5245 5246 := one at5245
theorem at5246 : batch kept 5246 2 = true := by decide +kernel
theorem tested5246 : Done 5246 5248 := lane at5246
theorem at5248 : job kept 5248 = true := by decide +kernel
theorem tested5248 : Done 5248 5249 := one at5248
theorem at5249 : job kept 5249 = true := by decide +kernel
theorem tested5249 : Done 5249 5250 := one at5249
theorem at5250 : job kept 5250 = true := by decide +kernel
theorem tested5250 : Done 5250 5251 := one at5250
theorem at5251 : job kept 5251 = true := by decide +kernel
theorem tested5251 : Done 5251 5252 := one at5251
theorem at5252 : batch kept 5252 2 = true := by decide +kernel
theorem tested5252 : Done 5252 5254 := lane at5252
theorem at5254 : job kept 5254 = true := by decide +kernel
theorem tested5254 : Done 5254 5255 := one at5254
theorem at5255 : job kept 5255 = true := by decide +kernel
theorem tested5255 : Done 5255 5256 := one at5255
theorem at5256p0 : part 5256 0 = true := by decide +kernel
theorem at5256p1 : part 5256 1 = true := by decide +kernel
theorem at5256p2 : part 5256 2 = true := by decide +kernel
theorem at5256p3 : part 5256 3 = true := by decide +kernel
theorem tested5256 : Done 5256 5257 := one (join at5256p0 at5256p1 at5256p2 at5256p3)
theorem at5257 : job kept 5257 = true := by decide +kernel
theorem tested5257 : Done 5257 5258 := one at5257
theorem at5258 : batch kept 5258 2 = true := by decide +kernel
theorem tested5258 : Done 5258 5260 := lane at5258
theorem at5260 : job kept 5260 = true := by decide +kernel
theorem tested5260 : Done 5260 5261 := one at5260
theorem at5261 : batch kept 5261 2 = true := by decide +kernel
theorem tested5261 : Done 5261 5263 := lane at5261
theorem at5263 : job kept 5263 = true := by decide +kernel
theorem tested5263 : Done 5263 5264 := one at5263
theorem at5264 : job kept 5264 = true := by decide +kernel
theorem tested5264 : Done 5264 5265 := one at5264
theorem at5265p0 : part 5265 0 = true := by decide +kernel
theorem at5265p1 : part 5265 1 = true := by decide +kernel
theorem at5265p2 : part 5265 2 = true := by decide +kernel
theorem at5265p3 : part 5265 3 = true := by decide +kernel
theorem tested5265 : Done 5265 5266 := one (join at5265p0 at5265p1 at5265p2 at5265p3)
theorem at5266p0 : part 5266 0 = true := by decide +kernel
theorem at5266p1 : part 5266 1 = true := by decide +kernel
theorem at5266p2 : part 5266 2 = true := by decide +kernel
theorem at5266p3 : part 5266 3 = true := by decide +kernel
theorem tested5266 : Done 5266 5267 := one (join at5266p0 at5266p1 at5266p2 at5266p3)
theorem at5267 : batch kept 5267 2 = true := by decide +kernel
theorem tested5267 : Done 5267 5269 := lane at5267
theorem at5269 : job kept 5269 = true := by decide +kernel
theorem tested5269 : Done 5269 5270 := one at5269
theorem at5270 : batch kept 5270 2 = true := by decide +kernel
theorem tested5270 : Done 5270 5272 := lane at5270
theorem at5272p0 : part 5272 0 = true := by decide +kernel
theorem at5272p1 : part 5272 1 = true := by decide +kernel
theorem at5272p2 : part 5272 2 = true := by decide +kernel
theorem at5272p3 : part 5272 3 = true := by decide +kernel
theorem tested5272 : Done 5272 5273 := one (join at5272p0 at5272p1 at5272p2 at5272p3)
theorem at5273 : job kept 5273 = true := by decide +kernel
theorem tested5273 : Done 5273 5274 := one at5273
theorem at5274 : job kept 5274 = true := by decide +kernel
theorem tested5274 : Done 5274 5275 := one at5274
theorem at5275 : job kept 5275 = true := by decide +kernel
theorem tested5275 : Done 5275 5276 := one at5275
theorem at5276 : batch kept 5276 2 = true := by decide +kernel
theorem tested5276 : Done 5276 5278 := lane at5276
theorem at5278 : job kept 5278 = true := by decide +kernel
theorem tested5278 : Done 5278 5279 := one at5278
theorem at5279 : job kept 5279 = true := by decide +kernel
theorem tested5279 : Done 5279 5280 := one at5279
theorem at5280p0 : part 5280 0 = true := by decide +kernel
theorem at5280p1 : part 5280 1 = true := by decide +kernel
theorem at5280p2 : part 5280 2 = true := by decide +kernel
theorem at5280p3 : part 5280 3 = true := by decide +kernel
theorem tested5280 : Done 5280 5281 := one (join at5280p0 at5280p1 at5280p2 at5280p3)
theorem at5281p0 : part 5281 0 = true := by decide +kernel
theorem at5281p1 : part 5281 1 = true := by decide +kernel
theorem at5281p2 : part 5281 2 = true := by decide +kernel
theorem at5281p3 : part 5281 3 = true := by decide +kernel
theorem tested5281 : Done 5281 5282 := one (join at5281p0 at5281p1 at5281p2 at5281p3)
theorem at5282 : batch kept 5282 2 = true := by decide +kernel
theorem tested5282 : Done 5282 5284 := lane at5282
theorem at5284p0 : part 5284 0 = true := by decide +kernel
theorem at5284p1 : part 5284 1 = true := by decide +kernel
theorem at5284p2 : part 5284 2 = true := by decide +kernel
theorem at5284p3 : part 5284 3 = true := by decide +kernel
theorem tested5284 : Done 5284 5285 := one (join at5284p0 at5284p1 at5284p2 at5284p3)
theorem at5285 : job kept 5285 = true := by decide +kernel
theorem tested5285 : Done 5285 5286 := one at5285
theorem at5286 : job kept 5286 = true := by decide +kernel
theorem tested5286 : Done 5286 5287 := one at5286
theorem at5287 : batch kept 5287 2 = true := by decide +kernel
theorem tested5287 : Done 5287 5289 := lane at5287
theorem at5289p0 : part 5289 0 = true := by decide +kernel
theorem at5289p1 : part 5289 1 = true := by decide +kernel
theorem at5289p2 : part 5289 2 = true := by decide +kernel
theorem at5289p3 : part 5289 3 = true := by decide +kernel
theorem tested5289 : Done 5289 5290 := one (join at5289p0 at5289p1 at5289p2 at5289p3)
theorem at5290 : job kept 5290 = true := by decide +kernel
theorem tested5290 : Done 5290 5291 := one at5290
theorem at5291 : batch kept 5291 2 = true := by decide +kernel
theorem tested5291 : Done 5291 5293 := lane at5291
theorem at5293 : job kept 5293 = true := by decide +kernel
theorem tested5293 : Done 5293 5294 := one at5293

theorem page5061 : Done 5061 5294 :=
  (pair (pair (pair (pair (pair (pair (pair tested5061 (pair tested5062 tested5063)) (pair tested5064 (pair tested5065 tested5066))) (pair (pair tested5068 (pair tested5069 tested5070)) (pair tested5071 (pair tested5072 tested5073)))) (pair (pair (pair tested5074 (pair tested5075 tested5076)) (pair tested5077 (pair tested5079 tested5080))) (pair (pair tested5081 (pair tested5082 tested5083)) (pair tested5084 (pair tested5085 tested5086))))) (pair (pair (pair (pair tested5087 (pair tested5088 tested5089)) (pair tested5090 (pair tested5091 tested5092))) (pair (pair tested5093 (pair tested5095 tested5096)) (pair tested5097 (pair tested5098 tested5099)))) (pair (pair (pair tested5100 (pair tested5101 tested5102)) (pair tested5104 (pair tested5105 tested5106))) (pair (pair tested5107 (pair tested5109 tested5110)) (pair (pair tested5111 tested5112) (pair tested5113 tested5114)))))) (pair (pair (pair (pair (pair tested5116 (pair tested5117 tested5118)) (pair tested5119 (pair tested5120 tested5121))) (pair (pair tested5122 (pair tested5123 tested5124)) (pair tested5125 (pair tested5126 tested5128)))) (pair (pair (pair tested5129 (pair tested5130 tested5131)) (pair tested5132 (pair tested5134 tested5135))) (pair (pair tested5136 (pair tested5137 tested5138)) (pair (pair tested5140 tested5141) (pair tested5143 tested5144))))) (pair (pair (pair (pair tested5145 (pair tested5146 tested5147)) (pair tested5149 (pair tested5150 tested5152))) (pair (pair tested5153 (pair tested5154 tested5155)) (pair tested5156 (pair tested5158 tested5159)))) (pair (pair (pair tested5160 (pair tested5161 tested5162)) (pair tested5164 (pair tested5165 tested5166))) (pair (pair tested5167 (pair tested5168 tested5169)) (pair (pair tested5170 tested5171) (pair tested5172 tested5173))))))) (pair (pair (pair (pair (pair (pair tested5175 (pair tested5176 tested5177)) (pair tested5179 (pair tested5180 tested5181))) (pair (pair tested5182 (pair tested5183 tested5184)) (pair tested5185 (pair tested5186 tested5188)))) (pair (pair (pair tested5189 (pair tested5190 tested5191)) (pair tested5192 (pair tested5193 tested5194))) (pair (pair tested5195 (pair tested5196 tested5197)) (pair (pair tested5199 tested5200) (pair tested5201 tested5202))))) (pair (pair (pair (pair tested5203 (pair tested5204 tested5206)) (pair tested5207 (pair tested5208 tested5209))) (pair (pair tested5210 (pair tested5212 tested5213)) (pair tested5214 (pair tested5215 tested5216)))) (pair (pair (pair tested5217 (pair tested5218 tested5219)) (pair tested5220 (pair tested5221 tested5222))) (pair (pair tested5224 (pair tested5225 tested5226)) (pair (pair tested5227 tested5229) (pair tested5230 tested5231)))))) (pair (pair (pair (pair (pair tested5233 (pair tested5234 tested5235)) (pair tested5236 (pair tested5237 tested5239))) (pair (pair tested5240 (pair tested5241 tested5242)) (pair tested5243 (pair tested5244 tested5245)))) (pair (pair (pair tested5246 (pair tested5248 tested5249)) (pair tested5250 (pair tested5251 tested5252))) (pair (pair tested5254 (pair tested5255 tested5256)) (pair (pair tested5257 tested5258) (pair tested5260 tested5261))))) (pair (pair (pair (pair tested5263 (pair tested5264 tested5265)) (pair tested5266 (pair tested5267 tested5269))) (pair (pair tested5270 (pair tested5272 tested5273)) (pair tested5274 (pair tested5275 tested5276)))) (pair (pair (pair tested5278 (pair tested5279 tested5280)) (pair tested5281 (pair tested5282 tested5284))) (pair (pair tested5285 (pair tested5286 tested5287)) (pair (pair tested5289 tested5290) (pair tested5291 tested5293))))))))

end A366724.Junco
#print axioms A366724.Junco.page5061

import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at37109 : job kept 37109 = true := by decide +kernel
theorem tested37109 : Done 37109 37110 := one at37109
theorem at37110 : job kept 37110 = true := by decide +kernel
theorem tested37110 : Done 37110 37111 := one at37110
theorem at37111 : job kept 37111 = true := by decide +kernel
theorem tested37111 : Done 37111 37112 := one at37111
theorem at37112 : job kept 37112 = true := by decide +kernel
theorem tested37112 : Done 37112 37113 := one at37112
theorem at37113p0 : part 37113 0 = true := by decide +kernel
theorem at37113p1 : part 37113 1 = true := by decide +kernel
theorem at37113p2 : part 37113 2 = true := by decide +kernel
theorem at37113p3 : part 37113 3 = true := by decide +kernel
theorem tested37113 : Done 37113 37114 := one (join at37113p0 at37113p1 at37113p2 at37113p3)
theorem at37114p0 : part 37114 0 = true := by decide +kernel
theorem at37114p1 : part 37114 1 = true := by decide +kernel
theorem at37114p2 : part 37114 2 = true := by decide +kernel
theorem at37114p3 : part 37114 3 = true := by decide +kernel
theorem tested37114 : Done 37114 37115 := one (join at37114p0 at37114p1 at37114p2 at37114p3)
theorem at37115 : job kept 37115 = true := by decide +kernel
theorem tested37115 : Done 37115 37116 := one at37115
theorem at37116p0 : part 37116 0 = true := by decide +kernel
theorem at37116p1 : part 37116 1 = true := by decide +kernel
theorem at37116p2 : part 37116 2 = true := by decide +kernel
theorem at37116p3 : part 37116 3 = true := by decide +kernel
theorem tested37116 : Done 37116 37117 := one (join at37116p0 at37116p1 at37116p2 at37116p3)
theorem at37117 : batch kept 37117 2 = true := by decide +kernel
theorem tested37117 : Done 37117 37119 := lane at37117
theorem at37119 : job kept 37119 = true := by decide +kernel
theorem tested37119 : Done 37119 37120 := one at37119
theorem at37120p0 : part 37120 0 = true := by decide +kernel
theorem at37120p1 : part 37120 1 = true := by decide +kernel
theorem at37120p2 : part 37120 2 = true := by decide +kernel
theorem at37120p3 : part 37120 3 = true := by decide +kernel
theorem tested37120 : Done 37120 37121 := one (join at37120p0 at37120p1 at37120p2 at37120p3)
theorem at37121 : job kept 37121 = true := by decide +kernel
theorem tested37121 : Done 37121 37122 := one at37121
theorem at37122 : job kept 37122 = true := by decide +kernel
theorem tested37122 : Done 37122 37123 := one at37122
theorem at37123 : job kept 37123 = true := by decide +kernel
theorem tested37123 : Done 37123 37124 := one at37123
theorem at37124 : job kept 37124 = true := by decide +kernel
theorem tested37124 : Done 37124 37125 := one at37124
theorem at37125 : job kept 37125 = true := by decide +kernel
theorem tested37125 : Done 37125 37126 := one at37125
theorem at37126p0 : part 37126 0 = true := by decide +kernel
theorem at37126p1 : part 37126 1 = true := by decide +kernel
theorem at37126p2 : part 37126 2 = true := by decide +kernel
theorem at37126p3 : part 37126 3 = true := by decide +kernel
theorem tested37126 : Done 37126 37127 := one (join at37126p0 at37126p1 at37126p2 at37126p3)
theorem at37127 : batch kept 37127 2 = true := by decide +kernel
theorem tested37127 : Done 37127 37129 := lane at37127
theorem at37129p0 : part 37129 0 = true := by decide +kernel
theorem at37129p1 : part 37129 1 = true := by decide +kernel
theorem at37129p2 : part 37129 2 = true := by decide +kernel
theorem at37129p3 : part 37129 3 = true := by decide +kernel
theorem tested37129 : Done 37129 37130 := one (join at37129p0 at37129p1 at37129p2 at37129p3)
theorem at37130 : job kept 37130 = true := by decide +kernel
theorem tested37130 : Done 37130 37131 := one at37130
theorem at37131 : job kept 37131 = true := by decide +kernel
theorem tested37131 : Done 37131 37132 := one at37131
theorem at37132 : job kept 37132 = true := by decide +kernel
theorem tested37132 : Done 37132 37133 := one at37132
theorem at37133 : job kept 37133 = true := by decide +kernel
theorem tested37133 : Done 37133 37134 := one at37133
theorem at37134 : job kept 37134 = true := by decide +kernel
theorem tested37134 : Done 37134 37135 := one at37134
theorem at37135 : job kept 37135 = true := by decide +kernel
theorem tested37135 : Done 37135 37136 := one at37135
theorem at37136 : job kept 37136 = true := by decide +kernel
theorem tested37136 : Done 37136 37137 := one at37136
theorem at37137 : job kept 37137 = true := by decide +kernel
theorem tested37137 : Done 37137 37138 := one at37137
theorem at37138 : job kept 37138 = true := by decide +kernel
theorem tested37138 : Done 37138 37139 := one at37138
theorem at37139 : job kept 37139 = true := by decide +kernel
theorem tested37139 : Done 37139 37140 := one at37139
theorem at37140 : job kept 37140 = true := by decide +kernel
theorem tested37140 : Done 37140 37141 := one at37140
theorem at37141 : job kept 37141 = true := by decide +kernel
theorem tested37141 : Done 37141 37142 := one at37141
theorem at37142 : batch kept 37142 2 = true := by decide +kernel
theorem tested37142 : Done 37142 37144 := lane at37142
theorem at37144p0 : part 37144 0 = true := by decide +kernel
theorem at37144p1 : part 37144 1 = true := by decide +kernel
theorem at37144p2 : part 37144 2 = true := by decide +kernel
theorem at37144p3 : part 37144 3 = true := by decide +kernel
theorem tested37144 : Done 37144 37145 := one (join at37144p0 at37144p1 at37144p2 at37144p3)
theorem at37145 : job kept 37145 = true := by decide +kernel
theorem tested37145 : Done 37145 37146 := one at37145
theorem at37146 : job kept 37146 = true := by decide +kernel
theorem tested37146 : Done 37146 37147 := one at37146
theorem at37147 : batch kept 37147 2 = true := by decide +kernel
theorem tested37147 : Done 37147 37149 := lane at37147
theorem at37149 : job kept 37149 = true := by decide +kernel
theorem tested37149 : Done 37149 37150 := one at37149
theorem at37150p0 : part 37150 0 = true := by decide +kernel
theorem at37150p1 : part 37150 1 = true := by decide +kernel
theorem at37150p2 : part 37150 2 = true := by decide +kernel
theorem at37150p3 : part 37150 3 = true := by decide +kernel
theorem tested37150 : Done 37150 37151 := one (join at37150p0 at37150p1 at37150p2 at37150p3)
theorem at37151 : job kept 37151 = true := by decide +kernel
theorem tested37151 : Done 37151 37152 := one at37151
theorem at37152 : job kept 37152 = true := by decide +kernel
theorem tested37152 : Done 37152 37153 := one at37152
theorem at37153p0 : part 37153 0 = true := by decide +kernel
theorem at37153p1 : part 37153 1 = true := by decide +kernel
theorem at37153p2 : part 37153 2 = true := by decide +kernel
theorem at37153p3 : part 37153 3 = true := by decide +kernel
theorem tested37153 : Done 37153 37154 := one (join at37153p0 at37153p1 at37153p2 at37153p3)
theorem at37154 : job kept 37154 = true := by decide +kernel
theorem tested37154 : Done 37154 37155 := one at37154
theorem at37155 : job kept 37155 = true := by decide +kernel
theorem tested37155 : Done 37155 37156 := one at37155
theorem at37156p0 : part 37156 0 = true := by decide +kernel
theorem at37156p1 : part 37156 1 = true := by decide +kernel
theorem at37156p2 : part 37156 2 = true := by decide +kernel
theorem at37156p3 : part 37156 3 = true := by decide +kernel
theorem tested37156 : Done 37156 37157 := one (join at37156p0 at37156p1 at37156p2 at37156p3)
theorem at37157 : job kept 37157 = true := by decide +kernel
theorem tested37157 : Done 37157 37158 := one at37157
theorem at37158 : job kept 37158 = true := by decide +kernel
theorem tested37158 : Done 37158 37159 := one at37158
theorem at37159 : job kept 37159 = true := by decide +kernel
theorem tested37159 : Done 37159 37160 := one at37159
theorem at37160 : job kept 37160 = true := by decide +kernel
theorem tested37160 : Done 37160 37161 := one at37160
theorem at37161p0 : part 37161 0 = true := by decide +kernel
theorem at37161p1 : part 37161 1 = true := by decide +kernel
theorem at37161p2 : part 37161 2 = true := by decide +kernel
theorem at37161p3 : part 37161 3 = true := by decide +kernel
theorem tested37161 : Done 37161 37162 := one (join at37161p0 at37161p1 at37161p2 at37161p3)
theorem at37162 : job kept 37162 = true := by decide +kernel
theorem tested37162 : Done 37162 37163 := one at37162
theorem at37163 : job kept 37163 = true := by decide +kernel
theorem tested37163 : Done 37163 37164 := one at37163
theorem at37164p0 : part 37164 0 = true := by decide +kernel
theorem at37164p1 : part 37164 1 = true := by decide +kernel
theorem at37164p2 : part 37164 2 = true := by decide +kernel
theorem at37164p3 : part 37164 3 = true := by decide +kernel
theorem tested37164 : Done 37164 37165 := one (join at37164p0 at37164p1 at37164p2 at37164p3)
theorem at37165 : job kept 37165 = true := by decide +kernel
theorem tested37165 : Done 37165 37166 := one at37165
theorem at37166 : batch kept 37166 2 = true := by decide +kernel
theorem tested37166 : Done 37166 37168 := lane at37166
theorem at37168 : job kept 37168 = true := by decide +kernel
theorem tested37168 : Done 37168 37169 := one at37168
theorem at37169 : job kept 37169 = true := by decide +kernel
theorem tested37169 : Done 37169 37170 := one at37169
theorem at37170 : job kept 37170 = true := by decide +kernel
theorem tested37170 : Done 37170 37171 := one at37170
theorem at37171 : job kept 37171 = true := by decide +kernel
theorem tested37171 : Done 37171 37172 := one at37171
theorem at37172 : batch kept 37172 2 = true := by decide +kernel
theorem tested37172 : Done 37172 37174 := lane at37172
theorem at37174p0 : part 37174 0 = true := by decide +kernel
theorem at37174p1 : part 37174 1 = true := by decide +kernel
theorem at37174p2 : part 37174 2 = true := by decide +kernel
theorem at37174p3 : part 37174 3 = true := by decide +kernel
theorem tested37174 : Done 37174 37175 := one (join at37174p0 at37174p1 at37174p2 at37174p3)
theorem at37175 : job kept 37175 = true := by decide +kernel
theorem tested37175 : Done 37175 37176 := one at37175
theorem at37176p0 : part 37176 0 = true := by decide +kernel
theorem at37176p1 : part 37176 1 = true := by decide +kernel
theorem at37176p2 : part 37176 2 = true := by decide +kernel
theorem at37176p3 : part 37176 3 = true := by decide +kernel
theorem tested37176 : Done 37176 37177 := one (join at37176p0 at37176p1 at37176p2 at37176p3)
theorem at37177p0 : part 37177 0 = true := by decide +kernel
theorem at37177p1 : part 37177 1 = true := by decide +kernel
theorem at37177p2 : part 37177 2 = true := by decide +kernel
theorem at37177p3 : part 37177 3 = true := by decide +kernel
theorem tested37177 : Done 37177 37178 := one (join at37177p0 at37177p1 at37177p2 at37177p3)
theorem at37178 : job kept 37178 = true := by decide +kernel
theorem tested37178 : Done 37178 37179 := one at37178
theorem at37179 : job kept 37179 = true := by decide +kernel
theorem tested37179 : Done 37179 37180 := one at37179
theorem at37180p0 : part 37180 0 = true := by decide +kernel
theorem at37180p1 : part 37180 1 = true := by decide +kernel
theorem at37180p2 : part 37180 2 = true := by decide +kernel
theorem at37180p3 : part 37180 3 = true := by decide +kernel
theorem tested37180 : Done 37180 37181 := one (join at37180p0 at37180p1 at37180p2 at37180p3)
theorem at37181 : batch kept 37181 2 = true := by decide +kernel
theorem tested37181 : Done 37181 37183 := lane at37181
theorem at37183 : job kept 37183 = true := by decide +kernel
theorem tested37183 : Done 37183 37184 := one at37183
theorem at37184 : job kept 37184 = true := by decide +kernel
theorem tested37184 : Done 37184 37185 := one at37184
theorem at37185p0 : part 37185 0 = true := by decide +kernel
theorem at37185p1 : part 37185 1 = true := by decide +kernel
theorem at37185p2 : part 37185 2 = true := by decide +kernel
theorem at37185p3 : part 37185 3 = true := by decide +kernel
theorem tested37185 : Done 37185 37186 := one (join at37185p0 at37185p1 at37185p2 at37185p3)
theorem at37186p0 : part 37186 0 = true := by decide +kernel
theorem at37186p1 : part 37186 1 = true := by decide +kernel
theorem at37186p2 : part 37186 2 = true := by decide +kernel
theorem at37186p3 : part 37186 3 = true := by decide +kernel
theorem tested37186 : Done 37186 37187 := one (join at37186p0 at37186p1 at37186p2 at37186p3)
theorem at37187 : job kept 37187 = true := by decide +kernel
theorem tested37187 : Done 37187 37188 := one at37187
theorem at37188 : job kept 37188 = true := by decide +kernel
theorem tested37188 : Done 37188 37189 := one at37188
theorem at37189 : job kept 37189 = true := by decide +kernel
theorem tested37189 : Done 37189 37190 := one at37189
theorem at37190 : batch kept 37190 2 = true := by decide +kernel
theorem tested37190 : Done 37190 37192 := lane at37190
theorem at37192p0 : part 37192 0 = true := by decide +kernel
theorem at37192p1 : part 37192 1 = true := by decide +kernel
theorem at37192p2 : part 37192 2 = true := by decide +kernel
theorem at37192p3 : part 37192 3 = true := by decide +kernel
theorem tested37192 : Done 37192 37193 := one (join at37192p0 at37192p1 at37192p2 at37192p3)
theorem at37193 : job kept 37193 = true := by decide +kernel
theorem tested37193 : Done 37193 37194 := one at37193
theorem at37194 : job kept 37194 = true := by decide +kernel
theorem tested37194 : Done 37194 37195 := one at37194
theorem at37195 : job kept 37195 = true := by decide +kernel
theorem tested37195 : Done 37195 37196 := one at37195
theorem at37196 : batch kept 37196 2 = true := by decide +kernel
theorem tested37196 : Done 37196 37198 := lane at37196
theorem at37198 : job kept 37198 = true := by decide +kernel
theorem tested37198 : Done 37198 37199 := one at37198
theorem at37199 : job kept 37199 = true := by decide +kernel
theorem tested37199 : Done 37199 37200 := one at37199
theorem at37200 : job kept 37200 = true := by decide +kernel
theorem tested37200 : Done 37200 37201 := one at37200
theorem at37201p0 : part 37201 0 = true := by decide +kernel
theorem at37201p1 : part 37201 1 = true := by decide +kernel
theorem at37201p2 : part 37201 2 = true := by decide +kernel
theorem at37201p3 : part 37201 3 = true := by decide +kernel
theorem tested37201 : Done 37201 37202 := one (join at37201p0 at37201p1 at37201p2 at37201p3)
theorem at37202 : batch kept 37202 2 = true := by decide +kernel
theorem tested37202 : Done 37202 37204 := lane at37202
theorem at37204p0 : part 37204 0 = true := by decide +kernel
theorem at37204p1 : part 37204 1 = true := by decide +kernel
theorem at37204p2 : part 37204 2 = true := by decide +kernel
theorem at37204p3 : part 37204 3 = true := by decide +kernel
theorem tested37204 : Done 37204 37205 := one (join at37204p0 at37204p1 at37204p2 at37204p3)
theorem at37205 : job kept 37205 = true := by decide +kernel
theorem tested37205 : Done 37205 37206 := one at37205
theorem at37206 : job kept 37206 = true := by decide +kernel
theorem tested37206 : Done 37206 37207 := one at37206
theorem at37207 : job kept 37207 = true := by decide +kernel
theorem tested37207 : Done 37207 37208 := one at37207
theorem at37208 : job kept 37208 = true := by decide +kernel
theorem tested37208 : Done 37208 37209 := one at37208
theorem at37209p0 : part 37209 0 = true := by decide +kernel
theorem at37209p1 : part 37209 1 = true := by decide +kernel
theorem at37209p2 : part 37209 2 = true := by decide +kernel
theorem at37209p3 : part 37209 3 = true := by decide +kernel
theorem tested37209 : Done 37209 37210 := one (join at37209p0 at37209p1 at37209p2 at37209p3)
theorem at37210 : job kept 37210 = true := by decide +kernel
theorem tested37210 : Done 37210 37211 := one at37210
theorem at37211 : job kept 37211 = true := by decide +kernel
theorem tested37211 : Done 37211 37212 := one at37211
theorem at37212 : job kept 37212 = true := by decide +kernel
theorem tested37212 : Done 37212 37213 := one at37212
theorem at37213 : job kept 37213 = true := by decide +kernel
theorem tested37213 : Done 37213 37214 := one at37213
theorem at37214 : job kept 37214 = true := by decide +kernel
theorem tested37214 : Done 37214 37215 := one at37214
theorem at37215 : job kept 37215 = true := by decide +kernel
theorem tested37215 : Done 37215 37216 := one at37215
theorem at37216p0 : part 37216 0 = true := by decide +kernel
theorem at37216p1 : part 37216 1 = true := by decide +kernel
theorem at37216p2 : part 37216 2 = true := by decide +kernel
theorem at37216p3 : part 37216 3 = true := by decide +kernel
theorem tested37216 : Done 37216 37217 := one (join at37216p0 at37216p1 at37216p2 at37216p3)
theorem at37217 : job kept 37217 = true := by decide +kernel
theorem tested37217 : Done 37217 37218 := one at37217
theorem at37218 : job kept 37218 = true := by decide +kernel
theorem tested37218 : Done 37218 37219 := one at37218
theorem at37219 : job kept 37219 = true := by decide +kernel
theorem tested37219 : Done 37219 37220 := one at37219
theorem at37220 : job kept 37220 = true := by decide +kernel
theorem tested37220 : Done 37220 37221 := one at37220
theorem at37221 : job kept 37221 = true := by decide +kernel
theorem tested37221 : Done 37221 37222 := one at37221
theorem at37222 : job kept 37222 = true := by decide +kernel
theorem tested37222 : Done 37222 37223 := one at37222
theorem at37223 : job kept 37223 = true := by decide +kernel
theorem tested37223 : Done 37223 37224 := one at37223
theorem at37224 : job kept 37224 = true := by decide +kernel
theorem tested37224 : Done 37224 37225 := one at37224
theorem at37225p0 : part 37225 0 = true := by decide +kernel
theorem at37225p1 : part 37225 1 = true := by decide +kernel
theorem at37225p2 : part 37225 2 = true := by decide +kernel
theorem at37225p3 : part 37225 3 = true := by decide +kernel
theorem tested37225 : Done 37225 37226 := one (join at37225p0 at37225p1 at37225p2 at37225p3)
theorem at37226 : batch kept 37226 2 = true := by decide +kernel
theorem tested37226 : Done 37226 37228 := lane at37226
theorem at37228p0 : part 37228 0 = true := by decide +kernel
theorem at37228p1 : part 37228 1 = true := by decide +kernel
theorem at37228p2 : part 37228 2 = true := by decide +kernel
theorem at37228p3 : part 37228 3 = true := by decide +kernel
theorem tested37228 : Done 37228 37229 := one (join at37228p0 at37228p1 at37228p2 at37228p3)
theorem at37229 : job kept 37229 = true := by decide +kernel
theorem tested37229 : Done 37229 37230 := one at37229
theorem at37230 : job kept 37230 = true := by decide +kernel
theorem tested37230 : Done 37230 37231 := one at37230
theorem at37231 : job kept 37231 = true := by decide +kernel
theorem tested37231 : Done 37231 37232 := one at37231
theorem at37232 : job kept 37232 = true := by decide +kernel
theorem tested37232 : Done 37232 37233 := one at37232
theorem at37233 : job kept 37233 = true := by decide +kernel
theorem tested37233 : Done 37233 37234 := one at37233
theorem at37234p0 : part 37234 0 = true := by decide +kernel
theorem at37234p1 : part 37234 1 = true := by decide +kernel
theorem at37234p2 : part 37234 2 = true := by decide +kernel
theorem at37234p3 : part 37234 3 = true := by decide +kernel
theorem tested37234 : Done 37234 37235 := one (join at37234p0 at37234p1 at37234p2 at37234p3)
theorem at37235 : job kept 37235 = true := by decide +kernel
theorem tested37235 : Done 37235 37236 := one at37235
theorem at37236 : job kept 37236 = true := by decide +kernel
theorem tested37236 : Done 37236 37237 := one at37236
theorem at37237 : batch kept 37237 2 = true := by decide +kernel
theorem tested37237 : Done 37237 37239 := lane at37237
theorem at37239 : job kept 37239 = true := by decide +kernel
theorem tested37239 : Done 37239 37240 := one at37239
theorem at37240p0 : part 37240 0 = true := by decide +kernel
theorem at37240p1 : part 37240 1 = true := by decide +kernel
theorem at37240p2 : part 37240 2 = true := by decide +kernel
theorem at37240p3 : part 37240 3 = true := by decide +kernel
theorem tested37240 : Done 37240 37241 := one (join at37240p0 at37240p1 at37240p2 at37240p3)
theorem at37241 : job kept 37241 = true := by decide +kernel
theorem tested37241 : Done 37241 37242 := one at37241
theorem at37242 : job kept 37242 = true := by decide +kernel
theorem tested37242 : Done 37242 37243 := one at37242
theorem at37243 : job kept 37243 = true := by decide +kernel
theorem tested37243 : Done 37243 37244 := one at37243
theorem at37244 : batch kept 37244 2 = true := by decide +kernel
theorem tested37244 : Done 37244 37246 := lane at37244
theorem at37246p0 : part 37246 0 = true := by decide +kernel
theorem at37246p1 : part 37246 1 = true := by decide +kernel
theorem at37246p2 : part 37246 2 = true := by decide +kernel
theorem at37246p3 : part 37246 3 = true := by decide +kernel
theorem tested37246 : Done 37246 37247 := one (join at37246p0 at37246p1 at37246p2 at37246p3)
theorem at37247 : job kept 37247 = true := by decide +kernel
theorem tested37247 : Done 37247 37248 := one at37247
theorem at37248 : job kept 37248 = true := by decide +kernel
theorem tested37248 : Done 37248 37249 := one at37248
theorem at37249p0 : part 37249 0 = true := by decide +kernel
theorem at37249p1 : part 37249 1 = true := by decide +kernel
theorem at37249p2 : part 37249 2 = true := by decide +kernel
theorem at37249p3 : part 37249 3 = true := by decide +kernel
theorem tested37249 : Done 37249 37250 := one (join at37249p0 at37249p1 at37249p2 at37249p3)
theorem at37250 : batch kept 37250 2 = true := by decide +kernel
theorem tested37250 : Done 37250 37252 := lane at37250
theorem at37252 : job kept 37252 = true := by decide +kernel
theorem tested37252 : Done 37252 37253 := one at37252
theorem at37253 : job kept 37253 = true := by decide +kernel
theorem tested37253 : Done 37253 37254 := one at37253
theorem at37254 : job kept 37254 = true := by decide +kernel
theorem tested37254 : Done 37254 37255 := one at37254
theorem at37255 : job kept 37255 = true := by decide +kernel
theorem tested37255 : Done 37255 37256 := one at37255
theorem at37256 : job kept 37256 = true := by decide +kernel
theorem tested37256 : Done 37256 37257 := one at37256
theorem at37257 : job kept 37257 = true := by decide +kernel
theorem tested37257 : Done 37257 37258 := one at37257
theorem at37258 : job kept 37258 = true := by decide +kernel
theorem tested37258 : Done 37258 37259 := one at37258
theorem at37259 : job kept 37259 = true := by decide +kernel
theorem tested37259 : Done 37259 37260 := one at37259
theorem at37260 : job kept 37260 = true := by decide +kernel
theorem tested37260 : Done 37260 37261 := one at37260
theorem at37261 : job kept 37261 = true := by decide +kernel
theorem tested37261 : Done 37261 37262 := one at37261
theorem at37262 : batch kept 37262 2 = true := by decide +kernel
theorem tested37262 : Done 37262 37264 := lane at37262
theorem at37264p0 : part 37264 0 = true := by decide +kernel
theorem at37264p1 : part 37264 1 = true := by decide +kernel
theorem at37264p2 : part 37264 2 = true := by decide +kernel
theorem at37264p3 : part 37264 3 = true := by decide +kernel
theorem tested37264 : Done 37264 37265 := one (join at37264p0 at37264p1 at37264p2 at37264p3)
theorem at37265 : job kept 37265 = true := by decide +kernel
theorem tested37265 : Done 37265 37266 := one at37265
theorem at37266 : job kept 37266 = true := by decide +kernel
theorem tested37266 : Done 37266 37267 := one at37266
theorem at37267 : job kept 37267 = true := by decide +kernel
theorem tested37267 : Done 37267 37268 := one at37267
theorem at37268 : job kept 37268 = true := by decide +kernel
theorem tested37268 : Done 37268 37269 := one at37268
theorem at37269 : job kept 37269 = true := by decide +kernel
theorem tested37269 : Done 37269 37270 := one at37269
theorem at37270p0 : part 37270 0 = true := by decide +kernel
theorem at37270p1 : part 37270 1 = true := by decide +kernel
theorem at37270p2 : part 37270 2 = true := by decide +kernel
theorem at37270p3 : part 37270 3 = true := by decide +kernel
theorem tested37270 : Done 37270 37271 := one (join at37270p0 at37270p1 at37270p2 at37270p3)
theorem at37271 : batch kept 37271 2 = true := by decide +kernel
theorem tested37271 : Done 37271 37273 := lane at37271
theorem at37273p0 : part 37273 0 = true := by decide +kernel
theorem at37273p1 : part 37273 1 = true := by decide +kernel
theorem at37273p2 : part 37273 2 = true := by decide +kernel
theorem at37273p3 : part 37273 3 = true := by decide +kernel
theorem tested37273 : Done 37273 37274 := one (join at37273p0 at37273p1 at37273p2 at37273p3)
theorem at37274 : job kept 37274 = true := by decide +kernel
theorem tested37274 : Done 37274 37275 := one at37274
theorem at37275 : job kept 37275 = true := by decide +kernel
theorem tested37275 : Done 37275 37276 := one at37275
theorem at37276p0 : part 37276 0 = true := by decide +kernel
theorem at37276p1 : part 37276 1 = true := by decide +kernel
theorem at37276p2 : part 37276 2 = true := by decide +kernel
theorem at37276p3 : part 37276 3 = true := by decide +kernel
theorem tested37276 : Done 37276 37277 := one (join at37276p0 at37276p1 at37276p2 at37276p3)
theorem at37277 : batch kept 37277 2 = true := by decide +kernel
theorem tested37277 : Done 37277 37279 := lane at37277
theorem at37279 : job kept 37279 = true := by decide +kernel
theorem tested37279 : Done 37279 37280 := one at37279
theorem at37280 : job kept 37280 = true := by decide +kernel
theorem tested37280 : Done 37280 37281 := one at37280
theorem at37281p0 : part 37281 0 = true := by decide +kernel
theorem at37281p1 : part 37281 1 = true := by decide +kernel
theorem at37281p2 : part 37281 2 = true := by decide +kernel
theorem at37281p3 : part 37281 3 = true := by decide +kernel
theorem tested37281 : Done 37281 37282 := one (join at37281p0 at37281p1 at37281p2 at37281p3)
theorem at37282 : job kept 37282 = true := by decide +kernel
theorem tested37282 : Done 37282 37283 := one at37282
theorem at37283 : job kept 37283 = true := by decide +kernel
theorem tested37283 : Done 37283 37284 := one at37283
theorem at37284p0 : part 37284 0 = true := by decide +kernel
theorem at37284p1 : part 37284 1 = true := by decide +kernel
theorem at37284p2 : part 37284 2 = true := by decide +kernel
theorem at37284p3 : part 37284 3 = true := by decide +kernel
theorem tested37284 : Done 37284 37285 := one (join at37284p0 at37284p1 at37284p2 at37284p3)
theorem at37285 : job kept 37285 = true := by decide +kernel
theorem tested37285 : Done 37285 37286 := one at37285
theorem at37286 : batch kept 37286 2 = true := by decide +kernel
theorem tested37286 : Done 37286 37288 := lane at37286
theorem at37288p0 : part 37288 0 = true := by decide +kernel
theorem at37288p1 : part 37288 1 = true := by decide +kernel
theorem at37288p2 : part 37288 2 = true := by decide +kernel
theorem at37288p3 : part 37288 3 = true := by decide +kernel
theorem tested37288 : Done 37288 37289 := one (join at37288p0 at37288p1 at37288p2 at37288p3)
theorem at37289 : job kept 37289 = true := by decide +kernel
theorem tested37289 : Done 37289 37290 := one at37289
theorem at37290 : job kept 37290 = true := by decide +kernel
theorem tested37290 : Done 37290 37291 := one at37290
theorem at37291 : job kept 37291 = true := by decide +kernel
theorem tested37291 : Done 37291 37292 := one at37291
theorem at37292 : batch kept 37292 2 = true := by decide +kernel
theorem tested37292 : Done 37292 37294 := lane at37292
theorem at37294p0 : part 37294 0 = true := by decide +kernel
theorem at37294p1 : part 37294 1 = true := by decide +kernel
theorem at37294p2 : part 37294 2 = true := by decide +kernel
theorem at37294p3 : part 37294 3 = true := by decide +kernel
theorem tested37294 : Done 37294 37295 := one (join at37294p0 at37294p1 at37294p2 at37294p3)
theorem at37295 : job kept 37295 = true := by decide +kernel
theorem tested37295 : Done 37295 37296 := one at37295
theorem at37296 : job kept 37296 = true := by decide +kernel
theorem tested37296 : Done 37296 37297 := one at37296
theorem at37297p0 : part 37297 0 = true := by decide +kernel
theorem at37297p1 : part 37297 1 = true := by decide +kernel
theorem at37297p2 : part 37297 2 = true := by decide +kernel
theorem at37297p3 : part 37297 3 = true := by decide +kernel
theorem tested37297 : Done 37297 37298 := one (join at37297p0 at37297p1 at37297p2 at37297p3)

theorem page37109 : Done 37109 37298 :=
  (pair (pair (pair (pair (pair (pair (pair tested37109 tested37110) (pair tested37111 (pair tested37112 tested37113))) (pair (pair tested37114 tested37115) (pair tested37116 (pair tested37117 tested37119)))) (pair (pair (pair tested37120 tested37121) (pair tested37122 (pair tested37123 tested37124))) (pair (pair tested37125 (pair tested37126 tested37127)) (pair tested37129 (pair tested37130 tested37131))))) (pair (pair (pair (pair tested37132 tested37133) (pair tested37134 (pair tested37135 tested37136))) (pair (pair tested37137 tested37138) (pair tested37139 (pair tested37140 tested37141)))) (pair (pair (pair tested37142 tested37144) (pair tested37145 (pair tested37146 tested37147))) (pair (pair tested37149 (pair tested37150 tested37151)) (pair tested37152 (pair tested37153 tested37154)))))) (pair (pair (pair (pair (pair tested37155 tested37156) (pair tested37157 (pair tested37158 tested37159))) (pair (pair tested37160 tested37161) (pair tested37162 (pair tested37163 tested37164)))) (pair (pair (pair tested37165 tested37166) (pair tested37168 (pair tested37169 tested37170))) (pair (pair tested37171 (pair tested37172 tested37174)) (pair tested37175 (pair tested37176 tested37177))))) (pair (pair (pair (pair tested37178 tested37179) (pair tested37180 (pair tested37181 tested37183))) (pair (pair tested37184 (pair tested37185 tested37186)) (pair tested37187 (pair tested37188 tested37189)))) (pair (pair (pair tested37190 tested37192) (pair tested37193 (pair tested37194 tested37195))) (pair (pair tested37196 (pair tested37198 tested37199)) (pair tested37200 (pair tested37201 tested37202))))))) (pair (pair (pair (pair (pair (pair tested37204 tested37205) (pair tested37206 (pair tested37207 tested37208))) (pair (pair tested37209 tested37210) (pair tested37211 (pair tested37212 tested37213)))) (pair (pair (pair tested37214 tested37215) (pair tested37216 (pair tested37217 tested37218))) (pair (pair tested37219 (pair tested37220 tested37221)) (pair tested37222 (pair tested37223 tested37224))))) (pair (pair (pair (pair tested37225 tested37226) (pair tested37228 (pair tested37229 tested37230))) (pair (pair tested37231 tested37232) (pair tested37233 (pair tested37234 tested37235)))) (pair (pair (pair tested37236 tested37237) (pair tested37239 (pair tested37240 tested37241))) (pair (pair tested37242 (pair tested37243 tested37244)) (pair tested37246 (pair tested37247 tested37248)))))) (pair (pair (pair (pair (pair tested37249 tested37250) (pair tested37252 (pair tested37253 tested37254))) (pair (pair tested37255 tested37256) (pair tested37257 (pair tested37258 tested37259)))) (pair (pair (pair tested37260 tested37261) (pair tested37262 (pair tested37264 tested37265))) (pair (pair tested37266 (pair tested37267 tested37268)) (pair tested37269 (pair tested37270 tested37271))))) (pair (pair (pair (pair tested37273 tested37274) (pair tested37275 (pair tested37276 tested37277))) (pair (pair tested37279 (pair tested37280 tested37281)) (pair tested37282 (pair tested37283 tested37284)))) (pair (pair (pair tested37285 tested37286) (pair tested37288 (pair tested37289 tested37290))) (pair (pair tested37291 (pair tested37292 tested37294)) (pair tested37295 (pair tested37296 tested37297))))))))

end A366724.Junco
#print axioms A366724.Junco.page37109

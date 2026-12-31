import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at4070 : batch kept 4070 2 = true := by decide +kernel
theorem tested4070 : Done 4070 4072 := lane at4070
theorem at4072 : job kept 4072 = true := by decide +kernel
theorem tested4072 : Done 4072 4073 := one at4072
theorem at4073 : job kept 4073 = true := by decide +kernel
theorem tested4073 : Done 4073 4074 := one at4073
theorem at4074 : job kept 4074 = true := by decide +kernel
theorem tested4074 : Done 4074 4075 := one at4074
theorem at4075 : job kept 4075 = true := by decide +kernel
theorem tested4075 : Done 4075 4076 := one at4075
theorem at4076 : batch kept 4076 2 = true := by decide +kernel
theorem tested4076 : Done 4076 4078 := lane at4076
theorem at4078 : batch kept 4078 2 = true := by decide +kernel
theorem tested4078 : Done 4078 4080 := lane at4078
theorem at4080 : job kept 4080 = true := by decide +kernel
theorem tested4080 : Done 4080 4081 := one at4080
theorem at4081p0 : part 4081 0 = true := by decide +kernel
theorem at4081p1 : part 4081 1 = true := by decide +kernel
theorem at4081p2 : part 4081 2 = true := by decide +kernel
theorem at4081p3 : part 4081 3 = true := by decide +kernel
theorem tested4081 : Done 4081 4082 := one (join at4081p0 at4081p1 at4081p2 at4081p3)
theorem at4082 : batch kept 4082 2 = true := by decide +kernel
theorem tested4082 : Done 4082 4084 := lane at4082
theorem at4084p0 : part 4084 0 = true := by decide +kernel
theorem at4084p1 : part 4084 1 = true := by decide +kernel
theorem at4084p2 : part 4084 2 = true := by decide +kernel
theorem at4084p3 : part 4084 3 = true := by decide +kernel
theorem tested4084 : Done 4084 4085 := one (join at4084p0 at4084p1 at4084p2 at4084p3)
theorem at4085 : batch kept 4085 2 = true := by decide +kernel
theorem tested4085 : Done 4085 4087 := lane at4085
theorem at4087 : batch kept 4087 2 = true := by decide +kernel
theorem tested4087 : Done 4087 4089 := lane at4087
theorem at4089p0 : part 4089 0 = true := by decide +kernel
theorem at4089p1 : part 4089 1 = true := by decide +kernel
theorem at4089p2 : part 4089 2 = true := by decide +kernel
theorem at4089p3 : part 4089 3 = true := by decide +kernel
theorem tested4089 : Done 4089 4090 := one (join at4089p0 at4089p1 at4089p2 at4089p3)
theorem at4090 : job kept 4090 = true := by decide +kernel
theorem tested4090 : Done 4090 4091 := one at4090
theorem at4091 : batch kept 4091 2 = true := by decide +kernel
theorem tested4091 : Done 4091 4093 := lane at4091
theorem at4093 : batch kept 4093 2 = true := by decide +kernel
theorem tested4093 : Done 4093 4095 := lane at4093
theorem at4095 : job kept 4095 = true := by decide +kernel
theorem tested4095 : Done 4095 4096 := one at4095
theorem at4096p0 : part 4096 0 = true := by decide +kernel
theorem at4096p1 : part 4096 1 = true := by decide +kernel
theorem at4096p2 : part 4096 2 = true := by decide +kernel
theorem at4096p3 : part 4096 3 = true := by decide +kernel
theorem tested4096 : Done 4096 4097 := one (join at4096p0 at4096p1 at4096p2 at4096p3)
theorem at4097 : batch kept 4097 2 = true := by decide +kernel
theorem tested4097 : Done 4097 4099 := lane at4097
theorem at4099 : job kept 4099 = true := by decide +kernel
theorem tested4099 : Done 4099 4100 := one at4099
theorem at4100 : job kept 4100 = true := by decide +kernel
theorem tested4100 : Done 4100 4101 := one at4100
theorem at4101 : job kept 4101 = true := by decide +kernel
theorem tested4101 : Done 4101 4102 := one at4101
theorem at4102 : batch kept 4102 2 = true := by decide +kernel
theorem tested4102 : Done 4102 4104 := lane at4102
theorem at4104 : job kept 4104 = true := by decide +kernel
theorem tested4104 : Done 4104 4105 := one at4104
theorem at4105p0 : part 4105 0 = true := by decide +kernel
theorem at4105p1 : part 4105 1 = true := by decide +kernel
theorem at4105p2 : part 4105 2 = true := by decide +kernel
theorem at4105p3 : part 4105 3 = true := by decide +kernel
theorem tested4105 : Done 4105 4106 := one (join at4105p0 at4105p1 at4105p2 at4105p3)
theorem at4106 : batch kept 4106 2 = true := by decide +kernel
theorem tested4106 : Done 4106 4108 := lane at4106
theorem at4108 : job kept 4108 = true := by decide +kernel
theorem tested4108 : Done 4108 4109 := one at4108
theorem at4109 : job kept 4109 = true := by decide +kernel
theorem tested4109 : Done 4109 4110 := one at4109
theorem at4110 : job kept 4110 = true := by decide +kernel
theorem tested4110 : Done 4110 4111 := one at4110
theorem at4111 : job kept 4111 = true := by decide +kernel
theorem tested4111 : Done 4111 4112 := one at4111
theorem at4112 : job kept 4112 = true := by decide +kernel
theorem tested4112 : Done 4112 4113 := one at4112
theorem at4113 : job kept 4113 = true := by decide +kernel
theorem tested4113 : Done 4113 4114 := one at4113
theorem at4114 : job kept 4114 = true := by decide +kernel
theorem tested4114 : Done 4114 4115 := one at4114
theorem at4115 : job kept 4115 = true := by decide +kernel
theorem tested4115 : Done 4115 4116 := one at4115
theorem at4116 : job kept 4116 = true := by decide +kernel
theorem tested4116 : Done 4116 4117 := one at4116
theorem at4117 : batch kept 4117 2 = true := by decide +kernel
theorem tested4117 : Done 4117 4119 := lane at4117
theorem at4119 : job kept 4119 = true := by decide +kernel
theorem tested4119 : Done 4119 4120 := one at4119
theorem at4120 : job kept 4120 = true := by decide +kernel
theorem tested4120 : Done 4120 4121 := one at4120
theorem at4121 : job kept 4121 = true := by decide +kernel
theorem tested4121 : Done 4121 4122 := one at4121
theorem at4122 : job kept 4122 = true := by decide +kernel
theorem tested4122 : Done 4122 4123 := one at4122
theorem at4123 : job kept 4123 = true := by decide +kernel
theorem tested4123 : Done 4123 4124 := one at4123
theorem at4124 : job kept 4124 = true := by decide +kernel
theorem tested4124 : Done 4124 4125 := one at4124
theorem at4125 : job kept 4125 = true := by decide +kernel
theorem tested4125 : Done 4125 4126 := one at4125
theorem at4126 : job kept 4126 = true := by decide +kernel
theorem tested4126 : Done 4126 4127 := one at4126
theorem at4127 : batch kept 4127 2 = true := by decide +kernel
theorem tested4127 : Done 4127 4129 := lane at4127
theorem at4129p0 : part 4129 0 = true := by decide +kernel
theorem at4129p1 : part 4129 1 = true := by decide +kernel
theorem at4129p2 : part 4129 2 = true := by decide +kernel
theorem at4129p3 : part 4129 3 = true := by decide +kernel
theorem tested4129 : Done 4129 4130 := one (join at4129p0 at4129p1 at4129p2 at4129p3)
theorem at4130 : batch kept 4130 2 = true := by decide +kernel
theorem tested4130 : Done 4130 4132 := lane at4130
theorem at4132p0 : part 4132 0 = true := by decide +kernel
theorem at4132p1 : part 4132 1 = true := by decide +kernel
theorem at4132p2 : part 4132 2 = true := by decide +kernel
theorem at4132p3 : part 4132 3 = true := by decide +kernel
theorem tested4132 : Done 4132 4133 := one (join at4132p0 at4132p1 at4132p2 at4132p3)
theorem at4133 : batch kept 4133 2 = true := by decide +kernel
theorem tested4133 : Done 4133 4135 := lane at4133
theorem at4135 : job kept 4135 = true := by decide +kernel
theorem tested4135 : Done 4135 4136 := one at4135
theorem at4136 : job kept 4136 = true := by decide +kernel
theorem tested4136 : Done 4136 4137 := one at4136
theorem at4137 : job kept 4137 = true := by decide +kernel
theorem tested4137 : Done 4137 4138 := one at4137
theorem at4138 : job kept 4138 = true := by decide +kernel
theorem tested4138 : Done 4138 4139 := one at4138
theorem at4139 : job kept 4139 = true := by decide +kernel
theorem tested4139 : Done 4139 4140 := one at4139
theorem at4140 : job kept 4140 = true := by decide +kernel
theorem tested4140 : Done 4140 4141 := one at4140
theorem at4141 : batch kept 4141 2 = true := by decide +kernel
theorem tested4141 : Done 4141 4143 := lane at4141
theorem at4143 : job kept 4143 = true := by decide +kernel
theorem tested4143 : Done 4143 4144 := one at4143
theorem at4144p0 : part 4144 0 = true := by decide +kernel
theorem at4144p1 : part 4144 1 = true := by decide +kernel
theorem at4144p2 : part 4144 2 = true := by decide +kernel
theorem at4144p3 : part 4144 3 = true := by decide +kernel
theorem tested4144 : Done 4144 4145 := one (join at4144p0 at4144p1 at4144p2 at4144p3)
theorem at4145 : job kept 4145 = true := by decide +kernel
theorem tested4145 : Done 4145 4146 := one at4145
theorem at4146 : job kept 4146 = true := by decide +kernel
theorem tested4146 : Done 4146 4147 := one at4146
theorem at4147 : batch kept 4147 2 = true := by decide +kernel
theorem tested4147 : Done 4147 4149 := lane at4147
theorem at4149 : job kept 4149 = true := by decide +kernel
theorem tested4149 : Done 4149 4150 := one at4149
theorem at4150 : job kept 4150 = true := by decide +kernel
theorem tested4150 : Done 4150 4151 := one at4150
theorem at4151 : job kept 4151 = true := by decide +kernel
theorem tested4151 : Done 4151 4152 := one at4151
theorem at4152 : job kept 4152 = true := by decide +kernel
theorem tested4152 : Done 4152 4153 := one at4152
theorem at4153p0 : part 4153 0 = true := by decide +kernel
theorem at4153p1 : part 4153 1 = true := by decide +kernel
theorem at4153p2 : part 4153 2 = true := by decide +kernel
theorem at4153p3 : part 4153 3 = true := by decide +kernel
theorem tested4153 : Done 4153 4154 := one (join at4153p0 at4153p1 at4153p2 at4153p3)
theorem at4154 : batch kept 4154 2 = true := by decide +kernel
theorem tested4154 : Done 4154 4156 := lane at4154
theorem at4156p0 : part 4156 0 = true := by decide +kernel
theorem at4156p1 : part 4156 1 = true := by decide +kernel
theorem at4156p2 : part 4156 2 = true := by decide +kernel
theorem at4156p3 : part 4156 3 = true := by decide +kernel
theorem tested4156 : Done 4156 4157 := one (join at4156p0 at4156p1 at4156p2 at4156p3)
theorem at4157 : batch kept 4157 2 = true := by decide +kernel
theorem tested4157 : Done 4157 4159 := lane at4157
theorem at4159 : job kept 4159 = true := by decide +kernel
theorem tested4159 : Done 4159 4160 := one at4159
theorem at4160 : job kept 4160 = true := by decide +kernel
theorem tested4160 : Done 4160 4161 := one at4160
theorem at4161 : job kept 4161 = true := by decide +kernel
theorem tested4161 : Done 4161 4162 := one at4161
theorem at4162 : batch kept 4162 2 = true := by decide +kernel
theorem tested4162 : Done 4162 4164 := lane at4162
theorem at4164p0 : part 4164 0 = true := by decide +kernel
theorem at4164p1 : part 4164 1 = true := by decide +kernel
theorem at4164p2 : part 4164 2 = true := by decide +kernel
theorem at4164p3 : part 4164 3 = true := by decide +kernel
theorem tested4164 : Done 4164 4165 := one (join at4164p0 at4164p1 at4164p2 at4164p3)
theorem at4165 : job kept 4165 = true := by decide +kernel
theorem tested4165 : Done 4165 4166 := one at4165
theorem at4166 : batch kept 4166 2 = true := by decide +kernel
theorem tested4166 : Done 4166 4168 := lane at4166
theorem at4168 : job kept 4168 = true := by decide +kernel
theorem tested4168 : Done 4168 4169 := one at4168
theorem at4169 : job kept 4169 = true := by decide +kernel
theorem tested4169 : Done 4169 4170 := one at4169
theorem at4170 : job kept 4170 = true := by decide +kernel
theorem tested4170 : Done 4170 4171 := one at4170
theorem at4171 : job kept 4171 = true := by decide +kernel
theorem tested4171 : Done 4171 4172 := one at4171
theorem at4172 : batch kept 4172 2 = true := by decide +kernel
theorem tested4172 : Done 4172 4174 := lane at4172
theorem at4174p0 : part 4174 0 = true := by decide +kernel
theorem at4174p1 : part 4174 1 = true := by decide +kernel
theorem at4174p2 : part 4174 2 = true := by decide +kernel
theorem at4174p3 : part 4174 3 = true := by decide +kernel
theorem tested4174 : Done 4174 4175 := one (join at4174p0 at4174p1 at4174p2 at4174p3)
theorem at4175 : job kept 4175 = true := by decide +kernel
theorem tested4175 : Done 4175 4176 := one at4175
theorem at4176 : job kept 4176 = true := by decide +kernel
theorem tested4176 : Done 4176 4177 := one at4176
theorem at4177 : job kept 4177 = true := by decide +kernel
theorem tested4177 : Done 4177 4178 := one at4177
theorem at4178 : batch kept 4178 2 = true := by decide +kernel
theorem tested4178 : Done 4178 4180 := lane at4178
theorem at4180p0 : part 4180 0 = true := by decide +kernel
theorem at4180p1 : part 4180 1 = true := by decide +kernel
theorem at4180p2 : part 4180 2 = true := by decide +kernel
theorem at4180p3 : part 4180 3 = true := by decide +kernel
theorem tested4180 : Done 4180 4181 := one (join at4180p0 at4180p1 at4180p2 at4180p3)
theorem at4181 : batch kept 4181 2 = true := by decide +kernel
theorem tested4181 : Done 4181 4183 := lane at4181
theorem at4183 : batch kept 4183 2 = true := by decide +kernel
theorem tested4183 : Done 4183 4185 := lane at4183
theorem at4185p0 : part 4185 0 = true := by decide +kernel
theorem at4185p1 : part 4185 1 = true := by decide +kernel
theorem at4185p2 : part 4185 2 = true := by decide +kernel
theorem at4185p3 : part 4185 3 = true := by decide +kernel
theorem tested4185 : Done 4185 4186 := one (join at4185p0 at4185p1 at4185p2 at4185p3)
theorem at4186 : job kept 4186 = true := by decide +kernel
theorem tested4186 : Done 4186 4187 := one at4186
theorem at4187 : job kept 4187 = true := by decide +kernel
theorem tested4187 : Done 4187 4188 := one at4187
theorem at4188 : job kept 4188 = true := by decide +kernel
theorem tested4188 : Done 4188 4189 := one at4188
theorem at4189 : batch kept 4189 2 = true := by decide +kernel
theorem tested4189 : Done 4189 4191 := lane at4189
theorem at4191 : job kept 4191 = true := by decide +kernel
theorem tested4191 : Done 4191 4192 := one at4191
theorem at4192 : job kept 4192 = true := by decide +kernel
theorem tested4192 : Done 4192 4193 := one at4192
theorem at4193 : job kept 4193 = true := by decide +kernel
theorem tested4193 : Done 4193 4194 := one at4193
theorem at4194 : job kept 4194 = true := by decide +kernel
theorem tested4194 : Done 4194 4195 := one at4194
theorem at4195 : job kept 4195 = true := by decide +kernel
theorem tested4195 : Done 4195 4196 := one at4195
theorem at4196 : batch kept 4196 2 = true := by decide +kernel
theorem tested4196 : Done 4196 4198 := lane at4196
theorem at4198 : job kept 4198 = true := by decide +kernel
theorem tested4198 : Done 4198 4199 := one at4198
theorem at4199 : job kept 4199 = true := by decide +kernel
theorem tested4199 : Done 4199 4200 := one at4199
theorem at4200 : job kept 4200 = true := by decide +kernel
theorem tested4200 : Done 4200 4201 := one at4200
theorem at4201p0 : part 4201 0 = true := by decide +kernel
theorem at4201p1 : part 4201 1 = true := by decide +kernel
theorem at4201p2 : part 4201 2 = true := by decide +kernel
theorem at4201p3 : part 4201 3 = true := by decide +kernel
theorem tested4201 : Done 4201 4202 := one (join at4201p0 at4201p1 at4201p2 at4201p3)
theorem at4202 : batch kept 4202 2 = true := by decide +kernel
theorem tested4202 : Done 4202 4204 := lane at4202
theorem at4204p0 : part 4204 0 = true := by decide +kernel
theorem at4204p1 : part 4204 1 = true := by decide +kernel
theorem at4204p2 : part 4204 2 = true := by decide +kernel
theorem at4204p3 : part 4204 3 = true := by decide +kernel
theorem tested4204 : Done 4204 4205 := one (join at4204p0 at4204p1 at4204p2 at4204p3)
theorem at4205 : job kept 4205 = true := by decide +kernel
theorem tested4205 : Done 4205 4206 := one at4205
theorem at4206 : job kept 4206 = true := by decide +kernel
theorem tested4206 : Done 4206 4207 := one at4206
theorem at4207 : batch kept 4207 2 = true := by decide +kernel
theorem tested4207 : Done 4207 4209 := lane at4207
theorem at4209p0 : part 4209 0 = true := by decide +kernel
theorem at4209p1 : part 4209 1 = true := by decide +kernel
theorem at4209p2 : part 4209 2 = true := by decide +kernel
theorem at4209p3 : part 4209 3 = true := by decide +kernel
theorem tested4209 : Done 4209 4210 := one (join at4209p0 at4209p1 at4209p2 at4209p3)
theorem at4210 : job kept 4210 = true := by decide +kernel
theorem tested4210 : Done 4210 4211 := one at4210
theorem at4211 : batch kept 4211 2 = true := by decide +kernel
theorem tested4211 : Done 4211 4213 := lane at4211
theorem at4213 : batch kept 4213 2 = true := by decide +kernel
theorem tested4213 : Done 4213 4215 := lane at4213
theorem at4215 : job kept 4215 = true := by decide +kernel
theorem tested4215 : Done 4215 4216 := one at4215
theorem at4216p0 : part 4216 0 = true := by decide +kernel
theorem at4216p1 : part 4216 1 = true := by decide +kernel
theorem at4216p2 : part 4216 2 = true := by decide +kernel
theorem at4216p3 : part 4216 3 = true := by decide +kernel
theorem tested4216 : Done 4216 4217 := one (join at4216p0 at4216p1 at4216p2 at4216p3)
theorem at4217 : batch kept 4217 2 = true := by decide +kernel
theorem tested4217 : Done 4217 4219 := lane at4217
theorem at4219 : job kept 4219 = true := by decide +kernel
theorem tested4219 : Done 4219 4220 := one at4219
theorem at4220 : batch kept 4220 2 = true := by decide +kernel
theorem tested4220 : Done 4220 4222 := lane at4220
theorem at4222 : job kept 4222 = true := by decide +kernel
theorem tested4222 : Done 4222 4223 := one at4222
theorem at4223 : job kept 4223 = true := by decide +kernel
theorem tested4223 : Done 4223 4224 := one at4223
theorem at4224 : job kept 4224 = true := by decide +kernel
theorem tested4224 : Done 4224 4225 := one at4224
theorem at4225p0 : part 4225 0 = true := by decide +kernel
theorem at4225p1 : part 4225 1 = true := by decide +kernel
theorem at4225p2 : part 4225 2 = true := by decide +kernel
theorem at4225p3 : part 4225 3 = true := by decide +kernel
theorem tested4225 : Done 4225 4226 := one (join at4225p0 at4225p1 at4225p2 at4225p3)
theorem at4226 : batch kept 4226 2 = true := by decide +kernel
theorem tested4226 : Done 4226 4228 := lane at4226
theorem at4228 : job kept 4228 = true := by decide +kernel
theorem tested4228 : Done 4228 4229 := one at4228
theorem at4229 : job kept 4229 = true := by decide +kernel
theorem tested4229 : Done 4229 4230 := one at4229
theorem at4230 : job kept 4230 = true := by decide +kernel
theorem tested4230 : Done 4230 4231 := one at4230
theorem at4231 : job kept 4231 = true := by decide +kernel
theorem tested4231 : Done 4231 4232 := one at4231
theorem at4232 : job kept 4232 = true := by decide +kernel
theorem tested4232 : Done 4232 4233 := one at4232
theorem at4233 : job kept 4233 = true := by decide +kernel
theorem tested4233 : Done 4233 4234 := one at4233
theorem at4234p0 : part 4234 0 = true := by decide +kernel
theorem at4234p1 : part 4234 1 = true := by decide +kernel
theorem at4234p2 : part 4234 2 = true := by decide +kernel
theorem at4234p3 : part 4234 3 = true := by decide +kernel
theorem tested4234 : Done 4234 4235 := one (join at4234p0 at4234p1 at4234p2 at4234p3)
theorem at4235 : job kept 4235 = true := by decide +kernel
theorem tested4235 : Done 4235 4236 := one at4235
theorem at4236p0 : part 4236 0 = true := by decide +kernel
theorem at4236p1 : part 4236 1 = true := by decide +kernel
theorem at4236p2 : part 4236 2 = true := by decide +kernel
theorem at4236p3 : part 4236 3 = true := by decide +kernel
theorem tested4236 : Done 4236 4237 := one (join at4236p0 at4236p1 at4236p2 at4236p3)
theorem at4237 : batch kept 4237 2 = true := by decide +kernel
theorem tested4237 : Done 4237 4239 := lane at4237
theorem at4239 : job kept 4239 = true := by decide +kernel
theorem tested4239 : Done 4239 4240 := one at4239
theorem at4240 : job kept 4240 = true := by decide +kernel
theorem tested4240 : Done 4240 4241 := one at4240
theorem at4241 : job kept 4241 = true := by decide +kernel
theorem tested4241 : Done 4241 4242 := one at4241
theorem at4242 : job kept 4242 = true := by decide +kernel
theorem tested4242 : Done 4242 4243 := one at4242
theorem at4243 : job kept 4243 = true := by decide +kernel
theorem tested4243 : Done 4243 4244 := one at4243
theorem at4244 : job kept 4244 = true := by decide +kernel
theorem tested4244 : Done 4244 4245 := one at4244
theorem at4245 : job kept 4245 = true := by decide +kernel
theorem tested4245 : Done 4245 4246 := one at4245
theorem at4246 : job kept 4246 = true := by decide +kernel
theorem tested4246 : Done 4246 4247 := one at4246
theorem at4247 : job kept 4247 = true := by decide +kernel
theorem tested4247 : Done 4247 4248 := one at4247
theorem at4248 : job kept 4248 = true := by decide +kernel
theorem tested4248 : Done 4248 4249 := one at4248
theorem at4249p0 : part 4249 0 = true := by decide +kernel
theorem at4249p1 : part 4249 1 = true := by decide +kernel
theorem at4249p2 : part 4249 2 = true := by decide +kernel
theorem at4249p3 : part 4249 3 = true := by decide +kernel
theorem tested4249 : Done 4249 4250 := one (join at4249p0 at4249p1 at4249p2 at4249p3)
theorem at4250 : job kept 4250 = true := by decide +kernel
theorem tested4250 : Done 4250 4251 := one at4250
theorem at4251 : job kept 4251 = true := by decide +kernel
theorem tested4251 : Done 4251 4252 := one at4251
theorem at4252 : job kept 4252 = true := by decide +kernel
theorem tested4252 : Done 4252 4253 := one at4252
theorem at4253 : job kept 4253 = true := by decide +kernel
theorem tested4253 : Done 4253 4254 := one at4253
theorem at4254 : job kept 4254 = true := by decide +kernel
theorem tested4254 : Done 4254 4255 := one at4254
theorem at4255 : job kept 4255 = true := by decide +kernel
theorem tested4255 : Done 4255 4256 := one at4255
theorem at4256 : job kept 4256 = true := by decide +kernel
theorem tested4256 : Done 4256 4257 := one at4256
theorem at4257 : job kept 4257 = true := by decide +kernel
theorem tested4257 : Done 4257 4258 := one at4257
theorem at4258 : job kept 4258 = true := by decide +kernel
theorem tested4258 : Done 4258 4259 := one at4258
theorem at4259 : job kept 4259 = true := by decide +kernel
theorem tested4259 : Done 4259 4260 := one at4259
theorem at4260 : job kept 4260 = true := by decide +kernel
theorem tested4260 : Done 4260 4261 := one at4260
theorem at4261 : job kept 4261 = true := by decide +kernel
theorem tested4261 : Done 4261 4262 := one at4261
theorem at4262 : batch kept 4262 2 = true := by decide +kernel
theorem tested4262 : Done 4262 4264 := lane at4262
theorem at4264p0 : part 4264 0 = true := by decide +kernel
theorem at4264p1 : part 4264 1 = true := by decide +kernel
theorem at4264p2 : part 4264 2 = true := by decide +kernel
theorem at4264p3 : part 4264 3 = true := by decide +kernel
theorem tested4264 : Done 4264 4265 := one (join at4264p0 at4264p1 at4264p2 at4264p3)
theorem at4265 : job kept 4265 = true := by decide +kernel
theorem tested4265 : Done 4265 4266 := one at4265
theorem at4266 : job kept 4266 = true := by decide +kernel
theorem tested4266 : Done 4266 4267 := one at4266
theorem at4267 : batch kept 4267 2 = true := by decide +kernel
theorem tested4267 : Done 4267 4269 := lane at4267
theorem at4269 : job kept 4269 = true := by decide +kernel
theorem tested4269 : Done 4269 4270 := one at4269
theorem at4270 : job kept 4270 = true := by decide +kernel
theorem tested4270 : Done 4270 4271 := one at4270
theorem at4271 : job kept 4271 = true := by decide +kernel
theorem tested4271 : Done 4271 4272 := one at4271
theorem at4272 : job kept 4272 = true := by decide +kernel
theorem tested4272 : Done 4272 4273 := one at4272
theorem at4273 : job kept 4273 = true := by decide +kernel
theorem tested4273 : Done 4273 4274 := one at4273
theorem at4274 : batch kept 4274 2 = true := by decide +kernel
theorem tested4274 : Done 4274 4276 := lane at4274
theorem at4276p0 : part 4276 0 = true := by decide +kernel
theorem at4276p1 : part 4276 1 = true := by decide +kernel
theorem at4276p2 : part 4276 2 = true := by decide +kernel
theorem at4276p3 : part 4276 3 = true := by decide +kernel
theorem tested4276 : Done 4276 4277 := one (join at4276p0 at4276p1 at4276p2 at4276p3)
theorem at4277 : batch kept 4277 2 = true := by decide +kernel
theorem tested4277 : Done 4277 4279 := lane at4277
theorem at4279 : job kept 4279 = true := by decide +kernel
theorem tested4279 : Done 4279 4280 := one at4279
theorem at4280 : job kept 4280 = true := by decide +kernel
theorem tested4280 : Done 4280 4281 := one at4280
theorem at4281p0 : part 4281 0 = true := by decide +kernel
theorem at4281p1 : part 4281 1 = true := by decide +kernel
theorem at4281p2 : part 4281 2 = true := by decide +kernel
theorem at4281p3 : part 4281 3 = true := by decide +kernel
theorem tested4281 : Done 4281 4282 := one (join at4281p0 at4281p1 at4281p2 at4281p3)
theorem at4282 : batch kept 4282 2 = true := by decide +kernel
theorem tested4282 : Done 4282 4284 := lane at4282
theorem at4284 : job kept 4284 = true := by decide +kernel
theorem tested4284 : Done 4284 4285 := one at4284
theorem at4285 : job kept 4285 = true := by decide +kernel
theorem tested4285 : Done 4285 4286 := one at4285
theorem at4286 : batch kept 4286 2 = true := by decide +kernel
theorem tested4286 : Done 4286 4288 := lane at4286
theorem at4288 : job kept 4288 = true := by decide +kernel
theorem tested4288 : Done 4288 4289 := one at4288
theorem at4289 : job kept 4289 = true := by decide +kernel
theorem tested4289 : Done 4289 4290 := one at4289
theorem at4290 : job kept 4290 = true := by decide +kernel
theorem tested4290 : Done 4290 4291 := one at4290
theorem at4291 : job kept 4291 = true := by decide +kernel
theorem tested4291 : Done 4291 4292 := one at4291
theorem at4292 : batch kept 4292 2 = true := by decide +kernel
theorem tested4292 : Done 4292 4294 := lane at4292
theorem at4294 : job kept 4294 = true := by decide +kernel
theorem tested4294 : Done 4294 4295 := one at4294
theorem at4295 : job kept 4295 = true := by decide +kernel
theorem tested4295 : Done 4295 4296 := one at4295
theorem at4296 : job kept 4296 = true := by decide +kernel
theorem tested4296 : Done 4296 4297 := one at4296
theorem at4297p0 : part 4297 0 = true := by decide +kernel
theorem at4297p1 : part 4297 1 = true := by decide +kernel
theorem at4297p2 : part 4297 2 = true := by decide +kernel
theorem at4297p3 : part 4297 3 = true := by decide +kernel
theorem tested4297 : Done 4297 4298 := one (join at4297p0 at4297p1 at4297p2 at4297p3)
theorem at4298 : job kept 4298 = true := by decide +kernel
theorem tested4298 : Done 4298 4299 := one at4298
theorem at4299 : job kept 4299 = true := by decide +kernel
theorem tested4299 : Done 4299 4300 := one at4299
theorem at4300p0 : part 4300 0 = true := by decide +kernel
theorem at4300p1 : part 4300 1 = true := by decide +kernel
theorem at4300p2 : part 4300 2 = true := by decide +kernel
theorem at4300p3 : part 4300 3 = true := by decide +kernel
theorem tested4300 : Done 4300 4301 := one (join at4300p0 at4300p1 at4300p2 at4300p3)
theorem at4301 : batch kept 4301 3 = true := by decide +kernel
theorem tested4301 : Done 4301 4304 := lane at4301
theorem at4304 : job kept 4304 = true := by decide +kernel
theorem tested4304 : Done 4304 4305 := one at4304
theorem at4305 : job kept 4305 = true := by decide +kernel
theorem tested4305 : Done 4305 4306 := one at4305
theorem at4306p0 : part 4306 0 = true := by decide +kernel
theorem at4306p1 : part 4306 1 = true := by decide +kernel
theorem at4306p2 : part 4306 2 = true := by decide +kernel
theorem at4306p3 : part 4306 3 = true := by decide +kernel
theorem tested4306 : Done 4306 4307 := one (join at4306p0 at4306p1 at4306p2 at4306p3)
theorem at4307 : job kept 4307 = true := by decide +kernel
theorem tested4307 : Done 4307 4308 := one at4307
theorem at4308 : job kept 4308 = true := by decide +kernel
theorem tested4308 : Done 4308 4309 := one at4308
theorem at4309 : job kept 4309 = true := by decide +kernel
theorem tested4309 : Done 4309 4310 := one at4309
theorem at4310 : batch kept 4310 2 = true := by decide +kernel
theorem tested4310 : Done 4310 4312 := lane at4310
theorem at4312 : job kept 4312 = true := by decide +kernel
theorem tested4312 : Done 4312 4313 := one at4312
theorem at4313 : job kept 4313 = true := by decide +kernel
theorem tested4313 : Done 4313 4314 := one at4313
theorem at4314 : job kept 4314 = true := by decide +kernel
theorem tested4314 : Done 4314 4315 := one at4314
theorem at4315 : job kept 4315 = true := by decide +kernel
theorem tested4315 : Done 4315 4316 := one at4315
theorem at4316 : batch kept 4316 2 = true := by decide +kernel
theorem tested4316 : Done 4316 4318 := lane at4316
theorem at4318 : job kept 4318 = true := by decide +kernel
theorem tested4318 : Done 4318 4319 := one at4318
theorem at4319 : job kept 4319 = true := by decide +kernel
theorem tested4319 : Done 4319 4320 := one at4319
theorem at4320 : job kept 4320 = true := by decide +kernel
theorem tested4320 : Done 4320 4321 := one at4320
theorem at4321p0 : part 4321 0 = true := by decide +kernel
theorem at4321p1 : part 4321 1 = true := by decide +kernel
theorem at4321p2 : part 4321 2 = true := by decide +kernel
theorem at4321p3 : part 4321 3 = true := by decide +kernel
theorem tested4321 : Done 4321 4322 := one (join at4321p0 at4321p1 at4321p2 at4321p3)
theorem at4322 : batch kept 4322 2 = true := by decide +kernel
theorem tested4322 : Done 4322 4324 := lane at4322
theorem at4324p0 : part 4324 0 = true := by decide +kernel
theorem at4324p1 : part 4324 1 = true := by decide +kernel
theorem at4324p2 : part 4324 2 = true := by decide +kernel
theorem at4324p3 : part 4324 3 = true := by decide +kernel
theorem tested4324 : Done 4324 4325 := one (join at4324p0 at4324p1 at4324p2 at4324p3)
theorem at4325 : job kept 4325 = true := by decide +kernel
theorem tested4325 : Done 4325 4326 := one at4325
theorem at4326 : job kept 4326 = true := by decide +kernel
theorem tested4326 : Done 4326 4327 := one at4326

theorem page4070 : Done 4070 4327 :=
  (pair (pair (pair (pair (pair (pair (pair tested4070 (pair tested4072 tested4073)) (pair tested4074 (pair tested4075 tested4076))) (pair (pair tested4078 (pair tested4080 tested4081)) (pair (pair tested4082 tested4084) (pair tested4085 tested4087)))) (pair (pair (pair tested4089 (pair tested4090 tested4091)) (pair tested4093 (pair tested4095 tested4096))) (pair (pair tested4097 (pair tested4099 tested4100)) (pair (pair tested4101 tested4102) (pair tested4104 tested4105))))) (pair (pair (pair (pair tested4106 (pair tested4108 tested4109)) (pair tested4110 (pair tested4111 tested4112))) (pair (pair tested4113 (pair tested4114 tested4115)) (pair (pair tested4116 tested4117) (pair tested4119 tested4120)))) (pair (pair (pair tested4121 (pair tested4122 tested4123)) (pair tested4124 (pair tested4125 tested4126))) (pair (pair tested4127 (pair tested4129 tested4130)) (pair (pair tested4132 tested4133) (pair tested4135 tested4136)))))) (pair (pair (pair (pair (pair tested4137 (pair tested4138 tested4139)) (pair tested4140 (pair tested4141 tested4143))) (pair (pair tested4144 (pair tested4145 tested4146)) (pair (pair tested4147 tested4149) (pair tested4150 tested4151)))) (pair (pair (pair tested4152 (pair tested4153 tested4154)) (pair tested4156 (pair tested4157 tested4159))) (pair (pair tested4160 (pair tested4161 tested4162)) (pair (pair tested4164 tested4165) (pair tested4166 tested4168))))) (pair (pair (pair (pair tested4169 (pair tested4170 tested4171)) (pair tested4172 (pair tested4174 tested4175))) (pair (pair tested4176 (pair tested4177 tested4178)) (pair (pair tested4180 tested4181) (pair tested4183 tested4185)))) (pair (pair (pair tested4186 (pair tested4187 tested4188)) (pair (pair tested4189 tested4191) (pair tested4192 tested4193))) (pair (pair tested4194 (pair tested4195 tested4196)) (pair (pair tested4198 tested4199) (pair tested4200 tested4201))))))) (pair (pair (pair (pair (pair (pair tested4202 (pair tested4204 tested4205)) (pair tested4206 (pair tested4207 tested4209))) (pair (pair tested4210 (pair tested4211 tested4213)) (pair (pair tested4215 tested4216) (pair tested4217 tested4219)))) (pair (pair (pair tested4220 (pair tested4222 tested4223)) (pair tested4224 (pair tested4225 tested4226))) (pair (pair tested4228 (pair tested4229 tested4230)) (pair (pair tested4231 tested4232) (pair tested4233 tested4234))))) (pair (pair (pair (pair tested4235 (pair tested4236 tested4237)) (pair tested4239 (pair tested4240 tested4241))) (pair (pair tested4242 (pair tested4243 tested4244)) (pair (pair tested4245 tested4246) (pair tested4247 tested4248)))) (pair (pair (pair tested4249 (pair tested4250 tested4251)) (pair tested4252 (pair tested4253 tested4254))) (pair (pair tested4255 (pair tested4256 tested4257)) (pair (pair tested4258 tested4259) (pair tested4260 tested4261)))))) (pair (pair (pair (pair (pair tested4262 (pair tested4264 tested4265)) (pair tested4266 (pair tested4267 tested4269))) (pair (pair tested4270 (pair tested4271 tested4272)) (pair (pair tested4273 tested4274) (pair tested4276 tested4277)))) (pair (pair (pair tested4279 (pair tested4280 tested4281)) (pair tested4282 (pair tested4284 tested4285))) (pair (pair tested4286 (pair tested4288 tested4289)) (pair (pair tested4290 tested4291) (pair tested4292 tested4294))))) (pair (pair (pair (pair tested4295 (pair tested4296 tested4297)) (pair tested4298 (pair tested4299 tested4300))) (pair (pair tested4301 (pair tested4304 tested4305)) (pair (pair tested4306 tested4307) (pair tested4308 tested4309)))) (pair (pair (pair tested4310 (pair tested4312 tested4313)) (pair (pair tested4314 tested4315) (pair tested4316 tested4318))) (pair (pair tested4319 (pair tested4320 tested4321)) (pair (pair tested4322 tested4324) (pair tested4325 tested4326))))))))

end A366724.Junco
#print axioms A366724.Junco.page4070

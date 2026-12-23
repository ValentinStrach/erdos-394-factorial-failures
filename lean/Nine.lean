module
public import Pem394.Cert

/-! Kernel count of the certified residues modulo 9! = 362880, in blocks of 1024. -/

@[expose] public section
namespace Pem394
theorem nine_b0 : cnt 9 0 1024 = 214 := by decide +kernel
theorem nine_b1 : cnt 9 1024 1024 = 210 := by decide +kernel
theorem nine_b2 : cnt 9 2048 1024 = 217 := by decide +kernel
theorem nine_b3 : cnt 9 3072 1024 = 219 := by decide +kernel
theorem nine_b4 : cnt 9 4096 1024 = 216 := by decide +kernel
theorem nine_b5 : cnt 9 5120 1024 = 207 := by decide +kernel
theorem nine_b6 : cnt 9 6144 1024 = 216 := by decide +kernel
theorem nine_b7 : cnt 9 7168 1024 = 220 := by decide +kernel
theorem nine_b8 : cnt 9 8192 1024 = 217 := by decide +kernel
theorem nine_b9 : cnt 9 9216 1024 = 210 := by decide +kernel
theorem nine_b10 : cnt 9 10240 1024 = 214 := by decide +kernel
theorem nine_b11 : cnt 9 11264 1024 = 222 := by decide +kernel
theorem nine_b12 : cnt 9 12288 1024 = 211 := by decide +kernel
theorem nine_b13 : cnt 9 13312 1024 = 208 := by decide +kernel
theorem nine_b14 : cnt 9 14336 1024 = 218 := by decide +kernel
theorem nine_b15 : cnt 9 15360 1024 = 204 := by decide +kernel
theorem nine_b16 : cnt 9 16384 1024 = 219 := by decide +kernel
theorem nine_b17 : cnt 9 17408 1024 = 218 := by decide +kernel
theorem nine_b18 : cnt 9 18432 1024 = 214 := by decide +kernel
theorem nine_b19 : cnt 9 19456 1024 = 208 := by decide +kernel
theorem nine_b20 : cnt 9 20480 1024 = 217 := by decide +kernel
theorem nine_b21 : cnt 9 21504 1024 = 219 := by decide +kernel
theorem nine_b22 : cnt 9 22528 1024 = 215 := by decide +kernel
theorem nine_b23 : cnt 9 23552 1024 = 215 := by decide +kernel
theorem nine_b24 : cnt 9 24576 1024 = 209 := by decide +kernel
theorem nine_b25 : cnt 9 25600 1024 = 214 := by decide +kernel
theorem nine_b26 : cnt 9 26624 1024 = 217 := by decide +kernel
theorem nine_b27 : cnt 9 27648 1024 = 209 := by decide +kernel
theorem nine_b28 : cnt 9 28672 1024 = 219 := by decide +kernel
theorem nine_b29 : cnt 9 29696 1024 = 211 := by decide +kernel
theorem nine_b30 : cnt 9 30720 1024 = 215 := by decide +kernel
theorem nine_b31 : cnt 9 31744 1024 = 219 := by decide +kernel
theorem nine_b32 : cnt 9 32768 1024 = 212 := by decide +kernel
theorem nine_b33 : cnt 9 33792 1024 = 215 := by decide +kernel
theorem nine_b34 : cnt 9 34816 1024 = 212 := by decide +kernel
theorem nine_b35 : cnt 9 35840 1024 = 222 := by decide +kernel
theorem nine_b36 : cnt 9 36864 1024 = 213 := by decide +kernel
theorem nine_b37 : cnt 9 37888 1024 = 214 := by decide +kernel
theorem nine_b38 : cnt 9 38912 1024 = 216 := by decide +kernel
theorem nine_b39 : cnt 9 39936 1024 = 217 := by decide +kernel
theorem nine_b40 : cnt 9 40960 1024 = 211 := by decide +kernel
theorem nine_b41 : cnt 9 41984 1024 = 216 := by decide +kernel
theorem nine_b42 : cnt 9 43008 1024 = 215 := by decide +kernel
theorem nine_b43 : cnt 9 44032 1024 = 208 := by decide +kernel
theorem nine_b44 : cnt 9 45056 1024 = 214 := by decide +kernel
theorem nine_b45 : cnt 9 46080 1024 = 218 := by decide +kernel
theorem nine_b46 : cnt 9 47104 1024 = 216 := by decide +kernel
theorem nine_b47 : cnt 9 48128 1024 = 214 := by decide +kernel
theorem nine_b48 : cnt 9 49152 1024 = 216 := by decide +kernel
theorem nine_b49 : cnt 9 50176 1024 = 215 := by decide +kernel
theorem nine_b50 : cnt 9 51200 1024 = 212 := by decide +kernel
theorem nine_b51 : cnt 9 52224 1024 = 212 := by decide +kernel
theorem nine_b52 : cnt 9 53248 1024 = 216 := by decide +kernel
theorem nine_b53 : cnt 9 54272 1024 = 222 := by decide +kernel
theorem nine_b54 : cnt 9 55296 1024 = 214 := by decide +kernel
theorem nine_b55 : cnt 9 56320 1024 = 211 := by decide +kernel
theorem nine_b56 : cnt 9 57344 1024 = 217 := by decide +kernel
theorem nine_b57 : cnt 9 58368 1024 = 211 := by decide +kernel
theorem nine_b58 : cnt 9 59392 1024 = 216 := by decide +kernel
theorem nine_b59 : cnt 9 60416 1024 = 217 := by decide +kernel
theorem nine_b60 : cnt 9 61440 1024 = 208 := by decide +kernel
theorem nine_b61 : cnt 9 62464 1024 = 218 := by decide +kernel
theorem nine_b62 : cnt 9 63488 1024 = 218 := by decide +kernel
theorem nine_b63 : cnt 9 64512 1024 = 212 := by decide +kernel
theorem nine_b64 : cnt 9 65536 1024 = 213 := by decide +kernel
theorem nine_b65 : cnt 9 66560 1024 = 215 := by decide +kernel
theorem nine_b66 : cnt 9 67584 1024 = 219 := by decide +kernel
theorem nine_b67 : cnt 9 68608 1024 = 213 := by decide +kernel
theorem nine_b68 : cnt 9 69632 1024 = 214 := by decide +kernel
theorem nine_b69 : cnt 9 70656 1024 = 209 := by decide +kernel
theorem nine_b70 : cnt 9 71680 1024 = 221 := by decide +kernel
theorem nine_b71 : cnt 9 72704 1024 = 218 := by decide +kernel
theorem nine_b72 : cnt 9 73728 1024 = 206 := by decide +kernel
theorem nine_b73 : cnt 9 74752 1024 = 218 := by decide +kernel
theorem nine_b74 : cnt 9 75776 1024 = 211 := by decide +kernel
theorem nine_b75 : cnt 9 76800 1024 = 212 := by decide +kernel
theorem nine_b76 : cnt 9 77824 1024 = 223 := by decide +kernel
theorem nine_b77 : cnt 9 78848 1024 = 209 := by decide +kernel
theorem nine_b78 : cnt 9 79872 1024 = 213 := by decide +kernel
theorem nine_b79 : cnt 9 80896 1024 = 214 := by decide +kernel
theorem nine_b80 : cnt 9 81920 1024 = 222 := by decide +kernel
theorem nine_b81 : cnt 9 82944 1024 = 211 := by decide +kernel
theorem nine_b82 : cnt 9 83968 1024 = 215 := by decide +kernel
theorem nine_b83 : cnt 9 84992 1024 = 213 := by decide +kernel
theorem nine_b84 : cnt 9 86016 1024 = 215 := by decide +kernel
theorem nine_b85 : cnt 9 87040 1024 = 217 := by decide +kernel
theorem nine_b86 : cnt 9 88064 1024 = 205 := by decide +kernel
theorem nine_b87 : cnt 9 89088 1024 = 220 := by decide +kernel
theorem nine_b88 : cnt 9 90112 1024 = 211 := by decide +kernel
theorem nine_b89 : cnt 9 91136 1024 = 216 := by decide +kernel
theorem nine_b90 : cnt 9 92160 1024 = 218 := by decide +kernel
theorem nine_b91 : cnt 9 93184 1024 = 215 := by decide +kernel
theorem nine_b92 : cnt 9 94208 1024 = 215 := by decide +kernel
theorem nine_b93 : cnt 9 95232 1024 = 212 := by decide +kernel
theorem nine_b94 : cnt 9 96256 1024 = 216 := by decide +kernel
theorem nine_b95 : cnt 9 97280 1024 = 216 := by decide +kernel
theorem nine_b96 : cnt 9 98304 1024 = 210 := by decide +kernel
theorem nine_b97 : cnt 9 99328 1024 = 219 := by decide +kernel
theorem nine_b98 : cnt 9 100352 1024 = 217 := by decide +kernel
theorem nine_b99 : cnt 9 101376 1024 = 212 := by decide +kernel
theorem nine_b100 : cnt 9 102400 1024 = 214 := by decide +kernel
theorem nine_b101 : cnt 9 103424 1024 = 215 := by decide +kernel
theorem nine_b102 : cnt 9 104448 1024 = 210 := by decide +kernel
theorem nine_b103 : cnt 9 105472 1024 = 213 := by decide +kernel
theorem nine_b104 : cnt 9 106496 1024 = 224 := by decide +kernel
theorem nine_b105 : cnt 9 107520 1024 = 211 := by decide +kernel
theorem nine_b106 : cnt 9 108544 1024 = 215 := by decide +kernel
theorem nine_b107 : cnt 9 109568 1024 = 215 := by decide +kernel
theorem nine_b108 : cnt 9 110592 1024 = 214 := by decide +kernel
theorem nine_b109 : cnt 9 111616 1024 = 213 := by decide +kernel
theorem nine_b110 : cnt 9 112640 1024 = 213 := by decide +kernel
theorem nine_b111 : cnt 9 113664 1024 = 213 := by decide +kernel
theorem nine_b112 : cnt 9 114688 1024 = 219 := by decide +kernel
theorem nine_b113 : cnt 9 115712 1024 = 215 := by decide +kernel
theorem nine_b114 : cnt 9 116736 1024 = 206 := by decide +kernel
theorem nine_b115 : cnt 9 117760 1024 = 219 := by decide +kernel
theorem nine_b116 : cnt 9 118784 1024 = 217 := by decide +kernel
theorem nine_b117 : cnt 9 119808 1024 = 213 := by decide +kernel
theorem nine_b118 : cnt 9 120832 1024 = 219 := by decide +kernel
theorem nine_b119 : cnt 9 121856 1024 = 213 := by decide +kernel
theorem nine_b120 : cnt 9 122880 1024 = 212 := by decide +kernel
theorem nine_b121 : cnt 9 123904 1024 = 221 := by decide +kernel
theorem nine_b122 : cnt 9 124928 1024 = 208 := by decide +kernel
theorem nine_b123 : cnt 9 125952 1024 = 216 := by decide +kernel
theorem nine_b124 : cnt 9 126976 1024 = 213 := by decide +kernel
theorem nine_b125 : cnt 9 128000 1024 = 220 := by decide +kernel
theorem nine_b126 : cnt 9 129024 1024 = 211 := by decide +kernel
theorem nine_b127 : cnt 9 130048 1024 = 215 := by decide +kernel
theorem nine_b128 : cnt 9 131072 1024 = 211 := by decide +kernel
theorem nine_b129 : cnt 9 132096 1024 = 218 := by decide +kernel
theorem nine_b130 : cnt 9 133120 1024 = 221 := by decide +kernel
theorem nine_b131 : cnt 9 134144 1024 = 205 := by decide +kernel
theorem nine_b132 : cnt 9 135168 1024 = 217 := by decide +kernel
theorem nine_b133 : cnt 9 136192 1024 = 211 := by decide +kernel
theorem nine_b134 : cnt 9 137216 1024 = 216 := by decide +kernel
theorem nine_b135 : cnt 9 138240 1024 = 217 := by decide +kernel
theorem nine_b136 : cnt 9 139264 1024 = 216 := by decide +kernel
theorem nine_b137 : cnt 9 140288 1024 = 209 := by decide +kernel
theorem nine_b138 : cnt 9 141312 1024 = 214 := by decide +kernel
theorem nine_b139 : cnt 9 142336 1024 = 215 := by decide +kernel
theorem nine_b140 : cnt 9 143360 1024 = 218 := by decide +kernel
theorem nine_b141 : cnt 9 144384 1024 = 211 := by decide +kernel
theorem nine_b142 : cnt 9 145408 1024 = 214 := by decide +kernel
theorem nine_b143 : cnt 9 146432 1024 = 217 := by decide +kernel
theorem nine_b144 : cnt 9 147456 1024 = 214 := by decide +kernel
theorem nine_b145 : cnt 9 148480 1024 = 209 := by decide +kernel
theorem nine_b146 : cnt 9 149504 1024 = 219 := by decide +kernel
theorem nine_b147 : cnt 9 150528 1024 = 212 := by decide +kernel
theorem nine_b148 : cnt 9 151552 1024 = 213 := by decide +kernel
theorem nine_b149 : cnt 9 152576 1024 = 222 := by decide +kernel
theorem nine_b150 : cnt 9 153600 1024 = 210 := by decide +kernel
theorem nine_b151 : cnt 9 154624 1024 = 218 := by decide +kernel
theorem nine_b152 : cnt 9 155648 1024 = 213 := by decide +kernel
theorem nine_b153 : cnt 9 156672 1024 = 214 := by decide +kernel
theorem nine_b154 : cnt 9 157696 1024 = 217 := by decide +kernel
theorem nine_b155 : cnt 9 158720 1024 = 213 := by decide +kernel
theorem nine_b156 : cnt 9 159744 1024 = 216 := by decide +kernel
theorem nine_b157 : cnt 9 160768 1024 = 214 := by decide +kernel
theorem nine_b158 : cnt 9 161792 1024 = 214 := by decide +kernel
theorem nine_b159 : cnt 9 162816 1024 = 213 := by decide +kernel
theorem nine_b160 : cnt 9 163840 1024 = 216 := by decide +kernel
theorem nine_b161 : cnt 9 164864 1024 = 216 := by decide +kernel
theorem nine_b162 : cnt 9 165888 1024 = 210 := by decide +kernel
theorem nine_b163 : cnt 9 166912 1024 = 219 := by decide +kernel
theorem nine_b164 : cnt 9 167936 1024 = 215 := by decide +kernel
theorem nine_b165 : cnt 9 168960 1024 = 214 := by decide +kernel
theorem nine_b166 : cnt 9 169984 1024 = 220 := by decide +kernel
theorem nine_b167 : cnt 9 171008 1024 = 208 := by decide +kernel
theorem nine_b168 : cnt 9 172032 1024 = 218 := by decide +kernel
theorem nine_b169 : cnt 9 173056 1024 = 214 := by decide +kernel
theorem nine_b170 : cnt 9 174080 1024 = 214 := by decide +kernel
theorem nine_b171 : cnt 9 175104 1024 = 214 := by decide +kernel
theorem nine_b172 : cnt 9 176128 1024 = 216 := by decide +kernel
theorem nine_b173 : cnt 9 177152 1024 = 211 := by decide +kernel
theorem nine_b174 : cnt 9 178176 1024 = 217 := by decide +kernel
theorem nine_b175 : cnt 9 179200 1024 = 217 := by decide +kernel
theorem nine_b176 : cnt 9 180224 1024 = 208 := by decide +kernel
theorem nine_b177 : cnt 9 181248 1024 = 217 := by decide +kernel
theorem nine_b178 : cnt 9 182272 1024 = 213 := by decide +kernel
theorem nine_b179 : cnt 9 183296 1024 = 218 := by decide +kernel
theorem nine_b180 : cnt 9 184320 1024 = 217 := by decide +kernel
theorem nine_b181 : cnt 9 185344 1024 = 210 := by decide +kernel
theorem nine_b182 : cnt 9 186368 1024 = 212 := by decide +kernel
theorem nine_b183 : cnt 9 187392 1024 = 220 := by decide +kernel
theorem nine_b184 : cnt 9 188416 1024 = 213 := by decide +kernel
theorem nine_b185 : cnt 9 189440 1024 = 216 := by decide +kernel
theorem nine_b186 : cnt 9 190464 1024 = 213 := by decide +kernel
theorem nine_b187 : cnt 9 191488 1024 = 214 := by decide +kernel
theorem nine_b188 : cnt 9 192512 1024 = 217 := by decide +kernel
theorem nine_b189 : cnt 9 193536 1024 = 219 := by decide +kernel
theorem nine_b190 : cnt 9 194560 1024 = 205 := by decide +kernel
theorem nine_b191 : cnt 9 195584 1024 = 214 := by decide +kernel
theorem nine_b192 : cnt 9 196608 1024 = 213 := by decide +kernel
theorem nine_b193 : cnt 9 197632 1024 = 216 := by decide +kernel
theorem nine_b194 : cnt 9 198656 1024 = 218 := by decide +kernel
theorem nine_b195 : cnt 9 199680 1024 = 210 := by decide +kernel
theorem nine_b196 : cnt 9 200704 1024 = 215 := by decide +kernel
theorem nine_b197 : cnt 9 201728 1024 = 214 := by decide +kernel
theorem nine_b198 : cnt 9 202752 1024 = 217 := by decide +kernel
theorem nine_b199 : cnt 9 203776 1024 = 216 := by decide +kernel
theorem nine_b200 : cnt 9 204800 1024 = 216 := by decide +kernel
theorem nine_b201 : cnt 9 205824 1024 = 209 := by decide +kernel
theorem nine_b202 : cnt 9 206848 1024 = 215 := by decide +kernel
theorem nine_b203 : cnt 9 207872 1024 = 215 := by decide +kernel
theorem nine_b204 : cnt 9 208896 1024 = 209 := by decide +kernel
theorem nine_b205 : cnt 9 209920 1024 = 216 := by decide +kernel
theorem nine_b206 : cnt 9 210944 1024 = 217 := by decide +kernel
theorem nine_b207 : cnt 9 211968 1024 = 211 := by decide +kernel
theorem nine_b208 : cnt 9 212992 1024 = 218 := by decide +kernel
theorem nine_b209 : cnt 9 214016 1024 = 215 := by decide +kernel
theorem nine_b210 : cnt 9 215040 1024 = 214 := by decide +kernel
theorem nine_b211 : cnt 9 216064 1024 = 220 := by decide +kernel
theorem nine_b212 : cnt 9 217088 1024 = 210 := by decide +kernel
theorem nine_b213 : cnt 9 218112 1024 = 219 := by decide +kernel
theorem nine_b214 : cnt 9 219136 1024 = 215 := by decide +kernel
theorem nine_b215 : cnt 9 220160 1024 = 215 := by decide +kernel
theorem nine_b216 : cnt 9 221184 1024 = 208 := by decide +kernel
theorem nine_b217 : cnt 9 222208 1024 = 216 := by decide +kernel
theorem nine_b218 : cnt 9 223232 1024 = 215 := by decide +kernel
theorem nine_b219 : cnt 9 224256 1024 = 214 := by decide +kernel
theorem nine_b220 : cnt 9 225280 1024 = 212 := by decide +kernel
theorem nine_b221 : cnt 9 226304 1024 = 212 := by decide +kernel
theorem nine_b222 : cnt 9 227328 1024 = 218 := by decide +kernel
theorem nine_b223 : cnt 9 228352 1024 = 217 := by decide +kernel
theorem nine_b224 : cnt 9 229376 1024 = 218 := by decide +kernel
theorem nine_b225 : cnt 9 230400 1024 = 215 := by decide +kernel
theorem nine_b226 : cnt 9 231424 1024 = 211 := by decide +kernel
theorem nine_b227 : cnt 9 232448 1024 = 215 := by decide +kernel
theorem nine_b228 : cnt 9 233472 1024 = 219 := by decide +kernel
theorem nine_b229 : cnt 9 234496 1024 = 206 := by decide +kernel
theorem nine_b230 : cnt 9 235520 1024 = 221 := by decide +kernel
theorem nine_b231 : cnt 9 236544 1024 = 215 := by decide +kernel
theorem nine_b232 : cnt 9 237568 1024 = 214 := by decide +kernel
theorem nine_b233 : cnt 9 238592 1024 = 216 := by decide +kernel
theorem nine_b234 : cnt 9 239616 1024 = 215 := by decide +kernel
theorem nine_b235 : cnt 9 240640 1024 = 209 := by decide +kernel
theorem nine_b236 : cnt 9 241664 1024 = 215 := by decide +kernel
theorem nine_b237 : cnt 9 242688 1024 = 217 := by decide +kernel
theorem nine_b238 : cnt 9 243712 1024 = 213 := by decide +kernel
theorem nine_b239 : cnt 9 244736 1024 = 218 := by decide +kernel
theorem nine_b240 : cnt 9 245760 1024 = 208 := by decide +kernel
theorem nine_b241 : cnt 9 246784 1024 = 219 := by decide +kernel
theorem nine_b242 : cnt 9 247808 1024 = 218 := by decide +kernel
theorem nine_b243 : cnt 9 248832 1024 = 213 := by decide +kernel
theorem nine_b244 : cnt 9 249856 1024 = 212 := by decide +kernel
theorem nine_b245 : cnt 9 250880 1024 = 217 := by decide +kernel
theorem nine_b246 : cnt 9 251904 1024 = 213 := by decide +kernel
theorem nine_b247 : cnt 9 252928 1024 = 217 := by decide +kernel
theorem nine_b248 : cnt 9 253952 1024 = 217 := by decide +kernel
theorem nine_b249 : cnt 9 254976 1024 = 208 := by decide +kernel
theorem nine_b250 : cnt 9 256000 1024 = 214 := by decide +kernel
theorem nine_b251 : cnt 9 257024 1024 = 217 := by decide +kernel
theorem nine_b252 : cnt 9 258048 1024 = 207 := by decide +kernel
theorem nine_b253 : cnt 9 259072 1024 = 220 := by decide +kernel
theorem nine_b254 : cnt 9 260096 1024 = 214 := by decide +kernel
theorem nine_b255 : cnt 9 261120 1024 = 213 := by decide +kernel
theorem nine_b256 : cnt 9 262144 1024 = 217 := by decide +kernel
theorem nine_b257 : cnt 9 263168 1024 = 212 := by decide +kernel
theorem nine_b258 : cnt 9 264192 1024 = 216 := by decide +kernel
theorem nine_b259 : cnt 9 265216 1024 = 217 := by decide +kernel
theorem nine_b260 : cnt 9 266240 1024 = 216 := by decide +kernel
theorem nine_b261 : cnt 9 267264 1024 = 208 := by decide +kernel
theorem nine_b262 : cnt 9 268288 1024 = 219 := by decide +kernel
theorem nine_b263 : cnt 9 269312 1024 = 211 := by decide +kernel
theorem nine_b264 : cnt 9 270336 1024 = 213 := by decide +kernel
theorem nine_b265 : cnt 9 271360 1024 = 218 := by decide +kernel
theorem nine_b266 : cnt 9 272384 1024 = 213 := by decide +kernel
theorem nine_b267 : cnt 9 273408 1024 = 217 := by decide +kernel
theorem nine_b268 : cnt 9 274432 1024 = 214 := by decide +kernel
theorem nine_b269 : cnt 9 275456 1024 = 217 := by decide +kernel
theorem nine_b270 : cnt 9 276480 1024 = 216 := by decide +kernel
theorem nine_b271 : cnt 9 277504 1024 = 209 := by decide +kernel
theorem nine_b272 : cnt 9 278528 1024 = 216 := by decide +kernel
theorem nine_b273 : cnt 9 279552 1024 = 220 := by decide +kernel
theorem nine_b274 : cnt 9 280576 1024 = 214 := by decide +kernel
theorem nine_b275 : cnt 9 281600 1024 = 208 := by decide +kernel
theorem nine_b276 : cnt 9 282624 1024 = 213 := by decide +kernel
theorem nine_b277 : cnt 9 283648 1024 = 219 := by decide +kernel
theorem nine_b278 : cnt 9 284672 1024 = 216 := by decide +kernel
theorem nine_b279 : cnt 9 285696 1024 = 210 := by decide +kernel
theorem nine_b280 : cnt 9 286720 1024 = 213 := by decide +kernel
theorem nine_b281 : cnt 9 287744 1024 = 216 := by decide +kernel
theorem nine_b282 : cnt 9 288768 1024 = 217 := by decide +kernel
theorem nine_b283 : cnt 9 289792 1024 = 215 := by decide +kernel
theorem nine_b284 : cnt 9 290816 1024 = 219 := by decide +kernel
theorem nine_b285 : cnt 9 291840 1024 = 205 := by decide +kernel
theorem nine_b286 : cnt 9 292864 1024 = 220 := by decide +kernel
theorem nine_b287 : cnt 9 293888 1024 = 217 := by decide +kernel
theorem nine_b288 : cnt 9 294912 1024 = 209 := by decide +kernel
theorem nine_b289 : cnt 9 295936 1024 = 214 := by decide +kernel
theorem nine_b290 : cnt 9 296960 1024 = 216 := by decide +kernel
theorem nine_b291 : cnt 9 297984 1024 = 213 := by decide +kernel
theorem nine_b292 : cnt 9 299008 1024 = 217 := by decide +kernel
theorem nine_b293 : cnt 9 300032 1024 = 217 := by decide +kernel
theorem nine_b294 : cnt 9 301056 1024 = 211 := by decide +kernel
theorem nine_b295 : cnt 9 302080 1024 = 216 := by decide +kernel
theorem nine_b296 : cnt 9 303104 1024 = 218 := by decide +kernel
theorem nine_b297 : cnt 9 304128 1024 = 208 := by decide +kernel
theorem nine_b298 : cnt 9 305152 1024 = 217 := by decide +kernel
theorem nine_b299 : cnt 9 306176 1024 = 214 := by decide +kernel
theorem nine_b300 : cnt 9 307200 1024 = 213 := by decide +kernel
theorem nine_b301 : cnt 9 308224 1024 = 220 := by decide +kernel
theorem nine_b302 : cnt 9 309248 1024 = 212 := by decide +kernel
theorem nine_b303 : cnt 9 310272 1024 = 214 := by decide +kernel
theorem nine_b304 : cnt 9 311296 1024 = 215 := by decide +kernel
theorem nine_b305 : cnt 9 312320 1024 = 219 := by decide +kernel
theorem nine_b306 : cnt 9 313344 1024 = 210 := by decide +kernel
theorem nine_b307 : cnt 9 314368 1024 = 220 := by decide +kernel
theorem nine_b308 : cnt 9 315392 1024 = 212 := by decide +kernel
theorem nine_b309 : cnt 9 316416 1024 = 214 := by decide +kernel
theorem nine_b310 : cnt 9 317440 1024 = 210 := by decide +kernel
theorem nine_b311 : cnt 9 318464 1024 = 213 := by decide +kernel
theorem nine_b312 : cnt 9 319488 1024 = 216 := by decide +kernel
theorem nine_b313 : cnt 9 320512 1024 = 213 := by decide +kernel
theorem nine_b314 : cnt 9 321536 1024 = 214 := by decide +kernel
theorem nine_b315 : cnt 9 322560 1024 = 216 := by decide +kernel
theorem nine_b316 : cnt 9 323584 1024 = 213 := by decide +kernel
theorem nine_b317 : cnt 9 324608 1024 = 211 := by decide +kernel
theorem nine_b318 : cnt 9 325632 1024 = 219 := by decide +kernel
theorem nine_b319 : cnt 9 326656 1024 = 218 := by decide +kernel
theorem nine_b320 : cnt 9 327680 1024 = 208 := by decide +kernel
theorem nine_b321 : cnt 9 328704 1024 = 216 := by decide +kernel
theorem nine_b322 : cnt 9 329728 1024 = 215 := by decide +kernel
theorem nine_b323 : cnt 9 330752 1024 = 215 := by decide +kernel
theorem nine_b324 : cnt 9 331776 1024 = 214 := by decide +kernel
theorem nine_b325 : cnt 9 332800 1024 = 214 := by decide +kernel
theorem nine_b326 : cnt 9 333824 1024 = 218 := by decide +kernel
theorem nine_b327 : cnt 9 334848 1024 = 214 := by decide +kernel
theorem nine_b328 : cnt 9 335872 1024 = 214 := by decide +kernel
theorem nine_b329 : cnt 9 336896 1024 = 220 := by decide +kernel
theorem nine_b330 : cnt 9 337920 1024 = 207 := by decide +kernel
theorem nine_b331 : cnt 9 338944 1024 = 217 := by decide +kernel
theorem nine_b332 : cnt 9 339968 1024 = 220 := by decide +kernel
theorem nine_b333 : cnt 9 340992 1024 = 211 := by decide +kernel
theorem nine_b334 : cnt 9 342016 1024 = 211 := by decide +kernel
theorem nine_b335 : cnt 9 343040 1024 = 214 := by decide +kernel
theorem nine_b336 : cnt 9 344064 1024 = 219 := by decide +kernel
theorem nine_b337 : cnt 9 345088 1024 = 215 := by decide +kernel
theorem nine_b338 : cnt 9 346112 1024 = 213 := by decide +kernel
theorem nine_b339 : cnt 9 347136 1024 = 209 := by decide +kernel
theorem nine_b340 : cnt 9 348160 1024 = 218 := by decide +kernel
theorem nine_b341 : cnt 9 349184 1024 = 221 := by decide +kernel
theorem nine_b342 : cnt 9 350208 1024 = 210 := by decide +kernel
theorem nine_b343 : cnt 9 351232 1024 = 218 := by decide +kernel
theorem nine_b344 : cnt 9 352256 1024 = 211 := by decide +kernel
theorem nine_b345 : cnt 9 353280 1024 = 215 := by decide +kernel
theorem nine_b346 : cnt 9 354304 1024 = 221 := by decide +kernel
theorem nine_b347 : cnt 9 355328 1024 = 207 := by decide +kernel
theorem nine_b348 : cnt 9 356352 1024 = 214 := by decide +kernel
theorem nine_b349 : cnt 9 357376 1024 = 215 := by decide +kernel
theorem nine_b350 : cnt 9 358400 1024 = 220 := by decide +kernel
theorem nine_b351 : cnt 9 359424 1024 = 211 := by decide +kernel
theorem nine_b352 : cnt 9 360448 1024 = 216 := by decide +kernel
theorem nine_b353 : cnt 9 361472 1024 = 210 := by decide +kernel
theorem nine_b354 : cnt 9 362496 384 = 84 := by decide +kernel
theorem nine_p0 : cnt 9 0 0 = 0 := rfl
theorem nine_p1 : cnt 9 0 1024 = 214 := by
  rw [show (1024 : ℕ) = 0 + 1024 from rfl, cnt_add, nine_p0, show (0 + 0 : ℕ) = 0 from rfl, nine_b0]
theorem nine_p2 : cnt 9 0 2048 = 424 := by
  rw [show (2048 : ℕ) = 1024 + 1024 from rfl, cnt_add, nine_p1, show (0 + 1024 : ℕ) = 1024 from rfl, nine_b1]
theorem nine_p3 : cnt 9 0 3072 = 641 := by
  rw [show (3072 : ℕ) = 2048 + 1024 from rfl, cnt_add, nine_p2, show (0 + 2048 : ℕ) = 2048 from rfl, nine_b2]
theorem nine_p4 : cnt 9 0 4096 = 860 := by
  rw [show (4096 : ℕ) = 3072 + 1024 from rfl, cnt_add, nine_p3, show (0 + 3072 : ℕ) = 3072 from rfl, nine_b3]
theorem nine_p5 : cnt 9 0 5120 = 1076 := by
  rw [show (5120 : ℕ) = 4096 + 1024 from rfl, cnt_add, nine_p4, show (0 + 4096 : ℕ) = 4096 from rfl, nine_b4]
theorem nine_p6 : cnt 9 0 6144 = 1283 := by
  rw [show (6144 : ℕ) = 5120 + 1024 from rfl, cnt_add, nine_p5, show (0 + 5120 : ℕ) = 5120 from rfl, nine_b5]
theorem nine_p7 : cnt 9 0 7168 = 1499 := by
  rw [show (7168 : ℕ) = 6144 + 1024 from rfl, cnt_add, nine_p6, show (0 + 6144 : ℕ) = 6144 from rfl, nine_b6]
theorem nine_p8 : cnt 9 0 8192 = 1719 := by
  rw [show (8192 : ℕ) = 7168 + 1024 from rfl, cnt_add, nine_p7, show (0 + 7168 : ℕ) = 7168 from rfl, nine_b7]
theorem nine_p9 : cnt 9 0 9216 = 1936 := by
  rw [show (9216 : ℕ) = 8192 + 1024 from rfl, cnt_add, nine_p8, show (0 + 8192 : ℕ) = 8192 from rfl, nine_b8]
theorem nine_p10 : cnt 9 0 10240 = 2146 := by
  rw [show (10240 : ℕ) = 9216 + 1024 from rfl, cnt_add, nine_p9, show (0 + 9216 : ℕ) = 9216 from rfl, nine_b9]
theorem nine_p11 : cnt 9 0 11264 = 2360 := by
  rw [show (11264 : ℕ) = 10240 + 1024 from rfl, cnt_add, nine_p10, show (0 + 10240 : ℕ) = 10240 from rfl, nine_b10]
theorem nine_p12 : cnt 9 0 12288 = 2582 := by
  rw [show (12288 : ℕ) = 11264 + 1024 from rfl, cnt_add, nine_p11, show (0 + 11264 : ℕ) = 11264 from rfl, nine_b11]
theorem nine_p13 : cnt 9 0 13312 = 2793 := by
  rw [show (13312 : ℕ) = 12288 + 1024 from rfl, cnt_add, nine_p12, show (0 + 12288 : ℕ) = 12288 from rfl, nine_b12]
theorem nine_p14 : cnt 9 0 14336 = 3001 := by
  rw [show (14336 : ℕ) = 13312 + 1024 from rfl, cnt_add, nine_p13, show (0 + 13312 : ℕ) = 13312 from rfl, nine_b13]
theorem nine_p15 : cnt 9 0 15360 = 3219 := by
  rw [show (15360 : ℕ) = 14336 + 1024 from rfl, cnt_add, nine_p14, show (0 + 14336 : ℕ) = 14336 from rfl, nine_b14]
theorem nine_p16 : cnt 9 0 16384 = 3423 := by
  rw [show (16384 : ℕ) = 15360 + 1024 from rfl, cnt_add, nine_p15, show (0 + 15360 : ℕ) = 15360 from rfl, nine_b15]
theorem nine_p17 : cnt 9 0 17408 = 3642 := by
  rw [show (17408 : ℕ) = 16384 + 1024 from rfl, cnt_add, nine_p16, show (0 + 16384 : ℕ) = 16384 from rfl, nine_b16]
theorem nine_p18 : cnt 9 0 18432 = 3860 := by
  rw [show (18432 : ℕ) = 17408 + 1024 from rfl, cnt_add, nine_p17, show (0 + 17408 : ℕ) = 17408 from rfl, nine_b17]
theorem nine_p19 : cnt 9 0 19456 = 4074 := by
  rw [show (19456 : ℕ) = 18432 + 1024 from rfl, cnt_add, nine_p18, show (0 + 18432 : ℕ) = 18432 from rfl, nine_b18]
theorem nine_p20 : cnt 9 0 20480 = 4282 := by
  rw [show (20480 : ℕ) = 19456 + 1024 from rfl, cnt_add, nine_p19, show (0 + 19456 : ℕ) = 19456 from rfl, nine_b19]
theorem nine_p21 : cnt 9 0 21504 = 4499 := by
  rw [show (21504 : ℕ) = 20480 + 1024 from rfl, cnt_add, nine_p20, show (0 + 20480 : ℕ) = 20480 from rfl, nine_b20]
theorem nine_p22 : cnt 9 0 22528 = 4718 := by
  rw [show (22528 : ℕ) = 21504 + 1024 from rfl, cnt_add, nine_p21, show (0 + 21504 : ℕ) = 21504 from rfl, nine_b21]
theorem nine_p23 : cnt 9 0 23552 = 4933 := by
  rw [show (23552 : ℕ) = 22528 + 1024 from rfl, cnt_add, nine_p22, show (0 + 22528 : ℕ) = 22528 from rfl, nine_b22]
theorem nine_p24 : cnt 9 0 24576 = 5148 := by
  rw [show (24576 : ℕ) = 23552 + 1024 from rfl, cnt_add, nine_p23, show (0 + 23552 : ℕ) = 23552 from rfl, nine_b23]
theorem nine_p25 : cnt 9 0 25600 = 5357 := by
  rw [show (25600 : ℕ) = 24576 + 1024 from rfl, cnt_add, nine_p24, show (0 + 24576 : ℕ) = 24576 from rfl, nine_b24]
theorem nine_p26 : cnt 9 0 26624 = 5571 := by
  rw [show (26624 : ℕ) = 25600 + 1024 from rfl, cnt_add, nine_p25, show (0 + 25600 : ℕ) = 25600 from rfl, nine_b25]
theorem nine_p27 : cnt 9 0 27648 = 5788 := by
  rw [show (27648 : ℕ) = 26624 + 1024 from rfl, cnt_add, nine_p26, show (0 + 26624 : ℕ) = 26624 from rfl, nine_b26]
theorem nine_p28 : cnt 9 0 28672 = 5997 := by
  rw [show (28672 : ℕ) = 27648 + 1024 from rfl, cnt_add, nine_p27, show (0 + 27648 : ℕ) = 27648 from rfl, nine_b27]
theorem nine_p29 : cnt 9 0 29696 = 6216 := by
  rw [show (29696 : ℕ) = 28672 + 1024 from rfl, cnt_add, nine_p28, show (0 + 28672 : ℕ) = 28672 from rfl, nine_b28]
theorem nine_p30 : cnt 9 0 30720 = 6427 := by
  rw [show (30720 : ℕ) = 29696 + 1024 from rfl, cnt_add, nine_p29, show (0 + 29696 : ℕ) = 29696 from rfl, nine_b29]
theorem nine_p31 : cnt 9 0 31744 = 6642 := by
  rw [show (31744 : ℕ) = 30720 + 1024 from rfl, cnt_add, nine_p30, show (0 + 30720 : ℕ) = 30720 from rfl, nine_b30]
theorem nine_p32 : cnt 9 0 32768 = 6861 := by
  rw [show (32768 : ℕ) = 31744 + 1024 from rfl, cnt_add, nine_p31, show (0 + 31744 : ℕ) = 31744 from rfl, nine_b31]
theorem nine_p33 : cnt 9 0 33792 = 7073 := by
  rw [show (33792 : ℕ) = 32768 + 1024 from rfl, cnt_add, nine_p32, show (0 + 32768 : ℕ) = 32768 from rfl, nine_b32]
theorem nine_p34 : cnt 9 0 34816 = 7288 := by
  rw [show (34816 : ℕ) = 33792 + 1024 from rfl, cnt_add, nine_p33, show (0 + 33792 : ℕ) = 33792 from rfl, nine_b33]
theorem nine_p35 : cnt 9 0 35840 = 7500 := by
  rw [show (35840 : ℕ) = 34816 + 1024 from rfl, cnt_add, nine_p34, show (0 + 34816 : ℕ) = 34816 from rfl, nine_b34]
theorem nine_p36 : cnt 9 0 36864 = 7722 := by
  rw [show (36864 : ℕ) = 35840 + 1024 from rfl, cnt_add, nine_p35, show (0 + 35840 : ℕ) = 35840 from rfl, nine_b35]
theorem nine_p37 : cnt 9 0 37888 = 7935 := by
  rw [show (37888 : ℕ) = 36864 + 1024 from rfl, cnt_add, nine_p36, show (0 + 36864 : ℕ) = 36864 from rfl, nine_b36]
theorem nine_p38 : cnt 9 0 38912 = 8149 := by
  rw [show (38912 : ℕ) = 37888 + 1024 from rfl, cnt_add, nine_p37, show (0 + 37888 : ℕ) = 37888 from rfl, nine_b37]
theorem nine_p39 : cnt 9 0 39936 = 8365 := by
  rw [show (39936 : ℕ) = 38912 + 1024 from rfl, cnt_add, nine_p38, show (0 + 38912 : ℕ) = 38912 from rfl, nine_b38]
theorem nine_p40 : cnt 9 0 40960 = 8582 := by
  rw [show (40960 : ℕ) = 39936 + 1024 from rfl, cnt_add, nine_p39, show (0 + 39936 : ℕ) = 39936 from rfl, nine_b39]
theorem nine_p41 : cnt 9 0 41984 = 8793 := by
  rw [show (41984 : ℕ) = 40960 + 1024 from rfl, cnt_add, nine_p40, show (0 + 40960 : ℕ) = 40960 from rfl, nine_b40]
theorem nine_p42 : cnt 9 0 43008 = 9009 := by
  rw [show (43008 : ℕ) = 41984 + 1024 from rfl, cnt_add, nine_p41, show (0 + 41984 : ℕ) = 41984 from rfl, nine_b41]
theorem nine_p43 : cnt 9 0 44032 = 9224 := by
  rw [show (44032 : ℕ) = 43008 + 1024 from rfl, cnt_add, nine_p42, show (0 + 43008 : ℕ) = 43008 from rfl, nine_b42]
theorem nine_p44 : cnt 9 0 45056 = 9432 := by
  rw [show (45056 : ℕ) = 44032 + 1024 from rfl, cnt_add, nine_p43, show (0 + 44032 : ℕ) = 44032 from rfl, nine_b43]
theorem nine_p45 : cnt 9 0 46080 = 9646 := by
  rw [show (46080 : ℕ) = 45056 + 1024 from rfl, cnt_add, nine_p44, show (0 + 45056 : ℕ) = 45056 from rfl, nine_b44]
theorem nine_p46 : cnt 9 0 47104 = 9864 := by
  rw [show (47104 : ℕ) = 46080 + 1024 from rfl, cnt_add, nine_p45, show (0 + 46080 : ℕ) = 46080 from rfl, nine_b45]
theorem nine_p47 : cnt 9 0 48128 = 10080 := by
  rw [show (48128 : ℕ) = 47104 + 1024 from rfl, cnt_add, nine_p46, show (0 + 47104 : ℕ) = 47104 from rfl, nine_b46]
theorem nine_p48 : cnt 9 0 49152 = 10294 := by
  rw [show (49152 : ℕ) = 48128 + 1024 from rfl, cnt_add, nine_p47, show (0 + 48128 : ℕ) = 48128 from rfl, nine_b47]
theorem nine_p49 : cnt 9 0 50176 = 10510 := by
  rw [show (50176 : ℕ) = 49152 + 1024 from rfl, cnt_add, nine_p48, show (0 + 49152 : ℕ) = 49152 from rfl, nine_b48]
theorem nine_p50 : cnt 9 0 51200 = 10725 := by
  rw [show (51200 : ℕ) = 50176 + 1024 from rfl, cnt_add, nine_p49, show (0 + 50176 : ℕ) = 50176 from rfl, nine_b49]
theorem nine_p51 : cnt 9 0 52224 = 10937 := by
  rw [show (52224 : ℕ) = 51200 + 1024 from rfl, cnt_add, nine_p50, show (0 + 51200 : ℕ) = 51200 from rfl, nine_b50]
theorem nine_p52 : cnt 9 0 53248 = 11149 := by
  rw [show (53248 : ℕ) = 52224 + 1024 from rfl, cnt_add, nine_p51, show (0 + 52224 : ℕ) = 52224 from rfl, nine_b51]
theorem nine_p53 : cnt 9 0 54272 = 11365 := by
  rw [show (54272 : ℕ) = 53248 + 1024 from rfl, cnt_add, nine_p52, show (0 + 53248 : ℕ) = 53248 from rfl, nine_b52]
theorem nine_p54 : cnt 9 0 55296 = 11587 := by
  rw [show (55296 : ℕ) = 54272 + 1024 from rfl, cnt_add, nine_p53, show (0 + 54272 : ℕ) = 54272 from rfl, nine_b53]
theorem nine_p55 : cnt 9 0 56320 = 11801 := by
  rw [show (56320 : ℕ) = 55296 + 1024 from rfl, cnt_add, nine_p54, show (0 + 55296 : ℕ) = 55296 from rfl, nine_b54]
theorem nine_p56 : cnt 9 0 57344 = 12012 := by
  rw [show (57344 : ℕ) = 56320 + 1024 from rfl, cnt_add, nine_p55, show (0 + 56320 : ℕ) = 56320 from rfl, nine_b55]
theorem nine_p57 : cnt 9 0 58368 = 12229 := by
  rw [show (58368 : ℕ) = 57344 + 1024 from rfl, cnt_add, nine_p56, show (0 + 57344 : ℕ) = 57344 from rfl, nine_b56]
theorem nine_p58 : cnt 9 0 59392 = 12440 := by
  rw [show (59392 : ℕ) = 58368 + 1024 from rfl, cnt_add, nine_p57, show (0 + 58368 : ℕ) = 58368 from rfl, nine_b57]
theorem nine_p59 : cnt 9 0 60416 = 12656 := by
  rw [show (60416 : ℕ) = 59392 + 1024 from rfl, cnt_add, nine_p58, show (0 + 59392 : ℕ) = 59392 from rfl, nine_b58]
theorem nine_p60 : cnt 9 0 61440 = 12873 := by
  rw [show (61440 : ℕ) = 60416 + 1024 from rfl, cnt_add, nine_p59, show (0 + 60416 : ℕ) = 60416 from rfl, nine_b59]
theorem nine_p61 : cnt 9 0 62464 = 13081 := by
  rw [show (62464 : ℕ) = 61440 + 1024 from rfl, cnt_add, nine_p60, show (0 + 61440 : ℕ) = 61440 from rfl, nine_b60]
theorem nine_p62 : cnt 9 0 63488 = 13299 := by
  rw [show (63488 : ℕ) = 62464 + 1024 from rfl, cnt_add, nine_p61, show (0 + 62464 : ℕ) = 62464 from rfl, nine_b61]
theorem nine_p63 : cnt 9 0 64512 = 13517 := by
  rw [show (64512 : ℕ) = 63488 + 1024 from rfl, cnt_add, nine_p62, show (0 + 63488 : ℕ) = 63488 from rfl, nine_b62]
theorem nine_p64 : cnt 9 0 65536 = 13729 := by
  rw [show (65536 : ℕ) = 64512 + 1024 from rfl, cnt_add, nine_p63, show (0 + 64512 : ℕ) = 64512 from rfl, nine_b63]
theorem nine_p65 : cnt 9 0 66560 = 13942 := by
  rw [show (66560 : ℕ) = 65536 + 1024 from rfl, cnt_add, nine_p64, show (0 + 65536 : ℕ) = 65536 from rfl, nine_b64]
theorem nine_p66 : cnt 9 0 67584 = 14157 := by
  rw [show (67584 : ℕ) = 66560 + 1024 from rfl, cnt_add, nine_p65, show (0 + 66560 : ℕ) = 66560 from rfl, nine_b65]
theorem nine_p67 : cnt 9 0 68608 = 14376 := by
  rw [show (68608 : ℕ) = 67584 + 1024 from rfl, cnt_add, nine_p66, show (0 + 67584 : ℕ) = 67584 from rfl, nine_b66]
theorem nine_p68 : cnt 9 0 69632 = 14589 := by
  rw [show (69632 : ℕ) = 68608 + 1024 from rfl, cnt_add, nine_p67, show (0 + 68608 : ℕ) = 68608 from rfl, nine_b67]
theorem nine_p69 : cnt 9 0 70656 = 14803 := by
  rw [show (70656 : ℕ) = 69632 + 1024 from rfl, cnt_add, nine_p68, show (0 + 69632 : ℕ) = 69632 from rfl, nine_b68]
theorem nine_p70 : cnt 9 0 71680 = 15012 := by
  rw [show (71680 : ℕ) = 70656 + 1024 from rfl, cnt_add, nine_p69, show (0 + 70656 : ℕ) = 70656 from rfl, nine_b69]
theorem nine_p71 : cnt 9 0 72704 = 15233 := by
  rw [show (72704 : ℕ) = 71680 + 1024 from rfl, cnt_add, nine_p70, show (0 + 71680 : ℕ) = 71680 from rfl, nine_b70]
theorem nine_p72 : cnt 9 0 73728 = 15451 := by
  rw [show (73728 : ℕ) = 72704 + 1024 from rfl, cnt_add, nine_p71, show (0 + 72704 : ℕ) = 72704 from rfl, nine_b71]
theorem nine_p73 : cnt 9 0 74752 = 15657 := by
  rw [show (74752 : ℕ) = 73728 + 1024 from rfl, cnt_add, nine_p72, show (0 + 73728 : ℕ) = 73728 from rfl, nine_b72]
theorem nine_p74 : cnt 9 0 75776 = 15875 := by
  rw [show (75776 : ℕ) = 74752 + 1024 from rfl, cnt_add, nine_p73, show (0 + 74752 : ℕ) = 74752 from rfl, nine_b73]
theorem nine_p75 : cnt 9 0 76800 = 16086 := by
  rw [show (76800 : ℕ) = 75776 + 1024 from rfl, cnt_add, nine_p74, show (0 + 75776 : ℕ) = 75776 from rfl, nine_b74]
theorem nine_p76 : cnt 9 0 77824 = 16298 := by
  rw [show (77824 : ℕ) = 76800 + 1024 from rfl, cnt_add, nine_p75, show (0 + 76800 : ℕ) = 76800 from rfl, nine_b75]
theorem nine_p77 : cnt 9 0 78848 = 16521 := by
  rw [show (78848 : ℕ) = 77824 + 1024 from rfl, cnt_add, nine_p76, show (0 + 77824 : ℕ) = 77824 from rfl, nine_b76]
theorem nine_p78 : cnt 9 0 79872 = 16730 := by
  rw [show (79872 : ℕ) = 78848 + 1024 from rfl, cnt_add, nine_p77, show (0 + 78848 : ℕ) = 78848 from rfl, nine_b77]
theorem nine_p79 : cnt 9 0 80896 = 16943 := by
  rw [show (80896 : ℕ) = 79872 + 1024 from rfl, cnt_add, nine_p78, show (0 + 79872 : ℕ) = 79872 from rfl, nine_b78]
theorem nine_p80 : cnt 9 0 81920 = 17157 := by
  rw [show (81920 : ℕ) = 80896 + 1024 from rfl, cnt_add, nine_p79, show (0 + 80896 : ℕ) = 80896 from rfl, nine_b79]
theorem nine_p81 : cnt 9 0 82944 = 17379 := by
  rw [show (82944 : ℕ) = 81920 + 1024 from rfl, cnt_add, nine_p80, show (0 + 81920 : ℕ) = 81920 from rfl, nine_b80]
theorem nine_p82 : cnt 9 0 83968 = 17590 := by
  rw [show (83968 : ℕ) = 82944 + 1024 from rfl, cnt_add, nine_p81, show (0 + 82944 : ℕ) = 82944 from rfl, nine_b81]
theorem nine_p83 : cnt 9 0 84992 = 17805 := by
  rw [show (84992 : ℕ) = 83968 + 1024 from rfl, cnt_add, nine_p82, show (0 + 83968 : ℕ) = 83968 from rfl, nine_b82]
theorem nine_p84 : cnt 9 0 86016 = 18018 := by
  rw [show (86016 : ℕ) = 84992 + 1024 from rfl, cnt_add, nine_p83, show (0 + 84992 : ℕ) = 84992 from rfl, nine_b83]
theorem nine_p85 : cnt 9 0 87040 = 18233 := by
  rw [show (87040 : ℕ) = 86016 + 1024 from rfl, cnt_add, nine_p84, show (0 + 86016 : ℕ) = 86016 from rfl, nine_b84]
theorem nine_p86 : cnt 9 0 88064 = 18450 := by
  rw [show (88064 : ℕ) = 87040 + 1024 from rfl, cnt_add, nine_p85, show (0 + 87040 : ℕ) = 87040 from rfl, nine_b85]
theorem nine_p87 : cnt 9 0 89088 = 18655 := by
  rw [show (89088 : ℕ) = 88064 + 1024 from rfl, cnt_add, nine_p86, show (0 + 88064 : ℕ) = 88064 from rfl, nine_b86]
theorem nine_p88 : cnt 9 0 90112 = 18875 := by
  rw [show (90112 : ℕ) = 89088 + 1024 from rfl, cnt_add, nine_p87, show (0 + 89088 : ℕ) = 89088 from rfl, nine_b87]
theorem nine_p89 : cnt 9 0 91136 = 19086 := by
  rw [show (91136 : ℕ) = 90112 + 1024 from rfl, cnt_add, nine_p88, show (0 + 90112 : ℕ) = 90112 from rfl, nine_b88]
theorem nine_p90 : cnt 9 0 92160 = 19302 := by
  rw [show (92160 : ℕ) = 91136 + 1024 from rfl, cnt_add, nine_p89, show (0 + 91136 : ℕ) = 91136 from rfl, nine_b89]
theorem nine_p91 : cnt 9 0 93184 = 19520 := by
  rw [show (93184 : ℕ) = 92160 + 1024 from rfl, cnt_add, nine_p90, show (0 + 92160 : ℕ) = 92160 from rfl, nine_b90]
theorem nine_p92 : cnt 9 0 94208 = 19735 := by
  rw [show (94208 : ℕ) = 93184 + 1024 from rfl, cnt_add, nine_p91, show (0 + 93184 : ℕ) = 93184 from rfl, nine_b91]
theorem nine_p93 : cnt 9 0 95232 = 19950 := by
  rw [show (95232 : ℕ) = 94208 + 1024 from rfl, cnt_add, nine_p92, show (0 + 94208 : ℕ) = 94208 from rfl, nine_b92]
theorem nine_p94 : cnt 9 0 96256 = 20162 := by
  rw [show (96256 : ℕ) = 95232 + 1024 from rfl, cnt_add, nine_p93, show (0 + 95232 : ℕ) = 95232 from rfl, nine_b93]
theorem nine_p95 : cnt 9 0 97280 = 20378 := by
  rw [show (97280 : ℕ) = 96256 + 1024 from rfl, cnt_add, nine_p94, show (0 + 96256 : ℕ) = 96256 from rfl, nine_b94]
theorem nine_p96 : cnt 9 0 98304 = 20594 := by
  rw [show (98304 : ℕ) = 97280 + 1024 from rfl, cnt_add, nine_p95, show (0 + 97280 : ℕ) = 97280 from rfl, nine_b95]
theorem nine_p97 : cnt 9 0 99328 = 20804 := by
  rw [show (99328 : ℕ) = 98304 + 1024 from rfl, cnt_add, nine_p96, show (0 + 98304 : ℕ) = 98304 from rfl, nine_b96]
theorem nine_p98 : cnt 9 0 100352 = 21023 := by
  rw [show (100352 : ℕ) = 99328 + 1024 from rfl, cnt_add, nine_p97, show (0 + 99328 : ℕ) = 99328 from rfl, nine_b97]
theorem nine_p99 : cnt 9 0 101376 = 21240 := by
  rw [show (101376 : ℕ) = 100352 + 1024 from rfl, cnt_add, nine_p98, show (0 + 100352 : ℕ) = 100352 from rfl, nine_b98]
theorem nine_p100 : cnt 9 0 102400 = 21452 := by
  rw [show (102400 : ℕ) = 101376 + 1024 from rfl, cnt_add, nine_p99, show (0 + 101376 : ℕ) = 101376 from rfl, nine_b99]
theorem nine_p101 : cnt 9 0 103424 = 21666 := by
  rw [show (103424 : ℕ) = 102400 + 1024 from rfl, cnt_add, nine_p100, show (0 + 102400 : ℕ) = 102400 from rfl, nine_b100]
theorem nine_p102 : cnt 9 0 104448 = 21881 := by
  rw [show (104448 : ℕ) = 103424 + 1024 from rfl, cnt_add, nine_p101, show (0 + 103424 : ℕ) = 103424 from rfl, nine_b101]
theorem nine_p103 : cnt 9 0 105472 = 22091 := by
  rw [show (105472 : ℕ) = 104448 + 1024 from rfl, cnt_add, nine_p102, show (0 + 104448 : ℕ) = 104448 from rfl, nine_b102]
theorem nine_p104 : cnt 9 0 106496 = 22304 := by
  rw [show (106496 : ℕ) = 105472 + 1024 from rfl, cnt_add, nine_p103, show (0 + 105472 : ℕ) = 105472 from rfl, nine_b103]
theorem nine_p105 : cnt 9 0 107520 = 22528 := by
  rw [show (107520 : ℕ) = 106496 + 1024 from rfl, cnt_add, nine_p104, show (0 + 106496 : ℕ) = 106496 from rfl, nine_b104]
theorem nine_p106 : cnt 9 0 108544 = 22739 := by
  rw [show (108544 : ℕ) = 107520 + 1024 from rfl, cnt_add, nine_p105, show (0 + 107520 : ℕ) = 107520 from rfl, nine_b105]
theorem nine_p107 : cnt 9 0 109568 = 22954 := by
  rw [show (109568 : ℕ) = 108544 + 1024 from rfl, cnt_add, nine_p106, show (0 + 108544 : ℕ) = 108544 from rfl, nine_b106]
theorem nine_p108 : cnt 9 0 110592 = 23169 := by
  rw [show (110592 : ℕ) = 109568 + 1024 from rfl, cnt_add, nine_p107, show (0 + 109568 : ℕ) = 109568 from rfl, nine_b107]
theorem nine_p109 : cnt 9 0 111616 = 23383 := by
  rw [show (111616 : ℕ) = 110592 + 1024 from rfl, cnt_add, nine_p108, show (0 + 110592 : ℕ) = 110592 from rfl, nine_b108]
theorem nine_p110 : cnt 9 0 112640 = 23596 := by
  rw [show (112640 : ℕ) = 111616 + 1024 from rfl, cnt_add, nine_p109, show (0 + 111616 : ℕ) = 111616 from rfl, nine_b109]
theorem nine_p111 : cnt 9 0 113664 = 23809 := by
  rw [show (113664 : ℕ) = 112640 + 1024 from rfl, cnt_add, nine_p110, show (0 + 112640 : ℕ) = 112640 from rfl, nine_b110]
theorem nine_p112 : cnt 9 0 114688 = 24022 := by
  rw [show (114688 : ℕ) = 113664 + 1024 from rfl, cnt_add, nine_p111, show (0 + 113664 : ℕ) = 113664 from rfl, nine_b111]
theorem nine_p113 : cnt 9 0 115712 = 24241 := by
  rw [show (115712 : ℕ) = 114688 + 1024 from rfl, cnt_add, nine_p112, show (0 + 114688 : ℕ) = 114688 from rfl, nine_b112]
theorem nine_p114 : cnt 9 0 116736 = 24456 := by
  rw [show (116736 : ℕ) = 115712 + 1024 from rfl, cnt_add, nine_p113, show (0 + 115712 : ℕ) = 115712 from rfl, nine_b113]
theorem nine_p115 : cnt 9 0 117760 = 24662 := by
  rw [show (117760 : ℕ) = 116736 + 1024 from rfl, cnt_add, nine_p114, show (0 + 116736 : ℕ) = 116736 from rfl, nine_b114]
theorem nine_p116 : cnt 9 0 118784 = 24881 := by
  rw [show (118784 : ℕ) = 117760 + 1024 from rfl, cnt_add, nine_p115, show (0 + 117760 : ℕ) = 117760 from rfl, nine_b115]
theorem nine_p117 : cnt 9 0 119808 = 25098 := by
  rw [show (119808 : ℕ) = 118784 + 1024 from rfl, cnt_add, nine_p116, show (0 + 118784 : ℕ) = 118784 from rfl, nine_b116]
theorem nine_p118 : cnt 9 0 120832 = 25311 := by
  rw [show (120832 : ℕ) = 119808 + 1024 from rfl, cnt_add, nine_p117, show (0 + 119808 : ℕ) = 119808 from rfl, nine_b117]
theorem nine_p119 : cnt 9 0 121856 = 25530 := by
  rw [show (121856 : ℕ) = 120832 + 1024 from rfl, cnt_add, nine_p118, show (0 + 120832 : ℕ) = 120832 from rfl, nine_b118]
theorem nine_p120 : cnt 9 0 122880 = 25743 := by
  rw [show (122880 : ℕ) = 121856 + 1024 from rfl, cnt_add, nine_p119, show (0 + 121856 : ℕ) = 121856 from rfl, nine_b119]
theorem nine_p121 : cnt 9 0 123904 = 25955 := by
  rw [show (123904 : ℕ) = 122880 + 1024 from rfl, cnt_add, nine_p120, show (0 + 122880 : ℕ) = 122880 from rfl, nine_b120]
theorem nine_p122 : cnt 9 0 124928 = 26176 := by
  rw [show (124928 : ℕ) = 123904 + 1024 from rfl, cnt_add, nine_p121, show (0 + 123904 : ℕ) = 123904 from rfl, nine_b121]
theorem nine_p123 : cnt 9 0 125952 = 26384 := by
  rw [show (125952 : ℕ) = 124928 + 1024 from rfl, cnt_add, nine_p122, show (0 + 124928 : ℕ) = 124928 from rfl, nine_b122]
theorem nine_p124 : cnt 9 0 126976 = 26600 := by
  rw [show (126976 : ℕ) = 125952 + 1024 from rfl, cnt_add, nine_p123, show (0 + 125952 : ℕ) = 125952 from rfl, nine_b123]
theorem nine_p125 : cnt 9 0 128000 = 26813 := by
  rw [show (128000 : ℕ) = 126976 + 1024 from rfl, cnt_add, nine_p124, show (0 + 126976 : ℕ) = 126976 from rfl, nine_b124]
theorem nine_p126 : cnt 9 0 129024 = 27033 := by
  rw [show (129024 : ℕ) = 128000 + 1024 from rfl, cnt_add, nine_p125, show (0 + 128000 : ℕ) = 128000 from rfl, nine_b125]
theorem nine_p127 : cnt 9 0 130048 = 27244 := by
  rw [show (130048 : ℕ) = 129024 + 1024 from rfl, cnt_add, nine_p126, show (0 + 129024 : ℕ) = 129024 from rfl, nine_b126]
theorem nine_p128 : cnt 9 0 131072 = 27459 := by
  rw [show (131072 : ℕ) = 130048 + 1024 from rfl, cnt_add, nine_p127, show (0 + 130048 : ℕ) = 130048 from rfl, nine_b127]
theorem nine_p129 : cnt 9 0 132096 = 27670 := by
  rw [show (132096 : ℕ) = 131072 + 1024 from rfl, cnt_add, nine_p128, show (0 + 131072 : ℕ) = 131072 from rfl, nine_b128]
theorem nine_p130 : cnt 9 0 133120 = 27888 := by
  rw [show (133120 : ℕ) = 132096 + 1024 from rfl, cnt_add, nine_p129, show (0 + 132096 : ℕ) = 132096 from rfl, nine_b129]
theorem nine_p131 : cnt 9 0 134144 = 28109 := by
  rw [show (134144 : ℕ) = 133120 + 1024 from rfl, cnt_add, nine_p130, show (0 + 133120 : ℕ) = 133120 from rfl, nine_b130]
theorem nine_p132 : cnt 9 0 135168 = 28314 := by
  rw [show (135168 : ℕ) = 134144 + 1024 from rfl, cnt_add, nine_p131, show (0 + 134144 : ℕ) = 134144 from rfl, nine_b131]
theorem nine_p133 : cnt 9 0 136192 = 28531 := by
  rw [show (136192 : ℕ) = 135168 + 1024 from rfl, cnt_add, nine_p132, show (0 + 135168 : ℕ) = 135168 from rfl, nine_b132]
theorem nine_p134 : cnt 9 0 137216 = 28742 := by
  rw [show (137216 : ℕ) = 136192 + 1024 from rfl, cnt_add, nine_p133, show (0 + 136192 : ℕ) = 136192 from rfl, nine_b133]
theorem nine_p135 : cnt 9 0 138240 = 28958 := by
  rw [show (138240 : ℕ) = 137216 + 1024 from rfl, cnt_add, nine_p134, show (0 + 137216 : ℕ) = 137216 from rfl, nine_b134]
theorem nine_p136 : cnt 9 0 139264 = 29175 := by
  rw [show (139264 : ℕ) = 138240 + 1024 from rfl, cnt_add, nine_p135, show (0 + 138240 : ℕ) = 138240 from rfl, nine_b135]
theorem nine_p137 : cnt 9 0 140288 = 29391 := by
  rw [show (140288 : ℕ) = 139264 + 1024 from rfl, cnt_add, nine_p136, show (0 + 139264 : ℕ) = 139264 from rfl, nine_b136]
theorem nine_p138 : cnt 9 0 141312 = 29600 := by
  rw [show (141312 : ℕ) = 140288 + 1024 from rfl, cnt_add, nine_p137, show (0 + 140288 : ℕ) = 140288 from rfl, nine_b137]
theorem nine_p139 : cnt 9 0 142336 = 29814 := by
  rw [show (142336 : ℕ) = 141312 + 1024 from rfl, cnt_add, nine_p138, show (0 + 141312 : ℕ) = 141312 from rfl, nine_b138]
theorem nine_p140 : cnt 9 0 143360 = 30029 := by
  rw [show (143360 : ℕ) = 142336 + 1024 from rfl, cnt_add, nine_p139, show (0 + 142336 : ℕ) = 142336 from rfl, nine_b139]
theorem nine_p141 : cnt 9 0 144384 = 30247 := by
  rw [show (144384 : ℕ) = 143360 + 1024 from rfl, cnt_add, nine_p140, show (0 + 143360 : ℕ) = 143360 from rfl, nine_b140]
theorem nine_p142 : cnt 9 0 145408 = 30458 := by
  rw [show (145408 : ℕ) = 144384 + 1024 from rfl, cnt_add, nine_p141, show (0 + 144384 : ℕ) = 144384 from rfl, nine_b141]
theorem nine_p143 : cnt 9 0 146432 = 30672 := by
  rw [show (146432 : ℕ) = 145408 + 1024 from rfl, cnt_add, nine_p142, show (0 + 145408 : ℕ) = 145408 from rfl, nine_b142]
theorem nine_p144 : cnt 9 0 147456 = 30889 := by
  rw [show (147456 : ℕ) = 146432 + 1024 from rfl, cnt_add, nine_p143, show (0 + 146432 : ℕ) = 146432 from rfl, nine_b143]
theorem nine_p145 : cnt 9 0 148480 = 31103 := by
  rw [show (148480 : ℕ) = 147456 + 1024 from rfl, cnt_add, nine_p144, show (0 + 147456 : ℕ) = 147456 from rfl, nine_b144]
theorem nine_p146 : cnt 9 0 149504 = 31312 := by
  rw [show (149504 : ℕ) = 148480 + 1024 from rfl, cnt_add, nine_p145, show (0 + 148480 : ℕ) = 148480 from rfl, nine_b145]
theorem nine_p147 : cnt 9 0 150528 = 31531 := by
  rw [show (150528 : ℕ) = 149504 + 1024 from rfl, cnt_add, nine_p146, show (0 + 149504 : ℕ) = 149504 from rfl, nine_b146]
theorem nine_p148 : cnt 9 0 151552 = 31743 := by
  rw [show (151552 : ℕ) = 150528 + 1024 from rfl, cnt_add, nine_p147, show (0 + 150528 : ℕ) = 150528 from rfl, nine_b147]
theorem nine_p149 : cnt 9 0 152576 = 31956 := by
  rw [show (152576 : ℕ) = 151552 + 1024 from rfl, cnt_add, nine_p148, show (0 + 151552 : ℕ) = 151552 from rfl, nine_b148]
theorem nine_p150 : cnt 9 0 153600 = 32178 := by
  rw [show (153600 : ℕ) = 152576 + 1024 from rfl, cnt_add, nine_p149, show (0 + 152576 : ℕ) = 152576 from rfl, nine_b149]
theorem nine_p151 : cnt 9 0 154624 = 32388 := by
  rw [show (154624 : ℕ) = 153600 + 1024 from rfl, cnt_add, nine_p150, show (0 + 153600 : ℕ) = 153600 from rfl, nine_b150]
theorem nine_p152 : cnt 9 0 155648 = 32606 := by
  rw [show (155648 : ℕ) = 154624 + 1024 from rfl, cnt_add, nine_p151, show (0 + 154624 : ℕ) = 154624 from rfl, nine_b151]
theorem nine_p153 : cnt 9 0 156672 = 32819 := by
  rw [show (156672 : ℕ) = 155648 + 1024 from rfl, cnt_add, nine_p152, show (0 + 155648 : ℕ) = 155648 from rfl, nine_b152]
theorem nine_p154 : cnt 9 0 157696 = 33033 := by
  rw [show (157696 : ℕ) = 156672 + 1024 from rfl, cnt_add, nine_p153, show (0 + 156672 : ℕ) = 156672 from rfl, nine_b153]
theorem nine_p155 : cnt 9 0 158720 = 33250 := by
  rw [show (158720 : ℕ) = 157696 + 1024 from rfl, cnt_add, nine_p154, show (0 + 157696 : ℕ) = 157696 from rfl, nine_b154]
theorem nine_p156 : cnt 9 0 159744 = 33463 := by
  rw [show (159744 : ℕ) = 158720 + 1024 from rfl, cnt_add, nine_p155, show (0 + 158720 : ℕ) = 158720 from rfl, nine_b155]
theorem nine_p157 : cnt 9 0 160768 = 33679 := by
  rw [show (160768 : ℕ) = 159744 + 1024 from rfl, cnt_add, nine_p156, show (0 + 159744 : ℕ) = 159744 from rfl, nine_b156]
theorem nine_p158 : cnt 9 0 161792 = 33893 := by
  rw [show (161792 : ℕ) = 160768 + 1024 from rfl, cnt_add, nine_p157, show (0 + 160768 : ℕ) = 160768 from rfl, nine_b157]
theorem nine_p159 : cnt 9 0 162816 = 34107 := by
  rw [show (162816 : ℕ) = 161792 + 1024 from rfl, cnt_add, nine_p158, show (0 + 161792 : ℕ) = 161792 from rfl, nine_b158]
theorem nine_p160 : cnt 9 0 163840 = 34320 := by
  rw [show (163840 : ℕ) = 162816 + 1024 from rfl, cnt_add, nine_p159, show (0 + 162816 : ℕ) = 162816 from rfl, nine_b159]
theorem nine_p161 : cnt 9 0 164864 = 34536 := by
  rw [show (164864 : ℕ) = 163840 + 1024 from rfl, cnt_add, nine_p160, show (0 + 163840 : ℕ) = 163840 from rfl, nine_b160]
theorem nine_p162 : cnt 9 0 165888 = 34752 := by
  rw [show (165888 : ℕ) = 164864 + 1024 from rfl, cnt_add, nine_p161, show (0 + 164864 : ℕ) = 164864 from rfl, nine_b161]
theorem nine_p163 : cnt 9 0 166912 = 34962 := by
  rw [show (166912 : ℕ) = 165888 + 1024 from rfl, cnt_add, nine_p162, show (0 + 165888 : ℕ) = 165888 from rfl, nine_b162]
theorem nine_p164 : cnt 9 0 167936 = 35181 := by
  rw [show (167936 : ℕ) = 166912 + 1024 from rfl, cnt_add, nine_p163, show (0 + 166912 : ℕ) = 166912 from rfl, nine_b163]
theorem nine_p165 : cnt 9 0 168960 = 35396 := by
  rw [show (168960 : ℕ) = 167936 + 1024 from rfl, cnt_add, nine_p164, show (0 + 167936 : ℕ) = 167936 from rfl, nine_b164]
theorem nine_p166 : cnt 9 0 169984 = 35610 := by
  rw [show (169984 : ℕ) = 168960 + 1024 from rfl, cnt_add, nine_p165, show (0 + 168960 : ℕ) = 168960 from rfl, nine_b165]
theorem nine_p167 : cnt 9 0 171008 = 35830 := by
  rw [show (171008 : ℕ) = 169984 + 1024 from rfl, cnt_add, nine_p166, show (0 + 169984 : ℕ) = 169984 from rfl, nine_b166]
theorem nine_p168 : cnt 9 0 172032 = 36038 := by
  rw [show (172032 : ℕ) = 171008 + 1024 from rfl, cnt_add, nine_p167, show (0 + 171008 : ℕ) = 171008 from rfl, nine_b167]
theorem nine_p169 : cnt 9 0 173056 = 36256 := by
  rw [show (173056 : ℕ) = 172032 + 1024 from rfl, cnt_add, nine_p168, show (0 + 172032 : ℕ) = 172032 from rfl, nine_b168]
theorem nine_p170 : cnt 9 0 174080 = 36470 := by
  rw [show (174080 : ℕ) = 173056 + 1024 from rfl, cnt_add, nine_p169, show (0 + 173056 : ℕ) = 173056 from rfl, nine_b169]
theorem nine_p171 : cnt 9 0 175104 = 36684 := by
  rw [show (175104 : ℕ) = 174080 + 1024 from rfl, cnt_add, nine_p170, show (0 + 174080 : ℕ) = 174080 from rfl, nine_b170]
theorem nine_p172 : cnt 9 0 176128 = 36898 := by
  rw [show (176128 : ℕ) = 175104 + 1024 from rfl, cnt_add, nine_p171, show (0 + 175104 : ℕ) = 175104 from rfl, nine_b171]
theorem nine_p173 : cnt 9 0 177152 = 37114 := by
  rw [show (177152 : ℕ) = 176128 + 1024 from rfl, cnt_add, nine_p172, show (0 + 176128 : ℕ) = 176128 from rfl, nine_b172]
theorem nine_p174 : cnt 9 0 178176 = 37325 := by
  rw [show (178176 : ℕ) = 177152 + 1024 from rfl, cnt_add, nine_p173, show (0 + 177152 : ℕ) = 177152 from rfl, nine_b173]
theorem nine_p175 : cnt 9 0 179200 = 37542 := by
  rw [show (179200 : ℕ) = 178176 + 1024 from rfl, cnt_add, nine_p174, show (0 + 178176 : ℕ) = 178176 from rfl, nine_b174]
theorem nine_p176 : cnt 9 0 180224 = 37759 := by
  rw [show (180224 : ℕ) = 179200 + 1024 from rfl, cnt_add, nine_p175, show (0 + 179200 : ℕ) = 179200 from rfl, nine_b175]
theorem nine_p177 : cnt 9 0 181248 = 37967 := by
  rw [show (181248 : ℕ) = 180224 + 1024 from rfl, cnt_add, nine_p176, show (0 + 180224 : ℕ) = 180224 from rfl, nine_b176]
theorem nine_p178 : cnt 9 0 182272 = 38184 := by
  rw [show (182272 : ℕ) = 181248 + 1024 from rfl, cnt_add, nine_p177, show (0 + 181248 : ℕ) = 181248 from rfl, nine_b177]
theorem nine_p179 : cnt 9 0 183296 = 38397 := by
  rw [show (183296 : ℕ) = 182272 + 1024 from rfl, cnt_add, nine_p178, show (0 + 182272 : ℕ) = 182272 from rfl, nine_b178]
theorem nine_p180 : cnt 9 0 184320 = 38615 := by
  rw [show (184320 : ℕ) = 183296 + 1024 from rfl, cnt_add, nine_p179, show (0 + 183296 : ℕ) = 183296 from rfl, nine_b179]
theorem nine_p181 : cnt 9 0 185344 = 38832 := by
  rw [show (185344 : ℕ) = 184320 + 1024 from rfl, cnt_add, nine_p180, show (0 + 184320 : ℕ) = 184320 from rfl, nine_b180]
theorem nine_p182 : cnt 9 0 186368 = 39042 := by
  rw [show (186368 : ℕ) = 185344 + 1024 from rfl, cnt_add, nine_p181, show (0 + 185344 : ℕ) = 185344 from rfl, nine_b181]
theorem nine_p183 : cnt 9 0 187392 = 39254 := by
  rw [show (187392 : ℕ) = 186368 + 1024 from rfl, cnt_add, nine_p182, show (0 + 186368 : ℕ) = 186368 from rfl, nine_b182]
theorem nine_p184 : cnt 9 0 188416 = 39474 := by
  rw [show (188416 : ℕ) = 187392 + 1024 from rfl, cnt_add, nine_p183, show (0 + 187392 : ℕ) = 187392 from rfl, nine_b183]
theorem nine_p185 : cnt 9 0 189440 = 39687 := by
  rw [show (189440 : ℕ) = 188416 + 1024 from rfl, cnt_add, nine_p184, show (0 + 188416 : ℕ) = 188416 from rfl, nine_b184]
theorem nine_p186 : cnt 9 0 190464 = 39903 := by
  rw [show (190464 : ℕ) = 189440 + 1024 from rfl, cnt_add, nine_p185, show (0 + 189440 : ℕ) = 189440 from rfl, nine_b185]
theorem nine_p187 : cnt 9 0 191488 = 40116 := by
  rw [show (191488 : ℕ) = 190464 + 1024 from rfl, cnt_add, nine_p186, show (0 + 190464 : ℕ) = 190464 from rfl, nine_b186]
theorem nine_p188 : cnt 9 0 192512 = 40330 := by
  rw [show (192512 : ℕ) = 191488 + 1024 from rfl, cnt_add, nine_p187, show (0 + 191488 : ℕ) = 191488 from rfl, nine_b187]
theorem nine_p189 : cnt 9 0 193536 = 40547 := by
  rw [show (193536 : ℕ) = 192512 + 1024 from rfl, cnt_add, nine_p188, show (0 + 192512 : ℕ) = 192512 from rfl, nine_b188]
theorem nine_p190 : cnt 9 0 194560 = 40766 := by
  rw [show (194560 : ℕ) = 193536 + 1024 from rfl, cnt_add, nine_p189, show (0 + 193536 : ℕ) = 193536 from rfl, nine_b189]
theorem nine_p191 : cnt 9 0 195584 = 40971 := by
  rw [show (195584 : ℕ) = 194560 + 1024 from rfl, cnt_add, nine_p190, show (0 + 194560 : ℕ) = 194560 from rfl, nine_b190]
theorem nine_p192 : cnt 9 0 196608 = 41185 := by
  rw [show (196608 : ℕ) = 195584 + 1024 from rfl, cnt_add, nine_p191, show (0 + 195584 : ℕ) = 195584 from rfl, nine_b191]
theorem nine_p193 : cnt 9 0 197632 = 41398 := by
  rw [show (197632 : ℕ) = 196608 + 1024 from rfl, cnt_add, nine_p192, show (0 + 196608 : ℕ) = 196608 from rfl, nine_b192]
theorem nine_p194 : cnt 9 0 198656 = 41614 := by
  rw [show (198656 : ℕ) = 197632 + 1024 from rfl, cnt_add, nine_p193, show (0 + 197632 : ℕ) = 197632 from rfl, nine_b193]
theorem nine_p195 : cnt 9 0 199680 = 41832 := by
  rw [show (199680 : ℕ) = 198656 + 1024 from rfl, cnt_add, nine_p194, show (0 + 198656 : ℕ) = 198656 from rfl, nine_b194]
theorem nine_p196 : cnt 9 0 200704 = 42042 := by
  rw [show (200704 : ℕ) = 199680 + 1024 from rfl, cnt_add, nine_p195, show (0 + 199680 : ℕ) = 199680 from rfl, nine_b195]
theorem nine_p197 : cnt 9 0 201728 = 42257 := by
  rw [show (201728 : ℕ) = 200704 + 1024 from rfl, cnt_add, nine_p196, show (0 + 200704 : ℕ) = 200704 from rfl, nine_b196]
theorem nine_p198 : cnt 9 0 202752 = 42471 := by
  rw [show (202752 : ℕ) = 201728 + 1024 from rfl, cnt_add, nine_p197, show (0 + 201728 : ℕ) = 201728 from rfl, nine_b197]
theorem nine_p199 : cnt 9 0 203776 = 42688 := by
  rw [show (203776 : ℕ) = 202752 + 1024 from rfl, cnt_add, nine_p198, show (0 + 202752 : ℕ) = 202752 from rfl, nine_b198]
theorem nine_p200 : cnt 9 0 204800 = 42904 := by
  rw [show (204800 : ℕ) = 203776 + 1024 from rfl, cnt_add, nine_p199, show (0 + 203776 : ℕ) = 203776 from rfl, nine_b199]
theorem nine_p201 : cnt 9 0 205824 = 43120 := by
  rw [show (205824 : ℕ) = 204800 + 1024 from rfl, cnt_add, nine_p200, show (0 + 204800 : ℕ) = 204800 from rfl, nine_b200]
theorem nine_p202 : cnt 9 0 206848 = 43329 := by
  rw [show (206848 : ℕ) = 205824 + 1024 from rfl, cnt_add, nine_p201, show (0 + 205824 : ℕ) = 205824 from rfl, nine_b201]
theorem nine_p203 : cnt 9 0 207872 = 43544 := by
  rw [show (207872 : ℕ) = 206848 + 1024 from rfl, cnt_add, nine_p202, show (0 + 206848 : ℕ) = 206848 from rfl, nine_b202]
theorem nine_p204 : cnt 9 0 208896 = 43759 := by
  rw [show (208896 : ℕ) = 207872 + 1024 from rfl, cnt_add, nine_p203, show (0 + 207872 : ℕ) = 207872 from rfl, nine_b203]
theorem nine_p205 : cnt 9 0 209920 = 43968 := by
  rw [show (209920 : ℕ) = 208896 + 1024 from rfl, cnt_add, nine_p204, show (0 + 208896 : ℕ) = 208896 from rfl, nine_b204]
theorem nine_p206 : cnt 9 0 210944 = 44184 := by
  rw [show (210944 : ℕ) = 209920 + 1024 from rfl, cnt_add, nine_p205, show (0 + 209920 : ℕ) = 209920 from rfl, nine_b205]
theorem nine_p207 : cnt 9 0 211968 = 44401 := by
  rw [show (211968 : ℕ) = 210944 + 1024 from rfl, cnt_add, nine_p206, show (0 + 210944 : ℕ) = 210944 from rfl, nine_b206]
theorem nine_p208 : cnt 9 0 212992 = 44612 := by
  rw [show (212992 : ℕ) = 211968 + 1024 from rfl, cnt_add, nine_p207, show (0 + 211968 : ℕ) = 211968 from rfl, nine_b207]
theorem nine_p209 : cnt 9 0 214016 = 44830 := by
  rw [show (214016 : ℕ) = 212992 + 1024 from rfl, cnt_add, nine_p208, show (0 + 212992 : ℕ) = 212992 from rfl, nine_b208]
theorem nine_p210 : cnt 9 0 215040 = 45045 := by
  rw [show (215040 : ℕ) = 214016 + 1024 from rfl, cnt_add, nine_p209, show (0 + 214016 : ℕ) = 214016 from rfl, nine_b209]
theorem nine_p211 : cnt 9 0 216064 = 45259 := by
  rw [show (216064 : ℕ) = 215040 + 1024 from rfl, cnt_add, nine_p210, show (0 + 215040 : ℕ) = 215040 from rfl, nine_b210]
theorem nine_p212 : cnt 9 0 217088 = 45479 := by
  rw [show (217088 : ℕ) = 216064 + 1024 from rfl, cnt_add, nine_p211, show (0 + 216064 : ℕ) = 216064 from rfl, nine_b211]
theorem nine_p213 : cnt 9 0 218112 = 45689 := by
  rw [show (218112 : ℕ) = 217088 + 1024 from rfl, cnt_add, nine_p212, show (0 + 217088 : ℕ) = 217088 from rfl, nine_b212]
theorem nine_p214 : cnt 9 0 219136 = 45908 := by
  rw [show (219136 : ℕ) = 218112 + 1024 from rfl, cnt_add, nine_p213, show (0 + 218112 : ℕ) = 218112 from rfl, nine_b213]
theorem nine_p215 : cnt 9 0 220160 = 46123 := by
  rw [show (220160 : ℕ) = 219136 + 1024 from rfl, cnt_add, nine_p214, show (0 + 219136 : ℕ) = 219136 from rfl, nine_b214]
theorem nine_p216 : cnt 9 0 221184 = 46338 := by
  rw [show (221184 : ℕ) = 220160 + 1024 from rfl, cnt_add, nine_p215, show (0 + 220160 : ℕ) = 220160 from rfl, nine_b215]
theorem nine_p217 : cnt 9 0 222208 = 46546 := by
  rw [show (222208 : ℕ) = 221184 + 1024 from rfl, cnt_add, nine_p216, show (0 + 221184 : ℕ) = 221184 from rfl, nine_b216]
theorem nine_p218 : cnt 9 0 223232 = 46762 := by
  rw [show (223232 : ℕ) = 222208 + 1024 from rfl, cnt_add, nine_p217, show (0 + 222208 : ℕ) = 222208 from rfl, nine_b217]
theorem nine_p219 : cnt 9 0 224256 = 46977 := by
  rw [show (224256 : ℕ) = 223232 + 1024 from rfl, cnt_add, nine_p218, show (0 + 223232 : ℕ) = 223232 from rfl, nine_b218]
theorem nine_p220 : cnt 9 0 225280 = 47191 := by
  rw [show (225280 : ℕ) = 224256 + 1024 from rfl, cnt_add, nine_p219, show (0 + 224256 : ℕ) = 224256 from rfl, nine_b219]
theorem nine_p221 : cnt 9 0 226304 = 47403 := by
  rw [show (226304 : ℕ) = 225280 + 1024 from rfl, cnt_add, nine_p220, show (0 + 225280 : ℕ) = 225280 from rfl, nine_b220]
theorem nine_p222 : cnt 9 0 227328 = 47615 := by
  rw [show (227328 : ℕ) = 226304 + 1024 from rfl, cnt_add, nine_p221, show (0 + 226304 : ℕ) = 226304 from rfl, nine_b221]
theorem nine_p223 : cnt 9 0 228352 = 47833 := by
  rw [show (228352 : ℕ) = 227328 + 1024 from rfl, cnt_add, nine_p222, show (0 + 227328 : ℕ) = 227328 from rfl, nine_b222]
theorem nine_p224 : cnt 9 0 229376 = 48050 := by
  rw [show (229376 : ℕ) = 228352 + 1024 from rfl, cnt_add, nine_p223, show (0 + 228352 : ℕ) = 228352 from rfl, nine_b223]
theorem nine_p225 : cnt 9 0 230400 = 48268 := by
  rw [show (230400 : ℕ) = 229376 + 1024 from rfl, cnt_add, nine_p224, show (0 + 229376 : ℕ) = 229376 from rfl, nine_b224]
theorem nine_p226 : cnt 9 0 231424 = 48483 := by
  rw [show (231424 : ℕ) = 230400 + 1024 from rfl, cnt_add, nine_p225, show (0 + 230400 : ℕ) = 230400 from rfl, nine_b225]
theorem nine_p227 : cnt 9 0 232448 = 48694 := by
  rw [show (232448 : ℕ) = 231424 + 1024 from rfl, cnt_add, nine_p226, show (0 + 231424 : ℕ) = 231424 from rfl, nine_b226]
theorem nine_p228 : cnt 9 0 233472 = 48909 := by
  rw [show (233472 : ℕ) = 232448 + 1024 from rfl, cnt_add, nine_p227, show (0 + 232448 : ℕ) = 232448 from rfl, nine_b227]
theorem nine_p229 : cnt 9 0 234496 = 49128 := by
  rw [show (234496 : ℕ) = 233472 + 1024 from rfl, cnt_add, nine_p228, show (0 + 233472 : ℕ) = 233472 from rfl, nine_b228]
theorem nine_p230 : cnt 9 0 235520 = 49334 := by
  rw [show (235520 : ℕ) = 234496 + 1024 from rfl, cnt_add, nine_p229, show (0 + 234496 : ℕ) = 234496 from rfl, nine_b229]
theorem nine_p231 : cnt 9 0 236544 = 49555 := by
  rw [show (236544 : ℕ) = 235520 + 1024 from rfl, cnt_add, nine_p230, show (0 + 235520 : ℕ) = 235520 from rfl, nine_b230]
theorem nine_p232 : cnt 9 0 237568 = 49770 := by
  rw [show (237568 : ℕ) = 236544 + 1024 from rfl, cnt_add, nine_p231, show (0 + 236544 : ℕ) = 236544 from rfl, nine_b231]
theorem nine_p233 : cnt 9 0 238592 = 49984 := by
  rw [show (238592 : ℕ) = 237568 + 1024 from rfl, cnt_add, nine_p232, show (0 + 237568 : ℕ) = 237568 from rfl, nine_b232]
theorem nine_p234 : cnt 9 0 239616 = 50200 := by
  rw [show (239616 : ℕ) = 238592 + 1024 from rfl, cnt_add, nine_p233, show (0 + 238592 : ℕ) = 238592 from rfl, nine_b233]
theorem nine_p235 : cnt 9 0 240640 = 50415 := by
  rw [show (240640 : ℕ) = 239616 + 1024 from rfl, cnt_add, nine_p234, show (0 + 239616 : ℕ) = 239616 from rfl, nine_b234]
theorem nine_p236 : cnt 9 0 241664 = 50624 := by
  rw [show (241664 : ℕ) = 240640 + 1024 from rfl, cnt_add, nine_p235, show (0 + 240640 : ℕ) = 240640 from rfl, nine_b235]
theorem nine_p237 : cnt 9 0 242688 = 50839 := by
  rw [show (242688 : ℕ) = 241664 + 1024 from rfl, cnt_add, nine_p236, show (0 + 241664 : ℕ) = 241664 from rfl, nine_b236]
theorem nine_p238 : cnt 9 0 243712 = 51056 := by
  rw [show (243712 : ℕ) = 242688 + 1024 from rfl, cnt_add, nine_p237, show (0 + 242688 : ℕ) = 242688 from rfl, nine_b237]
theorem nine_p239 : cnt 9 0 244736 = 51269 := by
  rw [show (244736 : ℕ) = 243712 + 1024 from rfl, cnt_add, nine_p238, show (0 + 243712 : ℕ) = 243712 from rfl, nine_b238]
theorem nine_p240 : cnt 9 0 245760 = 51487 := by
  rw [show (245760 : ℕ) = 244736 + 1024 from rfl, cnt_add, nine_p239, show (0 + 244736 : ℕ) = 244736 from rfl, nine_b239]
theorem nine_p241 : cnt 9 0 246784 = 51695 := by
  rw [show (246784 : ℕ) = 245760 + 1024 from rfl, cnt_add, nine_p240, show (0 + 245760 : ℕ) = 245760 from rfl, nine_b240]
theorem nine_p242 : cnt 9 0 247808 = 51914 := by
  rw [show (247808 : ℕ) = 246784 + 1024 from rfl, cnt_add, nine_p241, show (0 + 246784 : ℕ) = 246784 from rfl, nine_b241]
theorem nine_p243 : cnt 9 0 248832 = 52132 := by
  rw [show (248832 : ℕ) = 247808 + 1024 from rfl, cnt_add, nine_p242, show (0 + 247808 : ℕ) = 247808 from rfl, nine_b242]
theorem nine_p244 : cnt 9 0 249856 = 52345 := by
  rw [show (249856 : ℕ) = 248832 + 1024 from rfl, cnt_add, nine_p243, show (0 + 248832 : ℕ) = 248832 from rfl, nine_b243]
theorem nine_p245 : cnt 9 0 250880 = 52557 := by
  rw [show (250880 : ℕ) = 249856 + 1024 from rfl, cnt_add, nine_p244, show (0 + 249856 : ℕ) = 249856 from rfl, nine_b244]
theorem nine_p246 : cnt 9 0 251904 = 52774 := by
  rw [show (251904 : ℕ) = 250880 + 1024 from rfl, cnt_add, nine_p245, show (0 + 250880 : ℕ) = 250880 from rfl, nine_b245]
theorem nine_p247 : cnt 9 0 252928 = 52987 := by
  rw [show (252928 : ℕ) = 251904 + 1024 from rfl, cnt_add, nine_p246, show (0 + 251904 : ℕ) = 251904 from rfl, nine_b246]
theorem nine_p248 : cnt 9 0 253952 = 53204 := by
  rw [show (253952 : ℕ) = 252928 + 1024 from rfl, cnt_add, nine_p247, show (0 + 252928 : ℕ) = 252928 from rfl, nine_b247]
theorem nine_p249 : cnt 9 0 254976 = 53421 := by
  rw [show (254976 : ℕ) = 253952 + 1024 from rfl, cnt_add, nine_p248, show (0 + 253952 : ℕ) = 253952 from rfl, nine_b248]
theorem nine_p250 : cnt 9 0 256000 = 53629 := by
  rw [show (256000 : ℕ) = 254976 + 1024 from rfl, cnt_add, nine_p249, show (0 + 254976 : ℕ) = 254976 from rfl, nine_b249]
theorem nine_p251 : cnt 9 0 257024 = 53843 := by
  rw [show (257024 : ℕ) = 256000 + 1024 from rfl, cnt_add, nine_p250, show (0 + 256000 : ℕ) = 256000 from rfl, nine_b250]
theorem nine_p252 : cnt 9 0 258048 = 54060 := by
  rw [show (258048 : ℕ) = 257024 + 1024 from rfl, cnt_add, nine_p251, show (0 + 257024 : ℕ) = 257024 from rfl, nine_b251]
theorem nine_p253 : cnt 9 0 259072 = 54267 := by
  rw [show (259072 : ℕ) = 258048 + 1024 from rfl, cnt_add, nine_p252, show (0 + 258048 : ℕ) = 258048 from rfl, nine_b252]
theorem nine_p254 : cnt 9 0 260096 = 54487 := by
  rw [show (260096 : ℕ) = 259072 + 1024 from rfl, cnt_add, nine_p253, show (0 + 259072 : ℕ) = 259072 from rfl, nine_b253]
theorem nine_p255 : cnt 9 0 261120 = 54701 := by
  rw [show (261120 : ℕ) = 260096 + 1024 from rfl, cnt_add, nine_p254, show (0 + 260096 : ℕ) = 260096 from rfl, nine_b254]
theorem nine_p256 : cnt 9 0 262144 = 54914 := by
  rw [show (262144 : ℕ) = 261120 + 1024 from rfl, cnt_add, nine_p255, show (0 + 261120 : ℕ) = 261120 from rfl, nine_b255]
theorem nine_p257 : cnt 9 0 263168 = 55131 := by
  rw [show (263168 : ℕ) = 262144 + 1024 from rfl, cnt_add, nine_p256, show (0 + 262144 : ℕ) = 262144 from rfl, nine_b256]
theorem nine_p258 : cnt 9 0 264192 = 55343 := by
  rw [show (264192 : ℕ) = 263168 + 1024 from rfl, cnt_add, nine_p257, show (0 + 263168 : ℕ) = 263168 from rfl, nine_b257]
theorem nine_p259 : cnt 9 0 265216 = 55559 := by
  rw [show (265216 : ℕ) = 264192 + 1024 from rfl, cnt_add, nine_p258, show (0 + 264192 : ℕ) = 264192 from rfl, nine_b258]
theorem nine_p260 : cnt 9 0 266240 = 55776 := by
  rw [show (266240 : ℕ) = 265216 + 1024 from rfl, cnt_add, nine_p259, show (0 + 265216 : ℕ) = 265216 from rfl, nine_b259]
theorem nine_p261 : cnt 9 0 267264 = 55992 := by
  rw [show (267264 : ℕ) = 266240 + 1024 from rfl, cnt_add, nine_p260, show (0 + 266240 : ℕ) = 266240 from rfl, nine_b260]
theorem nine_p262 : cnt 9 0 268288 = 56200 := by
  rw [show (268288 : ℕ) = 267264 + 1024 from rfl, cnt_add, nine_p261, show (0 + 267264 : ℕ) = 267264 from rfl, nine_b261]
theorem nine_p263 : cnt 9 0 269312 = 56419 := by
  rw [show (269312 : ℕ) = 268288 + 1024 from rfl, cnt_add, nine_p262, show (0 + 268288 : ℕ) = 268288 from rfl, nine_b262]
theorem nine_p264 : cnt 9 0 270336 = 56630 := by
  rw [show (270336 : ℕ) = 269312 + 1024 from rfl, cnt_add, nine_p263, show (0 + 269312 : ℕ) = 269312 from rfl, nine_b263]
theorem nine_p265 : cnt 9 0 271360 = 56843 := by
  rw [show (271360 : ℕ) = 270336 + 1024 from rfl, cnt_add, nine_p264, show (0 + 270336 : ℕ) = 270336 from rfl, nine_b264]
theorem nine_p266 : cnt 9 0 272384 = 57061 := by
  rw [show (272384 : ℕ) = 271360 + 1024 from rfl, cnt_add, nine_p265, show (0 + 271360 : ℕ) = 271360 from rfl, nine_b265]
theorem nine_p267 : cnt 9 0 273408 = 57274 := by
  rw [show (273408 : ℕ) = 272384 + 1024 from rfl, cnt_add, nine_p266, show (0 + 272384 : ℕ) = 272384 from rfl, nine_b266]
theorem nine_p268 : cnt 9 0 274432 = 57491 := by
  rw [show (274432 : ℕ) = 273408 + 1024 from rfl, cnt_add, nine_p267, show (0 + 273408 : ℕ) = 273408 from rfl, nine_b267]
theorem nine_p269 : cnt 9 0 275456 = 57705 := by
  rw [show (275456 : ℕ) = 274432 + 1024 from rfl, cnt_add, nine_p268, show (0 + 274432 : ℕ) = 274432 from rfl, nine_b268]
theorem nine_p270 : cnt 9 0 276480 = 57922 := by
  rw [show (276480 : ℕ) = 275456 + 1024 from rfl, cnt_add, nine_p269, show (0 + 275456 : ℕ) = 275456 from rfl, nine_b269]
theorem nine_p271 : cnt 9 0 277504 = 58138 := by
  rw [show (277504 : ℕ) = 276480 + 1024 from rfl, cnt_add, nine_p270, show (0 + 276480 : ℕ) = 276480 from rfl, nine_b270]
theorem nine_p272 : cnt 9 0 278528 = 58347 := by
  rw [show (278528 : ℕ) = 277504 + 1024 from rfl, cnt_add, nine_p271, show (0 + 277504 : ℕ) = 277504 from rfl, nine_b271]
theorem nine_p273 : cnt 9 0 279552 = 58563 := by
  rw [show (279552 : ℕ) = 278528 + 1024 from rfl, cnt_add, nine_p272, show (0 + 278528 : ℕ) = 278528 from rfl, nine_b272]
theorem nine_p274 : cnt 9 0 280576 = 58783 := by
  rw [show (280576 : ℕ) = 279552 + 1024 from rfl, cnt_add, nine_p273, show (0 + 279552 : ℕ) = 279552 from rfl, nine_b273]
theorem nine_p275 : cnt 9 0 281600 = 58997 := by
  rw [show (281600 : ℕ) = 280576 + 1024 from rfl, cnt_add, nine_p274, show (0 + 280576 : ℕ) = 280576 from rfl, nine_b274]
theorem nine_p276 : cnt 9 0 282624 = 59205 := by
  rw [show (282624 : ℕ) = 281600 + 1024 from rfl, cnt_add, nine_p275, show (0 + 281600 : ℕ) = 281600 from rfl, nine_b275]
theorem nine_p277 : cnt 9 0 283648 = 59418 := by
  rw [show (283648 : ℕ) = 282624 + 1024 from rfl, cnt_add, nine_p276, show (0 + 282624 : ℕ) = 282624 from rfl, nine_b276]
theorem nine_p278 : cnt 9 0 284672 = 59637 := by
  rw [show (284672 : ℕ) = 283648 + 1024 from rfl, cnt_add, nine_p277, show (0 + 283648 : ℕ) = 283648 from rfl, nine_b277]
theorem nine_p279 : cnt 9 0 285696 = 59853 := by
  rw [show (285696 : ℕ) = 284672 + 1024 from rfl, cnt_add, nine_p278, show (0 + 284672 : ℕ) = 284672 from rfl, nine_b278]
theorem nine_p280 : cnt 9 0 286720 = 60063 := by
  rw [show (286720 : ℕ) = 285696 + 1024 from rfl, cnt_add, nine_p279, show (0 + 285696 : ℕ) = 285696 from rfl, nine_b279]
theorem nine_p281 : cnt 9 0 287744 = 60276 := by
  rw [show (287744 : ℕ) = 286720 + 1024 from rfl, cnt_add, nine_p280, show (0 + 286720 : ℕ) = 286720 from rfl, nine_b280]
theorem nine_p282 : cnt 9 0 288768 = 60492 := by
  rw [show (288768 : ℕ) = 287744 + 1024 from rfl, cnt_add, nine_p281, show (0 + 287744 : ℕ) = 287744 from rfl, nine_b281]
theorem nine_p283 : cnt 9 0 289792 = 60709 := by
  rw [show (289792 : ℕ) = 288768 + 1024 from rfl, cnt_add, nine_p282, show (0 + 288768 : ℕ) = 288768 from rfl, nine_b282]
theorem nine_p284 : cnt 9 0 290816 = 60924 := by
  rw [show (290816 : ℕ) = 289792 + 1024 from rfl, cnt_add, nine_p283, show (0 + 289792 : ℕ) = 289792 from rfl, nine_b283]
theorem nine_p285 : cnt 9 0 291840 = 61143 := by
  rw [show (291840 : ℕ) = 290816 + 1024 from rfl, cnt_add, nine_p284, show (0 + 290816 : ℕ) = 290816 from rfl, nine_b284]
theorem nine_p286 : cnt 9 0 292864 = 61348 := by
  rw [show (292864 : ℕ) = 291840 + 1024 from rfl, cnt_add, nine_p285, show (0 + 291840 : ℕ) = 291840 from rfl, nine_b285]
theorem nine_p287 : cnt 9 0 293888 = 61568 := by
  rw [show (293888 : ℕ) = 292864 + 1024 from rfl, cnt_add, nine_p286, show (0 + 292864 : ℕ) = 292864 from rfl, nine_b286]
theorem nine_p288 : cnt 9 0 294912 = 61785 := by
  rw [show (294912 : ℕ) = 293888 + 1024 from rfl, cnt_add, nine_p287, show (0 + 293888 : ℕ) = 293888 from rfl, nine_b287]
theorem nine_p289 : cnt 9 0 295936 = 61994 := by
  rw [show (295936 : ℕ) = 294912 + 1024 from rfl, cnt_add, nine_p288, show (0 + 294912 : ℕ) = 294912 from rfl, nine_b288]
theorem nine_p290 : cnt 9 0 296960 = 62208 := by
  rw [show (296960 : ℕ) = 295936 + 1024 from rfl, cnt_add, nine_p289, show (0 + 295936 : ℕ) = 295936 from rfl, nine_b289]
theorem nine_p291 : cnt 9 0 297984 = 62424 := by
  rw [show (297984 : ℕ) = 296960 + 1024 from rfl, cnt_add, nine_p290, show (0 + 296960 : ℕ) = 296960 from rfl, nine_b290]
theorem nine_p292 : cnt 9 0 299008 = 62637 := by
  rw [show (299008 : ℕ) = 297984 + 1024 from rfl, cnt_add, nine_p291, show (0 + 297984 : ℕ) = 297984 from rfl, nine_b291]
theorem nine_p293 : cnt 9 0 300032 = 62854 := by
  rw [show (300032 : ℕ) = 299008 + 1024 from rfl, cnt_add, nine_p292, show (0 + 299008 : ℕ) = 299008 from rfl, nine_b292]
theorem nine_p294 : cnt 9 0 301056 = 63071 := by
  rw [show (301056 : ℕ) = 300032 + 1024 from rfl, cnt_add, nine_p293, show (0 + 300032 : ℕ) = 300032 from rfl, nine_b293]
theorem nine_p295 : cnt 9 0 302080 = 63282 := by
  rw [show (302080 : ℕ) = 301056 + 1024 from rfl, cnt_add, nine_p294, show (0 + 301056 : ℕ) = 301056 from rfl, nine_b294]
theorem nine_p296 : cnt 9 0 303104 = 63498 := by
  rw [show (303104 : ℕ) = 302080 + 1024 from rfl, cnt_add, nine_p295, show (0 + 302080 : ℕ) = 302080 from rfl, nine_b295]
theorem nine_p297 : cnt 9 0 304128 = 63716 := by
  rw [show (304128 : ℕ) = 303104 + 1024 from rfl, cnt_add, nine_p296, show (0 + 303104 : ℕ) = 303104 from rfl, nine_b296]
theorem nine_p298 : cnt 9 0 305152 = 63924 := by
  rw [show (305152 : ℕ) = 304128 + 1024 from rfl, cnt_add, nine_p297, show (0 + 304128 : ℕ) = 304128 from rfl, nine_b297]
theorem nine_p299 : cnt 9 0 306176 = 64141 := by
  rw [show (306176 : ℕ) = 305152 + 1024 from rfl, cnt_add, nine_p298, show (0 + 305152 : ℕ) = 305152 from rfl, nine_b298]
theorem nine_p300 : cnt 9 0 307200 = 64355 := by
  rw [show (307200 : ℕ) = 306176 + 1024 from rfl, cnt_add, nine_p299, show (0 + 306176 : ℕ) = 306176 from rfl, nine_b299]
theorem nine_p301 : cnt 9 0 308224 = 64568 := by
  rw [show (308224 : ℕ) = 307200 + 1024 from rfl, cnt_add, nine_p300, show (0 + 307200 : ℕ) = 307200 from rfl, nine_b300]
theorem nine_p302 : cnt 9 0 309248 = 64788 := by
  rw [show (309248 : ℕ) = 308224 + 1024 from rfl, cnt_add, nine_p301, show (0 + 308224 : ℕ) = 308224 from rfl, nine_b301]
theorem nine_p303 : cnt 9 0 310272 = 65000 := by
  rw [show (310272 : ℕ) = 309248 + 1024 from rfl, cnt_add, nine_p302, show (0 + 309248 : ℕ) = 309248 from rfl, nine_b302]
theorem nine_p304 : cnt 9 0 311296 = 65214 := by
  rw [show (311296 : ℕ) = 310272 + 1024 from rfl, cnt_add, nine_p303, show (0 + 310272 : ℕ) = 310272 from rfl, nine_b303]
theorem nine_p305 : cnt 9 0 312320 = 65429 := by
  rw [show (312320 : ℕ) = 311296 + 1024 from rfl, cnt_add, nine_p304, show (0 + 311296 : ℕ) = 311296 from rfl, nine_b304]
theorem nine_p306 : cnt 9 0 313344 = 65648 := by
  rw [show (313344 : ℕ) = 312320 + 1024 from rfl, cnt_add, nine_p305, show (0 + 312320 : ℕ) = 312320 from rfl, nine_b305]
theorem nine_p307 : cnt 9 0 314368 = 65858 := by
  rw [show (314368 : ℕ) = 313344 + 1024 from rfl, cnt_add, nine_p306, show (0 + 313344 : ℕ) = 313344 from rfl, nine_b306]
theorem nine_p308 : cnt 9 0 315392 = 66078 := by
  rw [show (315392 : ℕ) = 314368 + 1024 from rfl, cnt_add, nine_p307, show (0 + 314368 : ℕ) = 314368 from rfl, nine_b307]
theorem nine_p309 : cnt 9 0 316416 = 66290 := by
  rw [show (316416 : ℕ) = 315392 + 1024 from rfl, cnt_add, nine_p308, show (0 + 315392 : ℕ) = 315392 from rfl, nine_b308]
theorem nine_p310 : cnt 9 0 317440 = 66504 := by
  rw [show (317440 : ℕ) = 316416 + 1024 from rfl, cnt_add, nine_p309, show (0 + 316416 : ℕ) = 316416 from rfl, nine_b309]
theorem nine_p311 : cnt 9 0 318464 = 66714 := by
  rw [show (318464 : ℕ) = 317440 + 1024 from rfl, cnt_add, nine_p310, show (0 + 317440 : ℕ) = 317440 from rfl, nine_b310]
theorem nine_p312 : cnt 9 0 319488 = 66927 := by
  rw [show (319488 : ℕ) = 318464 + 1024 from rfl, cnt_add, nine_p311, show (0 + 318464 : ℕ) = 318464 from rfl, nine_b311]
theorem nine_p313 : cnt 9 0 320512 = 67143 := by
  rw [show (320512 : ℕ) = 319488 + 1024 from rfl, cnt_add, nine_p312, show (0 + 319488 : ℕ) = 319488 from rfl, nine_b312]
theorem nine_p314 : cnt 9 0 321536 = 67356 := by
  rw [show (321536 : ℕ) = 320512 + 1024 from rfl, cnt_add, nine_p313, show (0 + 320512 : ℕ) = 320512 from rfl, nine_b313]
theorem nine_p315 : cnt 9 0 322560 = 67570 := by
  rw [show (322560 : ℕ) = 321536 + 1024 from rfl, cnt_add, nine_p314, show (0 + 321536 : ℕ) = 321536 from rfl, nine_b314]
theorem nine_p316 : cnt 9 0 323584 = 67786 := by
  rw [show (323584 : ℕ) = 322560 + 1024 from rfl, cnt_add, nine_p315, show (0 + 322560 : ℕ) = 322560 from rfl, nine_b315]
theorem nine_p317 : cnt 9 0 324608 = 67999 := by
  rw [show (324608 : ℕ) = 323584 + 1024 from rfl, cnt_add, nine_p316, show (0 + 323584 : ℕ) = 323584 from rfl, nine_b316]
theorem nine_p318 : cnt 9 0 325632 = 68210 := by
  rw [show (325632 : ℕ) = 324608 + 1024 from rfl, cnt_add, nine_p317, show (0 + 324608 : ℕ) = 324608 from rfl, nine_b317]
theorem nine_p319 : cnt 9 0 326656 = 68429 := by
  rw [show (326656 : ℕ) = 325632 + 1024 from rfl, cnt_add, nine_p318, show (0 + 325632 : ℕ) = 325632 from rfl, nine_b318]
theorem nine_p320 : cnt 9 0 327680 = 68647 := by
  rw [show (327680 : ℕ) = 326656 + 1024 from rfl, cnt_add, nine_p319, show (0 + 326656 : ℕ) = 326656 from rfl, nine_b319]
theorem nine_p321 : cnt 9 0 328704 = 68855 := by
  rw [show (328704 : ℕ) = 327680 + 1024 from rfl, cnt_add, nine_p320, show (0 + 327680 : ℕ) = 327680 from rfl, nine_b320]
theorem nine_p322 : cnt 9 0 329728 = 69071 := by
  rw [show (329728 : ℕ) = 328704 + 1024 from rfl, cnt_add, nine_p321, show (0 + 328704 : ℕ) = 328704 from rfl, nine_b321]
theorem nine_p323 : cnt 9 0 330752 = 69286 := by
  rw [show (330752 : ℕ) = 329728 + 1024 from rfl, cnt_add, nine_p322, show (0 + 329728 : ℕ) = 329728 from rfl, nine_b322]
theorem nine_p324 : cnt 9 0 331776 = 69501 := by
  rw [show (331776 : ℕ) = 330752 + 1024 from rfl, cnt_add, nine_p323, show (0 + 330752 : ℕ) = 330752 from rfl, nine_b323]
theorem nine_p325 : cnt 9 0 332800 = 69715 := by
  rw [show (332800 : ℕ) = 331776 + 1024 from rfl, cnt_add, nine_p324, show (0 + 331776 : ℕ) = 331776 from rfl, nine_b324]
theorem nine_p326 : cnt 9 0 333824 = 69929 := by
  rw [show (333824 : ℕ) = 332800 + 1024 from rfl, cnt_add, nine_p325, show (0 + 332800 : ℕ) = 332800 from rfl, nine_b325]
theorem nine_p327 : cnt 9 0 334848 = 70147 := by
  rw [show (334848 : ℕ) = 333824 + 1024 from rfl, cnt_add, nine_p326, show (0 + 333824 : ℕ) = 333824 from rfl, nine_b326]
theorem nine_p328 : cnt 9 0 335872 = 70361 := by
  rw [show (335872 : ℕ) = 334848 + 1024 from rfl, cnt_add, nine_p327, show (0 + 334848 : ℕ) = 334848 from rfl, nine_b327]
theorem nine_p329 : cnt 9 0 336896 = 70575 := by
  rw [show (336896 : ℕ) = 335872 + 1024 from rfl, cnt_add, nine_p328, show (0 + 335872 : ℕ) = 335872 from rfl, nine_b328]
theorem nine_p330 : cnt 9 0 337920 = 70795 := by
  rw [show (337920 : ℕ) = 336896 + 1024 from rfl, cnt_add, nine_p329, show (0 + 336896 : ℕ) = 336896 from rfl, nine_b329]
theorem nine_p331 : cnt 9 0 338944 = 71002 := by
  rw [show (338944 : ℕ) = 337920 + 1024 from rfl, cnt_add, nine_p330, show (0 + 337920 : ℕ) = 337920 from rfl, nine_b330]
theorem nine_p332 : cnt 9 0 339968 = 71219 := by
  rw [show (339968 : ℕ) = 338944 + 1024 from rfl, cnt_add, nine_p331, show (0 + 338944 : ℕ) = 338944 from rfl, nine_b331]
theorem nine_p333 : cnt 9 0 340992 = 71439 := by
  rw [show (340992 : ℕ) = 339968 + 1024 from rfl, cnt_add, nine_p332, show (0 + 339968 : ℕ) = 339968 from rfl, nine_b332]
theorem nine_p334 : cnt 9 0 342016 = 71650 := by
  rw [show (342016 : ℕ) = 340992 + 1024 from rfl, cnt_add, nine_p333, show (0 + 340992 : ℕ) = 340992 from rfl, nine_b333]
theorem nine_p335 : cnt 9 0 343040 = 71861 := by
  rw [show (343040 : ℕ) = 342016 + 1024 from rfl, cnt_add, nine_p334, show (0 + 342016 : ℕ) = 342016 from rfl, nine_b334]
theorem nine_p336 : cnt 9 0 344064 = 72075 := by
  rw [show (344064 : ℕ) = 343040 + 1024 from rfl, cnt_add, nine_p335, show (0 + 343040 : ℕ) = 343040 from rfl, nine_b335]
theorem nine_p337 : cnt 9 0 345088 = 72294 := by
  rw [show (345088 : ℕ) = 344064 + 1024 from rfl, cnt_add, nine_p336, show (0 + 344064 : ℕ) = 344064 from rfl, nine_b336]
theorem nine_p338 : cnt 9 0 346112 = 72509 := by
  rw [show (346112 : ℕ) = 345088 + 1024 from rfl, cnt_add, nine_p337, show (0 + 345088 : ℕ) = 345088 from rfl, nine_b337]
theorem nine_p339 : cnt 9 0 347136 = 72722 := by
  rw [show (347136 : ℕ) = 346112 + 1024 from rfl, cnt_add, nine_p338, show (0 + 346112 : ℕ) = 346112 from rfl, nine_b338]
theorem nine_p340 : cnt 9 0 348160 = 72931 := by
  rw [show (348160 : ℕ) = 347136 + 1024 from rfl, cnt_add, nine_p339, show (0 + 347136 : ℕ) = 347136 from rfl, nine_b339]
theorem nine_p341 : cnt 9 0 349184 = 73149 := by
  rw [show (349184 : ℕ) = 348160 + 1024 from rfl, cnt_add, nine_p340, show (0 + 348160 : ℕ) = 348160 from rfl, nine_b340]
theorem nine_p342 : cnt 9 0 350208 = 73370 := by
  rw [show (350208 : ℕ) = 349184 + 1024 from rfl, cnt_add, nine_p341, show (0 + 349184 : ℕ) = 349184 from rfl, nine_b341]
theorem nine_p343 : cnt 9 0 351232 = 73580 := by
  rw [show (351232 : ℕ) = 350208 + 1024 from rfl, cnt_add, nine_p342, show (0 + 350208 : ℕ) = 350208 from rfl, nine_b342]
theorem nine_p344 : cnt 9 0 352256 = 73798 := by
  rw [show (352256 : ℕ) = 351232 + 1024 from rfl, cnt_add, nine_p343, show (0 + 351232 : ℕ) = 351232 from rfl, nine_b343]
theorem nine_p345 : cnt 9 0 353280 = 74009 := by
  rw [show (353280 : ℕ) = 352256 + 1024 from rfl, cnt_add, nine_p344, show (0 + 352256 : ℕ) = 352256 from rfl, nine_b344]
theorem nine_p346 : cnt 9 0 354304 = 74224 := by
  rw [show (354304 : ℕ) = 353280 + 1024 from rfl, cnt_add, nine_p345, show (0 + 353280 : ℕ) = 353280 from rfl, nine_b345]
theorem nine_p347 : cnt 9 0 355328 = 74445 := by
  rw [show (355328 : ℕ) = 354304 + 1024 from rfl, cnt_add, nine_p346, show (0 + 354304 : ℕ) = 354304 from rfl, nine_b346]
theorem nine_p348 : cnt 9 0 356352 = 74652 := by
  rw [show (356352 : ℕ) = 355328 + 1024 from rfl, cnt_add, nine_p347, show (0 + 355328 : ℕ) = 355328 from rfl, nine_b347]
theorem nine_p349 : cnt 9 0 357376 = 74866 := by
  rw [show (357376 : ℕ) = 356352 + 1024 from rfl, cnt_add, nine_p348, show (0 + 356352 : ℕ) = 356352 from rfl, nine_b348]
theorem nine_p350 : cnt 9 0 358400 = 75081 := by
  rw [show (358400 : ℕ) = 357376 + 1024 from rfl, cnt_add, nine_p349, show (0 + 357376 : ℕ) = 357376 from rfl, nine_b349]
theorem nine_p351 : cnt 9 0 359424 = 75301 := by
  rw [show (359424 : ℕ) = 358400 + 1024 from rfl, cnt_add, nine_p350, show (0 + 358400 : ℕ) = 358400 from rfl, nine_b350]
theorem nine_p352 : cnt 9 0 360448 = 75512 := by
  rw [show (360448 : ℕ) = 359424 + 1024 from rfl, cnt_add, nine_p351, show (0 + 359424 : ℕ) = 359424 from rfl, nine_b351]
theorem nine_p353 : cnt 9 0 361472 = 75728 := by
  rw [show (361472 : ℕ) = 360448 + 1024 from rfl, cnt_add, nine_p352, show (0 + 360448 : ℕ) = 360448 from rfl, nine_b352]
theorem nine_p354 : cnt 9 0 362496 = 75938 := by
  rw [show (362496 : ℕ) = 361472 + 1024 from rfl, cnt_add, nine_p353, show (0 + 361472 : ℕ) = 361472 from rfl, nine_b353]
theorem nine_p355 : cnt 9 0 362880 = 76022 := by
  rw [show (362880 : ℕ) = 362496 + 384 from rfl, cnt_add, nine_p354, show (0 + 362496 : ℕ) = 362496 from rfl, nine_b354]

/-- **76022 of the 362880 residues modulo 9! carry a certificate.** -/
theorem card_classes_nine : (classes 9).card = 76022 := by
  rw [card_classes_eq_cnt, show Nat.factorial 9 = 362880 from rfl, nine_p355]

end Pem394

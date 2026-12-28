import BriarSieve
namespace A366724.Briar

def stored1n6 : List Ark.Mod := [
 ⟨5,3,0xff6aeb⟩,
 ⟨7,2,0x10a51a1e42975⟩,
 ⟨11,10,0x169f1c8bce33fccc26a372489a62fc⟩,
 ⟨13,11,0x417df666d9d74a7dfd70c8539f6481d6f7aa773abd⟩,
 ⟨17,8,0x1fa47ae921abea4ae948ff32324ddc2e7b85fbbaee1a9f5229f5c3aebf7665cf7709ac8c8⟩,
 ⟨19,3,0x706596ad2aaa03b073763caeca48495363ec09beaef519f0e906f59333f89f76d6ecf507b170a4a04ee943a21c⟩,
 ⟨23,18,0x7f10a781016004fadc2634b1156df57c45b6be5b484a92e51746e3ea62bb02242c8dc5a41b3205ba038b357ffa06db8cc8eb962511b00e22adb1ebef534a84a3bf46⟩,
 ⟨29,10,0xe9461c47afe93465ecc1b226c5717e70ca3a0873b14b0bb74b7469b391dbba3f3e729a2cc6d4ae5a5d70a39cfe355944a889add9cebcee7e931ac4b1e64b3e9a4fb5a66d81fd7c47a13215965311b4a74edf563b97b72996f7ebc8b4732be53b3d9df268165fcd58b2⟩,
 ⟨31,1,0x73a549b0a5e20bc79658d81610a483f071ffd62c4095a99130a92a5a099203f93965801c9623605da28c7f2537b58ca0a5fbfd96d323fbb2e4d1a22b795e5688a9988e48f20ee70bec783b017aae30284e1a5bf4d374273d482ded589a8585da581487a930750de7647dd9726baddf075d3573fa3240a68c⟩,
 ⟨37,22,0x17babe19b3863f5bb762ef4ce5762a9a1dee17d93ded41265c863a305b25e6ab5399edfe88d5e59c5f7cd897756861d4026e3c197fad66bc6ee5568f6b54fd5138a1ec0bb9658aaa8c804832da9ba66754fcb13ca19d264f4bef7cdcaa214c0569d6328dc493c75b7c7b0bf6eb999294b7c6d11da1731319e2dbb82abdb3b37bee707fb9e83e9476b5e1005c157fa6a2c1e2b5a4cffe514c2b984c5ca48dcd322d8662f704cd08adcebce3c⟩,
 ⟨41,9,0x1534cb15b33ccbd8f0fe699e3060e20e5c80334965fb77079de3f61bcacf1b43eacab3d161fbed18f7c0fce9e0780694e93f20fd09964b032503d4ef59358d51ba56ef9a44fa937093e96b49a221ade8a70d70737dbc15a4420c3cd55f8fcf53ae835b0efbbe9caf657ebdb6e5535cad36f02be55652883b5f55fed7b02e10e819b34f4eaa804f53895fa1e804e26f84b98d113b2754d8a1ef1da5f935d3a6fead3b006fc9a1dd98b53594f08ee78e1e9f1bed0da9641c5fd8f1e96b847d52296b6dd5265b93ed79a14dc1a09d55e4da74e29⟩,
 ⟨43,39,0x1cbc131ad697d14bf560963de69956d70772ecf066b820098b07c79acd81091ba37a9ccff762873a66d3f4e196716c62c148818169e4de1c3adaad0e00af0c94629b0580a8a8cad52fbee7622f95f2f77bbd390c6c8ed18cf2168cdc49abffc0327ef6d82d8a70a7cd97b229287234a0f03884b09d4e5834b886936fbc19641bb407d1cdc3ef2b58cf889a8ef63525be66f7e4db8852afcba34bcf0808a683337bb91cd4b4c1e1de3207ec18a90ae4453b26dd4488cfc75b0561869408dc3e5abed11e5d46355699641bb417839cd4bb38419936960c7787f491b01523c63024f22b5c97c921006⟩,
 ⟨47,25,0xc521291ff8fb5bea1ff7ec0a20f53211cb06351b11bc09bf61f462b6e9a7206fc72abda432cf5288441db4d1482cc29554b96aab70cd7e11abb783ac2c1270831ce8119f26865513da92963ea8a7182b35954977bc5d2a7584db7a54773d41d3cd939c30777ec391bdf8e6d689570bf8c3d26940a7d062a5583d42413cda6466e04b8d39430c877be10d56c9d465e9e22dea2aab8d6497fd558f2dab7e66d0bf194e40c08fcceaf975d1b574574481ac49f4249436314d2edb050b20c45bf8d2ed861202ff3ee967fb4e44ca19969254915d1e8347dab29ecb25db75a5b3b071b3a40e57791688cb483bea2ae74fb957c644178576b015b6036bd042414791270cf7c9f0fb0ddf846bbc72992af6ff23792b726b⟩,
 ⟨53,5,0x1937cf31bd5f2237eade1f01feb6a8e26acfa69351e589a8c85631dfdbb23c559d3bb67dc9c57ce49761a511833d7ef269a5f86c0c29f915a1d9876efc4cff18be0ad30ea4b1387e2d907b0dbce46e5e20de385420a5a8cbfad1b00b6eda2dd3df3af839abb5792981b9f33e839a8ef3280c045832ddeb719d29880024fed5c851ffca6f406d380d97cc87650ba5bcbeb79c9cc18f971f4803ff2a77dc0fd6550c56b2c9de836cd8babe1136c17b934d6a30aaf217399d656e8c18f971f4824ea3e2f3ce7136f8aaf111c86a8422689fd4a4db4ad3c8574c571fa4e5e5c4354c3e1e1078c0ae2feba92a387d60215cad1cd93413ac252161b614b12c2db9641f500e80132ce378067b30b9ebe787a9da95c34f6a900df0ff15e02f5eef7b97a96bb36971f0a4c1892633fef49afdd2422a4276e3f569dbcd0779031074965e17825fdf2d7d37b88944391f1f4a5a36f502489a08c0bf0edc0889e66c46afd7⟩,
 ⟨59,24,0x15fd5774fa6ce9c5e97df51db8560ccf6b935703670dc5a366835455014f6bfbadc4ae0c74bbcf8308da8b7521f7a16494d678ce1bff6c339e15f168eaf8981cfedc16acde21a95cad6caf5e5b0a163cf0e3cbdbc946d08485d131b207a42ae80c236a2dd59de7c26e72a1c447cd27d1304fff421c725bfb974b955120127ed7ecddffb02242fbcb5c43c02205403d2f6606cb08680db55981e44b3a7a7f5ba4688bebfbb4f60cc2b1ab20f013c1949e579daffdb580148b4aa4ef3e0c236a2ff3e2de56e50cfe0a222e46cf4531e232ecf70e6856c74ccdc54c32744f17f9964d6d2e6652a448eca6ecb1f6b0eca7023031785c3295d9ca9863f6598db37d35266e315a7fb139fbea9e72ca9bfff2ede511327767e42194edb12f455592cef7f439cd47d7c51b2bc36099f54612215b6563237d9937963addc1f68bf75fbd92f7ca172a192dafc52b1d1fc584bd5f4b61c4cc37e313cd95bfb9d39239961329c74852043acb22ed49843cba28db43f2651edc74eb8b45dc91d80527892d3f7aa7e1eef1b3c9b11e32e134b1bc70d22c9d5fbbd636527a8f19033300b478ce3ef42c929acfbcbcc926bc862fce88314c6228b73⟩,
 ⟨61,21,0x2a42e0c27ffbf5adf8c3b5d134dddad9a2130eba989a90b477480181e61224f3161fb7cf742a54dc8d8cbb3e00046f7f10598bdd633ee4e488613afd5c4e08254a2cadf579da1386f43a440aa94372a5e50da7b8b6e69ad4e9bce46b58c56d7aed3f73cef5d1d9d69090ea99be5e8625b74ebd66164b9c26fbc194b8c81f32423b5ef7d66f3699e8b8546c7b08428eaf3fe3936db1fb8bcb47bff8c3e20ee2cf6d99955bdbffb3051b3c2a91a400648e584da4b7f8887acbcc719518e6ca20564ac4444b10c7bcf620a3b461324c6599026b73dd042ce5d47b2818056576631adc0a4786178dc5d04e6772d5b79f9be65d23e09b4c5d7e3133087d2e1b6144a1235f73ea2f12af27adca0056e7cfedc227cc96692a2c84375cae80ab95ea19dcf8d6155253b3e9b464e2e45c0b562d6e0317e1bd2ddf1cc202be4465b0894c748b78e7b889007136b026ffe8b6f82a8b17cceb33ca26b5e9faa7facb5e21e1e0db71c66ab9c81d1f20ff3347f3cf95e5610cd095285d51759711b33235f204aba07bbeb86434907b7b32f3884be5e09769b2702df6345a7f3aade1692f766294dd5b1b7faaec340013516968afa6a859c8eae5f3ee33fae00db5b60b35954c295161195f435180ddd4ee1b5e47b73e9c7c⟩,
 ⟨67,44,0x1f72a8ab0540308853a95e949ebb7f39140c95301e2dbb62eb5163f80ec5b6127f483c7339883a676600c2b277f10b17676f25de23ed5f050352b583fd928918d8c11c908e172945a3f895ccfb06df7f9d2bd3c4b671b059ef80460c787f0cf6a5a4370dcc77f7fca1fa500f7549046e8cd4b18b3e6536d5b4befa431646f6279e0ecdbb725c67e71fdbb5971d2ccd2dbd5411bfb9598d48d693e782159461763d4a58bfd128946a0b8899732eda4376faf9ea22d158975144169da367ad32006a70d9bc5c74494f999f22ec0a1cd6ca63d590fcbc7fa83316f5d9758c5840b9660d318e0cdb39df9173b05c6dd0b0c05598325f862a5b64b5a58ef77bfb1c93d6e99cb059565989c881c93987c320e37183d4545badfdb8efa251596110dc236876280ef352c2df6f4fb9df1d215770899a495f347231579438d41a41b1839dbe0918f11f83b83ca1a27a75421244b1253d37c92efa54f1ce1e1c0b569d62a9b24bb1e37a2b06b611e064f1cec44a422e8004599f4bfc520272cedcae486358ff7154e9ce4dcb0d61b43f2dfbea25b9dc0fc1b6dbde29b104a1814686aaedd094a4810a7de3c58612b75951ea2fd7bba41dd09ab2d42f299d26bea661c51b4a9df088ac38f17719961c728314def5afe4ee62bb9849a66ade65644f2a909ab3e7d06e9a9890f4d3ee968c98f9358f88172858910b28c66e7bd8f25b13a9e7bfe13ab640d4516640cde82b93e3957d712f76a8e5e6693de9b8264055da62e80cc3a496b0360d54d8fc78e4a364e04d172cf⟩,
 ⟨71,20,0x1c754e32d226d687e0b73c0187d7db0b6d5aeabba656aeef53dc354ec714d74bcafa2fc361069ecca38a26ff3db7297d8e8cc967c70e63ab95c2bb5af27a42e81d0a553bbfdb3aa970dcd8a25e8040b832de65a178e66f579cecd7ce1022eb2c2474e6a3ed2630c27bc67f0e73d2516786e472c17a8a80d437f3c9b9fd8deb6de64792b1ba4d0418beba089cd5b8478ffe65c28b6248379bb8986da45221498d466f71b003823ed463c4974784f31140c507585f54a3ff2f894d1bb8f61d448d42627d6c218d4a0ef1eecb35e928d3ae4c58c8fd0090f5d714e694d7edbcfb853a5372b8b464973098f7cf3760fe71b715c9c0cd0dcd1586b5bb09a1c62818308b4d25cb6c76e250f35bbe4e709e768f3b6a9a0f23c7fcbad2ec595f8d6d19ff74bb50ade8d3b0b9911da2e46a196c8252542cc8c953b2a465d60397657a42149db23f2d81d92344dc85a250da987622621c784fd67656e3558bf48a169f83a0ba4641ca8030d90db6fb54c06e973c3d838814340949343e00b6427f93839cabce12df1d64b340b62ea265e86076056d82439354d32a2bdcb41e8afee4c4f7b409c6fc31bf20c6d6d1bcc0b21d00a23258f71dee9da013195726d3a623f298973bd248500be5bf5551a3b656ca0f6cd4fe4e9edc2d2e52b50b9e86843db5728924e9f9e7cd8e39bfa40214eb157f1160b33b5c183843d01c03a5d169ca819f92214aecaa5790514a5e49fa8decb98e0eb91893aad5253badaa7fcab322fa104e6bcddd67b57be334fb286ae01746ba6482a798e644bd0147d26baf701fa934bbfacc60dfb33c4859f41d8e4808ac11d4b2ea6de2d63b2efe04591ca5ea2d38347cbd52a77705c65bd08ec149967cdb3d3ea48503238d5⟩,
 ⟨73,16,0xe1bb0af571feb3e8e1cb8851eebd2b25ce94d481d6367cbed515b818ab161818d16dad176fbe9e6cac1c17d94be5c7d84d2960382e00898c16ea8a7a54847eec54870366e1ec53b6371f41304ce817edef60b0b97224406aae34225e7dbcb8d707d780c9423b073a3aa80e8276ade8ca47bbe5d38cddf885e0a7bf55b07ea5e18627bc1851030ecff30f3737ba044ab7c073169a5a374908d5290c4aaac67d85a528fb509871dd1a4e66bb9f167b09cae321d19a1417e85003cd7d32d566b8dafa3d7db015c00f11d3f6c515895ffd5385b9d9d34f1e7f92e193f0aceaa9665d7d9ef1f529d37eefa2d06b37be8eb79114c66af440824fabd187d00bd43e19a92f5b76b9d6edaf497bc98977ee50bf39bbb517ab40092f23faaf313713e8df81c74765f0300378e59a19925c4619fbaff5d605f7d16c8916cc6b72762dafbff8d135ff59963a13c8403f978172e2e6cb5825c004325de73b920f79f490f620443b39cda5553f199976502b06b0ce9a194fd8aac7838260436c9c43d2817cbdb7abbc32c3fac7362cb42548219c5ea6159b8714f54cfde1e5278204e5a0ba74c18f047ff386b6dfabe629728632e49078bec711d20d7575cadf7256206ce00d6fe9d3696cb76503a2bee68be41c02d4fd13e745ae7148df757c7c6369f1f3a5ec98419fdf99795fe68c87ec846e4dfe49d09458eba2bcfb592b87d6a0fd1ca35ad77eeece66c4fc1cd55cb46c0f70deed47bcb742cbff80664accd8990cd69dcd6975db57271796b7703bf3d82a41517f1e6c153179cfc6ceb6e31dae4df0df5b31f32c8802c3f24e8d885b248caa710293e33199acd9fcda86ea506b9742979180996601c2d1505e29d4e5bbe985cff0664ef7589bd8316103bb33e080cd67925a8be4829225bc2efdfeab6190aef7508efd87360fae095de942⟩,
 ⟨79,42,0x68c92f0bc2db3a77da1a3c0da3ad056c3f2a377a254e0a7e9557c7121d70f6913ac0f1f7ddd188de460884ef10f2a21f2dca77e0d770887b87439541c9cb9e2388da1619bcb627dd8abd96b39d2d706a9d89cebda8d5d05efd1ce7ea41e7fb8ac8f8bd4dabdf030a19ebefc102499f374f7fe1c6ef736ca621ce43ec95813f5447ba94c78f01074846c5ac009d02aaf569895d82c2533640d02fb4a1dd730279d5461bf4bcdc98593a32973ba787e275fc43fc9c4df74f8d9460d4f16f0eedf4d6e7fc829e7e02cb3a36ab375d2bc0f70b09df6eeb36310beef3ebae907a57cbcfe6b5517d9d3adfeaf1c3b03413a6253e1dcb52b5a126f6297c00b5ce0d921d4ce7e21a4716693ed13fd9d3f90372b86fdf66ce10f5e1319f233fc10992dde4cb531fa0609505022882b253684ec839d3f0a5d8a5de9184f21d7bcfc70e8babbbb38cd5680ae94b26a1d7a76d374260e1ac08a64f6d96df23f3260f6d25cb4eab54a39ab68ae419accbfa4e18cff0e38384dd80df5f30d9b881ff1ec684f624194c38415ef1279719f981b9783c7718b265c4e18aaa30dfa5e6e4c2d0279b529157959df796e68b72cc0a2f0b46d635adfcea2b1864087ef06444aea7ceab0be8380f0813a98cb64fb8abee426b7ebaa6a62bc80e75126f4003f7d1aec7fee3383c63e84a938637494d7fd172d93ceaa30dfa5e6e4c2d052e431591f03dd9e46832f4d30aba4b9cf484f0ad9db6dd186011c35794e8e7d93bd36b657dd7c08f437e89da587859442449ccb3ea108874627c0bc6eeb98e6fde96104ab9738e7ee8fafbc5c6773985633290ec9826e8ebc88d2a82eb04b1d1bdc531b77297f2f92d4120625572b63010ed1f4f3579dabffb09deaba683a88deb1e9560e3c693ffd81f77a74bf3bf899c8c42684557c7cd39089ab3bcca52451f8c96de075db5a3cfd8a39464d1f8b1aacbfc897318b88af051d47eb24b872675aaafb41f6987f6361845a32d3271a3698cf19317a4824c023f44884c63694b65cc70741cff68fd0cde064493ec5ec88fdfaf98c417c07621353d968c39188cab608bffe7e2b73df943e19bc8393973c4711b42⟩,
 ⟨83,13,0x138b6b677c6599f0f715e13400d4266c63e29c88d9cc6ba8c947089393799106889f00f0b7a29ad436be0d824ed98dfd077b76a9640b8187114e47e1d031da1cf0b54db6f9406cc3091e6dbdfd6f5060f8913858d298174dff9113b7bdda59bb634aeabcbed03e2fa3d2ed1acc8540435648a0442fa01b00cd15c9d64066b5cfddd527a448abc1aa2d712a504a7620a49a6a695e9f6451231ef5374655eddbc8c74009b8a6887f17c0ecaf27231e7aa69749600a65f6f641274f5cb443d010a85fc9c57a41ec5c8974d69b4da97edb03a60c43a89e41e9d066fca6b2ee075a64a21b0298d6de4898bd53cbe87d62d50b01a926208aa247da73a29404f878a1c6e914c0602b2cd726dfb0132eb7ce81b78e4010263b432670ff2d5988f0a7529cdc920a7fe2f22e9bba06e5b4353b46e08b9dbef2c295c51d7595ccaffaeab11aa80f91c973c6da66b6e860ff7dc5f9a845930ab5e151bb1574461103ec132f1d79fa5115fababa7c6ee4642ef1fbf2e334e0801aeef5800f19ee4b22a8cce4169a17c6fb76d08fe3464811809301446e56cbed681aff4560d3c94e85975bec888bdeceea4b89a67d2c06e6b4c41f916b14d9643f96e4fffe06324062f7e4ca88cd2e5667ce3a91070b0c669a9277a706e1f53e67340c7cd39fc1ef27158fc4f4a7366a74111a505c5f199bc416e8e5512aa516a07cbb0772dfc10c20fd76e33f48b378f3b561965d06886f9579f2bdd5b89851e3caf9571531407e5f8ec2808a106c60ad87b90ed40ef9c62b155b7193da5306c492b1d547de10358235b83f8a0792c4f6114cc12389e093e96bb91abeaa380a3c4fee1e57a18932ed03389142cf2a461c075988b4a874d1517dabcd250fbf4052778241b2859976710b7e50fc6a4f7e5ae45af39ea2d71e3a78c31df22eee49c9df775a6ac638ae85411e1a51113ed5961d19b10ef5b38aa0783013e792007ad1c83837d497134cfa582222f7b3b591e7912a9b4dffab822ec30c328677eabe53ed9f750d24e89be7dbea6d5facc8fd95b53b6c0540c2c2a2a781a18259a175296f6dfa6ba704eb819cd4aa02e0d04fc32cb958d142b0937637c1851f23a1b0265b35d067e76d221ddfe09779f353a56cfa79120f9afbec4ca4b2b3273e777381c86d68eae8b793196f93392e06aa19d4203a71765c882d110b0c5623ac7a6747d197f724d7022ed651⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n6i0 : (stored1n6.take 14).all (genuine 32 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n6i1 : ((stored1n6.drop 14).take 3).all (genuine 32 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n6i2 : ((stored1n6.drop 17).take 2).all (genuine 32 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n6i3 : (stored1n6.drop 19).all (genuine 32 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n6 : Valid 32 (-6) stored1n6 :=
  convert ((combine (n:=14) portion1n6i0 (combine (n:=3) portion1n6i1 (combine (n:=2) portion1n6i2 portion1n6i3))))

def hit1n6 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn1517 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn1097 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn677 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-677) 144=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn533 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-533) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn477 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-477) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn421 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-421) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn365 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-365) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn309 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-309) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn253 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-253) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn197 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-197) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn141 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-141) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn85 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-85) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atn29 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) (-29) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp27 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 27 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp83 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 83 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp139 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 139 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp195 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 195 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp251 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 251 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp307 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 307 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp363 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 363 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp419 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 419 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp475 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 475 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp531 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 531 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp587 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 587 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp643 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 643 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp699 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 699 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp755 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 755 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp811 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 811 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp867 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 867 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp923 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 923 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp979 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 979 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp1035 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 1035 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp1091 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 1091 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp1147 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 1147 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp1203 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 1203 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp1259 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 1259 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n6atp1315 : Ark.batch (row 8340000 1 (-6) hit1n6 stored1n6) 1315 203=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n6j0 (X : Verdict) (v : ∀ y ∈ hit1n6, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-6) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1824) (r₀:=307) (m:=1211) (j:=3035)
      (stitch (l:=(-1517)) (n:=1320) (r₀:=(-197)) (m:=504) (j:=1824)
      (stitch (l:=(-1517)) (n:=1040) (r₀:=(-477)) (m:=280) (j:=1320)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=200) (j:=1040)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=420) (b:=(-1517)) (by decide) tested1n6 survey1n6atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=420) (b:=(-1097)) (by decide) tested1n6 survey1n6atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=144) (r₀:=(-533)) (m:=56) (j:=200)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=144) (b:=(-677)) (by decide) tested1n6 survey1n6atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-533)) (by decide) tested1n6 survey1n6atn533 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-477)) (n:=112) (r₀:=(-365)) (m:=168) (j:=280)
      (stitch (l:=(-477)) (n:=56) (r₀:=(-421)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-477)) (by decide) tested1n6 survey1n6atn477 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-421)) (by decide) tested1n6 survey1n6atn421 v) (by decide) (by decide))
      (stitch (l:=(-365)) (n:=56) (r₀:=(-309)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-365)) (by decide) tested1n6 survey1n6atn365 v)
      (stitch (l:=(-309)) (n:=56) (r₀:=(-253)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-309)) (by decide) tested1n6 survey1n6atn309 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-253)) (by decide) tested1n6 survey1n6atn253 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-197)) (n:=224) (r₀:=27) (m:=280) (j:=504)
      (stitch (l:=(-197)) (n:=112) (r₀:=(-85)) (m:=112) (j:=224)
      (stitch (l:=(-197)) (n:=56) (r₀:=(-141)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-197)) (by decide) tested1n6 survey1n6atn197 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-141)) (by decide) tested1n6 survey1n6atn141 v) (by decide) (by decide))
      (stitch (l:=(-85)) (n:=56) (r₀:=(-29)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-85)) (by decide) tested1n6 survey1n6atn85 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=(-29)) (by decide) tested1n6 survey1n6atn29 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=27) (n:=112) (r₀:=139) (m:=168) (j:=280)
      (stitch (l:=27) (n:=56) (r₀:=83) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=27) (by decide) tested1n6 survey1n6atp27 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=83) (by decide) tested1n6 survey1n6atp83 v) (by decide) (by decide))
      (stitch (l:=139) (n:=56) (r₀:=195) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=139) (by decide) tested1n6 survey1n6atp139 v)
      (stitch (l:=195) (n:=56) (r₀:=251) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=195) (by decide) tested1n6 survey1n6atp195 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=251) (by decide) tested1n6 survey1n6atp251 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=307) (n:=504) (r₀:=811) (m:=707) (j:=1211)
      (stitch (l:=307) (n:=224) (r₀:=531) (m:=280) (j:=504)
      (stitch (l:=307) (n:=112) (r₀:=419) (m:=112) (j:=224)
      (stitch (l:=307) (n:=56) (r₀:=363) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=307) (by decide) tested1n6 survey1n6atp307 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=363) (by decide) tested1n6 survey1n6atp363 v) (by decide) (by decide))
      (stitch (l:=419) (n:=56) (r₀:=475) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=419) (by decide) tested1n6 survey1n6atp419 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=475) (by decide) tested1n6 survey1n6atp475 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=531) (n:=112) (r₀:=643) (m:=168) (j:=280)
      (stitch (l:=531) (n:=56) (r₀:=587) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=531) (by decide) tested1n6 survey1n6atp531 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=587) (by decide) tested1n6 survey1n6atp587 v) (by decide) (by decide))
      (stitch (l:=643) (n:=56) (r₀:=699) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=643) (by decide) tested1n6 survey1n6atp643 v)
      (stitch (l:=699) (n:=56) (r₀:=755) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=699) (by decide) tested1n6 survey1n6atp699 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=755) (by decide) tested1n6 survey1n6atp755 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=811) (n:=280) (r₀:=1091) (m:=427) (j:=707)
      (stitch (l:=811) (n:=112) (r₀:=923) (m:=168) (j:=280)
      (stitch (l:=811) (n:=56) (r₀:=867) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=811) (by decide) tested1n6 survey1n6atp811 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=867) (by decide) tested1n6 survey1n6atp867 v) (by decide) (by decide))
      (stitch (l:=923) (n:=56) (r₀:=979) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=923) (by decide) tested1n6 survey1n6atp923 v)
      (stitch (l:=979) (n:=56) (r₀:=1035) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=979) (by decide) tested1n6 survey1n6atp979 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=1035) (by decide) tested1n6 survey1n6atp1035 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1091) (n:=112) (r₀:=1203) (m:=315) (j:=427)
      (stitch (l:=1091) (n:=56) (r₀:=1147) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=1091) (by decide) tested1n6 survey1n6atp1091 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=1147) (by decide) tested1n6 survey1n6atp1147 v) (by decide) (by decide))
      (stitch (l:=1203) (n:=56) (r₀:=1259) (m:=259) (j:=315)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=1203) (by decide) tested1n6 survey1n6atp1203 v)
      (stitch (l:=1259) (n:=56) (r₀:=1315) (m:=203) (j:=259)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=56) (b:=1259) (by decide) tested1n6 survey1n6atp1259 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-6)) (n:=203) (b:=1315) (by decide) tested1n6 survey1n6atp1315 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n6 (X : Verdict) (v : ∀ y ∈ hit1n6, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-6) 1 X :=
  of_pane (span1n6j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n6

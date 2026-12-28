import RowanSieve
namespace A366724.Rowan

def stored1p4 : List Ark.Mod := [
 ⟨5,3,0xc7707a⟩,
 ⟨7,2,0x7ece78469117⟩,
 ⟨11,10,0x1b8a2db79c5b6e39b2dcf167baea8b7⟩,
 ⟨13,11,0x1f37d3f78cae73db21848dad7a31e969fb02a2a887c⟩,
 ⟨17,8,0x1a58202effd5fb30473de67e5d1a59cd0fd462f8add7462c9987dcdf62fb4c11f7276e81f⟩,
 ⟨19,3,0x76b37463b061151588d50d9e653fe65764d029d2a85061d3170f6ecc8de14a4af9af6bc72cfba2a3525927eb83⟩,
 ⟨23,18,0x14c0d4b62b3b73a635775fe4137a66d2f27f378b4b6b0794ff73631c2083e65f52c32658e5ba58e5c4d4b0c82271b791d071ac9f5be6cd5f7b1e42c8dc5551255f117⟩,
 ⟨29,10,0x1e9c93aabe16fce4506774925647131ff169c870d7a3b1330eef3f8383fbd63b7156216763e05ccb4a13f7b90f5300e3ebfaf14e91a30210111ec7036bb30feb2a500be3923ceece74ea5e1675201cfb203522e3331f2784b082be0bb7435bbbe2ce80d1c5e20a2717a⟩,
 ⟨31,1,0x175f29a7f4ed9033748e092ae86cb7bcdc90ee3c47e40dcc81a34a36bbfd6d294a4ec4afb9f83f43e6bd0332feaa8ba1bbae888e3b339f5c192f54f5937a90d3ce0953754b40b8c925026534a10642a5b83f0badd278bfb4c138bcdb712e0b7cd7806e9bd403550a835c435e7a225233c7d207991e99a208d⟩,
 ⟨37,22,0x6de1575114d908c92cbb90fa7516cbabd71fde6c9b1e656dc02c4e446ffd6643ef829695a27bb295cfaca6f459b88d112a9367d18e80fcdd0bd9f9b33aa0f0d35fb52bd1a35015981ae2b3488d8c42d8e783e04d6c2e92bd93a574ecf6b81e858f231a4583cda330176678b88fb4508d682dfd94b9bbb9662e69e8930aa5c9b9b978e90666474676bc8f28a8ff07afc6c6dc1020a45b8be00f67b55f7856addfd68fcde8c7407c53d91eee⟩,
 ⟨41,9,0x74b3d5080ab531d0bfdbac1292e7f4f6bf6450dded3eff64f276934dd4521f608897c3b0c31341f315e51d9ae6fce5c94fdf0f395c72cfa7e6fb383b506d6145bd9aa5d3ccebd72aaae2158a3ebc3ca7b7e3d0fb5da14e96a655e3a379bfb3ce9712a9f84f4b3b9877d2249a812b292e7908cd38e3eaa7807732a4f0b0730295e47d67c2c5eaabc51a8471eed391102c77f579dab041de53229b48fbb693c5903e04c5e988708ea31582b54737d99f5769d6cd845bc7c596ceac65b07f0b654192d0b9fd3582525d85ee6dcd646fb3c2b507⟩,
 ⟨43,39,0xc8f5186c7402e6ba04603aa9387f06d15324f823e701b698ca4337606b96ef7082af4f428627cdc7a4ccbcf74de0ed8ee797f0bb0bf811e6f3eac6b83b5c9031caca8bdbe2facf55d85f82c02886b3f4892fb556229414efc4e444639e0572c20ed7488a086162759553613f0887dde066d294153ccda2cb6b5ced81e51d9d09542d66c4662462eb06971bee8d50537972d5cf9c2d796ec59fde85f7ca77c5c11aa399024a82e0ae687caf43cf20a749e2d984a60f18efd8dbf9851997e32fab5b3218d232a11b851b5896059c26bf3a3566b72fed6a544fde61583deea9ba7c6eeb026c6fac02⟩,
 ⟨47,25,0x18035e6c447c960b3f192fbdc8f0c61143a478c27b52a8ad34231f7588bd7b1a3f500abd7e02f215a6bdfd53317ec147be10d46c9d7d1e95e6ccf873221105763aa0fc7747821743a2bbeadb4fb1af59a7b5ef9a4c594c64127ea7d8ea05209ef1ff4c6def851e449c33f7291ae12625f33a546435a39f8a66f5be4c417dd8e371cdcd34cd85ca716a6ce9fb2eed1d9de59aaafa7e437dcd2cd6bcf79e5c4a55bee15cc75f984e511bd748e37b3fcdfa971bb8a777ab32f69c44bfee4d684f005381b6121c32679ae64bec8061d8000f7a36382c2d0a9bbee565d9b920a6628eb450f6f06ed66d6a7f0fdcf0a5f4859c63bbf89bd80bb6258a179dac78a04c9a9a2394638cc4b531b1ee537de7dd26e10629bd26a⟩,
 ⟨53,5,0x6bbbb2f399cd3eaaecffe8b59560eda57a9116f1009aa99a5c5dc9ab3e9a46d51ca1281498e84a792383903a0ebe218e9fa15c90f8c8237670ef1354d9c5a9cd720b3f625fe03e1ed741607d81b105c5c3a965853d5a14591f2fee3b4698455870a6a0dd0d0c22a173e0779a15259e52429880024ff8ce8ad144b8d3f6f7c2f68f2ed17a735349c888e620e54719f1d4253d34b0def3d27fe43bcd0a92cf29c363bdfce9c7c3c45549b876f7060381213357f9292267eb24a67fbfcec622a1e7fc69e0c8811d18bc834bfca301e5879e29654b617565c1627c090038436f407a344ba3ccd0849c13a9f1b0937cee8e966556402774bb1da679d9ac0261a1c144c6c9c1527ae10e78076da8cbfad1b00057c134eda15c492a768f5a1c6f5f589d5453fe5b398601e316482b3d8ef7242f51dcb7c96c931d1961cec4632260903f2c2524c4595823ee88ac87c833407b7f9affd3b2dbea66d30cfbe85586f88a⟩,
 ⟨59,24,0x10a270973b5a3fedc747f7055ec6da501e9ed97174e1230a1e6667b3cfae236a2dd49de7c18eb69512a4d31db87c073c338d42e5bcc8741b90ca19a1624447f55eb27378def1c07f8f8d93a4fcbb2a6f340bf149bea88c97afde62f0385560887b2e711bf71057ffacb8d363ec57b614fbe05dc2f17b0f7f020574fe1fcfa3a7e37265aee3b44525348535ced2f7af3d7bb5ed03a69f2c8e3c76583304b4843fa0f29bfeb893de0eedd5eb214613c82f312499d10731a98b332182197eefdb4c943f3c30f70412fcf135cb5b09459cab802fff4df9c955cadf3e7facb2a5b122d4a44b70410ace237d903c49b417b2d50f23c767d2cfbe635c222da9f279302aa3097f4cb4d30808ff6c22267bdf47aab6da858b03c11333d5ae3a9b5ffd7534b09bae32fc5a433bf6f2b04e6bed28f5a754348d39298c351a64492182fae63d63a5aa341c63a49b418097371c53d2a91115cbfcc0635a8d16d63eadf33175f3da78d53e3c1b723bbb7547928f4d10add83d386975bd38cee2167471b44887a03fea9e0dad356d1ec215ed2b3c35b5d8ad0ef48271901f3f0aab31b8a6f5bac0e5b7b2bf7576a53e2056f84332845a4ccc93db6⟩,
 ⟨61,21,0xa77cb13a4eeb67fa61c1fae26304373c42d71e1852a1b1b9d20e088f2bea0f7177d80118ccd2d0be6e0e3534bc6ccec3f60a490371abd0526f9002ea8c176b3a75246cc3d87b50579467ed323d3e2cba7ff81089227481b3f152554386bd4bdf9fd18d20c4d1991d274a0991d9bd14a5b6d9c1dcde5598c7c64fdeccbf2aa0b6a970dc54760cb5fad362935d0c6111af26b8c137f824d2061dc6d5c2d6f91c958af93fd0998cd7c05ab26d9c05b1bdda3eeb71d5cdccfc2a067b9502bc943b4b693563efede8b674e623dafcb0fbb12fa6c8621a8a227cc0ca0c821d1e6f23bcf77263ca2d82e489a1a27d6575891a9066521e78d673d68a733cfadb6e73210ac229d4377c394f1625eeb99563e82473f55a38155ce2b01fef09d39f95e07439feb6ab24a9ce5d402140a7ba4c54bfbfe4616427a4a47e4c10f0e50b01d34fdfaa4eaae9cd35ee813d09f216216225ce1f40ba03674739275ba1e6396f8f3cc9e314e7bd39b6380b8fba5fa6f4ce1af6c0314a69f2d9d84dc3c53c40ffa9af1953eade7b5e8bc37b3f91caed71ddf67f19a077a56fbc3d4817c62e117d25f4e7e925f9df62758ca2cf3f99b25e8b12d0936e374c78edf050ffbf63aa17bcabdaa56377c96b07cf79e5da8031e849bfbf06⟩,
 ⟨67,44,0x64594bb1a82c25f2d8f956d1fe6c574cca1dcbfaca454a9952b8c6350729c10f7f1da66ce6ee9a33f4dbab5e262bf4adeaebd0184444f7566fc2174809e892e1e0f40e1175fd88d607b6644a862ea7ce2ab70ef5fa00ad62aa3801cf318cfe66935bf9d544f9d3da766e1990d4ac8608a3b9f1e5ffd927ae8acf43fb69273658867ca02875202f286c40727f5f158759b1036294ad1621c7c5bf2c1a9ae41278e45d5f5a5970c171ddab10594f17fe55bfa449381b0b10ab0296029ed915a625dae599f5dbdf37c3924ee62bb985bdeb5ff54c2a83f55e6a8f0ebd421d04a3326c1ef9e34e6fe5d4c3404792e08259a35d2dcfe9ec4ceb91dfdd83dc254cd376ab0dd950b1fc0762db093fa5bf0bf3a929f9417ba3a4fa52953434554bc5ff63df92843fede1e090a774965d01a04ee68d7fe88263fa315b6a14151cc1a55033930b1b82c550a5f9176050e6b6531fdd25e7714870d6cd91a10cb651f0dfc2dce9bafee86015afd02c05056fb605315d3eeca8f173f07a56cd214e89ad474597a0e6282cd9e6dbf13168b0988bfcc2118f40198c9d79cf0b51b8c008eeb12f0df1dab230f1b106bf2e639597bcde201033600a249a4be0fa5bfecaac517cac6c05e26f0ba2c17c63cf0b0fa6306fc24a58d300949785d54ea7a498153ed3f5bd49562029361b29f4fcb8a4c5bf729f991e9ec9ac99263a0686e11a792a81c766de5085284f567c0c894893b7683dc6f30a2e09e40783cc7f1b996559731b6bf7785d119b8e22a630b36f1662fc04607407⟩,
 ⟨71,20,0x1fc8656dd9dfe56ce5180e1241d6f05292d80d06975dba3ddbb4a4b6dd11f2783bc89cd3f73ce66181c0bfb42b7d818def0cfc504940b13e337afe97b66ea9a8ab17e8be28e301c3a983a0e479dd52dc36bf5a9c3e359f6824a62c0cdd5ffe3246231819ed45636850caf0272ecce4e842cc0822d616a51e39cb701e8b01fab3fa69d15d4eb90bb734c97513288593fa12ad21381adda9aa4b1ade922944484dd2289c35d4969456363b08cd54f2ab9cfe94071f56787318df61cc4440d07d860de84b9d5b91c06159502646ad48ec07398c720a67c2fde6f66d4ac7d6b680ff2027adbb17ee5e11a9b5babd7934837dab17f5962474bfe5fbd3f0118ab4358cb62ddfafd5e40a3d13fd897eee24b6d44f515d779a3c15d2bd7708c3cff2fc497b300297c6c2cba992d01cf405f24529215eec76cc1fc37145c78bc5cfd8a2e7b2cf2e6dde8ea544f046a59f7b62116cbe14901b7586da20314af8fa1578ebc3c2c74dace533852e3077f43a5abfda568b6f16cfa6f829664befb7886d042c3ed3948b7462ebec53470435e65293016226ab61e722711a91186895b9423002aecf4ae217c9773203bb27ccb30dcba1fcd76c861df72e7df460287ad4ef9a6189f610097954075a965df8708d5ec44052dbc069c9a552fcb9d3936d475f6f1b29feb2121afacec85e5f14b9349c146a0e1a8eb848f4c25ae5fefdd38c3fbc4a6a89e4643fb040fd96b3f6623512a2c989bcb347520331aeb38ad08db820d94d6e101e71bd9d86eaeaebdd2c9f34e9b37fa03396bb6233c7f961b170882b2efa8b9bba726da8ebede3652e0fa4ce2e2867a994a9ac8649cfcfd14b62025daa0db988e490b17eac48d33a0978871b8106466f7feec779d37⟩,
 ⟨73,16,0x5dbf673ed95c94945bc50297f1ee85bc78f78e2ec97ca316230ae9cf08eb9cec6e9866d2376d3d47e9851256e00ddbec0126ba1b75d734dde49bb53616e65226918cc36b62396e9add8de29d73eba2138730a10d2d957a3b85949bedd2bdbf41c5c44cccdb582ef6f06f18ffca8764811612dd2d65f06b0da5af71d2cf2bdd3aed229b7e47d903edc68e9bf422628895321925e69df1a7799965ed265488a32217ecb8a61765a7c193ee397dd7074b3caf74f61b4b5eeb4f7eb8afcbc1764adf79c30225f6dbfa191d520bcc2d82be24f7892c73c23ef0664a1a8bb6c6ac068faa07cdb9a59c1d77a49d74c7c805661f9e1872d5a8a107c28eec0d347a02a508b46d6df4e810f20db417c53778d10df6bfbe5c0bf91c32e79a086e3fedf8b03b82bf93592ab99a7681c947504536d2811ed204926a887568059f1c1231603746f1e99dd062ff76ae56043ba7c400e1c9f0d0119a5508bcec5180f3f4b4c711f16f636fd4ae0c3ffd26fbc5a87b22759fbd75130cf9de947a7294720455a43a4a0ccbe3f6a0306b6e61c7ac59f8763eacd48526bf853dbe8bfdcb5b23f1f9ee209f8b2b2ea08853765629ac150f6c49418fcfcc528290c2297d5a63508ab88837159db43accaef910ebef03a771b37467cf72cde7241c48aebf5a56deaeb4d250d441e23bda20a67a1920765aafd8a6583f683519dc880207905da6b7c064df345be1e9130eb7063e75b99d0504eec98cd504a9e4b67d32ca3da5f800fdcc35041f2872c44649d4501279f9286004cdf638632e22273b99f23e5cf983263bbb3d06955471451cca3ae28cee30cff0efe5e015db841561fe43e4fff7c37054b08dee1745681c15dcefa81c23a91e17837ab689d72f786867935f50e2e831622a1758b4b77dccf6398e4fb002a70a971ed62b459d9fa1739ecf6c0c⟩,
 ⟨79,42,0x6fd2f372616813ceaa38f817e307491c3181dc00c2ebcb015926b9aeab0f5e4d07a1e6dce3756d61c063e67d07532d7af65d4d235c2218565bc00f27f7038a1018d74e684a837b6485c46fdb37966f9ef9582af26b13cdb4be3aef0a6e256a8f26e21753d6a65c67e9e846b7a5e382117391cf34ec04a8c24e88c19c1ad14def9491644d8e4a7c2acf7da099fc90255130d1574573cffc78a3a66d1cbb2830e0510217532047ff93cf79811d3b6b9b7aec4161a4a581118d7dacfdafed66390665b7912daf60524721ec323910f9d532c61d8d603af4bf2444abd8182e80d4cd6ad3c80b3fe2666dcaa8f28697bbdfcdaa12e19bd19b1480e704afbb3ff05383f2aee92e3e4c6bece0acce86e418096bc974cbc1ca5cb474a5050f809ee20641ef92781874ac3833e2bb59e669c04fbaccb1f27235a1912db9ca035733f02ace21fead17a63b09bac8392637a14105b6e772ceef3ae08579508a3f7919f86748205d56b27ee3b759b179db618cfac78c12c3f87aeedf73ea99c4142c282e8af463140fb9d3ade9727db6acddbcf7d53bb99103b2a7c604aef3d85ed00321c9e7c18629c06cd93f8d70c5c7713e32aaf8d766ac308079fcdfa4a52a975c83da0b30e46068bb2ca1fdedfa8c28621662152f3d4f5fce666d94142ba01507b51bc66b2a49a7a7aec52f230cdfa3b794342e45d57fc684f18908e49e39c914477810e2f39ce5a32409d774e790de0f8b10fe4a519100288d2543301a4de4244f4e7cf18290f55d008a67b9fc27c9710c42c9985ae394d79165dbcefed374afc4c655d568d122e1d48d6cd51003702e3fc91ddf73ea52e50c3f74c9cb804e57c14d1f8ea575aa4dd5dcf7db75ad847698d17c31c786dc614bdf8434cafcf4bd7cc418f9b54153ae10a7c11f5c4d401e9127d61980b1cd27aef87ab07dbe63598899c9bba29ecad9acd836debdf5b2cc94c05940c41a17d89da02250699eb67a60cd164b09c67b4cdb3d65dd8d02cbce251ea351fcc99063e3b78fb51c80800a1398dcf753a850e2863ca159c8cf1e4001cad737669bb084b922b59a5713b0c4e6ef66eaaf895beafd9c5d7f3dfa40⟩,
 ⟨83,13,0x3d6dc5c420d44be6e836020d0d65e28034db3b76792bbd1277caa2cdb53e5754c39e8724032cc25ebb6848dec55bd6521be1171d91c532c84920263cccaece6b30df9efff2795a5c2dcd0a18d7575b12e5c39eae54a734505abeb0ba9181c84009abb919f37501daefaea26d9713b5cffad465b584a50da79d80ef1a55ec20bb363553677dcefb4855dac720531f403294492d53f9213fba9850cea8cb5cc63235adb3daf1964a10fcb68e33c2808c66c98563c083a33740eb878f22fecd562950f4e571189f18e2ef2d9fd5a0e77937bb571883de8634a8f71ab9c2cb65e315fd3b23403f7d965e68b266e3a9cef76b056b6180b1aa4e605c98df7450ed84569e5fe38936742fdcfdd05eb7a10bbe21bbcc071a1c86778eae52af18f17e7e559404b7cf4bc84dc863a7121d5f6fd95dbfd2edd4a81496cba3cd92d71544bddf60b0aad19348842e13262f2d14c883c887d891f687072a1ad0cc54847b086637275c59df0930c51fdd5730c85fc25f1c6ecee88557cf669f73f61da7836106a684d387af5e1ecdf13931046a436ea79ada1ce3d7ada68be34191eb7254a7124fadeb4fff7176a9699b3c34cdbab9c1c16067adc2add8dc4febb045fecddcc919c264964dd358f63da150ff49205891edec76e4f58f315dfcbaee4e9aa807165d34bf041b17111763de637bd933ecfa40a13d23b68474872e00e7de94a3f83d49e29fa9d9bc8499f74642b74e4ddf786eec2a7a57c73d4a3b07b7bf23efc7e6061fdc25ec6013d6a502ed06b33994fa45bf27efc4b65c4e5574f597eaecc53e6f0ae2b736f8004be04bb114f968ec16864dc8f180d7658df3063254ff943a2f7d1a637a657da04277cb8e8522b31fdb38f7af6904e1d34f0ca508e37fd1617cc4616bfb29f262a13700036f3dcf828d1b24705e99aeca68f0ae3b7dd696ae6fdc13a5f30655945d0b6263146eafb4d9d99c8166332fea63f2c21ede278b123008500010d1141f34a9d2e2e21f7676c62f0d7a3e67f20ac397ec7a3c8881688647a0bf76ccb588df2ec4aea2d641ccacf5c889a3a8b746102de32093ee7d4ce0eb2f36f785e35d2f65d09e02ea81c78d5ec463347e5774b0338a0ecab49a4559e45cd8093c7a5109bfc1c3ea59bf746c7955aa7c36e5f71b64ec38b1275fed3909f87b290e4450fed5cfe1d409f78c4cb33de2dbec92326b47e9a4ecd380⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i0 : (stored1p4.take 14).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i1 : ((stored1p4.drop 14).take 3).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i2 : ((stored1p4.drop 17).take 2).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p4i3 : (stored1p4.drop 19).all (genuine 32 4)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p4 : Valid 32 4 stored1p4 :=
  convert ((combine (n:=14) portion1p4i0 (combine (n:=3) portion1p4i1 (combine (n:=2) portion1p4i2 portion1p4i3))))

def hit1p4 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn416 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-416) 138=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn278 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-278) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn264 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-264) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn250 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-250) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn236 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-236) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn222 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-222) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn208 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-208) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn194 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-194) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn180 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-180) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn166 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-166) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn152 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-152) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn138 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-138) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn124 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-124) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn110 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-110) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn96 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-96) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn82 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-82) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn68 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-68) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn54 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-54) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn40 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-40) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn26 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-26) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atn12 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) (-12) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp2 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 2 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp16 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 16 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp30 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 30 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp44 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 44 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp58 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 58 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp72 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 72 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp86 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 86 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp100 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 100 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp114 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 114 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp128 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 128 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp142 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 142 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp156 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 156 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp170 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 170 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp184 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 184 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp198 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 198 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp212 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 212 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp226 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 226 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p4atp240 : Ark.batch (row 4980000 1 4 hit1p4 stored1p4) 240 177=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p4j0 (X : Verdict) (v : ∀ y ∈ hit1p4, X y.1 y.2.1 y.2.2) : Pane 4980000 1 4 (-416) 833 X :=
  (stitch (l:=(-416)) (n:=390) (r₀:=(-26)) (m:=443) (j:=833)
      (stitch (l:=(-416)) (n:=250) (r₀:=(-166)) (m:=140) (j:=390)
      (stitch (l:=(-416)) (n:=180) (r₀:=(-236)) (m:=70) (j:=250)
      (stitch (l:=(-416)) (n:=152) (r₀:=(-264)) (m:=28) (j:=180)
      (stitch (l:=(-416)) (n:=138) (r₀:=(-278)) (m:=14) (j:=152)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=138) (b:=(-416)) (by decide) tested1p4 survey1p4atn416 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-278)) (by decide) tested1p4 survey1p4atn278 v) (by decide) (by decide))
      (stitch (l:=(-264)) (n:=14) (r₀:=(-250)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-264)) (by decide) tested1p4 survey1p4atn264 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-250)) (by decide) tested1p4 survey1p4atn250 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-236)) (n:=28) (r₀:=(-208)) (m:=42) (j:=70)
      (stitch (l:=(-236)) (n:=14) (r₀:=(-222)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-236)) (by decide) tested1p4 survey1p4atn236 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-222)) (by decide) tested1p4 survey1p4atn222 v) (by decide) (by decide))
      (stitch (l:=(-208)) (n:=14) (r₀:=(-194)) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-208)) (by decide) tested1p4 survey1p4atn208 v)
      (stitch (l:=(-194)) (n:=14) (r₀:=(-180)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-194)) (by decide) tested1p4 survey1p4atn194 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-180)) (by decide) tested1p4 survey1p4atn180 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-166)) (n:=70) (r₀:=(-96)) (m:=70) (j:=140)
      (stitch (l:=(-166)) (n:=28) (r₀:=(-138)) (m:=42) (j:=70)
      (stitch (l:=(-166)) (n:=14) (r₀:=(-152)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-166)) (by decide) tested1p4 survey1p4atn166 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-152)) (by decide) tested1p4 survey1p4atn152 v) (by decide) (by decide))
      (stitch (l:=(-138)) (n:=14) (r₀:=(-124)) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-138)) (by decide) tested1p4 survey1p4atn138 v)
      (stitch (l:=(-124)) (n:=14) (r₀:=(-110)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-124)) (by decide) tested1p4 survey1p4atn124 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-110)) (by decide) tested1p4 survey1p4atn110 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-96)) (n:=28) (r₀:=(-68)) (m:=42) (j:=70)
      (stitch (l:=(-96)) (n:=14) (r₀:=(-82)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-96)) (by decide) tested1p4 survey1p4atn96 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-82)) (by decide) tested1p4 survey1p4atn82 v) (by decide) (by decide))
      (stitch (l:=(-68)) (n:=14) (r₀:=(-54)) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-68)) (by decide) tested1p4 survey1p4atn68 v)
      (stitch (l:=(-54)) (n:=14) (r₀:=(-40)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-54)) (by decide) tested1p4 survey1p4atn54 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-40)) (by decide) tested1p4 survey1p4atn40 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-26)) (n:=140) (r₀:=114) (m:=303) (j:=443)
      (stitch (l:=(-26)) (n:=70) (r₀:=44) (m:=70) (j:=140)
      (stitch (l:=(-26)) (n:=28) (r₀:=2) (m:=42) (j:=70)
      (stitch (l:=(-26)) (n:=14) (r₀:=(-12)) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-26)) (by decide) tested1p4 survey1p4atn26 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=(-12)) (by decide) tested1p4 survey1p4atn12 v) (by decide) (by decide))
      (stitch (l:=2) (n:=14) (r₀:=16) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=2) (by decide) tested1p4 survey1p4atp2 v)
      (stitch (l:=16) (n:=14) (r₀:=30) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=16) (by decide) tested1p4 survey1p4atp16 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=30) (by decide) tested1p4 survey1p4atp30 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=44) (n:=28) (r₀:=72) (m:=42) (j:=70)
      (stitch (l:=44) (n:=14) (r₀:=58) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=44) (by decide) tested1p4 survey1p4atp44 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=58) (by decide) tested1p4 survey1p4atp58 v) (by decide) (by decide))
      (stitch (l:=72) (n:=14) (r₀:=86) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=72) (by decide) tested1p4 survey1p4atp72 v)
      (stitch (l:=86) (n:=14) (r₀:=100) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=86) (by decide) tested1p4 survey1p4atp86 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=100) (by decide) tested1p4 survey1p4atp100 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=114) (n:=70) (r₀:=184) (m:=233) (j:=303)
      (stitch (l:=114) (n:=28) (r₀:=142) (m:=42) (j:=70)
      (stitch (l:=114) (n:=14) (r₀:=128) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=114) (by decide) tested1p4 survey1p4atp114 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=128) (by decide) tested1p4 survey1p4atp128 v) (by decide) (by decide))
      (stitch (l:=142) (n:=14) (r₀:=156) (m:=28) (j:=42)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=142) (by decide) tested1p4 survey1p4atp142 v)
      (stitch (l:=156) (n:=14) (r₀:=170) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=156) (by decide) tested1p4 survey1p4atp156 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=170) (by decide) tested1p4 survey1p4atp170 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=184) (n:=28) (r₀:=212) (m:=205) (j:=233)
      (stitch (l:=184) (n:=14) (r₀:=198) (m:=14) (j:=28)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=184) (by decide) tested1p4 survey1p4atp184 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=198) (by decide) tested1p4 survey1p4atp198 v) (by decide) (by decide))
      (stitch (l:=212) (n:=14) (r₀:=226) (m:=191) (j:=205)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=212) (by decide) tested1p4 survey1p4atp212 v)
      (stitch (l:=226) (n:=14) (r₀:=240) (m:=177) (j:=191)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=14) (b:=226) (by decide) tested1p4 survey1p4atp226 v)
      (apply_pane (h:=4980000) (g:=1) (k:=4) (n:=177) (b:=240) (by decide) tested1p4 survey1p4atp240 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p4 (X : Verdict) (v : ∀ y ∈ hit1p4, X y.1 y.2.1 y.2.2) : Strip 4980000 1 4 1 X :=
  of_pane (span1p4j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset1p4

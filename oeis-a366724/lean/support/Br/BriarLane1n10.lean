import BriarSieve
namespace A366724.Briar

def stored1n10 : List Ark.Mod := [
 ⟨5,3,0x1f223ed⟩,
 ⟨7,2,0xe199c30d024f⟩,
 ⟨11,10,0x1ebe7841f484c94b5f53c658a0b45ba⟩,
 ⟨13,11,0x1c05d6df7ea794d253df5589b8d994700db05292741⟩,
 ⟨17,8,0x14e16cb3f1b1ea0f73f4e2e60f63d19967e5a9caf000f377bdf1b7993b79be3bde6e815e0⟩,
 ⟨19,3,0xe171b932537ff4ca8a7db3daa3b3c3ded13cff193a1cbf6daf499d8fec5978c7e8944d01fec03950b6b34e1dd7⟩,
 ⟨23,18,0x10dfedcb2bf9648ff95212a579d31a7e6ad63326d3cc66f2ec0576c7407aa79f2c2a046039ef569ad93e8ec19e85dcb7162170cf418c70e941bf7ea57a353d74501f3⟩,
 ⟨29,10,0x128dce106176e868ea310276c13ffd7a9809fda7ca9fcb9ba8735a16bd66ac597ffd5b2ae00b153ae44d50794b831c585822e360c082e8a34a1d8e7d948006d1fc3aab2803e26bbc2ff768be12143bdfbdbaea0633e945c6c960b07af9a4c6fb934cd6aa4d73280f6e1⟩,
 ⟨31,1,0x1022dad5a227e7fabdff9c7293f97eaac6daf098813f64e26499e08dc75c1f0816beb235fa955a74062a6895dc2716c35c84b2a26247d9bc2927310779c428bf7bc7257db474d0981365a14f680bdab134b6cbff662ee3470f616fba787844665b16cc2233445bd9df67c7f402978162571f7385f709e7f5d⟩,
 ⟨37,22,0x12056d8073d0fcfc2ffb83047949f01ab3fd6275482f8c3c7f51ed95d49507fe722d1e2115ea59a36f4e44bd7fa3b93c549a9d98dbfd3a60775fe45732d9005f16300d3d4c15bd1185afae6124e7d462bcdc2456877b859514630851aa20394d3268c883aa22af38f15b9e5c8a6d466bddb45097f89860595e0f16bbc07284d886a738978ed0d640e60f3d09bdd19b77fb0e5fcc5e9104a5e745368c15dfd2a9d9f7996130b4c9561b2441b⟩,
 ⟨41,9,0x1d9c15a839bcc76534d9330673d27b126be64c63ab3edbeabe2a4f00342589a9fe0476510aeb552c32099580f5f547446462399a3b1b3b0e3efe5f35138efe1b0ec8ca7c2e3909d74fc9fe8d685a7ee8702c67c23c1698406504f921fcb29b45eb466510ffb90abe52b45e2e36004744ba619ba300e7afe0005b1ca273bdb16d375e908f08584504e1b70eccd6ee4eedc2d3a615ae3f0e57aeee27a01389be09ffbbd473967c6675b33bdaeddc6599c84022f1c6b9085eea7237bf3742328d4d2b0acc2598764af92418272e14ec63fb605c1⟩,
 ⟨43,39,0x1148a1389a6179c506fff49e73f515ad77b49fc149b1dd345a87b58b52b547681479d0a7c791ca05d1ed862db79e695dcb7e805346214cef042056a60909193ceb578597e9fc35bb592c822aa234bc415c9e7fe20b207cabe052d9faabb0b18eeae8523b273d82c0d249d52337c81fab6a92c18ef264dc68778e068384ea72f884b6eacef77c8f3971cbefa72559a610f8ae871db7206de4ea3f8a095d4b1a73ac45800652ee21ad65788f65161aa8fc1ba9bd7c482c0f4820fc8c5840646c0bd08703781c680e25e96f6413129b4cce4e49ad51da045a8bee23851f1ad5e74ff0498c5295d40c6⟩,
 ⟨47,25,0xc49ecbadc287646b92b4f6e9f9ec3f8215ff9253dcbd2c9d24d8abfdbf609c79065f6bc4d97793b5ecb3c613da9544ef5aebd295a67260d3754aa248057a42f9f06d1b85a1e538cafb1c368fd1236b36c5e045baed144b8b2a3d6c4bea246d16241541b5597c7540566a452818e9da0bf09dc9dce52dd2956f32df624fee9ce73aef6d3de83c75c8d2984478ce76a8fa5002b81bc3bf62b03b18f8d598d869e055f52cd417f5bd9a561d02d22b01be481fe6f3535fe1189fb5b0216b2ce2831dfe17541577ffa7b7e6757cbae8c7b7f7dd21a509a1c4a2b65d2db792f97983697816dd3ecb46c9d4f7c21b3948635e9d54a02ef7b2ecc8eefe957caf374cc33aa3f2a2d98e3cc404a6bde9022e838a556e2cb086⟩,
 ⟨53,5,0x17e6e3b657f2232c370f62f1b9d688b4b9565a55134102e9d2712a9fa1fafe0029a6b5ad9493aee79d04b664350ba9e3290c859fbe6bae4572a335eccd2ef5d737c3a2e7ca16be39f6503ddce89ea440d116972acb4aa38219caf19032b8b1c99cd97a0b3179028318ab8b24a66949133fe716a4ef7900aef7e95dd429e24eda57a9116f30be48ef466f5e3a0ef20620e92c8732e2ba0bba92b43b1be28e8c0cb399cf4dddd6d47277cdbb8738c66d8024372e62b1004ff5421257c5c8caddf980423e715cd3097c43b5a5e7236935fdc9000b798aa69e29b9f9b7306cd09a04d896bccc10b880f2e7f065813be2c3edfe6bf90668061cf8e5cfef7189b07c7af1519a5d3d5da9de9d6f70c8fda504a737fc1a245c481e884977eb25efdf531bc9e70145c51f6370b506299bbddf60fc0c4b135190ac751c42c466aef91f4e0588e420f0afaf2f03875f27fa5bcbb556f34bba5cba53ea67a76fcb1d228b517⟩,
 ⟨59,24,0x14cae83dbeecf3df3418695da6442a4b52c093034bcc36a2dd49df7c18460ff72b322559cbabfe5b01dd2f6888ac6eb32f6ce206b5ea087ed21c0e7003a7bab6e68badb516ea4ef3e0c26b712b831d2b5fd06c295aa84bb0b56cfced5356b3819a562b53de3654c9b305be66d1999d265f5dec12f563db53504bf6f17be5fb71ae42538af9bfd8fa53c46e5074a53f5302c77c808449f0520daf5192f635a7296e7463f0e5dcab4b236dc3ce862d33114fac1c795fda0d0367f55c75f69c1710ccdc54c32744f11df4ad5458eaf89cef896d228088ec219dcc4f6f7bfe33f1567dca40a8b828ed779ca59fe29ce2db3ebc8f84f5eacac9c3ce39dd047002673d16af2235cf70e4d9929e6ea742eea8711c981cfedc151d5f146bc37feb3c74dd990f150a57100fd98fc19275f37f7eeeb291d7fdf94e779f0691b516ea4e16140b9ec29f6c5faf1c85d1f3d6004d14ed9f0b980efb64d8696c3e3554d33a38b0e56b5636524593abf7782c8363ab35baa846b9ee1c9b3253c2a5c3d537f738be66c24dca301ab1bbc198b4c8498a0912ea4145b591599f891991aebbb420f2db288ee5cd6265935b4b9994bf807c2ebb644a413⟩,
 ⟨61,21,0x1d1f4573454603cc34583fe6a31a2d5daa5cb0ae4dbc59c188d3b3ddbe121e5823caf71848b92e4b128b618218e7d238d478c07dc6f488c2f17f21534a6d864943b31035b5b14618723d504ad25c7ee19793a9b33377a9aa5414a408f3169e6cdf7bc2e3492fbbcc1749abfd646080e956362de0eade684a50b2e51c0b328c33176a2f2006894f2304b77aafd3c0dfc35367f59e40a593b53e90390ede1f969a852cc2b66d6af3d311a0d1051510aed563359d1955d82e7ce22a74ee7661ec020b3d17908fdc194e6b80722614606bf470e460544d0af8f9fe6f6932827ae755e45dcdbbce2aa16992d4c510dc8f9b977a330a75d488be96b7be363f6dd8dfae1f2741016f1785f4d2376fe76df7f4165627f8a0d70ce5e017a8534e53ef809f458c72acd9c78f0b242672e72589208e5ff035f39121929a0d72b763f3ebbcb21e1d707e829e784d9db7b99e7c753506d14616599ea388de46d4b1232a1eea253f9a9e12ecb62b54fd7514f0871b93bbc76270dd0bea9cc86ab93a926063ebb55e3142093fd3c3bd1306992ee31ed99ca4ead7718499ef5ab82bf87417a426ecb9a29959ddc162d61ff3dca3bfe76a523af5da0ed179f4306e9ac399bd55ec1881de315ffccd2173cd0c9b35b3edb9b2f62⟩,
 ⟨67,44,0xdde2e42740192b299de2a18ba9f38aadc474d825ca2f2c1fc3b453d938fbebcfa3ce0294dfb1830fab55779761b9f2d1f9adfdaee8caebabd629c33004ce330856725719558bcc5a97f1fc0d6bea857ef43a2854f0b5a212fc09bb8bca1193c7f27fbeea11eda5cd8fbf9599ebf12c3d7b8004b33603f64fa89fd012c5104361de152acc7bc0131432cfb1ac93ce81b2fcbfe1e4a00ad814e8ae08204b9adc265ff954e36811fa9b7ab25a772638d5d5b95cb120432a7448d1683aaa78d702b85c80abb4c5d0198608dee7eb248564ad73335406b93e0003639dd6b8d4288c0fbc8b5265fca69049996bd69b9fdf18035a027286c21a955fdf65ba485c586755828566a51ad75d7d03f9ccf0104f8a3c10c7dd02628d985bbdc3879a5f8e5223bd354017ad7897ba1414d032637aaefbd0c411811c63ca5b68e0766aa7c9b7f9a72d6de06f96d7d3a3a58b293c4bc546f8376c0c3620a21d9aaab39e5203afbd64623a1d221f77345db3bebcf6928ef22d0440f51dc714716d9a7295d4b56bb53c63e89246a2ae0f854af0c93835b8fff2cd1efb8bd1c1cfe7544b300e92fb5fdbe527068f166bed025101cce6ce25691e4513a28d1b850d1e5d26660c2da5e816c3558da5e0f82da6d955900a8aefe62fd108e1159b917cbdf9f928dc2d49ec50b2852836c5f0b03f13160cea7add79cc159c5cfe3b8ad3680d6615308a6af761eac9cb217b1fa52953434554c749fd81439ad94c7afc8b1d1da15d9b9322bd140e60a221f5dedbf8489b5a7411bd9f2b⟩,
 ⟨71,20,0xa8a7886a11153b3444cdce82c3b11981731fb58361c38c64b2690202596f5c98f06ba536c9bf3dd5cfdd8a22e74e7c4f8ddde3fb1a125def860b5bee5b760347358513aeb80faa75aecd72ff3a115a4931e807fceeb48a3eac0cc66b0e7155aa90891a1c4bfb35041c24c5cf026d287e522cdde858c34c225ada3cf0828d24728501ac9e5a1aa9075808c85ac98ba1cc7612266a0b11c51ddfb248ab3fe7e86aff670478cd64d8681696e8db673dcd1325741d292c5a9427a8c6580e1798061e7c63fcda61f68226122e85b60217cc3d15509571a35234f49dfeb7ce0438c37c8f77d982f85224a2fd99cc37af68ac3c09668bbdba7ca952d74d42ae2ccc9e4bcb0650b9ad505b18dc51580f7da31e88657bb86a9a0c9ce13ced1e7627d71b4f0408e0ef43b57c56bb5e4905c0216f097e1fa395dae54da2110c1c0f6dd6b7479add29fa17ae1f504c12b7cc78c55ab9c3f4d772c65d12a34a3971036908a0becee4383ab3433dcaf39b4f39882e238eebea7228378d3331392ac10a870d87d92fa6c969cd8c7d37bfe69ffa0e08d0c9a67a99381a4005b5aba3c770ab3cbeb12b053d2c04f4c4ade31a162ccdfc92c3d7e4131092ffb5bf416e7c0b8a9a4fc002f97a92df9d194d7015a549f5cba77be5c8120e2a068d9792acf5a8987aedef1cb73bb5b619b29776e5f2d8f2bc91dce4c1f4abc922458629041d0af538e8d1c1604f9e8b913e97dc0cbca6ccd041450e39a97d4e76aea19de4d0ffa9dd7065103d756ed6b837351ff32cb9c5415d76acf869cae4d3e7cb62a99abb7d21f549fe2c8e52e2d63b2efe046a00e97fb8be93172a9fabe48f72f63dc5947e9301c76d164653924075c74502f528ea308e75448ca9fb1e91⟩,
 ⟨73,16,0x185ac76aa78735a043900e09f459df7917e56f9e692c1c1a76f4e6176f3fda1e312f714bb259cd385c2fae2841f7f01acf96b887dd9f206bb51d5249dade81e57b3a52d95404a700415efd56c1fa97910bc144dbfcbfd7d1ac9675c6e56fdf7e01ef75b1c1d4874b34f9e31d82999a9e5d8da2b0e1c6bd2580a5c52f406a7c2b84063dcf04eb5f84effe25f450aaa276f079d0ccaa47b658d0ea550ee939b69fd020fa0eea9a463294f838e1811bf91353fe4d0fd4d878e6beb531dce2131fd2412b95169c1212534db89f06b1a282023dbd5b18d950b50888568558e81e3abec7ded2a4d01fcc8cdb26249c4f068358c67121e3756a666a0b9dd900c0fc76bf9871f3a6666c4833c16de8d842e5e2a536dd78360de581c8f7ffa5181e20220fca41f58d4efc26d2316acbcee188a7ed7cc8188959c802f20cb6383e3b4db73a89526dc142f7cedda544af415c851e1b91372d1e091512fc3e19323e517af8b87a94b63190c0a378580bab7b0aa64d2cb32ffa7b5f9b7d90af163929a6a660a04feb30de97065b5223521fef9e1540364ecffb47f4cafac6bc3594321334626534a9686c5055a40e84bc6d3c4a1ecdc02f5c5409a49a935fb4b38677c15f9558408829c38b1b115f5a7f60d6da71904f9532671062eab3ca85ae9dc2ae5728278368852be44147419447afeea8853bcbf72efaea2a7ac8595fd33641e533705cc5083e064094cf59d5b0cd2910b78eef73e7200aa715e31a58ceba89affac8b1d09e42e28e713407dd78be6713299758f1bbbc51eb893ae8d68b4adfcd7b937af4ad594106e5d44a0ee009e9b9f9f662b4e1f1665c1250643d6145a8223908e2bec1f2aa6d7a90be9fddc7a9b365721ae1120dfa596c72debe5b5f2c02f5310a5cf820f1fd59aae6073e808db5449c5bf828413768a98b91ad8ff⟩,
 ⟨79,42,0xfe5bb45b23daf77ed1cafd2f372616813ceaa34a3d46a9477d321254d3206fbc96010977b73cb975768b3a37c5538d6e9b15461bf4bcdc985b04f3d584156d88a5878ce1acc03310f1ee67fb7fa805d8b12d5269cf98b323d88f548d5fb37c45c8fc9de4197bc244b9dbf6e92459c8420889360ec9fe44a1fa35a4d1e14ab73113a6d0bc3b1f8ab9f55ed19b1e2db2801fa49754f035767b8cf79bdae8eeea433ec4e8d9dfed356bf8d3d7b6e4350c1eec6e975163a4c80a693b7a884a94ebcb620058a7a14facfd20ecd07bf6ce50dbc67ed9223f455aa97365be456e6970aaff66ffbb97cb4c0bb29df0f0fd99c7af2e4a7f8c0fb7ffef40dea227459e47ce1595a907af60f0c86d3b8058bd6d42e5f19d9c8ce4892bf0664a0b9826364a9c14fd2aaf8e243ae8f406acd53acb703b801e0b3a84b53cab51f6f98cf415e1ff458806e72badf541ce54cbfdbaa955b397937a00276ec7575279f9b8a7278ce89f05d256d5325fb939a478827e0a306a7bfc9c4df74f8dcef27b033292100d593588facfb71682d04d190b60cb7ce7fbe6659b3445e0baae3457937357d52d411625964dc7307d42f33c04c475fb0c5ad11f0d708c154f836fbaca31a74a16dd6069edf851ef09528a5efea3ae9361aed2034ff5c7fb72c931f89a2fb9abdbb46d91fae59cf585d942bedab9ffdeb843982cb13c48017a9ccca36954600dfe43b0691de1ccb56b7c15dfd382533640d02fb4a1dd73a36cbf85f8578a2655274f9a390bcf6d47b28398ddb9e7b651d71a54814888c32dd832d457de8cc1e79a88c4ab37ecb62bba36654f36199fb29ec72acbf498056671d9bfbfaa671fd1d65f67538511ff912e6317115e0a3a82e3b48b7ef80fafb009beeed4d5d8c70e7fd71822c5eac98810e78733368f497f9a6cde6a8b015ef786dc615f78f37f323385ecad7c67f4fd0b97abd95a04f3aa8c37e979b92065b3f4c771b1c9c477132223d982d90760785d72354d095f454eb428c68ce267c04d6534a72e197f5e759be0c776f0d5ffc05fa7a2a5e9ff3dc3916529197363d69feb6c53fdefaccfc8ec2329b39eff27137dd3e3651835⟩,
 ⟨83,13,0x1d676a846afaadfa9bb3987751c7c1b8a0d0115f21f045ce2334ba13d50d1232abd7cea51dff3418f16c86e8a7b54c1fbfa1e7cc0d184d478469384a3ab6cecf8a4427c1841d7c3e7ca68016d3b0c71426d7afb4d8367ae9c71a9ce7fac9abbcf447ad57e26fc4f97de521b0fe86b04dfe4dc918b7f86fed8b007d858e901ce5c1b9ca355b69f867bfc7db2ec5acda2839f6b035a4523f4b0deb50202e6ba53ff81955329cdc6b7360f1d264e513fa4e37f1f5c3851b14c8b96e8be9c13ae067352a816fd35e55a778e10f4d36f2efdea13acb88b818ece18146c0061fb7cf058a88ba2c9854add71870f955decf3c60f09b6780cb7b8b02e62da6a88893d0948e1dc5bd193eefb4deaa9a4f34ebb607d4507ff354e86a4969301c30dd374323a70862657d9b61dd78842fcd153eadaf6b184c3422ded283ed2c1cf9c57fc965e5d6a0203d064bdedf26f3810666dda09d7711ec5fcf1d06eeeb4f0efabd15c739765b40d9b19453fc59d5ab6de588437811131b890ff76a38c19958b4ceeace26fcff9000a2bf706beec890a13c5939c8593cb16b1bd9c6d45798fbb23fdbdf9e124e5acd408c47150c7ac805d123d5ffebb69bf3c7f3673de34767a2689f350ccc45eb40c3188276d3b7ce93f5b2b4e4ca5fcdc4eb94073cfed87b8cdfe8dd2f892d021202263ab41622f511fd44844c33b3daab11dcc9a26974540022b1b2d5161dc35d2b6aba36da3c21def4e3eed3d7e94457eaeae9f1bb9191aaadc970f4baabef3a25aa59a3ebd253ed5d053392288ad8de5ddd119a80f762a49032e176ba8b4db0a9892291c4c8f914aec7e06e728d56da7e1480e72e66fd1249d44ebe25d4365878986a2cca168b50c7f8e10d0b8895af385ad821e6c90c75f7ab5829a7edb4a61228c645e398628a931229f93e5caad33afbac54a8c75bc76fce37b17bb15615375aa98508119fc953c7f3655a70b8053ce35e51159dfdd0b3e281645b07ba6ba0db82f013af09863712c4c99fdab8c4fd337ee4af75e7408129081e874279498c0b8ade660d4b7dbb4b948810c12670ca854863e119c7ef5df79b55a98d9e32c516e0be2c45a510b64f61a4bc39ad0110ed85ae268339be1a9d66841f1acae7e5244bd232060912bb98a04cdda62cfd9945b55c223a34f24db24ef834a50880ce16e47bd8ac2de2789c13d7a897c368c22277f9589ad222e⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n10i0 : (stored1n10.take 14).all (genuine 32 (-10))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n10i1 : ((stored1n10.drop 14).take 3).all (genuine 32 (-10))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n10i2 : ((stored1n10.drop 17).take 2).all (genuine 32 (-10))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n10i3 : (stored1n10.drop 19).all (genuine 32 (-10))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n10 : Valid 32 (-10) stored1n10 :=
  convert ((combine (n:=14) portion1n10i0 (combine (n:=3) portion1n10i1 (combine (n:=2) portion1n10i2 portion1n10i3))))

def hit1n10 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn1517 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn1097 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn677 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-677) 272=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn405 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-405) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn349 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-349) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn293 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-293) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn237 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-237) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn181 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-181) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn125 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-125) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn69 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-69) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atn13 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) (-13) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp43 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 43 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp99 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 99 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp155 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 155 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp211 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 211 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp267 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 267 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp323 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 323 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp379 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 379 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp435 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 435 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp491 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 491 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp547 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 547 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp603 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 603 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp659 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 659 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp715 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 715 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp771 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 771 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp827 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 827 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp883 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 883 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp939 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 939 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp995 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 995 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1051 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1051 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1107 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1107 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1163 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1163 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1219 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1219 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1275 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1275 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1331 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1331 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n10atp1387 : Ark.batch (row 8340000 1 (-10) hit1n10 stored1n10) 1387 131=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n10j0 (X : Verdict) (v : ∀ y ∈ hit1n10, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-10) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1952) (r₀:=435) (m:=1083) (j:=3035)
      (stitch (l:=(-1517)) (n:=1448) (r₀:=(-69)) (m:=504) (j:=1952)
      (stitch (l:=(-1517)) (n:=1168) (r₀:=(-349)) (m:=280) (j:=1448)
      (stitch (l:=(-1517)) (n:=840) (r₀:=(-677)) (m:=328) (j:=1168)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=420) (j:=840)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=420) (b:=(-1517)) (by decide) tested1n10 survey1n10atn1517 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=420) (b:=(-1097)) (by decide) tested1n10 survey1n10atn1097 v) (by decide) (by decide))
      (stitch (l:=(-677)) (n:=272) (r₀:=(-405)) (m:=56) (j:=328)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=272) (b:=(-677)) (by decide) tested1n10 survey1n10atn677 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-405)) (by decide) tested1n10 survey1n10atn405 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-349)) (n:=112) (r₀:=(-237)) (m:=168) (j:=280)
      (stitch (l:=(-349)) (n:=56) (r₀:=(-293)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-349)) (by decide) tested1n10 survey1n10atn349 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-293)) (by decide) tested1n10 survey1n10atn293 v) (by decide) (by decide))
      (stitch (l:=(-237)) (n:=56) (r₀:=(-181)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-237)) (by decide) tested1n10 survey1n10atn237 v)
      (stitch (l:=(-181)) (n:=56) (r₀:=(-125)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-181)) (by decide) tested1n10 survey1n10atn181 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-125)) (by decide) tested1n10 survey1n10atn125 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-69)) (n:=224) (r₀:=155) (m:=280) (j:=504)
      (stitch (l:=(-69)) (n:=112) (r₀:=43) (m:=112) (j:=224)
      (stitch (l:=(-69)) (n:=56) (r₀:=(-13)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-69)) (by decide) tested1n10 survey1n10atn69 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=(-13)) (by decide) tested1n10 survey1n10atn13 v) (by decide) (by decide))
      (stitch (l:=43) (n:=56) (r₀:=99) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=43) (by decide) tested1n10 survey1n10atp43 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=99) (by decide) tested1n10 survey1n10atp99 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=155) (n:=112) (r₀:=267) (m:=168) (j:=280)
      (stitch (l:=155) (n:=56) (r₀:=211) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=155) (by decide) tested1n10 survey1n10atp155 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=211) (by decide) tested1n10 survey1n10atp211 v) (by decide) (by decide))
      (stitch (l:=267) (n:=56) (r₀:=323) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=267) (by decide) tested1n10 survey1n10atp267 v)
      (stitch (l:=323) (n:=56) (r₀:=379) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=323) (by decide) tested1n10 survey1n10atp323 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=379) (by decide) tested1n10 survey1n10atp379 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=435) (n:=504) (r₀:=939) (m:=579) (j:=1083)
      (stitch (l:=435) (n:=224) (r₀:=659) (m:=280) (j:=504)
      (stitch (l:=435) (n:=112) (r₀:=547) (m:=112) (j:=224)
      (stitch (l:=435) (n:=56) (r₀:=491) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=435) (by decide) tested1n10 survey1n10atp435 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=491) (by decide) tested1n10 survey1n10atp491 v) (by decide) (by decide))
      (stitch (l:=547) (n:=56) (r₀:=603) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=547) (by decide) tested1n10 survey1n10atp547 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=603) (by decide) tested1n10 survey1n10atp603 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=659) (n:=112) (r₀:=771) (m:=168) (j:=280)
      (stitch (l:=659) (n:=56) (r₀:=715) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=659) (by decide) tested1n10 survey1n10atp659 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=715) (by decide) tested1n10 survey1n10atp715 v) (by decide) (by decide))
      (stitch (l:=771) (n:=56) (r₀:=827) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=771) (by decide) tested1n10 survey1n10atp771 v)
      (stitch (l:=827) (n:=56) (r₀:=883) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=827) (by decide) tested1n10 survey1n10atp827 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=883) (by decide) tested1n10 survey1n10atp883 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=939) (n:=224) (r₀:=1163) (m:=355) (j:=579)
      (stitch (l:=939) (n:=112) (r₀:=1051) (m:=112) (j:=224)
      (stitch (l:=939) (n:=56) (r₀:=995) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=939) (by decide) tested1n10 survey1n10atp939 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=995) (by decide) tested1n10 survey1n10atp995 v) (by decide) (by decide))
      (stitch (l:=1051) (n:=56) (r₀:=1107) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=1051) (by decide) tested1n10 survey1n10atp1051 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=1107) (by decide) tested1n10 survey1n10atp1107 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=1163) (n:=112) (r₀:=1275) (m:=243) (j:=355)
      (stitch (l:=1163) (n:=56) (r₀:=1219) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=1163) (by decide) tested1n10 survey1n10atp1163 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=1219) (by decide) tested1n10 survey1n10atp1219 v) (by decide) (by decide))
      (stitch (l:=1275) (n:=56) (r₀:=1331) (m:=187) (j:=243)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=1275) (by decide) tested1n10 survey1n10atp1275 v)
      (stitch (l:=1331) (n:=56) (r₀:=1387) (m:=131) (j:=187)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=56) (b:=1331) (by decide) tested1n10 survey1n10atp1331 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-10)) (n:=131) (b:=1387) (by decide) tested1n10 survey1n10atp1387 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n10 (X : Verdict) (v : ∀ y ∈ hit1n10, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-10) 1 X :=
  of_pane (span1n10j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n10

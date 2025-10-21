import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GalleryScreen extends StatelessWidget {
  final void Function(File imageFile) onImageSelected;
  const GalleryScreen({super.key, required this.onImageSelected});

  static const Map<String, List<String>> _categoryImages = {
    'Animals': [
      'assets/images/animals/0725304d2dbbf4f1e2072734b7af4efa.jpg',
      'assets/images/animals/107840d140a1b8d60939a8eb665ddd48.jpg',
      'assets/images/animals/15e5b1249459ed4d92d6be2442b3250e.jpg',
      'assets/images/animals/188f222b355e69783a5822a9730d9af0.png',
      'assets/images/animals/2158a3609fa4ff444ceb43884ca9e7d0.jpg',
      'assets/images/animals/277aed72462a69d4d5f184ece71f5bff.jpg',
      'assets/images/animals/401a6dfd517e9420dcac57432c5fcc6e.jpg',
      'assets/images/animals/527526b9f606e8f8e0e1eee7f8d001dc.jpg',
      'assets/images/animals/5d0046cefc65a41ee32bc42c609bf268.jpg',
      'assets/images/animals/60fbd0b271dfaa2530e90603f745f0ee.jpg',
      'assets/images/animals/6b94366a776d4250fb6089cbe41bff41.jpg',
      'assets/images/animals/6c0c1629efab5285a2fcb5eac32a888c.jpg',
      'assets/images/animals/6ce11dd5b9161dbdbdabd8186fa65b64.jpg',
      'assets/images/animals/7cc3bdd9a7808f5f87c887ac0702de96.jpg',
      'assets/images/animals/7fccf1beffc354c492419e41bff4b3cc.jpg',
      'assets/images/animals/9aaeb36e751b422c9d41186c4963bef7.jpg',
      'assets/images/animals/a10aa43102198a4dafdfe5b6907d73ff.jpg',
      'assets/images/animals/ba274dc189dfa68358b8d37ff7814535.jpg',
      'assets/images/animals/c9a21a620583d73665314aed9414993a.jpg',
      'assets/images/animals/e2668fd37b72cba98d3b39ad4b5c1105.jpg',
      'assets/images/animals/f953f42ceb91d224facad8f5420446c0.jpg',
    ],
    'Anime': [
      'assets/images/anime/115a46c77caa5a2d21800cc42ac186f7.jpg',
      'assets/images/anime/12ed5991344a4b3dd1c4896f40c50b2f.jpg',
      'assets/images/anime/180df89ae4ce6e96c2dd8db4cb9e7e7f.jpg',
      'assets/images/anime/1b50553f0e9ffa74fb9b9400aec534f4.jpg',
      'assets/images/anime/1c9c8bdc5de532f70a6b5fdcd2a64f72.jpg',
      'assets/images/anime/2348b685c2dd260ffd5138c7acfee5b8.jpg',
      'assets/images/anime/23c22d0f0b9e0a9daf566f1a1c919aaf.jpg',
      'assets/images/anime/48aab361b24295b4209d08e5f54b86c0.jpg',
      'assets/images/anime/53d0b885ec650c31b40e45ebd6ac7751.jpg',
      'assets/images/anime/5922343ce626441349f42b2190a58fc2.jpg',
      'assets/images/anime/5a91a17cd5c8ef27781a81678ffb5d05.jpg',
      'assets/images/anime/5ccf4b177c1f0afa7eb6c8d96ed71ecc.png',
      'assets/images/anime/5e4bafc171ade7f71193c1f31098bb97.jpg',
      'assets/images/anime/61bdd06649c5c90795feb7a6b797a0f4.jpg',
      'assets/images/anime/756ed732c35c16a6bd266c5d880aeb41.jpg',
      'assets/images/anime/7c24acb259aa36b131751be8343ab9e4.jpg',
      'assets/images/anime/82542264228599274929e45e033029aa.jpg',
      'assets/images/anime/87018d0b65fb68421b4818e988895b14.jpg',
      'assets/images/anime/95c8a1ce6351090fc23d02470c4d52a8.jpg',
      'assets/images/anime/9c146ebbe3e42bddea961f19ca406302.jpg',
      'assets/images/anime/abcac0242c9077b9fa959701e540c05e.png',
      'assets/images/anime/ae1b2940a9027f29b2e1d917549d4679.jpg',
      'assets/images/anime/b28fe368a96f359b10b3ad2db5862d92.jpg',
      'assets/images/anime/bf9c7ce764b930c9f16664a2ab083d71.jpg',
      'assets/images/anime/c5b1e99b4381636bec352ac24acc50a5.jpg',
      'assets/images/anime/cd22530171b1bd7a63a55ceef0274d11.jpg',
      'assets/images/anime/eac8c8dbc79b5861b0c6cd1337e82886.jpg',
      'assets/images/anime/f08c87d8c5ca1aae9840d4b9a58f67e2.jpg',
      'assets/images/anime/f74e6d333255676bed2bff8c20a78a0f.jpg',
    ],
    'Flowers': [
      'assets/images/flowers/12abb7f5e3cf4defe0c04ade3ad92745.jpg',
      'assets/images/flowers/34ff0ba36adae3d0f7876000fa3fb9e9.jpg',
      'assets/images/flowers/3b09d0fa1533ec7d4006d5080299a325.jpg',
      'assets/images/flowers/50cc32a624e9c3bb3ab7d4188bd17ff9.jpg',
      'assets/images/flowers/6626bca6c1c899cee843e52667a96a97.jpg',
      'assets/images/flowers/86daa6cd22abd396cdfb9a42ad1d8d3b.jpg',
      'assets/images/flowers/8b8a3575d65bc255ee8015f8e00adbc4.jpg',
      'assets/images/flowers/8c6de4e20887a8b16c2d56f395289953.jpg',
      'assets/images/flowers/a029da436c4a02925d1872e85056d0c6.jpg',
      'assets/images/flowers/a6ad88ddebe437af2dd7cb837a42635e.jpg',
    ],
    'Girly': [
      'assets/images/girly/0e048908dfde474d3d73a2ab54afc990.jpg',
      'assets/images/girly/295ae5bdb0581d1b550f7e9475126afd.jpg',
      'assets/images/girly/3730884ccf66515051c0bdaece0335c7.jpg',
      'assets/images/girly/439506a5aa5324956ac0cc9217461717.jpg',
      'assets/images/girly/5111761ed5bcba1608570cf2ce03c23e.jpg',
      'assets/images/girly/59ca6695f9490dbdb45f16dfa65ed562.jpg',
      'assets/images/girly/91lcbSzMpiL._SL1500_.jpg',
      'assets/images/girly/95cd048d191391605578e75a2eb84964.jpg',
      'assets/images/girly/9e0d000157caae381fcf78bc4d63151b.jpg',
      'assets/images/girly/ce59cfc3b861c14b4548e8b78a807319.jpg',
      'assets/images/girly/dac372daa89f78c74ece81d03689c4b4.jpg',
      'assets/images/girly/e63d9e3f349b50a01c6d73179dd88e32.jpg',
      'assets/images/girly/eb33db377a84cb91367c26c65adb737a.jpg',
      'assets/images/girly/ee8357ec9bda0545de9bf093c7db16d7.jpg',
      'assets/images/girly/f8fd8e9bb66bf32aec518d71a360831f-2.jpg',
      'assets/images/girly/sussy.jpg',
    ],
  };

  @override
  Widget build(BuildContext context) {
    final categories = _categoryImages.keys.toList();
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.deepPurple),
          title: const Text('Drawing Gallery', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
          centerTitle: true,
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.deepPurple,
            unselectedLabelColor: Colors.deepPurple.shade200,
            indicatorColor: Colors.deepPurple,
            tabs: categories.map((cat) => Tab(text: cat)).toList(),
          ),
        ),
        body: TabBarView(
          children: categories.map((category) {
            final images = _categoryImages[category] ?? [];
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, Colors.deepPurple.shade50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: images.isEmpty
                  ? const Center(child: Text('No images found', style: TextStyle(color: Colors.deepPurple)))
                  : GridView.builder(
                      padding: const EdgeInsets.all(18),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.95,
                        crossAxisSpacing: 18,
                        mainAxisSpacing: 18,
                      ),
                      itemCount: images.length,
                      itemBuilder: (ctx, i) {
                        final assetPath = images[i];
                        return GestureDetector(
                          onTap: () async {
                            final byteData = await rootBundle.load(assetPath);
                            final tempDir = Directory.systemTemp;
                            final fileName = assetPath.split('/').last;
                            final tempFile = File('${tempDir.path}/$fileName');
                            await tempFile.writeAsBytes(
                              byteData.buffer.asUint8List(byteData.offsetInBytes, byteData.lengthInBytes),
                            );
                            onImageSelected(tempFile);
                            if (context.mounted) Navigator.pop(context);
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            elevation: 6,
                            color: Colors.white,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Image.asset(assetPath, fit: BoxFit.contain),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Text(
                                    category,
                                    style: const TextStyle(
                                      color: Colors.deepPurple,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class GaleriaLocal extends StatelessWidget {
  final List<String> imagenes = [
    'https://picsum.photos/200/300?random=1',
    'https://picsum.photos/200/300?random=2',
    'https://picsum.photos/200/300?random=3',
    'https://picsum.photos/200/300?random=4',
    'https://picsum.photos/200/300?random=5',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Galería Local')),
      drawer: AppDrawer(),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemCount: imagenes.length,
        itemBuilder: (context, index) {
          return Image.network(imagenes[index], fit: BoxFit.cover);
        },
      ),
    );
  }
}

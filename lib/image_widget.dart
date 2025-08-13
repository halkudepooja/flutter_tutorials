import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ImageWidget extends StatefulWidget {
  const ImageWidget({super.key});

  @override
  State<ImageWidget> createState() => _ImageWidgetState();
}

class _ImageWidgetState extends State<ImageWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Widget")),
      body: Center(
        child: SizedBox(
          height: 200,
          width: 250,
          child: CachedNetworkImage(
            imageUrl:
                "https://m.media-amazon.com/images/M/MV5BZjhmZmFkZjktYjIxNy00YmQyLWI0ZTAtNGM1N2FmMzAyOTQxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
            imageBuilder:
                (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.red,
                        BlendMode.colorBurn,
                      ),
                    ),
                  ),
                ),
            placeholder:
                (context, url) => Center(child: CircularProgressIndicator()),
            errorWidget: (context, url, error) => Icon(Icons.error),
          ),

          //this is asset image example
          // decoration: BoxDecoration(
          //   boxShadow: [
          //     BoxShadow(
          //       blurRadius: 20,
          //       color: Colors.grey,
          //       spreadRadius: 10,
          //     ),
          //   ],
          //   borderRadius: BorderRadius.circular(20),
          //   image: DecorationImage(
          //     image: AssetImage("assets/ind.jpg"),
          //   //   image: NetworkImage(
          //   //     "https://m.media-amazon.com/images/M/MV5BZjhmZmFkZjktYjIxNy00YmQyLWI0ZTAtNGM1N2FmMzAyOTQxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
          //   //   ),
          //     fit: BoxFit.cover
          //   ),
          // ),

          //this is network image example
          // decoration: BoxDecoration(
          //   borderRadius: BorderRadius.circular(20),
          //   border: Border.all(color: Colors.white),
          //   shape: BoxShape.rectangle,
          //   boxShadow: [
          //     BoxShadow(
          //       blurRadius: 20,
          //       color: Colors.grey,
          //       spreadRadius: 10,
          //     ),
          //   ],
          //   ),
          // child: Image.network(
          //   "https://m.media-amazon.com/images/M/MV5BZjhmZmFkZjktYjIxNy00YmQyLWI0ZTAtNGM1N2FmMzAyOTQxXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
          //   fit: BoxFit.cover,
          // ),
        ),
      ),
    );
  }
}

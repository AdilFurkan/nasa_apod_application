import 'package:flutter/material.dart';
import 'package:nasa_apod_application/services/nasa_apod_api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? copyright;
  String? date;
  String? explanation;
  String? mediaType;
  String? serviceVersion;
  String? title;
  String? url;
  String? thumbnailUrl;

  String? translationArticle;

  bool isLoading = true;
  bool isImageLoading = true;
  bool isTranslateLoading = true;

  @override
  void initState() {
    super.initState();

    fetchSetData();
  }

  void fetchSetData() async {
    final data = await NasaApodApi().fetchPictureOfDay();
    isLoading = false;
    isImageLoading = false;
    copyright = data.copyright;
    date = data.date;
    explanation = data.explanation;
    mediaType = data.mediaType;
    serviceVersion = data.serviceVersion;
    title = data.title;
    url = data.url;
    thumbnailUrl = data.thumbnailUrl;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? const Center(child: CircularProgressIndicator())
        : SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  (mediaType == 'video')
                      ? Image.network(thumbnailUrl.toString())
                      : Container(
                          height: MediaQuery.of(context).size.height * 0.45,
                          width: MediaQuery.of(context).size.width,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(64),
                              bottomRight: Radius.circular(64),
                            ),
                            //color: Colors.red,
                          ),
                          child: isImageLoading
                              ? const Center(child: CircularProgressIndicator())
                              : Image.network(
                                  url.toString(),
                                  fit: BoxFit.cover,
                                ),
                        ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        copyright != null
                            ? Text(
                                '$copyright'.toString(),
                                style: TextStyle(fontWeight: FontWeight.bold),
                              )
                            : const Text(''),
                        Text(
                          date.toString(),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),

                  Text(
                    title.toString(),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Text(explanation.toString()),
                  ),
                ],
              ),
            ),
          );
  }
}

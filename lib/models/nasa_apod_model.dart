class NasaApodModel {
  String? copyright;
  String? date;
  String? explanation;
  String? mediaType;
  String? serviceVersion;
  String? thumbnailUrl;
  String? title;
  String? url;

  NasaApodModel({
    this.copyright,
    this.date,
    this.explanation,
    this.mediaType,
    this.serviceVersion,
    this.thumbnailUrl,
    this.title,
    this.url,
  });

  NasaApodModel.fromJson(Map<String, dynamic> json) {
    copyright = json['copyright'];
    date = json['date'];
    explanation = json['explanation'];
    mediaType = json['media_type'];
    serviceVersion = json['service_version'];
    thumbnailUrl = json['thumbnail_url'];
    title = json['title'];
    url = json['url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['copyright'] = copyright;
    data['date'] = date;
    data['explanation'] = explanation;
    data['media_type'] = mediaType;
    data['service_version'] = serviceVersion;
    data['thumbnail_url'] = thumbnailUrl;
    data['title'] = title;
    data['url'] = url;
    return data;
  }
}

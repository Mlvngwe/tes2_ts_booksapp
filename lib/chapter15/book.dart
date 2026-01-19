class BookModel {
  final VolumeInfo? volumeInfo;
  final AccessInfo? accessInfo;
  final SaleInfo? saleInfo;

  BookModel({this.volumeInfo, this.accessInfo, this.saleInfo});

// PERBAIKAN UTAMA DI SINI
  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      // Cek apakah 'volumeInfo' ada sebelum mencoba parsing. Jika tidak, berikan null.
      volumeInfo: json['volumeInfo'] != null
          ? VolumeInfo.fromJson(json['volumeInfo'])
          : null,
      // Lakukan hal yang sama untuk saleInfo dan accessInfo
      saleInfo: json['saleInfo'] != null
          ? SaleInfo.fromJson(json['saleInfo'])
          : null,
      accessInfo: json['accessInfo'] != null
          ? AccessInfo.fromJson(json['accessInfo'])
          : null,
    );
  }
}

class VolumeInfo {
  final String? title;
  final String? subtitle;
  final String? description;
  // final List<dynamic>? authors;
  final List<String>? authors;
  final String? publisher;
  final String? publishedDate;
  final ImageLinks? imageLinks;

  VolumeInfo(
      {this.title,
      this.subtitle,
      this.description,
      this.authors,
      this.publisher,
      this.publishedDate,
      this.imageLinks});

  factory VolumeInfo.fromJson(Map<String, dynamic> json) {
    return VolumeInfo(
      // Beri nilai default jika null, untuk mencegah error di UI
      title: json['title'] as String? ?? 'No Title',
      subtitle: json['subtitle'] as String?,
      // Konversi List<dynamic> ke List<String> dengan aman
      authors: (json['authors'] as List<dynamic>?)
          ?.map((author) => author.toString())
          .toList(),
      publisher: json['publisher'] as String?,
      publishedDate: json['publishedDate'] as String?,
      description: json['description'] as String?,
      // Cek jika 'imageLinks' ada sebelum parsing
      imageLinks: json['imageLinks'] != null
          ? ImageLinks.fromJson(json['imageLinks'])
          : null,
    );
  }
}

class ImageLinks {
  final String? smallThumbnail;
  final String? thumbnail;

  ImageLinks({this.smallThumbnail, this.thumbnail});

  factory ImageLinks.fromJson(Map<String, dynamic> json) {
    return ImageLinks(
        smallThumbnail: json['smallThumbnail'],
        thumbnail: json['thumbnail']);
  }
}

class AccessInfo {
  String? webReaderLink;

  AccessInfo({this.webReaderLink});

  factory AccessInfo.fromJson(Map<String, dynamic> json) {
    return AccessInfo(webReaderLink: json['webReaderLink']);
  }
}

class SaleInfo {
  final String? saleability;
  final String? buyLink;

  SaleInfo({this.saleability, this.buyLink});

  factory SaleInfo.fromJson(Map<String, dynamic> json) {
    return SaleInfo(saleability: json['saleability'], buyLink: json['buyLink']);
  }
}

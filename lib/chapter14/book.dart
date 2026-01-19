class BookModel {
  final VolumeInfo? volumeInfo;
  final AccessInfo? accessInfo;
  final SaleInfo? saleInfo;

  BookModel({this.volumeInfo, this.accessInfo, this.saleInfo});

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
        // volumeInfo: VolumeInfo.fromJson(json['volumeInfo']),
        // accessInfo: AccessInfo.fromJson(json['accessInfo']),
        // saleInfo: SaleInfo.fromJson(json['saleInfo']));
      volumeInfo: json['volumeInfo'] != null
          ? VolumeInfo.fromJson(json['volumeInfo'])
          : null,
      accessInfo: json['accessInfo'] != null
          ? AccessInfo.fromJson(json['accessInfo'])
          : null,
      saleInfo:
      json['saleInfo'] != null ? SaleInfo.fromJson(json['saleInfo']) : null,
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
        // title: json['title'],
        // subtitle: json['subtitle'],
        // description: json['description'],
        // authors: json['authors'] as List,
        // publisher: json['publisher'],
        // publishedDate: json['publishedDate'],
        // imageLinks: ImageLinks.fromJson(json['imageLinks']));
      // Memberi nilai default jika title null
        title: json['title'] as String? ?? 'No Title Available',
        subtitle: json['subtitle'] as String?,
        description: json['description'] as String?,
        // Mengonversi List<dynamic> menjadi List<String> dengan aman
        authors: json['authors'] != null
            ? List<String>.from(json['authors'].map((item) => item.toString()))
            : ['No Authors'], // Nilai default jika authors tidak ada
        publisher: json['publisher'] as String?,
        publishedDate: json['publishedDate'] as String?,
        // Memeriksa jika imageLinks ada sebelum parsing
        imageLinks: json['imageLinks'] != null
            ? ImageLinks.fromJson(json['imageLinks'])
            : null
    );
  }
}

class ImageLinks {
  final String? smallThumbnail;
  final String? thumbnail;

  ImageLinks({this.smallThumbnail, this.thumbnail});

  // factory ImageLinks.fromJson(Map<String, dynamic> json) {
  //   return ImageLinks(
  //       smallThumbnail: json != null ? json['smallThumbnail'] : '',
  //       thumbnail: json != null ? json['thumbnail'] : '');
  factory ImageLinks.fromJson(Map<String, dynamic>? json) { // Menerima Map nullable
    if (json == null) {
      // Jika tidak ada objek imageLinks sama sekali, kembalikan objek kosong
      return ImageLinks(smallThumbnail: null, thumbnail: null);
    }
    return ImageLinks(
      smallThumbnail: json['smallThumbnail'] as String?,
      thumbnail: json['thumbnail'] as String?,
    );
  }
}

class AccessInfo {
  String? webReaderLink;

  AccessInfo({this.webReaderLink});

  // factory AccessInfo.fromJson(Map<String, dynamic> json) {
  //   return AccessInfo(webReaderLink: json['webReaderLink']);
  factory AccessInfo.fromJson(Map<String, dynamic> json) {
    return AccessInfo(webReaderLink: json['webReaderLink'] as String?);
  }
}

class SaleInfo {
  final String? saleability;
  final String? buyLink;

  SaleInfo({this.saleability, this.buyLink});

  // factory SaleInfo.fromJson(Map<String, dynamic> json) {
  //   return SaleInfo(saleability: json['saleability'], buyLink: json['buyLink']);
  factory SaleInfo.fromJson(Map<String, dynamic> json) {
    return SaleInfo(
      saleability: json['saleability'] as String?,
      buyLink: json['buyLink'] as String?,
    );
  }
}

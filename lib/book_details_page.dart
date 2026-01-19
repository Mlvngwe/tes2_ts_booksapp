// lib/main/book_details_page.dart (REVISED AND FIXED AGAIN)

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'book.dart';

class BookDetailsPage extends StatelessWidget {
  final BookModel book;
  const BookDetailsPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final volumeInfo = book.volumeInfo;
    final title = volumeInfo?.title ?? 'No Title';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(fontSize: 18.0),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: <Widget>[
          if (volumeInfo != null) ...[
            InformationCard(volumeInfo: volumeInfo),
            ActionsCard(book: book),
            DescriptionCard(volumeInfo: volumeInfo),
          ] else
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Book details are not available."),
              ),
            ),
        ],
      ),
    );
  }
}

class InformationCard extends StatelessWidget {
  final VolumeInfo volumeInfo;
  const InformationCard({super.key, required this.volumeInfo});

  @override
  Widget build(BuildContext context) {
    // Ambil gaya teks dari tema saat ini
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    volumeInfo.title ?? 'No Title',
                    // PERBAIKAN: Gunakan textTheme.titleMedium
                    style: textTheme.titleMedium?.copyWith(fontSize: 18),
                  ),
                  if (volumeInfo.subtitle != null && volumeInfo.subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      volumeInfo.subtitle!,
                      // PERBAIKAN: Gunakan textTheme.bodyMedium
                      style: textTheme.bodyMedium?.copyWith(
                          fontSize: 14, fontStyle: FontStyle.italic),
                    ),
                  ],
                  const SizedBox(height: 8),
                  if (volumeInfo.authors != null && volumeInfo.authors!.isNotEmpty)
                    Text(
                      'Author(s): ${volumeInfo.authors!.join(", ")}',
                      // PERBAIKAN: Gunakan textTheme.bodyMedium
                      style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                    ),
                  const SizedBox(height: 8),
                  if (volumeInfo.publisher != null)
                    Text(
                      "Published by: ${volumeInfo.publisher!}",
                      // PERBAIKAN: Gunakan textTheme.bodyMedium dengan style lebih kecil
                      style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                    ),
                  if (volumeInfo.publishedDate != null)
                    Text(
                      "Published on: ${volumeInfo.publishedDate!}",
                      // PERBAIKAN: Gunakan textTheme.bodyMedium dengan style lebih kecil
                      style: textTheme.bodyMedium?.copyWith(fontSize: 12),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: (volumeInfo.imageLinks?.thumbnail != null)
                  ? Image.network(
                volumeInfo.imageLinks!.thumbnail!,
                fit: BoxFit.contain,
                height: 180,
              )
                  : Container(
                height: 180,
                color: Colors.grey[200],
                child: const Icon(Icons.book, size: 50, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActionsCard extends StatelessWidget {
  final BookModel book;
  const ActionsCard({super.key, required this.book});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {}
  }

  @override
  Widget build(BuildContext context) {
    final bool canRead = book.accessInfo?.webReaderLink != null;
    final bool canBuy =
        book.saleInfo?.saleability == "FOR_SALE" && book.saleInfo?.buyLink != null;

    if (!canRead && !canBuy) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            if (canRead)
              ElevatedButton(
                child: const Text("Read"),
                onPressed: () => _launchURL(book.accessInfo!.webReaderLink!),
              ),
            if (canBuy)
              ElevatedButton(
                child: const Text("Buy"),
                onPressed: () => _launchURL(book.saleInfo!.buyLink!),
              ),
          ],
        ),
      ),
    );
  }
}

class DescriptionCard extends StatelessWidget {
  final VolumeInfo volumeInfo;
  const DescriptionCard({super.key, required this.volumeInfo});

  @override
  Widget build(BuildContext context) {
    final description = volumeInfo.description;
    if (description == null || description.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      elevation: 4.0,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        // PERBAIKAN: Beri style pada Text agar mengikuti tema
        child: Text(
          description,
          textAlign: TextAlign.justify,
          style: Theme.of(context).textTheme.bodyMedium, // <-- TAMBAHKAN INI
        ),
      ),
    );
  }
}

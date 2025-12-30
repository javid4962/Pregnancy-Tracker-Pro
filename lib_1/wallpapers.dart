import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class WallpapersScreen extends StatefulWidget {
  const WallpapersScreen({super.key});

  @override
  State<WallpapersScreen> createState() => _WallpapersScreenState();
}

class _WallpapersScreenState extends State<WallpapersScreen> {
  final String jsonUrl =
      'https://smartwallpapersapp.b-cdn.net/smartwallpapersapp/smartwallpapers.json';
  final String baseUrl =
      'https://smartwallpapersapp.b-cdn.net/smartwallpapersapp/';

  List<Map<String, dynamic>> allWallpapers = [];
  List<Map<String, dynamic>> wallpapers = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchWallpapers();
  }

  Future<void> fetchWallpapers() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(Uri.parse(jsonUrl));
      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        allWallpapers = List<Map<String, dynamic>>.from(jsonData['cutebabies']);
        refreshWallpapers();
      }
    } catch (e) {
      debugPrint("Error loading JSON: $e");
      setState(() => isLoading = false);
    }
  }

  void refreshWallpapers() {
    final shuffled = [...allWallpapers]..shuffle(Random());
    final subset = shuffled.take((shuffled.length * 0.32).toInt()).toList();
    setState(() {
      wallpapers = subset;
      isLoading = false;
    });
  }

  void openFullScreen(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (_) => FullScreenImageViewer(
              wallpapers: wallpapers,
              initialIndex: index,
              baseUrl: baseUrl,
            ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cutest Beginnings"),
        backgroundColor: const Color.fromARGB(255, 255, 162, 193),
      ),
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                onRefresh: () async => refreshWallpapers(),
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: wallpapers.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final item = wallpapers[index];
                    final thumbUrl = baseUrl + item['thumbnail'];
                    return GestureDetector(
                      onTap: () => openFullScreen(index),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: CachedNetworkImage(
                          imageUrl: thumbUrl,
                          fit: BoxFit.cover,
                          placeholder:
                              (context, url) =>
                                  Container(color: Colors.grey.shade300),
                          errorWidget:
                              (context, url, error) =>
                                  const Icon(Icons.broken_image),
                        ),
                      ),
                    );
                  },
                ),
              ),
    );
  }
}

class FullScreenImageViewer extends StatefulWidget {
  final List<Map<String, dynamic>> wallpapers;
  final int initialIndex;
  final String baseUrl;

  const FullScreenImageViewer({
    super.key,
    required this.wallpapers,
    required this.initialIndex,
    required this.baseUrl,
  });

  @override
  State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
}

class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
  late PageController _pageController;
  late int _currentIndex;
  double _dragOffset = 0.0;
  double _opacity = 1.0;
  double _scale = 1.0;
  bool _isDownloading = false;
  bool? _downloadSuccess;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
  }

  Future<bool> _requestStoragePermission() async {
    if (!Platform.isAndroid) return true;
    final info = await DeviceInfoPlugin().androidInfo;
    final sdkInt = info.version.sdkInt;

    if (sdkInt >= 33) {
      final status = await Permission.photos.request();
      return status.isGranted;
    } else {
      final status = await Permission.storage.request();
      return status.isGranted;
    }
  }

  Future<void> _downloadImage(String imageUrl, BuildContext context) async {
    setState(() {
      _isDownloading = true;
      _downloadSuccess = null;
    });

    final granted = await _requestStoragePermission();
    if (!granted) {
      setState(() {
        _isDownloading = false;
        _downloadSuccess = false;
      });
      return;
    }

    try {
      final response = await http.get(Uri.parse(imageUrl));
      final bytes = response.bodyBytes;
      final fileName = 'cutebaby_${DateTime.now().millisecondsSinceEpoch}.jpg';

      if (Platform.isAndroid) {
        final dir = Directory('/storage/emulated/0/Pictures/SmartWallpapers');
        if (!await dir.exists()) await dir.create(recursive: true);
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes);

        const channel = MethodChannel('com.smartwallpapers.gallery.refresh');
        await channel.invokeMethod('refresh', {'path': file.path});
      } else {
        final dir = await getApplicationDocumentsDirectory();
        final file = File('${dir.path}/$fileName');
        await file.writeAsBytes(bytes);
      }

      setState(() {
        _isDownloading = false;
        _downloadSuccess = true;
      });
    } catch (e) {
      debugPrint("Download error: $e");
      setState(() {
        _isDownloading = false;
        _downloadSuccess = false;
      });
    }

    await Future.delayed(const Duration(seconds: 2));
    setState(() => _downloadSuccess = null);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: (details) {
        if (details.primaryDelta != null && details.primaryDelta! > 0) {
          setState(() {
            _dragOffset += details.primaryDelta!;
            _opacity = (1 - _dragOffset / 300).clamp(0.0, 1.0);
            _scale = (1 - _dragOffset / 1000).clamp(0.9, 1.0);
          });
        }
      },
      onVerticalDragEnd: (_) {
        if (_dragOffset > 120) {
          Navigator.of(context).maybePop();
        } else {
          setState(() {
            _opacity = 1.0;
            _scale = 1.0;
            _dragOffset = 0.0;
          });
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(milliseconds: 150),
              child: AnimatedScale(
                scale: _scale,
                duration: const Duration(milliseconds: 150),
                child: PageView.builder(
                  controller: _pageController,
                  itemBuilder: (context, index) {
                    final realIndex = index % widget.wallpapers.length;
                    final fullUrl =
                        widget.baseUrl +
                        widget.wallpapers[realIndex]['thumbnail'];
                    return CachedNetworkImage(
                      imageUrl: fullUrl,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) =>
                              const Center(child: CircularProgressIndicator()),
                      errorWidget:
                          (context, url, error) => const Icon(
                            Icons.broken_image,
                            color: Colors.white,
                          ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              bottom: 30,
              left: 20,
              right: 20,
              child:
                  _isDownloading
                      ? const Center(child: CircularProgressIndicator())
                      : Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.pink, Colors.purple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            final realIndex =
                                _pageController.page!.round() %
                                widget.wallpapers.length;
                            final imageUrl =
                                widget.baseUrl +
                                widget.wallpapers[realIndex]['image'];
                            _downloadImage(imageUrl, context);
                          },
                          icon: Icon(
                            _downloadSuccess == true
                                ? Icons.check_circle
                                : _downloadSuccess == false
                                ? Icons.cancel
                                : Icons.download,
                            size: 22,
                          ),
                          label: Text(
                            _downloadSuccess == true
                                ? "Downloaded"
                                : _downloadSuccess == false
                                ? "Failed"
                                : "Download Wallpaper",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.transparent,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
            ),
            const Positioned(
              top: 40,
              left: 8,
              child: BackButton(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/foundation.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:mime/mime.dart';
import '../models/memory.dart';
import 'ml_service.dart';
import 'analysis_service.dart';

class PhotoImportService {
  final SupabaseClient _client;
  final MlService _mlService;
  final AnalysisService _analysisService;

  PhotoImportService(this._client, this._mlService, this._analysisService);

  bool _permissionGranted = false;
  bool get permissionGranted => _permissionGranted;

  bool get isWeb => kIsWeb;

  Future<bool> requestPermission() async {
    if (kIsWeb) return false;
    try {
      final result = await PhotoManager.requestPermissionExtend();
      _permissionGranted = result.hasAccess;
      return _permissionGranted;
    } catch (_) {
      return false;
    }
  }

  Future<List<Album>> getAlbums() async {
    if (kIsWeb) return [];
    try {
      final paths = await PhotoManager.getAssetPathList(
        type: RequestType.common,
        hasAll: true,
      );
      final albums = <Album>[];
      for (final p in paths) {
        final count = await p.assetCountAsync;
        albums.add(Album(id: p.id, name: p.name, count: count, selected: true));
      }
      return albums;
    } catch (_) {
      return [];
    }
  }

  Future<List<AssetEntity>> getAssetsFromAlbums(List<String> albumIds, {int page = 1, int perPage = 50}) async {
    if (kIsWeb) return [];
    try {
      final allAssets = <AssetEntity>[];
      for (final albumId in albumIds) {
        final path = await PhotoManager.getAssetPathList(type: RequestType.common);
        for (final p in path.where((p) => p.id == albumId)) {
          final assets = await p.getAssetListPaged(page: page, size: perPage);
          allAssets.addAll(assets);
        }
      }
      return allAssets;
    } catch (_) {
      return [];
    }
  }

  Future<Map<String, dynamic>> uploadAsset(AssetEntity asset, {void Function(int, int)? onProgress}) async {
    if (kIsWeb) throw UnsupportedError('Upload from web is not supported yet');
    try {
      final file = await asset.file;
      if (file == null) throw Exception('Could not read asset file');

      final bytes = await file.readAsBytes();
      final mimeType = lookupMimeType(asset.title ?? 'photo.jpg') ?? 'image/jpeg';
      final ext = mimeType.split('/').last;
      final storagePath = '${_client.auth.currentUser!.id}/${const Uuid().v4()}.$ext';

      await _client.storage.from('originals').uploadBinary(
        storagePath,
        bytes,
        fileOptions: FileOptions(contentType: mimeType),
      );

      final title = asset.title ?? 'Untitled';
      final lat = asset.latitude;
      final lng = asset.longitude;
      final takenAt = asset.createDateTime;

      return {
        'storage_path': storagePath,
        'original_filename': title,
        'media_type': asset.type == AssetType.video ? 'video' : 'photo',
        'width': asset.width,
        'height': asset.height,
        'file_size': bytes.length,
        'latitude': lat,
        'longitude': lng,
        'taken_at': takenAt.toIso8601String(),
        'content_type': mimeType,
      };
    } catch (_) {
      rethrow;
    }
  }

  Future<int> importAssets(List<String> albumIds, {void Function(int, int)? onProgress}) async {
    if (kIsWeb) return 0;
    final assets = await getAssetsFromAlbums(albumIds);
    int imported = 0;
    for (int i = 0; i < assets.length; i++) {
      try {
        final fields = await uploadAsset(assets[i]);

        final mediaResponse = await _client.from('media').insert(fields).select('id').single();
        final mediaId = mediaResponse['id'] as String;

        MlAnalysisResult? mlResult;
        try {
          final file = await assets[i].file;
          if (file != null && file.path.isNotEmpty) {
            mlResult = await _mlService.analyzeImage(file.path);
          }
        } catch (_) {}

        await _analysisService.analyzeMedia(mediaId, mlResult: mlResult);

        imported++;
        onProgress?.call(i + 1, assets.length);
      } catch (_) {
        continue;
      }
    }
    return imported;
  }
}

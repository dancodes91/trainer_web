import 'dart:io';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'dart:ui' as ui;
import 'package:path/path.dart' as p;
import 'package:croppy/croppy.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:trainr/config/theme.dart';
import 'package:trainr/core/mobile/common/widgets/custom_textwidget.dart';
import 'package:trainr/core/mobile/common/widgets/on_press.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';

class SupportFunctions {
  Future<List<File>?> getImages({
    required BuildContext context,
    int maxCount = 1,
    RequestType requestType = RequestType.image,
    bool showCamera = true,
    bool isCircleCrop = false,
  }) async {
    assert(maxCount >= 1, 'maxCount must be at least 1');
    final bool isSingle = maxCount == 1;

    final List<SpecialItem<AssetPathEntity>> specialItems = showCamera
        ? [
            SpecialItem(
              position: SpecialItemPosition.prepend,
              builder:
                  (
                    BuildContext context,
                    AssetPathEntity? path,
                    PermissionState ps,
                  ) {
                    return onPress(
                      ontap: () async {
                        final AssetEntity? entity =
                            await CameraPicker.pickFromCamera(
                              context,
                              pickerConfig: CameraPickerConfig(
                                enableRecording: false,
                                theme: ThemeData(
                                  colorScheme: const ColorScheme.dark(
                                    secondary: AppColors.primary,
                                  ),
                                ),
                              ),
                              locale: const Locale('en', 'US'),
                            );
                        if (entity != null && context.mounted) {
                          Navigator.of(context).pop([entity]);
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(0),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.camera_alt,
                            size: 48,
                            color: AppColors.secondary,
                          ),
                        ),
                      ),
                    );
                  },
            ),
          ]
        : [];

    final List<AssetEntity>? result = await AssetPicker.pickAssets(
      context,
      key: UniqueKey(),
      pickerConfig: AssetPickerConfig(
        maxAssets: maxCount,
        requestType: requestType,
        specialPickerType: isSingle ? SpecialPickerType.noPreview : null,
        specialItems: specialItems,
        gridCount: 4,
        pageSize: 40,
        themeColor: AppColors.primary,

        loadingIndicatorBuilder: (BuildContext context, bool isLoadingAssets) {
          if (isLoadingAssets) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(color: AppColors.primary),
                  const SizedBox(height: 16),
                  CustomText(
                    'Loading gallery images...',
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                    color: AppColors.primary,
                  ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );

    if (result == null || result.isEmpty) {
      return null;
    }
    final List<File> files = [];
    for (final entity in result) {
      final File? file = await entity.file;
      if (file != null) {
        files.add(file);
      }
    }
    if (maxCount == 1) {
      final result = await showCupertinoImageCropper(
        context,
        imageProvider: FileImage(files.first),
        themeData: CupertinoThemeData(
          primaryColor: AppColors.primary,
          barBackgroundColor: AppColors.primary,
          primaryContrastingColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          selectionHandleColor: AppColors.primary,
          textTheme: CupertinoTextThemeData(primaryColor: AppColors.primary),
        ),
        heroTag: 'image',
        allowedAspectRatios: isCircleCrop
            ? []
            : [
                const CropAspectRatio(height: 1, width: 3),
                const CropAspectRatio(height: 1, width: 2),
                const CropAspectRatio(height: 1, width: 1),
              ],
        cropPathFn: isCircleCrop ? ellipseCropShapeFn : aabbCropShapeFn,
        showLoadingIndicatorOnSubmit: true,
      );
      if (result != null) {
        files.first = await _uiImageToFile(result.uiImage);
      } else {
        return null;
      }
    }
    List<File> image = [];
    for (File file in files) {
      image.add(await compressImage(file));
    }
    return image;
  }

  Future<File?> getImage({
    required BuildContext context,
    int source = 0,
    bool isCircleCrop = false,
  }) async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: source == 0 ? ImageSource.gallery : ImageSource.camera,
    );
    if (image == null) {
      return null;
    }
    File file = File(image.path);
    final result = await showCupertinoImageCropper(
      context,
      imageProvider: FileImage(file),
      themeData: CupertinoThemeData(
        primaryColor: AppColors.primary,
        barBackgroundColor: AppColors.primary,
        primaryContrastingColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        selectionHandleColor: AppColors.primary,
        textTheme: CupertinoTextThemeData(primaryColor: AppColors.primary),
      ),
      heroTag: 'image',
      allowedAspectRatios: const [CropAspectRatio(height: 1, width: 2)],
      cropPathFn: isCircleCrop ? ellipseCropShapeFn : aabbCropShapeFn,
      showLoadingIndicatorOnSubmit: true,
    );
    if (result != null) {
      file = await _uiImageToFile(result.uiImage);
      file = await compressImage(file);
    } else {
      return null;
    }
    return file;
  }

  Future<File?> getFile({
    required BuildContext context,
    bool isCircleCrop = false,
    bool isImage = false,
    bool allowMultiple = false,
  }) async {
    FilePickerResult? image = await FilePicker.platform.pickFiles(
      allowMultiple: allowMultiple,
      type: FileType.custom,
      allowedExtensions: isImage ? ['jpg', 'png'] : ['pdf', 'doc'],
    );
    if (image == null) {
      return null;
    }
    File file = File(image.files.single.path!);
    if (isImage && !allowMultiple) {
      final result = await showCupertinoImageCropper(
        context,
        imageProvider: FileImage(file),
        themeData: CupertinoThemeData(
          primaryColor: AppColors.primary,
          barBackgroundColor: AppColors.primary,
          primaryContrastingColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          selectionHandleColor: AppColors.primary,
          textTheme: CupertinoTextThemeData(primaryColor: AppColors.primary),
        ),
        heroTag: 'image',
        allowedAspectRatios: const [CropAspectRatio(height: 1, width: 2)],
        cropPathFn: isCircleCrop ? ellipseCropShapeFn : aabbCropShapeFn,
        showLoadingIndicatorOnSubmit: true,
      );
      if (result != null) {
        file = await _uiImageToFile(result.uiImage);
      } else {
        return null;
      }
    }
    return file;
  }

  Future<File> _uiImageToFile(ui.Image image) async {
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final Uint8List pngBytes = byteData!.buffer.asUint8List();

    final directory = await getTemporaryDirectory();
    final filePath =
        '${directory.path}/cropped_${DateTime.now().millisecondsSinceEpoch}.png';

    final file = File(filePath);
    await file.writeAsBytes(pngBytes);

    return file;
  }

  Future<File> compressImage(
    File image, {
    int quality = 95,
    double maxFileSizeMB = 1.5,
  }) async {
    try {
      final bytes = await image.readAsBytes();
      img.Image? decoded = img.decodeImage(bytes);
      if (decoded == null) return image;
      const maxDimension = 2000;
      if (decoded.width > maxDimension || decoded.height > maxDimension) {
        decoded = img.copyResize(
          decoded,
          width: decoded.width > decoded.height ? maxDimension : null,
          height: decoded.height >= decoded.width ? maxDimension : null,
        );
      }

      List<int> compressed = img.encodeJpg(decoded, quality: quality);

      final tempDir = await getTemporaryDirectory();
      final outPath = p.join(
        tempDir.path,
        'compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      final outFile = File(outPath);
      await outFile.writeAsBytes(compressed);

      final maxBytes = maxFileSizeMB * 1024 * 1024;
      if (await outFile.length() > maxBytes && quality > 50) {
        return compressImage(
          outFile,
          quality: quality - 10,
          maxFileSizeMB: maxFileSizeMB,
        );
      }

      return outFile;
    } catch (e) {
      print('Error compressing image (Dart): $e');
      return image;
    }
  }
}

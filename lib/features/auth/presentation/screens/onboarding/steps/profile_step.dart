import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';

import '../../../../../../shared/themes/theme_provider.dart';
import '../../../../../../features/profile/presentation/widgets/crop_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileStep extends ConsumerWidget {
  final File? avatarFile;
  final ValueChanged<File?> onAvatarPicked;
  const ProfileStep({super.key, required this.avatarFile, required this.onAvatarPicked});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = ref.watch(currentThemeProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: (24).w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),
          ExcludeSemantics(child: Icon(Icons.face_rounded, size: (56).w, color: t.primary)),
          SizedBox(height: (16).w),
          Text(
            'Pilih Foto Profil',
            style: GoogleFonts.nunito(
              fontSize: (22).sp,
              fontWeight: FontWeight.w900,
              color: t.textPrimary,
            ),
          ),
          SizedBox(height: (8).w),
          Text(
            'Tambahkan foto agar teman-temanmu bisa mengenalimu',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: (13).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: (24).w),
          GestureDetector(
            onTap: () {
              _pickAvatar(context, ref, t);
            },
            child: Semantics(
              button: true,
              label: 'Pilih avatar',
              child: Stack(
                children: [
                  Container(
                    width: (110).w,
                    height: (110).w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: t.bgSurface2,
                      border: Border.all(color: t.textPrimary, width: (3).w),
                      boxShadow: [
                        BoxShadow(
                          color: t.textPrimary,
                          offset: Offset((3).w, (3).w),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: avatarFile != null
                        ? ClipOval(
                            child: Image.file(
                              avatarFile!,
                              fit: BoxFit.cover,
                              width: (110).w,
                              height: (110).w,
                            ),
                          )
                        : Icon(Icons.person_rounded, size: (48).w, color: t.mutedText),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: (36).w,
                      height: (36).w,
                      decoration: BoxDecoration(
                        color: t.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: t.textPrimary, width: (2).w),
                      ),
                      child: Icon(Icons.camera_alt_rounded, size: (18).w, color: t.primaryContent),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: (8).w),
          Text(
            avatarFile != null ? 'Tap untuk ganti foto' : 'Tap untuk upload foto',
            style: GoogleFonts.nunito(
              fontSize: (12).sp,
              color: t.mutedText,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(flex: 3),
        ],
      ),
    );
  }

  Future<void> _pickAvatar(BuildContext context, WidgetRef ref, BloomTheme t) async {
    try {
      final result = await AssetPicker.pickAssets(
        context,
        pickerConfig: AssetPickerConfig(
          maxAssets: 1,
          requestType: RequestType.image,
          textDelegate: const EnglishAssetPickerTextDelegate(),
        ),
      );
      final asset = result?.firstOrNull;
      if (asset == null) return;
      final file = await asset.file;
      if (file == null || !context.mounted) return;
      final tempDir = Directory.systemTemp;
      final safeFile = File(
        '${tempDir.path}/avatar_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );
      await safeFile.writeAsBytes(await file.readAsBytes());
      if (!context.mounted) return;
      final cropped = await Navigator.push<File>(
        context,
        MaterialPageRoute(
          builder: (_) => CropScreen(imageFile: safeFile, t: t),
        ),
      );
      if (cropped != null) onAvatarPicked(cropped);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memuat gambar: $e')),
        );
      }
    }
  }
}

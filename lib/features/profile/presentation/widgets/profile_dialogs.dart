import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';import '../../../../core/services/cloudinary_service.dart';
import '../../../../shared/themes/theme_provider.dart';
import '../../../../shared/providers/gamification_providers.dart';

import '../../../../shared/widgets/main_screen.dart';
import '../../../../shared/widgets/game_3d_button.dart';
import '../../../courses/presentation/providers/course_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../../data/models/profile_model.dart';
import 'crop_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> showEditProfile(
  BuildContext context,
  WidgetRef ref,
  BloomTheme t,
  ProfileModel profile,
) {
  final nameController = TextEditingController(text: profile.name);
  final emailController = TextEditingController(text: profile.email);
  final formKey = GlobalKey<FormState>();
  final initials = profile.initials;
  bool isLoading = false;
  File? avatarFile;
  String? avatarUrl = profile.avatar;

  return showDialog<void>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        contentPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular((20).w)),
        insetPadding: EdgeInsets.symmetric(horizontal: (20).w, vertical: (40).w),
        content: Container(
          width: double.maxFinite,
          padding: EdgeInsets.all((20).w),
          decoration: BoxDecoration(
            color: t.bgSurface,
            borderRadius: BorderRadius.circular((24).w),
            border: Border.all(color: t.textPrimary),
            boxShadow: [
              BoxShadow(
                color: t.textPrimary,
                offset: Offset((3).w, (3).w),
                blurRadius: 0,
              ),
            ],
          ),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      'Edit Profile',
                      style: GoogleFonts.nunito(
                        color: t.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: (18).sp,
                      ),
                    ),
                  ),
                  SizedBox(height: (4).w),
                  Center(
                    child: Text(
                      'Update foto, nama, dan email kamu di sini.',
                      style: GoogleFonts.nunito(
                        color: t.textSecondary,
                        fontSize: (12).sp,
                      ),
                    ),
                  ),
                  SizedBox(height: (16).w),

                  Center(
                    child: Column(
                      children: [
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: t.textPrimary,
                                  width: (3).w,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: (48).w,
                                backgroundColor: t.bgSurface2,
                                backgroundImage: avatarFile != null
                                    ? FileImage(avatarFile!)
                                    : (avatarUrl != null
                                          ? CachedNetworkImageProvider(avatarUrl!)
                                          : null),
                                child: avatarFile == null && avatarUrl == null
                                    ? Text(
                                        initials,
                                        style: GoogleFonts.nunito(
                                          color: t.primary,
                                          fontSize: (36).sp,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      )
                                    : null,
                              ),
                            ),
                            if (avatarFile != null || avatarUrl != null)
                              Positioned(
                                right: (-4).w,
                                top: (-4).w,
                                child: Semantics(
                                  button: true,
                                  label: 'Hapus avatar',
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        avatarFile = null;
                                        avatarUrl = null;
                                      });
                                    },
                                    child: Container(
                                      width: (28).w,
                                      height: (28).w,
                                      decoration: BoxDecoration(
                                        color: t.error,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: t.textPrimary,
                                          width: (2).w,
                                        ),
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.close_rounded,
                                          color: t.bgPrimary,
                                          size: (16).w,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(height: (12).w),
                        Semantics(
                          button: true,
                          label: 'Upload foto profil',
                          child: Bounceable(
                          onTap: () async {
                            final result = await AssetPicker.pickAssets(
                              ctx,
                              pickerConfig: AssetPickerConfig(
                                maxAssets: 1,
                                requestType: RequestType.image,
                                textDelegate: const EnglishAssetPickerTextDelegate(),
                              ),
                            );
                            final asset = result?.firstOrNull;
                            if (asset != null) {
                              final file = await asset.file;
                              if (file != null && ctx.mounted) {
                                final tempDir = Directory.systemTemp;
                                final safeFile = File(
                                  '${tempDir.path}/avatar_${DateTime.now().millisecondsSinceEpoch}.jpg',
                                );
                                await safeFile.writeAsBytes(
                                  await file.readAsBytes(),
                                );
                                if (!ctx.mounted) return;
                                final cropped = await Navigator.of(ctx)
                                    .push<File>(
                                      MaterialPageRoute(
                                        builder: (_) => CropScreen(
                                          imageFile: safeFile,
                                          t: t,
                                        ),
                                      ),
                                    );
                                if (cropped != null) {
                                  setState(() => avatarFile = cropped);
                                }
                                try {
                                  await safeFile.delete();
                                } catch (_) {}
                              }
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: (12).w,
                              vertical: (6).w,
                            ),
                            decoration: BoxDecoration(
                              color: t.bgSurface3,
                              borderRadius: BorderRadius.circular((10).w),
                              border: Border.all(
                                color: t.textPrimary,
                                width: (2).w,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: t.textPrimary,
                                  offset: Offset((2).w, (2).w),
                                  blurRadius: 0,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.upload_rounded,
                                  size: (14).w,
                                  color: t.textPrimary,
                                ),
                                SizedBox(width: (6).w),
                                Text(
                                  avatarFile != null || avatarUrl != null
                                      ? 'Ganti Foto Ah'
                                      : 'Upload Foto Kece',
                                  style: GoogleFonts.nunito(
                                    color: t.textPrimary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: (13).sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                          ),
                        SizedBox(height: (4).w),
                        Text(
                          'Format JPG/PNG/GIF, max 5MB ya!',
                          style: GoogleFonts.nunito(
                            color: t.textHint,
                            fontSize: (11).sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: (16).w),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Nama',
                      style: GoogleFonts.nunito(
                        color: t.textSecondary,
                        fontSize: (12).sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: (0.5).w,
                      ),
                    ),
                  ),
                  SizedBox(height: (6).w),
                  TextFormField(
                    controller: nameController,
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontSize: (14).sp,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      hintStyle: GoogleFonts.nunito(color: t.textHint),
                      filled: true,
                      fillColor: t.bgSurface2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular((12).w),
                        borderSide: BorderSide(color: t.textPrimary, width: (2).w),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular((12).w),
                        borderSide: BorderSide(color: t.textPrimary, width: (2).w),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: (14).w,
                        vertical: (10).w,
                      ),
                    ),
                    validator: (v) => v == null || v.trim().isEmpty
                        ? 'Nama wajib diisi'
                        : null,
                  ),
                  SizedBox(height: (16).w),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Email',
                      style: GoogleFonts.nunito(
                        color: t.textSecondary,
                        fontSize: (12).sp,
                        fontWeight: FontWeight.w700,
                        letterSpacing: (0.5).w,
                      ),
                    ),
                  ),
                  SizedBox(height: (6).w),
                  TextFormField(
                    controller: emailController,
                    style: GoogleFonts.nunito(
                      color: t.textPrimary,
                      fontSize: (14).sp,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      hintStyle: GoogleFonts.nunito(color: t.textHint),
                      filled: true,
                      fillColor: t.bgSurface2,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular((12).w),
                        borderSide: BorderSide(color: t.textPrimary, width: (2).w),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular((12).w),
                        borderSide: BorderSide(color: t.textPrimary, width: (2).w),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: (14).w,
                        vertical: (10).w,
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Email wajib diisi';
                      }
                      if (!v.contains('@')) return 'Email tidak valid';
                      return null;
                    },
                  ),
                  SizedBox(height: (16).w),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Game3DButton(
                          label: 'Batal',
                          color: t.bgSurface2,
                          shadowColor: t.textPrimary,
                          textColor: t.textPrimary,
                          onTap: () => Navigator.of(ctx).pop(),
                        ),
                      ),
                      SizedBox(width: (12).w),
                      Expanded(
                        child: Game3DButton(
                          label: 'Simpan',
                          color: t.primary,
                          shadowColor: t.textPrimary,
                          textColor: t.primaryContent,
                          onTap: isLoading
                              ? null
                              : () async {
                                  if (!formKey.currentState!.validate()) {
                                    return;
                                  }
                                  setState(() => isLoading = true);
                                  try {
                                    String? uploadedUrl;
                                    if (avatarFile != null) {
                                      try {
                                        uploadedUrl =
                                            await CloudinaryService.uploadImage(
                                              avatarFile!.path,
                                            );
                                      } catch (uploadError) {
                                        debugPrint('[Upload] Avatar gagal: $uploadError');
                                        rethrow;
                                      }
                                    }
                                    final updateData = <String, dynamic>{
                                      'name': nameController.text.trim(),
                                      'email': emailController.text.trim(),
                                    };
                                    if (avatarFile != null) {
                                      updateData['avatar'] = uploadedUrl!;
                                    } else if (avatarUrl == null &&
                                        profile.avatar != null) {
                                      updateData['avatar'] = '';
                                    }
                                    await ref
                                        .read(profileDsProvider)
                                        .updateProfile(updateData);
                                    if (ctx.mounted) Navigator.of(ctx).pop();
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Profil berhasil diperbarui',
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          backgroundColor: t.success,
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              (12).w,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    setState(() => isLoading = false);
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            e.toString().replaceAll(
                                              'Exception: ',
                                              '',
                                            ),
                                            style: GoogleFonts.nunito(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          backgroundColor: t.error,
                                          behavior: SnackBarBehavior.floating,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              (12).w,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                },
                          isLoading: isLoading,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  ).then((_) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      nameController.dispose();
      emailController.dispose();
      ref.invalidate(profileProvider);
      ref.read(authProvider.notifier).refreshMe();
    });
  });
}

Future<void> showChangePassword(
  BuildContext context,
  WidgetRef ref,
  BloomTheme t,
) {
  final currentPwController = TextEditingController();
  final newPwController = TextEditingController();
  final confirmPwController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  return showDialog(
    context: context,
    builder: (ctx) {
      bool showPassword = false;
      return StatefulBuilder(
        builder: (ctx, setState) {
          return AlertDialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            contentPadding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular((20).w),
            ),
            insetPadding: EdgeInsets.symmetric(
              horizontal: (20).w,
              vertical: (40).w,
            ),
            content: Container(
              width: double.maxFinite,
              padding: EdgeInsets.all((20).w),
              decoration: BoxDecoration(
                color: t.bgSurface,
                border: Border.all(color: t.textPrimary, width: (2).w),
                borderRadius: BorderRadius.circular((20).w),
                boxShadow: [
                  BoxShadow(
                    color: t.textPrimary,
                    offset: Offset((3).w, (3).w),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ExcludeSemantics(
                            child: Icon(
                              Icons.lock_rounded,
                              size: (20).w,
                              color: t.textPrimary,
                            ),
                          ),
                          SizedBox(width: (8).w),
                          Expanded(
                            child: Text(
                              'Ubah Password',
                              style: GoogleFonts.nunito(
                                color: t.textPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: (18).sp,
                              ),
                            ),
                          ),
                          Semantics(
                            button: true,
                            label: 'Tutup dialog',
                            child: GestureDetector(
                              onTap: () {
                                Navigator.of(ctx).pop();
                              },
                              child: Container(
                                width: (28).w,
                                height: (28).w,
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: t.textPrimary.withValues(alpha: 0.3),
                                    width: (2).w,
                                  ),
                                ),
                                child: Icon(
                                  Icons.close_rounded,
                                  size: (16).w,
                                  color: t.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: (4).w),
                      Text(
                        'Pakai password yang kuat dan jangan bagikan ke siapa pun.',
                        style: GoogleFonts.nunito(
                          color: t.textSecondary,
                          fontSize: (12).sp,
                        ),
                      ),
                      SizedBox(height: (16).w),
                      TextFormField(
                        controller: currentPwController,
                        obscureText: !showPassword,
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontSize: (14).sp,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Password Sekarang',
                          labelStyle: GoogleFonts.nunito(
                            color: t.textSecondary,
                          ),
                          filled: true,
                          fillColor: t.bgSurface2,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular((12).w),
                            borderSide: BorderSide(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular((12).w),
                            borderSide: BorderSide(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                        ),
                        validator: (v) => v == null || v.isEmpty
                            ? 'Masukkan password lama'
                            : null,
                      ),
                      SizedBox(height: (12).w),
                      TextFormField(
                        controller: newPwController,
                        obscureText: !showPassword,
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontSize: (14).sp,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Password Baru',
                          labelStyle: GoogleFonts.nunito(
                            color: t.textSecondary,
                          ),
                          filled: true,
                          fillColor: t.bgSurface2,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular((12).w),
                            borderSide: BorderSide(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular((12).w),
                            borderSide: BorderSide(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Masukkan password baru';
                          }
                          if (v.length < 6) return 'Minimal 6 karakter';
                          return null;
                        },
                      ),
                      SizedBox(height: (12).w),
                      TextFormField(
                        controller: confirmPwController,
                        obscureText: !showPassword,
                        style: GoogleFonts.nunito(
                          color: t.textPrimary,
                          fontSize: (14).sp,
                        ),
                        decoration: InputDecoration(
                          labelText: 'Konfirmasi Password Baru',
                          labelStyle: GoogleFonts.nunito(
                            color: t.textSecondary,
                          ),
                          filled: true,
                          fillColor: t.bgSurface2,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular((12).w),
                            borderSide: BorderSide(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular((12).w),
                            borderSide: BorderSide(
                              color: t.textPrimary,
                              width: (2).w,
                            ),
                          ),
                        ),
                        validator: (v) {
                          if (v != newPwController.text) {
                            return 'Password tidak cocok';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: (12).w),
                      CheckboxListTile(
                        title: Text(
                          'Tampilkan Password',
                          style: GoogleFonts.nunito(
                            color: t.textPrimary,
                            fontSize: (13).sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        value: showPassword,
                        onChanged: (value) =>
                            setState(() => showPassword = value ?? false),
                        controlAffinity: ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        checkboxShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular((4).w),
                        ),
                        side: BorderSide(color: t.textPrimary, width: (2).w),
                        activeColor: t.primary,
                        checkColor: t.primaryContent,
                        visualDensity: VisualDensity.compact,
                      ),
                      SizedBox(height: (8).w),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Game3DButton(
                              label: 'Batal',
                              color: t.bgSurface2,
                              shadowColor: t.textPrimary,
                              textColor: t.textPrimary,
                              onTap: () => Navigator.of(ctx).pop(),
                            ),
                          ),
                          SizedBox(width: (12).w),
                          Expanded(
                            child: Game3DButton(
                              label: 'Simpan',
                              color: t.primary,
                              shadowColor: t.textPrimary,
                              textColor: t.primaryContent,
                              onTap: isLoading
                                  ? null
                                  : () async {
                                      if (!formKey.currentState!.validate()) {
                                        return;
                                      }
                                      setState(() => isLoading = true);
                                      try {
                                        final error = await ref
                                            .read(authProvider.notifier)
                                            .changePassword(
                                              currentPwController.text,
                                              newPwController.text,
                                            );
                                        if (error != null) {
                                          setState(() => isLoading = false);
                                          if (context.mounted) {
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  error,
                                                  style: GoogleFonts.nunito(
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                                backgroundColor: t.error,
                                                behavior:
                                                    SnackBarBehavior.floating,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular((12).w),
                                                ),
                                              ),
                                            );
                                          }
                                          return;
                                        }
                                        if (ctx.mounted) {
                                          Navigator.of(ctx).pop();
                                        }
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Password berhasil diubah!',
                                                style: GoogleFonts.nunito(
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              backgroundColor: t.success,
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular((12).w),
                                              ),
                                            ),
                                          );
                                        }
                                      } catch (_) {
                                        setState(() => isLoading = false);
                                        if (context.mounted) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Terjadi kesalahan. Silakan coba lagi.',
                                                style: GoogleFonts.nunito(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              backgroundColor: t.error,
                                              behavior:
                                                  SnackBarBehavior.floating,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular((12).w),
                                              ),
                                            ),
                                          );
                                        }
                                      }
                                    },
                              isLoading: isLoading,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  ).then((_) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      currentPwController.dispose();
      newPwController.dispose();
      confirmPwController.dispose();
    });
  });
}

Future<void> showLogoutConfirm(
  BuildContext context,
  WidgetRef ref,
  BloomTheme t,
) {
  bool isLoading = false;

  return showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        contentPadding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular((20).w)),
        insetPadding: EdgeInsets.symmetric(horizontal: (20).w, vertical: (40).w),
        content: Container(
          width: double.maxFinite,
          padding: EdgeInsets.all((20).w),
          decoration: BoxDecoration(
            color: t.bgSurface,
            border: Border.all(color: t.textPrimary, width: (2).w),
            borderRadius: BorderRadius.circular((20).w),
            boxShadow: [
              BoxShadow(
                color: t.textPrimary,
                offset: Offset((3).w, (3).w),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: (8).w),
              ExcludeSemantics(child: Icon(Icons.logout_rounded, size: (48).w, color: t.error)),
              SizedBox(height: (16).w),
              Text(
                'Keluar',
                style: GoogleFonts.nunito(
                  color: t.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: (18).sp,
                ),
              ),
              SizedBox(height: (8).w),
              Text(
                'Apakah kamu yakin ingin keluar?',
                style: GoogleFonts.nunito(color: t.textSecondary, fontSize: (14).sp),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: (24).w),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Game3DButton(
                      label: 'Batal',
                      color: t.bgSurface2,
                      shadowColor: t.textPrimary,
                      textColor: t.textPrimary,
                      onTap: () => Navigator.of(ctx).pop(),
                    ),
                  ),
                  SizedBox(width: (12).w),
                  Expanded(
                    child: Game3DButton(
                      label: 'Keluar',
                      color: t.error,
                      shadowColor: t.textPrimary,
                      textColor: t.bgPrimary,
                      onTap: isLoading
                          ? null
                          : () async {
                              setState(() => isLoading = true);
                              try {
                                await ref.read(authProvider.notifier).logout();
                              } catch (e) {
                                setState(() => isLoading = false);
                                if (ctx.mounted) {
                                  ScaffoldMessenger.of(ctx).showSnackBar(
                                    SnackBar(content: Text('Gagal keluar: $e')),
                                  );
                                }
                                return;
                              }

                              invalidateGamificationProviders(ref, skip: {'xpHistory'});
                              ref.invalidate(courseDetailProvider);
                              ref.read(navIndexProvider.notifier).state = 0;

                              if (ctx.mounted) {
                                ScaffoldMessenger.of(ctx).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Logout Berhasil',
                                      style: GoogleFonts.nunito(fontWeight: FontWeight.w600),
                                    ),
                                    backgroundColor: t.success,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular((12).w),
                                    ),
                                  ),
                                );
                              }
                              if (ctx.mounted) Navigator.of(ctx).pop();
                              if (context.mounted) context.go('/login');
                            },
                      isLoading: isLoading,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

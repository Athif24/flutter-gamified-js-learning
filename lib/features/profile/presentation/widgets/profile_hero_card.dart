import 'dart:ui' show ImageFilter;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../shared/themes/theme_provider.dart';

import '../../data/models/profile_model.dart';
import 'theme_picker_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileHeroCard extends StatelessWidget {
  final BloomTheme t;
  final ProfileModel profile;
  final WidgetRef ref;
  final VoidCallback onEditProfile;

  const ProfileHeroCard({
    super.key,
    required this.t,
    required this.profile,
    required this.ref,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    final initials = profile.initials;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.all((24).w),
          decoration: BoxDecoration(
            color: t.primary,
            borderRadius: BorderRadius.circular((24).w),
            border: Border.all(color: t.textPrimary, width: (2).w),
            boxShadow: [
              BoxShadow(
                color: t.textPrimary,
                offset: Offset((3).w, (3).w),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: t.textPrimary, width: (3).w),
                ),
                child: _ProfileAvatar(
                  avatarUrl: profile.avatar,
                  initials: initials,
                  radius: (40).w.roundToDouble(),
                  bgColor: t.bgSurface.withValues(alpha: 0.3),
                  textColor: t.primary,
                  fontSize: (28).sp,
                ),
              ),
              SizedBox(height: (20).w),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  profile.name,
                  style: GoogleFonts.nunito(
                    color: t.primaryContent,
                    fontSize: (24).sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              SizedBox(height: (6).w),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  profile.email,
                  style: GoogleFonts.nunito(
                    color: t.primaryContent.withValues(alpha: 0.8),
                    fontSize: (14).sp,
                  ),
                ),
              ),
              SizedBox(height: (6).w),
              Wrap(
                spacing: (8).w,
                runSpacing: (6).w,
                children: [
                  if (profile.levelTitle.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: (12).w,
                        vertical: (4).w,
                      ),
                      decoration: BoxDecoration(
                        color: t.bgSurface.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular((50).w),
                      ),
                      child: Text(
                        profile.levelTitle,
                        style: GoogleFonts.nunito(
                          color: t.primaryContent,
                          fontSize: (12).sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: (12).w,
                      vertical: (4).w,
                    ),
                    decoration: BoxDecoration(
                      color: t.bgSurface.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular((50).w),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ExcludeSemantics(child: Icon(
                          Icons.calendar_today_rounded,
                          size: (12).w,
                          color: t.primaryContent.withValues(alpha: 0.8),
                        )),
                        SizedBox(width: (4).w),
                        Text(
                          'Bergabung ${profile.daysSinceJoined} hari lalu',
                          style: GoogleFonts.nunito(
                            color: t.primaryContent.withValues(alpha: 0.8),
                            fontSize: (12).sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: (20).w),
              Semantics(
                button: true,
                label: 'Edit profil',
                child: Bounceable(
                onTap: () {
                  onEditProfile();
                },
                hitTestBehavior: HitTestBehavior.opaque,
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: (16).w,
                    vertical: (8).w,
                  ),
                  decoration: BoxDecoration(
                    color: t.secondary,
                    borderRadius: BorderRadius.circular((10).w),
                    border: Border.all(color: t.textPrimary, width: (2).w),
                    boxShadow: [
                      BoxShadow(
                        color: t.textPrimary,
                        offset: Offset((2).w, (2).w),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.edit_outlined,
                        color: t.secondaryContent,
                        size: (16).w,
                      ),
                      SizedBox(width: (6).w),
                      Text(
                        'Edit Profile',
                        style: GoogleFonts.nunito(
                          color: t.secondaryContent,
                          fontSize: (14).sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: -(48).w,
          top: -(48).w,
          child: IgnorePointer(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: (48).w, sigmaY: (48).w),
              child: Container(
                width: (192).w,
                height: (192).w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: t.bgSurface.withValues(alpha: 0.08),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: -(32).w,
          bottom: -(32).w,
          child: IgnorePointer(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: (24).w, sigmaY: (24).w),
              child: Container(
                width: (128).w,
                height: (128).w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: t.textHint.withValues(alpha: 0.08),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: (12).w,
          top: (12).w,
          child: Semantics(
            button: true,
            label: 'Pilih tema',
            child: Bounceable(
            onTap: () {
              showThemePicker(context, ref);
            },
            hitTestBehavior: HitTestBehavior.opaque,
            child: Container(
              width: (36).w,
              height: (36).w,
              decoration: BoxDecoration(
                color: t.bgSurface.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular((10).w),
                border: Border.all(color: t.textPrimary, width: (2).w),
                boxShadow: [
                  BoxShadow(
                    color: t.textPrimary,
                    offset: Offset((2).w, (2).w),
                    blurRadius: 0,
                  ),
                ],
              ),
              child: Icon(
                Icons.palette_rounded,
                color: t.textPrimary,
                size: (18).w,
              ),
            ),
          ),
          ),
        ),
      ],
    ).animate().fadeIn();
  }
}

class _ProfileAvatar extends StatefulWidget {
  final String? avatarUrl;
  final String initials;
  final double radius;
  final Color bgColor;
  final Color textColor;
  final double fontSize;

  const _ProfileAvatar({
    required this.avatarUrl,
    required this.initials,
    required this.radius,
    required this.bgColor,
    required this.textColor,
    required this.fontSize,
  });

  @override
  State<_ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<_ProfileAvatar> {
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: widget.radius,
      backgroundColor: widget.bgColor,
      backgroundImage: widget.avatarUrl != null && !_hasError
          ? CachedNetworkImageProvider(widget.avatarUrl!)
          : null,
      onBackgroundImageError: widget.avatarUrl != null && !_hasError
          ? (_, __) { if (mounted) setState(() => _hasError = true); }
          : null,
      child: widget.avatarUrl == null || _hasError
          ? Text(
              widget.initials,
              style: GoogleFonts.nunito(
                color: widget.textColor,
                fontSize: widget.fontSize,
                fontWeight: FontWeight.w900,
              ),
            )
          : null,
    );
  }
}

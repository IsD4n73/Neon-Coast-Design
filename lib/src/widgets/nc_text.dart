import 'package:flutter/material.dart';

import '../theme/nc_theme.dart';
import '../tokens/nc_spacing.dart';
import 'nc_brand.dart';

/// Testo riempito con un gradiente (di default il tramonto del tema).
class NcGradientText extends StatelessWidget {
  const NcGradientText(this.text, {super.key, this.style, this.gradient, this.textAlign});

  final String text;
  final TextStyle? style;
  final Gradient? gradient;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final g = gradient ?? context.nc.primaryGradient;
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => g.createShader(Offset.zero & bounds.size),
      child: Text(text, style: style ?? context.nc.typography.display, textAlign: textAlign),
    );
  }
}

/// Titolo di sezione: kicker col rombo e titolo condensato maiuscolo.
class NcSectionTitle extends StatelessWidget {
  const NcSectionTitle({super.key, required this.title, this.kicker, this.trailing, this.subtitle});

  final String title;
  final String? kicker;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final nc = context.nc;
    return Padding(
      padding: const EdgeInsets.only(bottom: NcSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (kicker != null) ...[
                  NcBrandMark(label: kicker!, size: 12),
                  const SizedBox(height: NcSpacing.sm),
                ],
                Text(title.toUpperCase(), style: nc.typography.display),
                if (subtitle != null) ...[
                  const SizedBox(height: NcSpacing.xs),
                  Text(subtitle!, style: nc.typography.body),
                ],
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

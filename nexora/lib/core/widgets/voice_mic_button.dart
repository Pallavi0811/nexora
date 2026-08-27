import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class VoiceMicButton extends StatefulWidget {
  final VoidCallback onStart;
  final VoidCallback? onStop;
  final bool isListening;
  final double size;
  final String label;

  const VoiceMicButton({
    super.key,
    required this.onStart,
    this.onStop,
    this.isListening = false,
    this.size = 72.0,
    this.label = 'Describe your product by voice',
  });

  @override
  State<VoiceMicButton> createState() => _VoiceMicButtonState();
}

class _VoiceMicButtonState extends State<VoiceMicButton> with SingleTickerProviderStateMixin {
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _animController,
          builder: (context, child) {
            final scale = widget.isListening ? 1.0 + (_animController.value * 0.15) : 1.0;
            return Transform.scale(
              scale: scale,
              child: Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: widget.isListening
                        ? [Colors.redAccent, Colors.deepOrange]
                        : [AppColors.primary, AppColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (widget.isListening ? Colors.redAccent : AppColors.primary).withOpacity(0.4),
                      blurRadius: widget.isListening ? 20 : 12,
                      spreadRadius: widget.isListening ? 6 : 2,
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    shape: const CircleBorder(),
                    onTap: widget.isListening ? widget.onStop : widget.onStart,
                    child: Center(
                      child: Icon(
                        widget.isListening ? Icons.stop_rounded : Icons.mic_rounded,
                        color: Colors.white,
                        size: widget.size * 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        if (widget.label.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            widget.isListening ? '🎙️ Listening... Speak in Marathi / Hindi / English' : widget.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: widget.isListening ? Colors.redAccent : AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}

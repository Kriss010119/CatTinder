import 'package:cat_tinder/models/cat.dart';
import 'package:cat_tinder/state/cat_controller.dart';
import 'package:cat_tinder/theme/app_colors.dart';
import 'package:cat_tinder/widgets/cat_info_sheet.dart';
import 'package:cat_tinder/widgets/error_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'widgets/action_row.dart';
import 'widgets/cat_card.dart';
import 'widgets/swipe_overlay.dart';

class SwipeScreen extends StatefulWidget {
  const SwipeScreen({super.key});

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync: this,
    value: 1.0,
  );

  Offset _drag = Offset.zero;
  bool _busy = false;
  String? _precachedId;

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  Future<void> _animateTo(
    Offset target, {
    required Duration duration,
    required Curve curve,
  }) async {
    final tween = Tween<Offset>(begin: _drag, end: target);
    final curved = CurvedAnimation(parent: _anim, curve: curve);

    void tick() {
      if (mounted) setState(() => _drag = tween.evaluate(curved));
    }

    curved.addListener(tick);
    _anim.duration = duration;
    try {
      await _anim.forward(from: 0);
    } finally {
      curved.removeListener(tick);
      curved.dispose();
    }
  }

  Future<void> _commit(bool like) async {
    if (_busy) return;
    final controller = context.read<CatController>();
    final cat = controller.current;
    if (cat == null) return;

    _busy = true;
    try {
      final width = MediaQuery.sizeOf(context).width;
      await _animateTo(
        Offset((like ? 1 : -1) * width * 1.4, _drag.dy),
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeIn,
      );
      if (!mounted) return;
      like ? controller.like(cat) : controller.dislike(cat);
      setState(() => _drag = Offset.zero);
    } finally {
      _busy = false;
    }
  }

  Future<void> _resetCard() async {
    _busy = true;
    try {
      await _animateTo(
        Offset.zero,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutBack,
      );
    } finally {
      _busy = false;
    }
  }

  void _onDragUpdate(DragUpdateDetails d) {
    if (_busy) return;
    setState(() => _drag += d.delta);
  }

  void _onDragEnd(DragEndDetails d) {
    if (_busy) return;
    final threshold = MediaQuery.sizeOf(context).width * 0.25;
    final vx = d.velocity.pixelsPerSecond.dx;

    if (_drag.dx > threshold || (vx > 900 && _drag.dx > 30)) {
      _commit(true);
    } else if (_drag.dx < -threshold || (vx < -900 && _drag.dx < -30)) {
      _commit(false);
    } else {
      _resetCard();
    }
  }

  Future<void> _openDetails() async {
    if (_busy) return;
    final cat = context.read<CatController>().current;
    if (cat == null) return;

    _busy = true;
    try {
      await showCatInfoSheet(context, cat);
    } finally {
      _busy = false;
    }
  }

  void _precacheNext(Cat? next) {
    if (next == null || next.id == _precachedId) return;
    _precachedId = next.id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      precacheImage(NetworkImage(next.imageUrl), context, onError: (_, _) {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatController>();
    _precacheNext(c.next);

    return SafeArea(
      child: Column(
        children: [
          Expanded(child: _buildBody(c)),
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 16),
            child: ActionRow(
              enabled: c.current != null,
              onDislike: () => _commit(false),
              onLike: () => _commit(true),
              onDetails: _openDetails,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(CatController c) {
    final cat = c.current;

    if (cat != null) {
      final width = MediaQuery.sizeOf(context).width;
      final progress = (_drag.dx / width).clamp(-1.0, 1.0);

      return Padding(
        padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
        child: Transform.translate(
          offset: _drag,
          child: Transform.rotate(
            angle: progress * 0.4,
            child: GestureDetector(
              key: const Key('cat_card'),
              behavior: HitTestBehavior.opaque,
              onTap: _openDetails,
              onHorizontalDragUpdate: _onDragUpdate,
              onHorizontalDragEnd: _onDragEnd,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CatCard(key: ValueKey(cat.id), cat: cat),
                  SwipeOverlay(progress: progress),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (c.error != null && !c.isLoading) {
      return ErrorView(message: c.error!, onRetry: c.retry);
    }

    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Finding a cat…', style: TextStyle(color: AppColors.hintColor)),
        ],
      ),
    );
  }
}

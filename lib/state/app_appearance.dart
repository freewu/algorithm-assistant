import 'package:flutter/widgets.dart';

/// 配色版本号，每次切换自增。
///
/// 已压栈的页面如果自己是 `const` 组件，外层重建时不会触发 `build`，
/// 所以在页面 State 里监听这个版本号，切主题后强制刷新。
final ValueNotifier<int> appAppearanceRevision = ValueNotifier<int>(0);

/// 让页面在切主题后真正重建一次。
mixin AppAppearanceAware<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    super.initState();
    appAppearanceRevision.addListener(_onAppearanceChanged);
  }

  void _onAppearanceChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    appAppearanceRevision.removeListener(_onAppearanceChanged);
    super.dispose();
  }
}

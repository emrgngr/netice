import 'package:material_ui/material_ui.dart';

/// Alttan açılan pencere. Android'in kenardan kenara görünümünde (Android 15+)
/// sayfa telefonun alt tuşlarının ya da kaydırma çubuğunun altına uzanır;
/// Flutter'ın useSafeArea seçeneği alt kenarı korumaz. Bu yüzden içerik her
/// zaman alt güvenli alanın üstünde kalır, "Oluştur" gibi düğmeler gizlenmez.
Future<T?> showSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool? showDragHandle,
  bool useSafeArea = false,
  Color? backgroundColor,
}) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      showDragHandle: showDragHandle,
      useSafeArea: useSafeArea,
      backgroundColor: backgroundColor,
      builder: (ctx) => SafeArea(top: false, child: builder(ctx)),
    );

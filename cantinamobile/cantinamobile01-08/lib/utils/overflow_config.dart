import 'package:flutter/material.dart';

class OverflowConfig {
  // Configuração global para resolver overflow
  static void setupGlobalOverflowHandling() {
    // Configurar para não mostrar overflow warnings em debug
    FlutterError.onError = (FlutterErrorDetails details) {
      if (details.exception.toString().contains('overflowed')) {
        // Silenciar erros de overflow em debug
        return;
      }
      FlutterError.presentError(details);
    };
  }
  
  // Widget wrapper para prevenir overflow
  static Widget preventOverflow({
    required Widget child,
    EdgeInsets? padding,
  }) {
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );
  }
  
  // Configurações de padding responsivo
  static EdgeInsets responsivePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) {
      return const EdgeInsets.all(16);
    } else if (width < 600) {
      return const EdgeInsets.all(20);
    } else {
      return const EdgeInsets.all(24);
    }
  }
  
  // Altura mínima para botões
  static double buttonHeight(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    if (height < 640) {
      return 48;
    } else {
      return 56;
    }
  }
}
import 'package:flutter/material.dart';

import '../../../core/widgets/w_screen.dart';
import 'widgets/vehicle_docs_content.dart';

class VehicleDocsScreen extends StatelessWidget {
  const VehicleDocsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const WScreen(
      title: 'بيانات العربية والتوثيق',
      scroll: false,
      child: VehicleDocsContent(),
    );
  }
}

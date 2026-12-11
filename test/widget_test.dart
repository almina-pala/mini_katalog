import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Ana sayfa Mini Katalog başlığını gösterir', (tester) async {
    await tester.pumpWidget(const MiniKatalogApp());
    await tester.pump();
    expect(find.text('Mini Katalog'), findsWidgets);
    expect(find.text('Ürün listesine git'), findsOneWidget);
  });
}

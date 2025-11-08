import 'package:adaptive_platform_ui/adaptive_platform_ui.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AdaptiveApp(home: ButtonDemoPage());
  }
}

class ButtonDemoPage extends StatelessWidget {
  const ButtonDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Icon-Only Buttons'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Row(
              children: [
                Text('Action Button'),
                Spacer(),
                SizedBox(
                  width: 38,
                  height: 38,
                  child: AdaptiveButton.icon(
                    style: AdaptiveButtonStyle.bordered,
                    onPressed: () => {},
                    icon: CupertinoIcons.heart,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('For iOS 26 or Higher'),
                Spacer(),
                SizedBox(
                  width: 38,
                  height: 38,
                  child: AdaptiveButton.sfSymbol(
                    style: AdaptiveButtonStyle.prominentGlass,
                    onPressed: () => {},
                    sfSymbol: SFSymbol(
                      'square.and.arrow.up',
                      size: 17,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('For iOS 26 or Higher (Circular)'),
                Spacer(),
                SizedBox(
                  width: 38,
                  height: 38,
                  child: AdaptiveButton.sfSymbol(
                    style: AdaptiveButtonStyle.prominentGlass,
                    onPressed: () => {},
                    useSmoothRectangleBorder: false,
                    borderRadius: BorderRadius.circular(1000),
                    sfSymbol: SFSymbol('xmark', size: 17, color: Colors.white),
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

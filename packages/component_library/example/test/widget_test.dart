import 'package:component_library_storybook/stories.dart';
import 'package:component_library_storybook/story_app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('storybook boots with the seeded stories', (tester) async {
    tester.view.physicalSize = const Size(1600, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StoryApp());
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('Theme Preview'), findsWidgets);

    final storyNames = buildStories().map((story) => story.name).toSet();

    expect(
      storyNames,
      containsAll(<String>{
        'Foundation/Theme Preview',
        'Buttons/AppPrimaryButton',
      }),
    );
  });
}

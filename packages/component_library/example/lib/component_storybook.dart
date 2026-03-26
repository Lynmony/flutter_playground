import 'package:component_library/component_library.dart';
import 'package:component_library_storybook/stories.dart';
import 'package:flutter/material.dart';
import 'package:storybook_flutter/storybook_flutter.dart';

class ComponentStorybook extends StatelessWidget {
  const ComponentStorybook({super.key});

  @override
  Widget build(BuildContext context) {
    return Storybook(
      initialStory: 'Foundation/Theme Preview',
      wrapperBuilder: (context, child) {
        return MaterialApp(
          title: 'Component Library Storybook',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          home: child,
        );
      },
      plugins: [
        ContentsPlugin(),
        KnobsPlugin(),
        DeviceFramePlugin(),
        ThemeModePlugin(),
      ],
      stories: buildStories(),
    );
  }
}

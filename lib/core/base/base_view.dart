import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'base_viewmodel.dart';

abstract class BaseView<T extends BaseViewModel> extends StatefulWidget {
  const BaseView({super.key});
}

abstract class BaseViewState<T extends BaseViewModel, W extends BaseView<T>>
    extends State<W> {
  late T viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = context.read<T>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      onInit();
    });
  }

  void onInit() {}

  @override
  void dispose() {
    onDispose();
    super.dispose();
  }

  void onDispose() {}

  Widget buildView(BuildContext context, T viewModel);

  @override
  Widget build(BuildContext context) {
    return Consumer<T>(
      builder: (context, viewModel, child) {
        return buildView(context, viewModel);
      },
    );
  }
}

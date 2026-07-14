import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/state_widgets.dart';
import '../cubit/plots_cubit.dart';
import '../cubit/plots_state.dart';
import '../widgets/plot_list_tile.dart';
import 'plot_detail_page.dart';

class PlotsListPage extends StatefulWidget {
  const PlotsListPage({super.key});

  @override
  State<PlotsListPage> createState() => _PlotsListPageState();
}

class _PlotsListPageState extends State<PlotsListPage> {
  @override
  void initState() {
    super.initState();
    context.read<PlotsCubit>().loadPlots();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plots')),
      body: BlocBuilder<PlotsCubit, PlotsState>(
        builder: (context, state) {
          if (state is PlotsLoading || state is PlotsInitial) {
            return const LoadingView();
          }
          if (state is PlotsError) {
            return ErrorStateView(
              message: state.message,
              onRetry: () => context.read<PlotsCubit>().loadPlots(),
            );
          }
          if (state is PlotsEmpty) {
            return const EmptyStateView(message: 'No plots found');
          }
          final plots = (state as PlotsLoaded).plots;
          return RefreshIndicator(
            onRefresh: () => context.read<PlotsCubit>().loadPlots(),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: plots.length,
              itemBuilder: (context, index) {
                final plot = plots[index];
                return PlotListTile(
                  plot: plot,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlotDetailPage(plot: plot),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}

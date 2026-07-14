import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/state_widgets.dart';
import '../cubit/farms_cubit.dart';
import '../cubit/farms_state.dart';
import '../widgets/farm_list_tile.dart';
import 'farm_detail_page.dart';

class FarmsListPage extends StatefulWidget {
  const FarmsListPage({super.key});

  @override
  State<FarmsListPage> createState() => _FarmsListPageState();
}

class _FarmsListPageState extends State<FarmsListPage> {
  @override
  void initState() {
    super.initState();
    context.read<FarmsCubit>().loadFarms();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Farms')),
      body: BlocBuilder<FarmsCubit, FarmsState>(
        builder: (context, state) {
          if (state is FarmsLoading || state is FarmsInitial) {
            return const LoadingView();
          }
          if (state is FarmsError) {
            return ErrorStateView(
              message: state.message,
              onRetry: () => context.read<FarmsCubit>().loadFarms(),
            );
          }
          if (state is FarmsEmpty) {
            return const EmptyStateView(message: 'No farms found');
          }
          final farms = (state as FarmsLoaded).farms;
          return RefreshIndicator(
            onRefresh: () => context.read<FarmsCubit>().loadFarms(),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 16),
              itemCount: farms.length,
              itemBuilder: (context, index) {
                final farm = farms[index];
                return FarmListTile(
                  farm: farm,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FarmDetailPage(farm: farm),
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

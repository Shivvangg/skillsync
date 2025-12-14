import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skillsync/feature/home/domain/usecases/get_home_summary_usecase.dart';
import 'package:skillsync/feature/home/domain/usecases/update_user_availability_usecase.dart';
import 'package:skillsync/feature/home/presentation/bloc/home_bloc.dart';
import 'package:skillsync/feature/home/presentation/bloc/home_event.dart';
import 'package:skillsync/feature/home/presentation/bloc/home_state.dart';
import 'package:skillsync/feature/home/presentation/widgets/action_card.dart';
import 'package:skillsync/feature/home/presentation/widgets/error_state.dart';
import 'package:skillsync/feature/home/presentation/widgets/header_section.dart';
import 'package:skillsync/feature/home/presentation/widgets/loading_skeleton.dart';
import 'package:skillsync/feature/home/presentation/widgets/projects_section.dart';

class HomeScreen extends StatelessWidget {
  final VoidCallback onCreateProject;
  final VoidCallback onFindProjects;
  final VoidCallback onViewAllProjects;
  final VoidCallback onViewAllTasks;
  final Function(String) onAvailabilityChanged;

  const HomeScreen({
    super.key,
    required this.onCreateProject,
    required this.onFindProjects,
    required this.onViewAllProjects,
    required this.onViewAllTasks,
    required this.onAvailabilityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc(
        getHomeSummary: context.read<GetHomeSummary>(),
        updateUserAvailability: context.read<UpdateUserAvailability>(),
      )..add(const HomeStarted()),
      child: _HomeScreenContent(
        onCreateProject: onCreateProject,
        onFindProjects: onFindProjects,
        onViewAllProjects: onViewAllProjects,
        onViewAllTasks: onViewAllTasks,
        onAvailabilityChanged: onAvailabilityChanged,
      ),
    );
  }
}

class _HomeScreenContent extends StatelessWidget {
  final VoidCallback onCreateProject;
  final VoidCallback onFindProjects;
  final VoidCallback onViewAllProjects;
  final VoidCallback onViewAllTasks;
  final Function(String) onAvailabilityChanged;

  const _HomeScreenContent({
    required this.onCreateProject,
    required this.onFindProjects,
    required this.onViewAllProjects,
    required this.onViewAllTasks,
    required this.onAvailabilityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          context.read<HomeBloc>().add(const HomeRefreshRequested());
        },
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {
            if (state is HomeError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            if (state is HomeLoading) {
              return const HomeLoadingSkeleton();
            }

            if (state is HomeError) {
              return ErrorState(
                message: state.message,
                onRetry: () => context.read<HomeBloc>().add(const HomeStarted()),
              );
            }

            if (state is HomeLoaded) {
              return _buildLoadedState(context, state);
            }

            return const Center(child: Text('Welcome to SkillSync'));
          },
        ),
      ),
    );
  }

  Widget _buildLoadedState(BuildContext context, HomeLoaded state) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Header Section
        HeaderSection(
          userName: state.summary.userName,
          availability: state.summary.userStatus,
          onAvailabilityChanged: (newValue) {
            context.read<HomeBloc>().add(HomeAvailabilityChanged(newValue));
            onAvailabilityChanged(newValue);
          },
        ),
        const SizedBox(height: 24),
        
        // Action Cards
        Row(
          children: [
            Expanded(
              child: ActionCard(
                icon: Icons.add,
                title: 'Create Project',
                onTap: onCreateProject,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ActionCard(
                icon: Icons.search,
                title: 'Find Projects',
                onTap: onFindProjects,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        
        // Pending Actions
        _buildPendingActions(context, state),
        const SizedBox(height: 24),
        
        // Projects Section
        ProjectsSection(
          projects: const [], // Using empty list since recentProjects doesn't exist
          onViewAll: onViewAllProjects,
        ),
        const SizedBox(height: 24),
        
        // Tasks Section (commented out until TasksSection is implemented)
        // TasksSection(
        //   tasks: state.summary.tasks, // Using 'tasks' instead of 'pendingTasks'
        //   onViewAll: onViewAllTasks,
        // ),
      ],
    );
  }

  Widget _buildPendingActions(BuildContext context, HomeLoaded state) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildActionItem(
            context: context,
            icon: Icons.group_add,
            count: state.summary.pendingJoinRequestsCount,
            label: 'Join Requests',
            onTap: () {
              // Handle join requests tap
            },
          ),
          _buildActionItem(
            context: context,
            icon: Icons.task_alt,
            count: state.summary.pendingTasksCount,
            label: 'Tasks',
            onTap: onViewAllTasks,
          ),
          _buildActionItem(
            context: context,
            icon: Icons.message,
            count: 0, // Placeholder for unread messages
            label: 'Messages',
            onTap: () {
              // Handle messages tap
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem({
    required BuildContext context,
    required IconData icon,
    required int count,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Column(
        children: [
          Stack(
            children: [
              Icon(icon, size: 28),
              if (count > 0)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      count > 9 ? '9+' : count.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        height: 1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

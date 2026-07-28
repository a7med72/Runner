import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/Planner/data/models/response_planner.dart'
    as models;
import 'package:runnerapp/Feature/Planner/presentation/cubit/planner_state.dart';
import 'package:runnerapp/core/Localization/extension_locale.dart';
import 'package:runnerapp/core/Thems/Theme/theme_extensions.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/Thems/Spacing/spacing_extension.dart';
import '../../../../core/Thems/Typography/styles.dart';
import '../../../../core/Widget/card_customer.dart';
import '../cubit/planner_cubit.dart';

class PlannerItemWidget extends StatefulWidget {
  const PlannerItemWidget({super.key});

  @override
  State<PlannerItemWidget> createState() => _PlannerItemWidgetState();
}

class _PlannerItemWidgetState extends State<PlannerItemWidget> {
  final ScrollController _scrollController = ScrollController();
  bool _isCalendarExpanded = true;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PlannerCubit>().refresh();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: BlocConsumer<PlannerCubit, PlannerState>(
      listener: (context, state) {
        state.map(
          initial: (_) {},
          loading: (_) {},
          getPlanner: (success) {
            // Success - planners loaded
            debugPrint(
              '✅ Planners loaded: ${success.response.data.list.length}',
            );
          },
          error: (error) {
            // Session conflicts (424 status) are handled globally by SessionConflictInterceptor
            // Show error snackbar for other errors
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(error.message),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          },
        );
      },
      builder: (context, state) {
        return state.map(
          initial: (_) => Center(child: Text(context.tr('no_planners'))),
          loading: (_) => const Center(child: CircularProgressIndicator()),
          getPlanner: (success) {
            final planners = success.response.data.list;

            // Filter planners by selected date if a date is selected
            final filteredPlanners = _selectedDay == null
                ? planners
                : planners.where((planner) {
                    final startDate = DateTime(
                      planner.startDate.year,
                      planner.startDate.month,
                      planner.startDate.day,
                    );
                    final endDate = DateTime(
                      planner.endDate.year,
                      planner.endDate.month,
                      planner.endDate.day,
                    );
                    final selected = DateTime(
                      _selectedDay!.year,
                      _selectedDay!.month,
                      _selectedDay!.day,
                    );

                    // Check if selected date is within planner's date range
                    return (selected.isAtSameMomentAs(startDate) ||
                            selected.isAfter(startDate)) &&
                        (selected.isAtSameMomentAs(endDate) ||
                            selected.isBefore(endDate));
                  }).toList();

            if (planners.isEmpty) {
              return Center(child: Text(context.tr('no_planners_found')));
            }

            final pendingPlanners = filteredPlanners
                .where((p) => !p.isCreateFormData)
                .toList();
            final completedPlanners = filteredPlanners
                .where((p) => p.isCreateFormData)
                .toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildCalendarSection(planners),
                TabBar(
                  tabs: [
                    Tab(text: context.tr('pending')),
                    Tab(text: context.tr('completed')),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _buildList(pendingPlanners),
                      _buildList(completedPlanners),
                    ],
                  ),
                ),
              ],
            );
          },
          error: (error) => Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                16.vh,
                Text(error.message),
                16.vh,
                ElevatedButton(
                  onPressed: () {
                    context.read<PlannerCubit>().refresh();
                  },
                  child: Text(context.tr('retry')),
                ),
              ],
            ),
          ),
        );
      },
    ),
    );
  }

  Widget _buildCalendarSection(List<models.PlannerItem> planners) {
    return CardCustomer(
      child: Column(
        children: [
          // Calendar header with toggle button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  context.tr('calendar'),
                  style: TextStyles.headingBoldMedium.copyWith(
                    color: context.extraColors.text,
                  ),
                ),
                Row(
                  children: [
                    if (_selectedDay != null)
                      TextButton.icon(
                        onPressed: () {
                          setState(() {
                            _selectedDay = null;
                          });
                        },
                        icon: const Icon(Icons.clear, size: 18),
                        label: Text(
                          context.tr('clear_filter'),
                          style: TextStyles.bodyRegularSmall,
                        ),
                      ),
                    IconButton(
                      icon: Icon(
                        _isCalendarExpanded
                            ? Icons.expand_less
                            : Icons.expand_more,
                      ),
                      onPressed: () {
                        setState(() {
                          _isCalendarExpanded = !_isCalendarExpanded;
                        });
                      },
                      tooltip: _isCalendarExpanded
                          ? context.tr('hide_calendar')
                          : context.tr('show_calendar'),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Calendar widget (collapsible)
          if (_isCalendarExpanded)
            TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                rowHeight: 40,
                daysOfWeekHeight: 20,
                selectedDayPredicate: (day) {
                  return isSameDay(_selectedDay, day);
                },
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                },
                calendarFormat: CalendarFormat.month,
                startingDayOfWeek: StartingDayOfWeek.saturday,
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: context.colors.primary.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: context.colors.primary,
                    shape: BoxShape.circle,
                  ),
                  markerDecoration: BoxDecoration(
                    color: context.colors.secondary,
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: HeaderStyle(
                  formatButtonVisible: false,
                  titleCentered: true,
                  titleTextStyle: TextStyles.headingBoldSmall.copyWith(
                    color: context.extraColors.text,
                  ),
                ),
                eventLoader: (day) {
                  // Show markers for days that have planners
                  final dayStart = DateTime(day.year, day.month, day.day);
                  final dayEnd = DateTime(day.year, day.month, day.day, 23, 59);

                  final plannersForDay = planners.where((planner) {
                    return (planner.startDate.isBefore(dayEnd) ||
                            planner.startDate.isAtSameMomentAs(dayEnd)) &&
                        (planner.endDate.isAfter(dayStart) ||
                            planner.endDate.isAtSameMomentAs(dayStart));
                  }).toList();

                  return plannersForDay;
                },
            ),
        ],
      ),
    );
  }

  Widget _buildList(List<models.PlannerItem> items) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          _selectedDay == null
              ? context.tr('no_planners_found')
              : context.tr('no_planners_for_selected_date'),
        ),
      );
    }
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) => _buildPlannerCard(items[index]),
    );
  }

  Widget _buildPlannerCard(models.PlannerItem planner) {
    final formattedDate =
        '${_formatDateMDY(planner.startDate)} | ${_formatTime(planner.startDate)}';
    return CardCustomer(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '#RC-${planner.id}',
                  style: TextStyles.bodyRegularSmall.copyWith(
                    color: context.colors.secondary,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            4.vh,
            Text(
              planner.user.fullName,
              style: TextStyles.headingBoldSmall.copyWith(
                color: context.extraColors.text,
              ),
            ),
            8.vh,
            Row(
              children: [
                Icon(Icons.calendar_today,
                    size: 14, color: context.colors.secondary),
                6.vw,
                Text(
                  formattedDate,
                  style: TextStyles.bodyRegularSmall.copyWith(
                    color: context.colors.secondary,
                  ),
                ),
              ],
            ),
            12.vh,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: context.extraColors.borderColor.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    context.tr('created'),
                    style: TextStyles.bodyRegularSmall.copyWith(
                      color: context.extraColors.text,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Row(
                    children: [
                      Text(
                        context.tr('view_details'),
                        style: TextStyles.bodyRegularSmall.copyWith(
                          color: context.colors.primary,
                        ),
                      ),
                      const Icon(Icons.chevron_right, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateMDY(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = date.hour < 12 ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }
}

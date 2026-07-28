import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:runnerapp/Feature/EditCheckList/presentation/cubit/editCheckList_cubit.dart';
import 'package:runnerapp/Feature/EditCheckList/presentation/cubit/editCheckList_state.dart';
import 'package:runnerapp/core/Widget/app_bar_details.dart';

import '../widgets/forms_check_list.dart';

class EditCheckList extends StatefulWidget {
  final int formId;
  final int recordId;
  final String tittle;

  const EditCheckList({
    super.key,
    required this.formId,
    required this.recordId,
    required this.tittle,
  });

  @override
  State<EditCheckList> createState() => _EditCheckListState();
}

class _EditCheckListState extends State<EditCheckList> {
  @override
  void initState() {
    super.initState();
    debugPrint('🟣 EditCheckList initState - Fetching data...');
    debugPrint('   FormId: ${widget.formId}');
    debugPrint('   RecordId: ${widget.recordId}');

    context.read<EditCheckListCubit>().fetchEditCheckList(
      formId: widget.formId,
      recordId: widget.recordId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarDetails(tittle: widget.tittle),
      body: BlocConsumer<EditCheckListCubit, EditCheckListState>(
        listener: (context, state) {
          state.maybeMap(
            saveSuccess: (s) {
              debugPrint('✅ Save Success Listener: ${s.message}');

              // Show success snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(s.message),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );

              // DO NOT re-fetch after save to preserve form data
              // The form data is already saved on the server, just keep editing
              debugPrint(
                '✅ Save complete - form data preserved for continued editing',
              );
            },
            saveError: (e) {
              debugPrint('❌ Save Error Listener: ${e.message}');

              // Show error snackbar
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(e.message),
                  backgroundColor: Colors.red,
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            orElse: () {},
          );
        },
        buildWhen: (previous, current) {
          // Don't rebuild for saveSuccess/saveError - let listener handle them
          // Keep showing the form during save states
          return !current.maybeMap(
            saveSuccess: (_) => true,
            saveError: (_) => true,
            orElse: () => false,
          );
        },
        builder: (context, state) {
          debugPrint('🟣 EditCheckList STATE: ${state.runtimeType}');

          return state.map(
            initial: (_) {
              debugPrint('⚪ State: INITIAL');
              return const SizedBox.shrink();
            },
            loading: (_) {
              debugPrint('🔄 State: LOADING');
              return const Center(child: CircularProgressIndicator());
            },
            getEditCheckList: (s) {
              debugPrint(
                '✅ State: GET_EDIT_CHECK_LIST - Building FormsChecklist',
              );
              debugPrint('   Response: ${s.response.formTitle}');
              debugPrint('   Visit Types: ${s.visitTypes.length}');
              return FormsCheclist(
                response: s.response,
                visitTypes: s.visitTypes,
              );
            },
            error: (e) {
              debugPrint('❌ State: ERROR - ${e.message}');
              return Center(child: Text(e.message));
            },
            saving: (_) {
              debugPrint('💾 State: SAVING');
              return const Center(child: CircularProgressIndicator());
            },
            saveSuccess: (s) {
              // This should not be called due to buildWhen
              debugPrint('⚠️ Builder called for saveSuccess (unexpected)');
              return const Center(child: CircularProgressIndicator());
            },
            saveError: (e) {
              // This should not be called due to buildWhen
              debugPrint('⚠️ Builder called for saveError (unexpected)');
              return const Center(child: CircularProgressIndicator());
            },
          );
        },
      ),
    );
  }
}

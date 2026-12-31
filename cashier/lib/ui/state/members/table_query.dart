import 'package:flutter/material.dart';
import 'package:cashier/http/async/async_state.dart';
import 'package:cashier/http/controller/gym_member_controller.dart';
import 'package:cashier/http/dto/paginated_members.dart';
import 'package:cashier/ui/state/members/table/amount.dart';
import 'package:cashier/ui/state/members/table/debounced_search.dart';
import 'package:cashier/ui/state/members/table/add_members.dart';
import 'package:cashier/http/request_observable.dart';
import 'package:cashier/ui/state/members/table/members_table.dart';

class TableQuery extends StatefulWidget {
  const TableQuery({super.key});

  @override
  State<TableQuery> createState() => _TableQueryState();
}

class _TableQueryState extends State<TableQuery> {
  String _queryTerm = '';
  final _controller = GymMemberController();
  late final _observable = RequestObservable(
    () => _controller.fetchMembersByQuery(query: _queryTerm),
  );

  void _onSearchDebounced(String term) {
    _queryTerm = term;
    _observable.execute();
  }

  @override
  void dispose() {
    _observable.dispose(); // se ele for um ChangeNotifier/ValueNotifier
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ValueListenableBuilder<AsyncState<PaginatedMembers>>(
                valueListenable: _observable,
                builder: (context, state, _) => switch (state) {
                  AsyncSuccess() => Amount(amount: state.data.count),
                  _ => const SizedBox(),
                },
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
								mainAxisAlignment: MainAxisAlignment.start,
                spacing: 10,
                children: [
                  DebouncedSearch(onDebouncedChanged: _onSearchDebounced),
                  AddMemberButton(),
                ],
              ),
            ],
          ),
          const Divider(height: 1, color: Colors.grey),
          ValueListenableBuilder<AsyncState<PaginatedMembers>>(
            valueListenable: _observable,
            builder: (context, state, _) => switch (state) {
              AsyncIdle() => const Text('Table in idle state'),
              AsyncLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
              AsyncSuccess() => MembersTable(members: state.data.members),
              AsyncError(error: final err) => Text(
                'Table failed to load: $err',
              ),
            },
          ),
        ],
      ),
    );
  }
}

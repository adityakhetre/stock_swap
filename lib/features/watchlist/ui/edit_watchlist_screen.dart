import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';

class EditWatchlistScreen extends StatelessWidget {
  const EditWatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Watchlist 1")),
      body: Column(
        children: [
          Expanded(
            child: BlocBuilder<WatchlistBloc, WatchlistState>(
              builder: (context, state) {
                return ReorderableListView.builder(
                  itemCount: state.stocks.length,
                  buildDefaultDragHandles: false,
                  
                  onReorder: (oldIndex, newIndex) {
                    context.read<WatchlistBloc>().add(
                      ReorderWatchlist(oldIndex, newIndex),
                    );
                  },
                  itemBuilder: (context, index) {
                    final stock = state.stocks[index];

                    return ReorderableDragStartListener(
                      key: ValueKey(stock.symbol + index.toString()),
                      index: index,
                      child: ListTile(
                        leading: const Icon(Icons.drag_handle),
                        title: Text(stock.symbol),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            context.read<WatchlistBloc>().add(DeleteStock(index));
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("Edit other watchlists"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                  ),
                  child: const Text("Save Watchlist"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_event.dart';
import '../bloc/watchlist_state.dart';
import 'edit_watchlist_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text("Watchlist", style: TextStyle(color: Colors.black)),
      ),

      body: Column(
        children: [
          /// TOP INDEX
          Container(
            padding: const EdgeInsets.all(12),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("SENSEX 18TH SEP"),
                Text("NIFTY BANK"),
              ],
            ),
          ),

          /// SEARCH
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search for instruments",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFF2F2F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          /// TAB
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Text("Watchlist 1", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(width: 20),
                Text("Watchlist 5"),
                SizedBox(width: 20),
                Text("Watchlist 6"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// SORT
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text("Sort by"),
              ),
            ),
          ),

          const SizedBox(height: 10),

          /// LIST
          Expanded(
            child: BlocBuilder<WatchlistBloc, WatchlistState>(
              builder: (context, state) {
                return ListView.builder(
                  itemCount: state.stocks.length,
                  itemBuilder: (context, index) {
                    final s = state.stocks[index];
                    final isPositive = s.change >= 0;

                    return ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const EditWatchlistScreen(),
                          ),
                        );
                      },
                      title: Text(s.symbol),
                      subtitle: Text(s.exchange),
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            s.price.toStringAsFixed(2),
                            style: TextStyle(
                              color: isPositive ? Colors.green : Colors.red,
                            ),
                          ),
                          Text(
                            "${s.change} (${s.percentChange}%)",
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: "Watchlist"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.flash_on), label: "GTT+"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Portfolio"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
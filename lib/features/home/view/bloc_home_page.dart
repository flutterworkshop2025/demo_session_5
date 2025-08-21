import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../view_model/bloc/counter_bloc.dart';

class BlocHomePage extends StatelessWidget {
  const BlocHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            BlocBuilder<CounterBloc, CounterState>(
              builder: (BuildContext context, state) {
                return Text(
                  state.count.toString(),
                  style: TextStyle(fontSize: 50),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              context.read<CounterBloc>().add(CounterDecrement());
            },
            tooltip: 'Decrement',
            child: const Icon(Icons.remove_rounded),
          ),
          SizedBox(width: 30),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton(
                onPressed: () {
                  context.read<CounterBloc>().add(CounterIncrement());
                },
                tooltip: 'Increment',
                child: const Icon(Icons.add_rounded),
              ),
              SizedBox(height: 30),
              FloatingActionButton(
                onPressed: () {
                  context.read<CounterBloc>().add(CounterReset());
                },
                tooltip: 'Reset',
                child: const Icon(Icons.delete_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

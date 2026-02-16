import 'package:flutter/material.dart';
import 'package:wall_paper_app/Feature/counter_cubit.dart';
import 'package:wall_paper_app/Feature/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wall_paper_app/Feature/home/presentation/screens/home_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  late final CounterCubit counter;
  @override
  void initState() {
    counter = CounterCubit();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(title: Text("Testing Cubit")),
        body: SizedBox(
          child: BlocConsumer<CounterCubit, CounterState>(
            listener: (context, state) {},
            builder: (context, state) {
              print("State is ${state.toString()}");
              if (state is IncremantState) {
                // Show Alert Dialoge ;
                // Show Snake Bar ;
              } else if (state is DecremantState) {}
              return Center(child: Text("${counter.value}"));
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) {
                  return HomeScreen();
                },
              ),
            );
          },
          child: Icon(Icons.place),
        ),
      ),
    );
  }

  @override
  void dispose() {
    print("close Widget");
    counter.close();
    if (counter.isClosed) {
      print("Cubit Close");
    }

    super.dispose();
  }
}

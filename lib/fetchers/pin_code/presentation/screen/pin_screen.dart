import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/fetchers/pin_code/presentation/bloc/pin_bloc.dart';
import 'package:login/fetchers/pin_code/presentation/bloc/pin_event.dart';
import 'package:login/fetchers/pin_code/presentation/bloc/pin_state.dart';

class PinScreen extends StatefulWidget {
  const PinScreen({super.key});

  @override
  State<PinScreen> createState() => _PinScreenState();
}

class _PinScreenState extends State<PinScreen> {
  final _formKey = GlobalKey<FormState>();
  final pinController = TextEditingController();
  final confirmPinController = TextEditingController();

  @override
  void dispose() {
    pinController.dispose();
    confirmPinController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<PinBloc>().add(
          SubmitPinEvent(
            pinController.text.trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Setup PIN"),
      ),
      body: BlocConsumer<PinBloc, PinState>(
        listener: (context, state) {
          if (state is PinSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("PIN Created Successfully"),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.popUntil(
              context,
              (route) => route.isFirst,
            );
          }
          if (state is PinFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is PinLoadingState;
          return Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: pinController,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: "PIN",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "PIN is required";
                          }
                          if (value.length < 4) {
                            return "PIN must be at least 4 digits";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: confirmPinController,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: "Confirm PIN",
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Confirm PIN is required";
                          }
                          if (value != pinController.text) {
                            return "PINs do not match";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _submit,
                          child: const Text("Finish"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (isLoading)
                Container(
                  color: Colors.black.withOpacity(0.2),
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:torch_light/torch_light.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class TorchSwitchDemo extends StatefulWidget {
  @override
  State<TorchSwitchDemo> createState() => _TorchSwitchDemoState();
}

class _TorchSwitchDemoState extends State<TorchSwitchDemo> {
  bool light = false;
  bool isSnackbarVisible = false;
  AnimationController? localAnimationController;

  Future<void> toggleTorch(bool value) async {
    setState(() {
      light = value;
    });

    if (light) {
      await TorchLight.enableTorch(); // ON
    } else {
      await TorchLight.disableTorch(); // OFF
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Switch Torch snackbar")),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(20),
          width: 280,
          height: 260,
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                light ? "Torch ON" : "Torch OFF",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),
              Switch(
                value: light,
                onChanged: (value) {
                  toggleTorch(value);
                },
              ),

              Text(
                isSnackbarVisible ? "Snackbar ON" : "Snackbar OFF",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Switch(
                value: isSnackbarVisible,
                onChanged: (bool value) {
                  this.setState(() {
                    this.setState(() {
                      isSnackbarVisible = value;
                    });
                    if (value == true) {
                      showTopSnackBar(
                        persistent: true,
                        snackBarPosition: SnackBarPosition.bottom,
                        Overlay.of(context),
                        onAnimationControllerInit: (controller) {
                          localAnimationController =
                              controller; // Store for manual control
                        },
                        CustomSnackBar.success(
                          message: 'Hello, you have displayed snackbar',
                        ),
                      );
                    } else {
                      localAnimationController?.reverse();
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

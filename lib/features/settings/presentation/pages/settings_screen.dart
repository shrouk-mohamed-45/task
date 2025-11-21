import 'package:app/core/utils/app_string.dart';
import 'package:app/features/home/presentation/pages/home_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:wifi_iot/wifi_iot.dart';
import '../cubit/settings_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController urlController = TextEditingController();

  List<String> wifiDevices = [];
  List<String> bluetoothDevices = [];
  String? selectedDevice;

  @override
  void initState() {
    super.initState();
    scanWiFiDevices();
    scanBluetoothDevices();
  }
  // Scan Wi-Fi networks
  void scanWiFiDevices() async {
    List<WifiNetwork> networks = await WiFiForIoTPlugin.loadWifiList();
    setState(() {
      wifiDevices = networks.map((e) => e.ssid ?? "Unknown Wi-Fi").toList();
    });
  }
  ////Scan Bluetooth devices
  void scanBluetoothDevices() async {
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));
    FlutterBluePlus.scanResults.listen((results) {
      setState(() {
        bluetoothDevices = results
            .map((r) => r.device.platformName ?? r.device.id.id)
            .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
          backgroundColor: Colors.grey.shade200,
          title: Text(
        "Settings",
        style: TextStyle(
          fontFamily: AppString.fontFamily,
          fontSize: 40,
          fontWeight: FontWeight.w600,
          color: Colors.teal.shade800,
        ),
      )),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18.0),
            child: TextFormField(
              controller: urlController,
              keyboardType: TextInputType.url,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade100,
                hintText: 'Enter web url',
                prefixIcon: Icon(Icons.link, color: Colors.grey.shade800),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: BorderSide(color: Colors.teal.shade800, width: 2),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              final url = urlController.text.trim();
              if (url.isNotEmpty) {
                context.read<SettingsCubit>().setUrl(url);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("URL updated!"),backgroundColor: Colors.green,),
                );
              }
            },
            child: const Text("Set URL"),
          ),
          const SizedBox(height: 40),
          // Dropdown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: DropdownButtonFormField<String>(
              value: selectedDevice,
              items: [
                ...wifiDevices.map((e) => DropdownMenuItem(
                  value: e,
                  child: Text("Wi-Fi: $e"),
                )),
                ...bluetoothDevices.map((e) => DropdownMenuItem(
                  value: e,
                  child: Text("Bluetooth: $e"),
                )),
              ],
              onChanged: (value) {
                setState(() {
                  selectedDevice = value;
                });
              },
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade100,
                hintText: 'Select Device',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: BorderSide(color: Colors.teal.shade800, width: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

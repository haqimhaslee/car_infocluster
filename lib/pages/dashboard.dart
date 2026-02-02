// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  late AnimationController _speedController;
  late AnimationController _rpmController;

  @override
  void initState() {
    super.initState();
    // Simulation animations for "alive" feel
    _speedController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _rpmController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _speedController.dispose();
    _rpmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Top Bar (Status Indicators)
              const TopStatusBar(),
              const SizedBox(height: 20),

              // Main Dashboard Area
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left Gauge (Speed)
                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                height: 250,
                                width: 250,
                                child: RotatedBox(
                                  quarterTurns: 2,
                                  child: CircularProgressIndicator(
                                    year2023: false,
                                    value: 0.2,
                                    strokeWidth: 20,

                                    strokeCap: StrokeCap.round,
                                  ),
                                ),
                              ),
                              Column(
                                // mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("120", style: TextStyle(fontSize: 60)),
                                  Text("km/h", style: TextStyle(fontSize: 10)),
                                ],
                              ),
                            ],
                          ),
                          SizedBox(height: 15),

                          SizedBox(
                            width: 200,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.arrow_left, size: 20),
                                        Icon(
                                          Icons.local_gas_station_rounded,
                                          size: 20,
                                        ),
                                      ],
                                    ),
                                    Text('450km'),
                                  ],
                                ),
                                SizedBox(height: 5),

                                LinearProgressIndicator(
                                  minHeight: 10,
                                  borderRadius: BorderRadius.circular(10),
                                  value: 0.5,
                                  //color: Colors.cyan,
                                  year2023: false,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Center Infotainment / Status
                    Expanded(flex: 3, child: const CenterInfoPanel()),

                    Expanded(
                      flex: 3,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                height: 250,
                                width: 250,
                                child: RotatedBox(
                                  quarterTurns: 2,
                                  child: CircularProgressIndicator(
                                    year2023: false,
                                    value: 0.2,
                                    strokeWidth: 20,

                                    strokeCap: StrokeCap.round,
                                  ),
                                ),
                              ),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [Text("  isRpm"), Text("label")],
                              ),
                            ],
                          ),
                          SizedBox(height: 15),

                          SizedBox(
                            width: 200,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.thermostat, size: 20),
                                        Icon(
                                          Icons.ac_unit_rounded,
                                          color: const Color.fromARGB(
                                            255,
                                            01,
                                            126,
                                            252,
                                          ),
                                          size: 20,
                                        ),
                                      ],
                                    ),

                                    Text('22°C'),
                                  ],
                                ),
                                SizedBox(height: 5),

                                LinearProgressIndicator(
                                  minHeight: 10,
                                  borderRadius: BorderRadius.circular(10),
                                  value: 0.2,
                                  //color: Colors.cyan,
                                  year2023: false,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TopStatusBar extends StatelessWidget {
  const TopStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Temperature

        // Indicators
        Row(
          children: [
            _StatusIcon(icon: Icons.turn_left, isActive: false),
            const SizedBox(width: 12),
            _StatusIcon(
              icon: Icons.light_mode,
              isActive: true,
              activeColor: Colors.yellow,
            ),
            const SizedBox(width: 12),
            _StatusIcon(
              icon: Icons.high_quality,
              isActive: true,
              activeColor: Colors.blue,
            ),
            const SizedBox(width: 12),
            _StatusIcon(
              icon: Icons.battery_charging_full,
              isActive: true,
              activeColor: Colors.green,
            ),
            const SizedBox(width: 12),
            _StatusIcon(icon: Icons.turn_right, isActive: false),
          ],
        ),

        // Clock
      ],
    );
  }
}

class _StatusIcon extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final Color? activeColor;

  const _StatusIcon({
    required this.icon,
    required this.isActive,
    this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = isActive
        ? (activeColor ?? colorScheme.primary)
        : colorScheme.onSurface.withOpacity(0.1);

    return Icon(icon, color: color, size: 24);
  }
}

class CenterInfoPanel extends StatelessWidget {
  const CenterInfoPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Text("IN", style: TextStyle(fontSize: 10)),
                  Text("22°C"),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Icon(Icons.thermostat),
              ),
              Column(
                children: [
                  Text("OUT", style: TextStyle(fontSize: 10)),
                  Text("22°C"),
                ],
              ),
            ],
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("ODO"), Text("  1505515km")],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("TRIP A"), Text("  150.2km")],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text("TRIP B"), Text("  5.6km")],
          ),
          Divider(),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Text("INFORMATION")],
            ),
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [Icon(Icons.local_parking, color: Colors.amber)],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

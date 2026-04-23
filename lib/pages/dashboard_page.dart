/*
import 'package:flutter/material.dart';

/// The DashboardPage displays key information such as sugar level and sugar record,
/// and includes a placeholder for a sugar level chart.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Note: No AppBar here as the MainPage contains one.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // A row of info cards (e.g., "Sugar Level" and "Sugar Record")
            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    title: "Sugar Level",
                    value: "120 mg/dL",
                    icon: Icons.monitor_heart,
                    color: Colors.pink,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildInfoCard(
                    title: "Sugar Record",
                    value: "7 days",
                    icon: Icons.note_alt_outlined,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Placeholder for a sugar level chart
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Text(
                    "Sugar Level Chart Placeholder",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget to build an info card displaying a title, value, and icon.
  Widget _buildInfoCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Icon with a circular background
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            // Column for title and value texts
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
*/



import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'local_storage_helper.dart';

/// DashboardPage displays key sugar-related metrics:
/// - Info cards with summary statistics (latest sugar level and total records).
/// - A chart (Line or Bar) visualizing sugar levels, selectable via a dropdown.
/// - A data table listing all sugar records (date and sugar level).
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // List to store sugar records loaded from local storage.
  List<Map<String, dynamic>> _sugarRecords = [];
  // Indicates whether the records are still being loaded.
  bool _isLoading = true;
  // Selected graph type: either 'Line' or 'Bar'.
  String _selectedGraph = 'Line';

  @override
  void initState() {
    super.initState();
    _loadSugarRecords();
  }

  /// Loads sugar records from local storage using LocalStorageHelper.
  Future<void> _loadSugarRecords() async {
    List<Map<String, dynamic>> records = await LocalStorageHelper.getSugarEntries();
    setState(() {
      _sugarRecords = records;
      _isLoading = false;
    });
  }

  /// Builds a chart widget (LineChart or BarChart) based on the selected graph type.
  Widget _buildChart() {
    if (_sugarRecords.isEmpty) {
      return const Center(child: Text('No sugar records available.'));
    }
    // Convert records to chart data points:
    // x = index, y = sugar level (converted to double)
    List<FlSpot> spots = [];
    for (int i = 0; i < _sugarRecords.length; i++) {
      double sugar = double.tryParse(_sugarRecords[i]['level'].toString()) ?? 0;
      spots.add(FlSpot(i.toDouble(), sugar));
    }
    if (_selectedGraph == 'Line') {
      // Build a LineChart using the fl_chart package.
      return LineChart(LineChartData(
        minY: 0,
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 3,
            
            dotData: FlDotData(show: true),
          ),
        ],
        gridData: FlGridData(show: true),
        borderData: FlBorderData(show: true),
      ));
    } else if (_selectedGraph == 'Bar') {
      // Build a BarChart using the fl_chart package.
      List<BarChartGroupData> barGroups = [];
      for (int i = 0; i < _sugarRecords.length; i++) {
        double sugar = double.tryParse(_sugarRecords[i]['level'].toString()) ?? 0;
        barGroups.add(BarChartGroupData(x: i, barRods: [
          BarChartRodData(toY: sugar, color: Colors.blue, width: 15),
        ]));
      }
      return BarChart(BarChartData(
        barGroups: barGroups,
        borderData: FlBorderData(show: false),
        gridData: FlGridData(show: true),
      ));
    } else {
      return const Text('Invalid graph type selected.');
    }
  }

  /// Builds a DataTable that displays sugar records with Date and Sugar Level.
  Widget _buildDataTable() {
    if (_sugarRecords.isEmpty) {
      return const Center(child: Text('No sugar records available.'));
    }
    // Wrap DataTable in SingleChildScrollView to allow horizontal scrolling.
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: const [
          DataColumn(label: Text('Date')),
          DataColumn(label: Text('Sugar Level (mg/dL)')),
        ],
        rows: _sugarRecords.map((record) {
          return DataRow(cells: [
            DataCell(Text(record['date'] ?? 'Unknown')),
            DataCell(Text(record['level'].toString())),
          ]);
        }).toList(),
      ),
    );
  }

  /// Helper widget to build an info card with a title, value, and an icon.
  Widget _buildInfoCard({required String title, required String value, required IconData icon, required Color color}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Circular background for the icon.
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            // Display title and value.
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // No AppBar here; MainPage provides the global AppBar.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Row of info cards displaying summary statistics.
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          title: "Sugar Level",
                          value: _sugarRecords.isNotEmpty ? '${_sugarRecords.last['level']} mg/dL' : "N/A",
                          icon: Icons.monitor_heart,
                          color: Colors.pink,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildInfoCard(
                          title: "Sugar Record",
                          value: '${_sugarRecords.length} records',
                          icon: Icons.note_alt_outlined,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // Dropdown menu to select graph type.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Select Graph Type:"),
                      DropdownButton<String>(
                        value: _selectedGraph,
                        items: ['Line', 'Bar']
                            .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                            .toList(),
                        onChanged: (newType) {
                          setState(() {
                            _selectedGraph = newType!;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Container for the chart with fixed height.
                  Container(
                    height: 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: _buildChart(),
                  ),
                  const SizedBox(height: 16),
                  // Expanded widget to display the data table, which scrolls if needed.
                  Expanded(
                    child: _buildDataTable(),
                  ),
                ],
              ),
      ),
    );
  }
}

/*
Bing. (2022). fl_chart flutter - Bing. [online] Available at: https://www.bing.com/search?qs=CT&pq=fl_chart&sk=CSYN1CT1&sc=14-8&pglt=297&q=fl_chart+flutter&cvid=b03faff660bc420898305d5a3279eeb5&gs_lcrp=EgRlZGdlKgYIAhAAGEAyBggAEEUYOTIGCAEQABhAMgYIAhAAGEAyBggDEAAYQDIGCAQQABhAMgYIBRAAGEAyBggGEAAYQDIGCAcQABhAMgYICBAAGEDSAQg2NzI4ajBqMagCALACAA&FORM=ANNTA1&PC=LCTS [Accessed 4 Apr. 2025].

‌*/
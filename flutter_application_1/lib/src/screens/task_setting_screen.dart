import 'package:flutter/material.dart';
import 'package:flutter_application_1/src/providers/task_provider.dart';
import 'package:flutter_application_1/src/providers/theme_provider.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildSectionHeader('Appearance'),
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SwitchListTile(
                  title: Text('Dark Mode'),
                  subtitle: Text('Switch between light and dark theme'),
                  value: themeProvider.themeMode == ThemeMode.dark,
                  onChanged: (value) => themeProvider.toggleTheme(),
                  secondary: Icon(
                    themeProvider.themeMode == ThemeMode.dark
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 24),
          _buildSectionHeader('Data'),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.backup, color: Colors.blue),
                  title: Text('Export Tasks'),
                  subtitle: Text('Export your tasks to a file'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => _showExportDialog(context),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.delete_forever, color: Colors.red),
                  title: Text('Clear All Tasks'),
                  subtitle: Text('Delete all tasks permanently'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => _showClearAllDialog(context),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          _buildSectionHeader('About'),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.info, color: Colors.green),
                  title: Text('App Version'),
                  subtitle: Text('1.0.0'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.help, color: Colors.orange),
                  title: Text('Help & Support'),
                  subtitle: Text('Get help using the app'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => _showHelpDialog(context),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.star, color: Colors.amber),
                  title: Text('Rate This App'),
                  subtitle: Text('Leave a review on the app store'),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () => _showRatingDialog(context),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Consumer<TaskProvider>(
            builder: (context, taskProvider, child) {
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Task Statistics',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(
                            'Total Tasks',
                            '${taskProvider.tasks.length + taskProvider.completedTasks.length}',
                            Icons.task,
                            Colors.blue,
                          ),
                          _buildStatItem(
                            'Pending',
                            '${taskProvider.tasks.length}',
                            Icons.pending,
                            Colors.orange,
                          ),
                          _buildStatItem(
                            'Completed',
                            '${taskProvider.completedTasks.length}',
                            Icons.check_circle,
                            Colors.green,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  void _showExportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Export Tasks'),
          content: Text('This feature will be available in future updates.'),
          actions: [
            TextButton(
              child: Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _showClearAllDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Clear All Tasks'),
          content: Text(
            'Are you sure you want to delete all tasks? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('Delete All', style: TextStyle(color: Colors.red)),
              onPressed: () {
                Provider.of<TaskProvider>(
                  context,
                  listen: false,
                ).clearAllTasks();
                Navigator.of(context).pop();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('All tasks deleted')));
              },
            ),
          ],
        );
      },
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Help & Support'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How to use the app:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• Tap the + button to add a new task'),
              Text('• Tap on a task to view details'),
              Text('• Swipe or tap the circle to mark complete'),
              Text('• Use the priority levels to organize tasks'),
              Text('• Switch between light and dark themes'),
              SizedBox(height: 16),
              Text('Need more help? Contact us at support@todoapp.com'),
            ],
          ),
          actions: [
            TextButton(
              child: Text('OK'),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  void _showRatingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Rate This App'),
          content: Text(
            'We hope you\'re enjoying the ToDo App! Please consider leaving a rating on the app store.',
          ),
          actions: [
            TextButton(
              child: Text('Maybe Later'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('Rate Now'),
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Thank you for your feedback!')),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

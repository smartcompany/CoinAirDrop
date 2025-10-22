import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_preferences_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Consumer<UserPreferencesProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading || provider.preferences == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final prefs = provider.preferences!;

          return ListView(
            children: [
              const SizedBox(height: 16),

              // Exchanges Section
              _buildSectionHeader(context, 'Exchanges'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  'Select which exchanges you want to receive alerts from',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              _buildExchangeOption(
                context,
                'Binance',
                'binance',
                prefs.exchanges.contains('binance'),
                provider,
              ),
              _buildExchangeOption(
                context,
                'Bybit',
                'bybit',
                prefs.exchanges.contains('bybit'),
                provider,
              ),
              _buildExchangeOption(
                context,
                'Upbit',
                'upbit',
                prefs.exchanges.contains('upbit'),
                provider,
              ),
              _buildExchangeOption(
                context,
                'Bithumb',
                'bithumb',
                prefs.exchanges.contains('bithumb'),
                provider,
              ),

              const Divider(height: 32),

              // Risk Level Section
              _buildSectionHeader(context, 'Risk Level'),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  'Only show airdrops with risk score below this level',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Max Risk Level'),
                        Text(
                          '${prefs.maxRiskLevel}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: prefs.maxRiskLevel.toDouble(),
                      min: 0,
                      max: 100,
                      divisions: 10,
                      label: prefs.maxRiskLevel.toString(),
                      onChanged: (value) {
                        provider.setMaxRiskLevel(value.toInt());
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '0 (Low)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          '100 (High)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Divider(height: 32),

              // Notifications Section
              _buildSectionHeader(context, 'Notifications'),
              SwitchListTile(
                title: const Text('Push Notifications'),
                subtitle: const Text('Receive alerts for new airdrops'),
                value: prefs.pushEnabled,
                onChanged: (value) {
                  provider.togglePushNotifications(value);
                },
              ),

              const Divider(height: 32),

              // Info Section
              _buildSectionHeader(context, 'About'),
              ListTile(
                leading: const Icon(Icons.info),
                title: const Text('Version'),
                subtitle: const Text('1.0.0'),
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('User ID'),
                subtitle: Text(provider.userId ?? 'Unknown'),
              ),
              if (prefs.fcmToken != null)
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: const Text('FCM Token'),
                  subtitle: Text(
                    '${prefs.fcmToken!.substring(0, 20)}...',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),

              const SizedBox(height: 32),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  Widget _buildExchangeOption(
    BuildContext context,
    String name,
    String value,
    bool isSelected,
    UserPreferencesProvider provider,
  ) {
    return CheckboxListTile(
      title: Text(name),
      value: isSelected,
      onChanged: (selected) {
        provider.toggleExchange(value);
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/airdrop_provider.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AirdropProvider>(
      builder: (context, provider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'Filters',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  if (provider.selectedExchange != null ||
                      provider.verifiedOnly != null ||
                      provider.maxRiskLevel != null)
                    TextButton(
                      onPressed: () => provider.clearFilters(),
                      child: const Text('Clear All'),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // Exchange Filter
                    _FilterChip(
                      label: provider.selectedExchange?.toUpperCase() ??
                          'All Exchanges',
                      isSelected: provider.selectedExchange != null,
                      onTap: () => _showExchangeFilter(context, provider),
                    ),
                    const SizedBox(width: 8),

                    // Verified Filter
                    _FilterChip(
                      label: provider.verifiedOnly == true
                          ? 'Verified Only'
                          : 'All Status',
                      isSelected: provider.verifiedOnly == true,
                      onTap: () {
                        provider.setVerifiedFilter(
                          provider.verifiedOnly == true ? null : true,
                        );
                      },
                    ),
                    const SizedBox(width: 8),

                    // Risk Filter
                    _FilterChip(
                      label: provider.maxRiskLevel != null
                          ? 'Risk ≤ ${provider.maxRiskLevel}'
                          : 'All Risk Levels',
                      isSelected: provider.maxRiskLevel != null,
                      onTap: () => _showRiskFilter(context, provider),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showExchangeFilter(BuildContext context, AirdropProvider provider) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Select Exchange',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            _buildExchangeOption(context, provider, null, 'All Exchanges'),
            // Dynamically generate exchange options from provider
            ...provider.exchanges.map((exchange) => _buildExchangeOption(
                context, provider, exchange, _formatExchangeName(exchange))),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  String _formatExchangeName(String exchange) {
    // Format exchange names for display
    switch (exchange.toLowerCase()) {
      case 'binance':
        return 'Binance';
      case 'bybit':
        return 'Bybit';
      case 'upbit':
        return 'Upbit';
      case 'bithumb':
        return 'Bithumb';
      case 'okx':
        return 'OKX';
      case 'coinbase':
        return 'Coinbase';
      case 'kraken':
        return 'Kraken';
      case 'huobi':
        return 'Huobi';
      case 'kucoin':
        return 'KuCoin';
      default:
        return exchange.toUpperCase();
    }
  }

  Widget _buildExchangeOption(
    BuildContext context,
    AirdropProvider provider,
    String? value,
    String label,
  ) {
    final isSelected = provider.selectedExchange == value;
    return ListTile(
      title: Text(label),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: () {
        provider.setExchangeFilter(value);
        Navigator.pop(context);
      },
    );
  }

  void _showRiskFilter(BuildContext context, AirdropProvider provider) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return ListView(
          shrinkWrap: true,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Select Max Risk Level',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            _buildRiskOption(context, provider, null, 'All Risk Levels'),
            _buildRiskOption(context, provider, 30, 'Low Risk (≤30)'),
            _buildRiskOption(context, provider, 60, 'Medium Risk (≤60)'),
            _buildRiskOption(context, provider, 100, 'All Risks (≤100)'),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget _buildRiskOption(
    BuildContext context,
    AirdropProvider provider,
    int? value,
    String label,
  ) {
    final isSelected = provider.maxRiskLevel == value;
    return ListTile(
      title: Text(label),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: () {
        provider.setMaxRiskFilter(value);
        Navigator.pop(context);
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primaryContainer
              : Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Theme.of(context).colorScheme.onPrimaryContainer
                    : Theme.of(context).colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.arrow_drop_down,
                size: 20,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

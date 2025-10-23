import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';
import '../models/airdrop.dart';

class AirdropCard extends StatelessWidget {
  final Airdrop airdrop;
  final VoidCallback onTap;

  const AirdropCard({super.key, required this.airdrop, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Exchange and Risk
              Row(
                children: [
                  // Exchange Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getExchangeColor(airdrop.exchange),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      airdrop.exchange.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Risk Badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getRiskColor(airdrop.riskScore).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: _getRiskColor(airdrop.riskScore),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          airdrop.riskEmoji,
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          airdrop.riskLevel,
                          style: TextStyle(
                            color: _getRiskColor(airdrop.riskScore),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Verified Badge
                  if (airdrop.verified)
                    const Icon(Icons.verified, color: Colors.green, size: 20),
                ],
              ),

              const SizedBox(height: 12),

              // Token (if available)
              if (airdrop.token != null)
                Text(
                  airdrop.token!,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              if (airdrop.token != null) const SizedBox(height: 4),

              // Title
              Text(
                airdrop.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 8),

              // Summary
              if (airdrop.summary != null)
                Text(
                  airdrop.summary!,
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

              const SizedBox(height: 12),

              // View on Exchange Button
              if (airdrop.targetUrl != null)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _openUrl(airdrop.targetUrl!),
                    icon: const Icon(Icons.open_in_new, size: 16),
                    label: const Text('View on Exchange'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _getExchangeColor(airdrop.exchange),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),

              if (airdrop.targetUrl != null) const SizedBox(height: 8),

              // Footer: Date and KYC
              Row(
                children: [
                  Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    timeago.format(airdrop.postDate),
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                  if (airdrop.snapshotTime != null) ...[
                    const SizedBox(width: 16),
                    Icon(Icons.camera_alt, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('MMM dd').format(airdrop.snapshotTime!),
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                  const Spacer(),
                  if (airdrop.kycRequired)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'KYC',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getExchangeColor(String exchange) {
    switch (exchange.toLowerCase()) {
      case 'binance':
        return Colors.yellow[700]!;
      case 'bybit':
        return Colors.orange[700]!;
      case 'upbit':
        return Colors.blue[700]!;
      case 'bithumb':
        return Colors.red[700]!;
      default:
        return Colors.grey[700]!;
    }
  }

  Color _getRiskColor(int riskScore) {
    if (riskScore <= 30) return Colors.green;
    if (riskScore <= 60) return Colors.orange;
    return Colors.red;
  }

  Future<void> _openUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

import 'package:flutter/material.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';
import '../../../data/motivational_quotes.dart';
import '../../../l10n/app_localizations.dart';

class SoldierWordCard extends StatelessWidget {
  const SoldierWordCard({super.key});

  @override
  Widget build(BuildContext context) {
    // Get daily quote from comprehensive quote collection in the current language
    final locale = Localizations.localeOf(context);
    final quote = MotivationalQuotes.getDailyQuote(locale.languageCode);

    return Container(
      padding: EdgeInsets.all(24.s(context)),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20.r(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).soldierWord.toUpperCase(),
            style: TextStyle(
              fontSize: 11.f(context),
              color: Colors.white70,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 16.s(context)),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.s(context),
                  vertical: 4.s(context),
                ),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6.r(context)),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.wb_sunny_outlined,
                      size: 14.ic(context),
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    SizedBox(width: 4.s(context)),
                    Text(
                      AppLocalizations.of(context).dailyBriefing.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10.f(context),
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12.s(context)),
          Text(
            AppLocalizations.of(context).maintainStandard,
            style: TextStyle(
              fontSize: 18.f(context),
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12.s(context)),
          Text(
            quote,
            style: TextStyle(
              fontSize: 13.f(context),
              color: Colors.white70,
              height: 1.5,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}

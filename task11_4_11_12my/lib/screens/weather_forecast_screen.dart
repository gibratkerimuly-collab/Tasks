import 'package:flutter/material.dart';

import '../api/weather_api.dart';
import '../models/weather_forecast_daily.dart';
import '../utilities/constants.dart';
import 'city_screen.dart';

class WeatherForecastScreen extends StatefulWidget {
  const WeatherForecastScreen({super.key, this.locationWeather});

  final WeatherForecast? locationWeather;

  @override
  State<WeatherForecastScreen> createState() => _WeatherForecastScreenState();
}

class _WeatherForecastScreenState extends State<WeatherForecastScreen> {
  late Future<WeatherForecast> _forecast;

  @override
  void initState() {
    super.initState();
    _forecast = widget.locationWeather == null
        ? WeatherApi().fetchWeatherForecast()
        : Future<WeatherForecast>.value(widget.locationWeather!);
  }

  void _loadLocationForecast() {
    setState(() => _forecast = WeatherApi().fetchWeatherForecast());
  }

  Future<void> _searchCity() async {
    final cityName = await Navigator.push<String>(
      context,
      MaterialPageRoute<String>(builder: (_) => const CityScreen()),
    );
    if (!mounted || cityName == null || cityName.isEmpty) return;
    setState(() {
      _forecast = WeatherApi().fetchWeatherForecast(
        city: cityName,
        isCity: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Прогноз погоды'),
        actions: [
          IconButton(
            tooltip: 'Моё местоположение',
            onPressed: _loadLocationForecast,
            icon: const Icon(Icons.my_location),
          ),
          IconButton(
            tooltip: 'Выбрать город',
            onPressed: _searchCity,
            icon: const Icon(Icons.location_city),
          ),
        ],
      ),
      body: FutureBuilder<WeatherForecast>(
        future: _forecast,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            final message = snapshot.error.toString().replaceFirst(
                  'Exception: ',
                  '',
                );
            return _ErrorView(message: message, onRetry: _loadLocationForecast);
          }
          final forecast = snapshot.data;
          if (forecast == null || forecast.list == null) {
            return _ErrorView(
              message: 'Ауа райы деректері табылмады.',
              onRetry: _loadLocationForecast,
            );
          }
          return _ForecastView(forecast: forecast);
        },
      ),
    );
  }
}

class _ForecastView extends StatelessWidget {
  const _ForecastView({required this.forecast});

  final WeatherForecast forecast;

  @override
  Widget build(BuildContext context) {
    final city = forecast.city;
    final days = (forecast.list as List).cast<WeatherList>();
    final timezone = (city.timezone as num?)?.toInt() ?? 0;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          '${city.name ?? ''}, ${city.country ?? ''}',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        ...days.map((day) => _DayCard(day: day, timezone: timezone)),
      ],
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.timezone});

  final WeatherList day;
  final int timezone;

  @override
  Widget build(BuildContext context) {
    final localDate = DateTime.fromMillisecondsSinceEpoch(
      (((day.dt as num).toInt() + timezone) * 1000),
      isUtc: true,
    );
    final weatherItems = (day.weather as List).cast<Weather>();
    final weather = weatherItems.isEmpty ? null : weatherItems.first;
    final temp = day.temp;
    final icon = weather?.icon?.toString();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Color.fromARGB(255, 206, 221, 231),
      surfaceTintColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${localDate.day.toString().padLeft(2, '0')}.${localDate.month.toString().padLeft(2, '0')}.${localDate.year}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Row(
              children: [
                if (icon != null)
                  Image.network(
                    '${Constants.weatherImagesUrl}$icon.png',
                    width: 56,
                    height: 56,
                    errorBuilder: (_, __, ___) => const Icon(Icons.cloud),
                  )
                else
                  const Icon(Icons.cloud, size: 48),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    weather?.description ?? 'Ауа райы',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
                Text(
                  '${(temp.day as num).round()}°C',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
            const Divider(),
            Wrap(
              spacing: 18,
              runSpacing: 8,
              children: [
                _Metric(label: 'Мин.', value: '${(temp.min as num).round()}°'),
                _Metric(label: 'Макс.', value: '${(temp.max as num).round()}°'),
                _Metric(label: 'Ылғалдылық', value: '${day.humidity}%'),
                _Metric(
                  label: 'Жел',
                  value: '${(day.speed as num).toStringAsFixed(1)} м/с',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Text('$label: $value');
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Қайталап көру'),
            ),
          ],
        ),
      ),
    );
  }
}

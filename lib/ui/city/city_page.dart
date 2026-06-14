import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/api_service.dart';
import '../../data/models/city_params_model.dart';
import '../../data/weather_api_service.dart';
import 'bloc/city_bloc.dart';
import 'bloc/city_event.dart';
import 'bloc/city_state.dart';

class CityPage extends StatefulWidget {
  const CityPage({super.key});

  @override
  State<CityPage> createState() => _CityPageState();
}

class _CityPageState extends State<CityPage> {
  late CityBloc _cityBloc;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    _cityBloc = CityBloc(
      apiService: ApiService(),
      weatherApiService: WeatherApiService(),
    );
    _cityBloc.add(
      SearchCityEvent(
        params: CityParamsModel(searchText: 'Bishkek', format: 'json'),
      ),
    );
    super.initState();
  }

  @override
  void dispose() {
    _cityBloc.close();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Поиск города'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Введите название города...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
              ),
              onChanged: (value) {
                if (value.trim().isNotEmpty) {
                  _cityBloc.add(
                    SearchCityEvent(
                      params: CityParamsModel(
                        searchText: value.trim(),
                        format: 'json',
                      ),
                    ),
                  );
                }
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<CityBloc, CityState>(
              bloc: _cityBloc,
              builder: (BuildContext context, CityState state) {
                if (state is LoadingCityState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is LoadedCitiesState) {
                  if (state.citiesList.isEmpty) {
                    return const Center(child: Text('Ничего не найдено'));
                  }
                  return ListView.builder(
                    itemCount: state.citiesList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final city = state.citiesList[index];
                      return Column(
                        children: [
                          ListTile(
                            title: Text(
                              city.name,
                              style: const TextStyle(fontSize: 18),
                            ),
                            subtitle: Text(city.displayName),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              _cityBloc.add(
                                GetWeatherEvent(
                                  lat: double.parse(city.lat),
                                  lon: double.parse(city.lon),
                                  cityName: city.name,
                                ),
                              );
                            },
                          ),
                          const Divider(height: 1),
                        ],
                      );
                    },
                  );
                }

                if (state is LoadedWeatherState) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.cityName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          '${state.weather.temperature.toStringAsFixed(1)}°C',
                          style: const TextStyle(fontSize: 72),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ветер: ${state.weather.windspeed} км/ч',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 32),
                        ElevatedButton.icon(
                          onPressed: () {
                            _searchController.clear();
                            _cityBloc.add(
                              SearchCityEvent(
                                params: CityParamsModel(
                                  searchText: 'Bishkek',
                                  format: 'json',
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.arrow_back),
                          label: const Text('Назад'),
                        ),
                      ],
                    ),
                  );
                }

                if (state is ErrorCityState) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            size: 48, color: Colors.red),
                        const SizedBox(height: 8),
                        Text(
                          'Ошибка: ${state.message}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ),
                  );
                }

                return const Center(child: Text('Введите название города'));
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const AlkoKompasApp());

enum AppLanguage { pl, en, de, ru, es, zh }

enum AppMode { alko, gastro }

class AppStrings {
  final String settings;
  final String darkMode;
  final String compassColor;
  final String language;
  final String refreshTooltip;
  final String searchingGps;
  final String searchingPlaces;
  final String gpsDisabled;
  final String gpsDenied;
  final String serverError;
  final String fetchError;
  final String tryAgain;
  final String modeAlko;
  final String modeGastro;
  final String onlyAlcohol;
  final String onlyOpen;
  final String filterKebab;
  final String filterPizza;
  final String filterBurger;
  final String noPlaces;
  final String unnamedPlace;
  final String placeLabel;
  final String ofLabel;
  final String typeAlcohol;
  final String typeConvenience;
  final String typeKebab;
  final String typePizza;
  final String typeBurger;
  final String typeFastFood;
  final String statusOpen;
  final String statusClosed;
  final String statusUnknown;
  final String prevBtn;
  final String nextBtn;
  final String headingLabel;
  final String targetLabel;
  final String authorLabel;
  final List<String> cardinalLabels;

  const AppStrings({
    required this.settings,
    required this.darkMode,
    required this.compassColor,
    required this.language,
    required this.refreshTooltip,
    required this.searchingGps,
    required this.searchingPlaces,
    required this.gpsDisabled,
    required this.gpsDenied,
    required this.serverError,
    required this.fetchError,
    required this.tryAgain,
    required this.modeAlko,
    required this.modeGastro,
    required this.onlyAlcohol,
    required this.onlyOpen,
    required this.filterKebab,
    required this.filterPizza,
    required this.filterBurger,
    required this.noPlaces,
    required this.unnamedPlace,
    required this.placeLabel,
    required this.ofLabel,
    required this.typeAlcohol,
    required this.typeConvenience,
    required this.typeKebab,
    required this.typePizza,
    required this.typeBurger,
    required this.typeFastFood,
    required this.statusOpen,
    required this.statusClosed,
    required this.statusUnknown,
    required this.prevBtn,
    required this.nextBtn,
    required this.headingLabel,
    required this.targetLabel,
    required this.authorLabel,
    required this.cardinalLabels,
  });

  static AppStrings of(AppLanguage lang) {
    switch (lang) {
      case AppLanguage.pl:
        return const AppStrings(
          settings: 'Ustawienia',
          darkMode: 'Tryb ciemny',
          compassColor: 'Kolor kompasu',
          language: 'Język',
          refreshTooltip: 'Odśwież listę',
          searchingGps: 'Ustalanie pozycji GPS...',
          searchingPlaces: 'Szukam miejsc w okolicy...',
          gpsDisabled: 'Włącz lokalizację (GPS) w telefonie.',
          gpsDenied: 'Brak uprawnień do lokalizacji.',
          serverError: 'Błąd serwera',
          fetchError: 'Nie udało się pobrać danych',
          tryAgain: 'Spróbuj ponownie',
          modeAlko: 'Alko',
          modeGastro: 'Gastro',
          onlyAlcohol: 'Monopolowe',
          onlyOpen: 'Otwarte',
          filterKebab: 'Kebab',
          filterPizza: 'Pizza',
          filterBurger: 'Burger',
          noPlaces: 'Brak miejsc spełniających wybrane filtry.',
          unnamedPlace: 'Miejsce bez nazwy',
          placeLabel: 'Punkt',
          ofLabel: 'z',
          typeAlcohol: 'Monopolowy',
          typeConvenience: 'Spożywczy',
          typeKebab: 'Kebab',
          typePizza: 'Pizza',
          typeBurger: 'Burgery',
          typeFastFood: 'Fast food',
          statusOpen: 'OTWARTE',
          statusClosed: 'ZAMKNIĘTE',
          statusUnknown: 'BRAK DANYCH O GODZINACH',
          prevBtn: '← Poprzedni',
          nextBtn: 'Następny →',
          headingLabel: 'Kierunek',
          targetLabel: 'Cel',
          authorLabel: 'Autor',
          cardinalLabels: ['N', 'E', 'S', 'W'],
        );
      case AppLanguage.en:
        return const AppStrings(
          settings: 'Settings',
          darkMode: 'Dark mode',
          compassColor: 'Compass color',
          language: 'Language',
          refreshTooltip: 'Refresh list',
          searchingGps: 'Getting GPS location...',
          searchingPlaces: 'Searching nearby places...',
          gpsDisabled: 'Please enable GPS location.',
          gpsDenied: 'Location permission denied.',
          serverError: 'Server error',
          fetchError: 'Failed to load data',
          tryAgain: 'Try again',
          modeAlko: 'Drinks',
          modeGastro: 'Food',
          onlyAlcohol: 'Liquor only',
          onlyOpen: 'Open now',
          filterKebab: 'Kebab',
          filterPizza: 'Pizza',
          filterBurger: 'Burger',
          noPlaces: 'No places match the selected filters.',
          unnamedPlace: 'Unnamed place',
          placeLabel: 'Place',
          ofLabel: 'of',
          typeAlcohol: 'Liquor store',
          typeConvenience: 'Convenience',
          typeKebab: 'Kebab',
          typePizza: 'Pizza',
          typeBurger: 'Burgers',
          typeFastFood: 'Fast food',
          statusOpen: 'OPEN',
          statusClosed: 'CLOSED',
          statusUnknown: 'NO OPENING HOURS',
          prevBtn: '← Previous',
          nextBtn: 'Next →',
          headingLabel: 'Heading',
          targetLabel: 'Target',
          authorLabel: 'Author',
          cardinalLabels: ['N', 'E', 'S', 'W'],
        );
      case AppLanguage.de:
        return const AppStrings(
          settings: 'Einstellungen',
          darkMode: 'Dunkelmodus',
          compassColor: 'Kompassfarbe',
          language: 'Sprache',
          refreshTooltip: 'Liste aktualisieren',
          searchingGps: 'GPS-Position wird ermittelt...',
          searchingPlaces: 'Suche nach Orten...',
          gpsDisabled: 'Bitte GPS aktivieren.',
          gpsDenied: 'Standortberechtigung verweigert.',
          serverError: 'Serverfehler',
          fetchError: 'Daten konnten nicht geladen werden',
          tryAgain: 'Erneut versuchen',
          modeAlko: 'Alkohol',
          modeGastro: 'Essen',
          onlyAlcohol: 'Nur Spirituosen',
          onlyOpen: 'Geöffnet',
          filterKebab: 'Döner',
          filterPizza: 'Pizza',
          filterBurger: 'Burger',
          noPlaces: 'Keine Orte entsprechen den Filtern.',
          unnamedPlace: 'Unbenannter Ort',
          placeLabel: 'Ort',
          ofLabel: 'von',
          typeAlcohol: 'Spirituosen',
          typeConvenience: 'Lebensmittel',
          typeKebab: 'Döner / Kebab',
          typePizza: 'Pizza',
          typeBurger: 'Burger',
          typeFastFood: 'Fast Food',
          statusOpen: 'GEÖFFNET',
          statusClosed: 'GESCHLOSSEN',
          statusUnknown: 'KEINE ÖFFNUNGSZEITEN',
          prevBtn: '← Zurück',
          nextBtn: 'Weiter →',
          headingLabel: 'Richtung',
          targetLabel: 'Ziel',
          authorLabel: 'Autor',
          cardinalLabels: ['N', 'O', 'S', 'W'],
        );
      case AppLanguage.ru:
        return const AppStrings(
          settings: 'Настройки',
          darkMode: 'Тёмная тема',
          compassColor: 'Цвет компаса',
          language: 'Язык',
          refreshTooltip: 'Обновить список',
          searchingGps: 'Определение GPS...',
          searchingPlaces: 'Поиск ближайших мест...',
          gpsDisabled: 'Включите геолокацию (GPS).',
          gpsDenied: 'Нет доступа к геолокации.',
          serverError: 'Ошибка сервера',
          fetchError: 'Не удалось загрузить данные',
          tryAgain: 'Попробовать снова',
          modeAlko: 'Алко',
          modeGastro: 'Еда',
          onlyAlcohol: 'Алкомаркеты',
          onlyOpen: 'Открытые',
          filterKebab: 'Кебаб',
          filterPizza: 'Пицца',
          filterBurger: 'Бургер',
          noPlaces: 'Нет мест, соответствующих фильтрам.',
          unnamedPlace: 'Место без названия',
          placeLabel: 'Место',
          ofLabel: 'из',
          typeAlcohol: 'Алкомаркет',
          typeConvenience: 'Продуктовый',
          typeKebab: 'Кебаб / Шаурма',
          typePizza: 'Пицца',
          typeBurger: 'Бургеры',
          typeFastFood: 'Фастфуд',
          statusOpen: 'ОТКРЫТО',
          statusClosed: 'ЗАКРЫТО',
          statusUnknown: 'НЕТ ДАННЫХ О ЧАСАХ',
          prevBtn: '← Пред.',
          nextBtn: 'След. →',
          headingLabel: 'Направление',
          targetLabel: 'Цель',
          authorLabel: 'Автор',
          cardinalLabels: ['С', 'В', 'Ю', 'З'],
        );
      case AppLanguage.es:
        return const AppStrings(
          settings: 'Ajustes',
          darkMode: 'Modo oscuro',
          compassColor: 'Color de brújula',
          language: 'Idioma',
          refreshTooltip: 'Actualizar lista',
          searchingGps: 'Obteniendo ubicación GPS...',
          searchingPlaces: 'Buscando lugares cercanos...',
          gpsDisabled: 'Activa la ubicación (GPS).',
          gpsDenied: 'Permiso de ubicación denegado.',
          serverError: 'Error del servidor',
          fetchError: 'No se pudieron cargar los datos',
          tryAgain: 'Intentar de nuevo',
          modeAlko: 'Bebida',
          modeGastro: 'Comida',
          onlyAlcohol: 'Licorerías',
          onlyOpen: 'Abiertos',
          filterKebab: 'Kebab',
          filterPizza: 'Pizza',
          filterBurger: 'Burger',
          noPlaces: 'No hay lugares que coincidan con los filtros.',
          unnamedPlace: 'Lugar sin nombre',
          placeLabel: 'Lugar',
          ofLabel: 'de',
          typeAlcohol: 'Licorería',
          typeConvenience: 'Tienda',
          typeKebab: 'Kebab',
          typePizza: 'Pizza',
          typeBurger: 'Hamburguesas',
          typeFastFood: 'Comida rápida',
          statusOpen: 'ABIERTO',
          statusClosed: 'CERRADO',
          statusUnknown: 'SIN HORARIO',
          prevBtn: '← Anterior',
          nextBtn: 'Siguiente →',
          headingLabel: 'Dirección',
          targetLabel: 'Destino',
          authorLabel: 'Autor',
          cardinalLabels: ['N', 'E', 'S', 'O'],
        );
      case AppLanguage.zh:
        return const AppStrings(
          settings: '设置',
          darkMode: '深色模式',
          compassColor: '指南针颜色',
          language: '语言',
          refreshTooltip: '刷新列表',
          searchingGps: '正在获取GPS定位...',
          searchingPlaces: '正在搜索附近地点...',
          gpsDisabled: '请开启GPS定位服务。',
          gpsDenied: '未授予位置权限。',
          serverError: '服务器错误',
          fetchError: '无法加载数据',
          tryAgain: '重试',
          modeAlko: '酒水',
          modeGastro: '夜宵',
          onlyAlcohol: '仅酒类店',
          onlyOpen: '营业中',
          filterKebab: '烤肉卷',
          filterPizza: '披萨',
          filterBurger: '汉堡',
          noPlaces: '没有符合筛选条件的地点。',
          unnamedPlace: '未命名地点',
          placeLabel: '地点',
          ofLabel: '/',
          typeAlcohol: '酒类专卖',
          typeConvenience: '便利店',
          typeKebab: '烤肉卷 (Kebab)',
          typePizza: '披萨',
          typeBurger: '汉堡',
          typeFastFood: '快餐',
          statusOpen: '营业中',
          statusClosed: '已打烊',
          statusUnknown: '无营业时间',
          prevBtn: '← 上一个',
          nextBtn: '下一个 →',
          headingLabel: '手机朝向',
          targetLabel: '目标',
          authorLabel: '作者',
          cardinalLabels: ['北', '东', '南', '西'],
        );
    }
  }
}

class AlkoKompasApp extends StatefulWidget {
  const AlkoKompasApp({super.key});

  @override
  State<AlkoKompasApp> createState() => _AlkoKompasAppState();
}

class _AlkoKompasAppState extends State<AlkoKompasApp> {
  bool _isDarkMode = true;
  Color _compassColor = Colors.amber;
  AppLanguage _language = AppLanguage.pl;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: CompassScreen(
        isDarkMode: _isDarkMode,
        compassColor: _compassColor,
        language: _language,
        onThemeChanged: (val) => setState(() => _isDarkMode = val),
        onColorChanged: (color) => setState(() => _compassColor = color),
        onLanguageChanged: (lang) => setState(() => _language = lang),
      ),
    );
  }
}

enum OpenStatus { open, closed, unknown }

class Place {
  final String? name;
  final AppMode category;
  final String subType;
  final String? openingHours;
  final double lat;
  final double lon;

  const Place({
    required this.name,
    required this.category,
    required this.subType,
    required this.openingHours,
    required this.lat,
    required this.lon,
  });
}

class OpeningHoursParser {
  static const Map<String, int> _dayMap = {
    'mo': 1,
    'tu': 2,
    'we': 3,
    'th': 4,
    'fr': 5,
    'sa': 6,
    'su': 7,
  };

  static OpenStatus checkStatus(String? raw, DateTime now) {
    if (raw == null || raw.trim().isEmpty) return OpenStatus.unknown;
    final text = raw.trim().toLowerCase();

    if (text == '24/7') return OpenStatus.open;

    final int currentDay = now.weekday;
    final int currentMin = now.hour * 60 + now.minute;

    final rules = text.split(';');
    bool matchedAnyRule = false;

    for (final ruleRaw in rules) {
      final rule = ruleRaw.trim();
      if (rule.isEmpty) continue;

      final timeRegex = RegExp(r'(\d{1,2}):(\d{2})\s*-\s*(\d{1,2}):(\d{2})');
      final timeMatch = timeRegex.firstMatch(rule);

      final daysPart = timeMatch != null
          ? rule.substring(0, timeMatch.start).trim()
          : rule.replaceAll('off', '').trim();

      if (!_matchesDay(daysPart, currentDay)) continue;

      matchedAnyRule = true;

      if (rule.contains('off')) return OpenStatus.closed;
      if (timeMatch == null) continue;

      final startMin = int.parse(timeMatch.group(1)!) * 60 +
          int.parse(timeMatch.group(2)!);
      final endMin = int.parse(timeMatch.group(3)!) * 60 +
          int.parse(timeMatch.group(4)!);

      if (endMin >= startMin) {
        if (currentMin >= startMin && currentMin < endMin) {
          return OpenStatus.open;
        }
      } else {
        if (currentMin >= startMin || currentMin < endMin) {
          return OpenStatus.open;
        }
      }
    }

    return matchedAnyRule ? OpenStatus.closed : OpenStatus.unknown;
  }

  static bool _matchesDay(String daysPart, int currentDay) {
    if (daysPart.isEmpty) return true;

    final segments = daysPart.split(',');
    for (final segRaw in segments) {
      final seg = segRaw.trim();
      if (seg.contains('-')) {
        final parts = seg.split('-');
        if (parts.length == 2) {
          final start = _dayMap[parts[0].trim()];
          final end = _dayMap[parts[1].trim()];
          if (start != null && end != null) {
            if (start <= end) {
              if (currentDay >= start && currentDay <= end) return true;
            } else {
              if (currentDay >= start || currentDay <= end) return true;
            }
          }
        }
      } else {
        final day = _dayMap[seg];
        if (day == currentDay) return true;
      }
    }
    return false;
  }
}

class CompassDialPainter extends CustomPainter {
  final bool isDark;
  final List<String> cardinalLabels;

  CompassDialPainter({required this.isDark, required this.cardinalLabels});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final borderColor = isDark ? Colors.white24 : Colors.black26;
    final majorTickColor = isDark ? Colors.white : Colors.black87;
    final minorTickColor = isDark ? Colors.white38 : Colors.black38;
    final labelColor = isDark ? Colors.white70 : Colors.black87;

    final outerCirclePaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(center, radius, outerCirclePaint);

    for (int deg = 0; deg < 360; deg += 10) {
      final isMajor = deg % 90 == 0;
      final isMedium = deg % 30 == 0;
      final rad = (deg - 90) * math.pi / 180;

      final tickLength = isMajor ? 14.0 : (isMedium ? 9.0 : 5.0);
      final paint = Paint()
        ..color = deg == 0
            ? Colors.redAccent
            : (isMajor ? majorTickColor : minorTickColor)
        ..strokeWidth = isMajor ? 2.5 : 1.2;

      final p1 = Offset(
        center.dx + (radius - tickLength) * math.cos(rad),
        center.dy + (radius - tickLength) * math.sin(rad),
      );
      final p2 = Offset(
        center.dx + radius * math.cos(rad),
        center.dy + radius * math.sin(rad),
      );
      canvas.drawLine(p1, p2, paint);
    }

    final angles = [0, 90, 180, 270];
    for (int i = 0; i < 4; i++) {
      final label = cardinalLabels[i];
      final deg = angles[i];
      final rad = (deg - 90) * math.pi / 180;
      final textPainter = TextPainter(
        text: TextSpan(
          text: label,
          style: TextStyle(
            color: i == 0 ? Colors.redAccent : labelColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      final offset = Offset(
        center.dx + (radius - 28) * math.cos(rad) - textPainter.width / 2,
        center.dy + (radius - 28) * math.sin(rad) - textPainter.height / 2,
      );
      textPainter.paint(canvas, offset);
    }
  }

  @override
  bool shouldRepaint(covariant CompassDialPainter oldDelegate) {
    return oldDelegate.isDark != isDark ||
        oldDelegate.cardinalLabels != cardinalLabels;
  }
}

class CompassScreen extends StatefulWidget {
  final bool isDarkMode;
  final Color compassColor;
  final AppLanguage language;
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<Color> onColorChanged;
  final ValueChanged<AppLanguage> onLanguageChanged;

  const CompassScreen({
    super.key,
    required this.isDarkMode,
    required this.compassColor,
    required this.language,
    required this.onThemeChanged,
    required this.onColorChanged,
    required this.onLanguageChanged,
  });

  @override
  State<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends State<CompassScreen> {
  final List<Color> _availableColors = const [
    Colors.amber,
    Colors.cyan,
    Colors.green,
    Colors.deepOrange,
    Colors.pinkAccent,
    Colors.deepPurpleAccent,
  ];

  double? _userLat;
  double? _userLon;
  double _phoneHeading = 0.0;

  StreamSubscription<CompassEvent>? _compassSub;
  StreamSubscription<Position>? _positionSub;

  List<Place> _allPlaces = [];
  int _currentIndex = 0;
  bool _isLoadingGps = true;
  bool _isLoadingPlaces = false;
  String? _errorKey; // 'gps_disabled', 'gps_denied', 'server', 'fetch'
  String? _errorDetail;

  AppMode _mode = AppMode.alko;
  bool _onlyAlcoholShops = false;
  bool _onlyOpenPlaces = false;
  String? _gastroFilter;

  AppStrings get _t => AppStrings.of(widget.language);

  @override
  void initState() {
    super.initState();
    _initCompass();
    _initLocationAndFetch();
  }

  @override
  void dispose() {
    _compassSub?.cancel();
    _positionSub?.cancel();
    super.dispose();
  }

  void _initCompass() {
    _compassSub = FlutterCompass.events?.listen((event) {
      if (event.heading != null && mounted) {
        setState(() {
          _phoneHeading = (event.heading! + 360) % 360;
        });
      }
    });
  }

  Future<void> _initLocationAndFetch() async {
    setState(() {
      _isLoadingGps = true;
      _errorKey = null;
      _errorDetail = null;
    });

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _isLoadingGps = false;
        _errorKey = 'gps_disabled';
      });
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() {
        _isLoadingGps = false;
        _errorKey = 'gps_denied';
      });
      return;
    }

    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      setState(() {
        _userLat = pos.latitude;
        _userLon = pos.longitude;
        _isLoadingGps = false;
      });

      // Nasłuchuj zmian pozycji w trakcie chodzenia
      _positionSub?.cancel();
      _positionSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 3,
        ),
      ).listen((newPos) {
        if (mounted) {
          setState(() {
            _userLat = newPos.latitude;
            _userLon = newPos.longitude;
          });
        }
      });

      await _fetchPlaces();
    } catch (e) {
      setState(() {
        _isLoadingGps = false;
        _errorKey = 'fetch';
        _errorDetail = '$e';
      });
    }
  }

  List<Place> get _filteredPlaces {
    if (_userLat == null || _userLon == null) return [];
    final now = DateTime.now();

    final list = _allPlaces.where((place) {
      if (place.category != _mode) return false;
      if (_mode == AppMode.alko && _onlyAlcoholShops) {
        if (place.subType != 'alcohol') return false;
      }
      if (_mode == AppMode.gastro && _gastroFilter != null) {
        if (place.subType != _gastroFilter) return false;
      }
      if (_onlyOpenPlaces) {
        final status = OpeningHoursParser.checkStatus(place.openingHours, now);
        if (status != OpenStatus.open) return false;
      }
      return true;
    }).toList();

    list.sort((a, b) {
      final distA = _distanceInMeters(_userLat!, _userLon!, a.lat, a.lon);
      final distB = _distanceInMeters(_userLat!, _userLon!, b.lat, b.lon);
      return distA.compareTo(distB);
    });

    return list;
  }

  String _detectGastroSubType(String cuisine, String name) {
    final combined = '$cuisine $name'.toLowerCase();
    if (combined.contains('kebab') ||
        combined.contains('kebap') ||
        combined.contains('döner') ||
        combined.contains('doner') ||
        combined.contains('gyros')) {
      return 'kebab';
    }
    if (combined.contains('pizza') || combined.contains('pizzeria')) {
      return 'pizza';
    }
    if (combined.contains('burger') ||
        combined.contains('mcdonald') ||
        combined.contains('kfc') ||
        combined.contains('max premium')) {
      return 'burger';
    }
    return 'fast_food';
  }

  Future<void> _fetchPlaces() async {
    if (_userLat == null || _userLon == null) {
      await _initLocationAndFetch();
      return;
    }

    setState(() {
      _isLoadingPlaces = true;
      _errorKey = null;
      _errorDetail = null;
    });

    final query = '''
      [out:json][timeout:15];
      (
        node["shop"="alcohol"](around:1500,$_userLat,$_userLon);
        node["shop"="convenience"](around:1500,$_userLat,$_userLon);
        node["amenity"="fast_food"](around:1500,$_userLat,$_userLon);
      );
      out body;
    ''';

    // Główny serwer + zapasowy mirror na wypadek przeciążenia
    final endpoints = [
      'https://overpass-api.de/api/interpreter',
      'https://overpass.kumi.systems/api/interpreter',
    ];

    String? lastError;

    for (final endpoint in endpoints) {
      try {
        final response = await http
            .post(
              Uri.parse(endpoint),
              headers: {
                'User-Agent': 'AlkoKompas/1.0 (Android)',
                'Content-Type': 'application/x-www-form-urlencoded',
              },
              body: {'data': query},
            )
            .timeout(const Duration(seconds: 20));

        if (response.statusCode == 200) {
          final decoded = jsonDecode(utf8.decode(response.bodyBytes));
          if (decoded is! Map<String, dynamic>) {
            lastError = 'Nieprawidłowy format odpowiedzi';
            continue;
          }

          final rawElements = decoded['elements'];
          if (rawElements is! List) {
            // Serwer zwrócił np. komunikat "remark" o przeciążeniu – próbujemy mirror
            lastError = decoded['remark']?.toString() ?? 'Brak pola elements';
            continue;
          }

          final List<Place> loadedPlaces = [];

          for (final el in rawElements) {
            if (el is! Map) continue;
            final latNum = el['lat'] as num?;
            final lonNum = el['lon'] as num?;
            if (latNum == null || lonNum == null) continue;

            final tags = (el['tags'] as Map?) ?? {};
            final String? name = tags['name']?.toString();
            final String? hours = tags['opening_hours']?.toString();

            final bool isGastro = tags['amenity'] == 'fast_food';
            final AppMode category = isGastro ? AppMode.gastro : AppMode.alko;
            final String subType = isGastro
                ? _detectGastroSubType(
                    (tags['cuisine'] ?? '').toString(),
                    name ?? '',
                  )
                : (tags['shop'] ?? 'convenience').toString();

            loadedPlaces.add(Place(
              name: name,
              category: category,
              subType: subType,
              openingHours: hours,
              lat: latNum.toDouble(),
              lon: lonNum.toDouble(),
            ));
          }

          setState(() {
            _allPlaces = loadedPlaces;
            _currentIndex = 0;
            _isLoadingPlaces = false;
          });
          return; // Sukces – wychodzimy z pętli
        } else {
          lastError = 'HTTP ${response.statusCode}';
        }
      } catch (e) {
        lastError = '$e';
      }
    }

    // Jeśli oba serwery zawiodły
    setState(() {
      _errorKey = 'fetch';
      _errorDetail = lastError ?? 'Nieznany błąd';
      _isLoadingPlaces = false;
    });
  }

  String _subTypeLabel(String subType) {
    switch (subType) {
      case 'alcohol':
        return _t.typeAlcohol;
      case 'convenience':
        return _t.typeConvenience;
      case 'kebab':
        return _t.typeKebab;
      case 'pizza':
        return _t.typePizza;
      case 'burger':
        return _t.typeBurger;
      default:
        return _t.typeFastFood;
    }
  }

  double _distanceInMeters(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }

  double _bearingInDegrees(double lat1, double lon1, double lat2, double lon2) {
    final double phi1 = _toRad(lat1);
    final double phi2 = _toRad(lat2);
    final double dLon = _toRad(lon2 - lon1);

    final double y = math.sin(dLon) * math.cos(phi2);
    final double x = math.cos(phi1) * math.sin(phi2) -
        math.sin(phi1) * math.cos(phi2) * math.cos(dLon);

    final double theta = math.atan2(y, x);
    return (theta * 180 / math.pi + 360) % 360;
  }

  double _toRad(double deg) => deg * math.pi / 180;

  Widget _buildStatusBadge(OpenStatus status) {
    final mutedColor = widget.isDarkMode ? Colors.white54 : Colors.black54;
    switch (status) {
      case OpenStatus.open:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle,
                color: widget.isDarkMode ? Colors.greenAccent : Colors.green,
                size: 16),
            const SizedBox(width: 5),
            Text(
              _t.statusOpen,
              style: TextStyle(
                color: widget.isDarkMode ? Colors.greenAccent : Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      case OpenStatus.closed:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cancel, color: Colors.redAccent, size: 16),
            const SizedBox(width: 5),
            Text(_t.statusClosed,
                style: const TextStyle(
                    color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ],
        );
      case OpenStatus.unknown:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.help_outline, color: mutedColor, size: 16),
            const SizedBox(width: 5),
            Text(_t.statusUnknown,
                style: TextStyle(color: mutedColor, fontSize: 12)),
          ],
        );
    }
  }

  Widget _buildSettingsDrawer() {
    const langOptions = [
      (AppLanguage.pl, '🇵🇱 Polski'),
      (AppLanguage.en, '🇬🇧 English'),
      (AppLanguage.de, '🇩🇪 Deutsch'),
      (AppLanguage.ru, '🇷🇺 Русский'),
      (AppLanguage.es, '🇪🇸 Español'),
      (AppLanguage.zh, '🇨🇳 中文'),
    ];

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: widget.compassColor.withValues(alpha: 0.2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    'graphics/CompassLogo.jpeg',
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.explore,
                      size: 42,
                      color: widget.compassColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _t.settings,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          SwitchListTile(
            title: Text(_t.darkMode),
            secondary: Icon(
              widget.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            value: widget.isDarkMode,
            activeTrackColor: widget.compassColor,
            onChanged: widget.onThemeChanged,
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text(
              _t.compassColor,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _availableColors.map((color) {
                final isSelected = color == widget.compassColor;
                return GestureDetector(
                  onTap: () => widget.onColorChanged(color),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(
                              color: widget.isDarkMode
                                  ? Colors.white
                                  : Colors.black,
                              width: 3,
                            )
                          : null,
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.black87)
                        : null,
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text(
              _t.language,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: langOptions.map((item) {
                final lang = item.$1;
                final label = item.$2;
                return ChoiceChip(
                  label: Text(label),
                  selected: widget.language == lang,
                  selectedColor: widget.compassColor.withValues(alpha: 0.4),
                  onSelected: (_) => widget.onLanguageChanged(lang),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    final mutedText = widget.isDarkMode ? Colors.white54 : Colors.black54;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10.0, top: 6.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 26,
              child: Image.asset(
                'graphics/cybair_white.png',
                fit: BoxFit.contain,
                color: widget.isDarkMode ? Colors.white70 : Colors.black87,
                errorBuilder: (context, error, stackTrace) => Text(
                  'CybAiR',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    color: mutedText,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${_t.authorLabel}: Patryk Lombardo',
              style: TextStyle(fontSize: 11, color: mutedText),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildSettingsDrawer(),
      appBar: AppBar(
        title: const Text('AlkoKompas'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchPlaces,
            tooltip: _t.refreshTooltip,
          ),
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: _buildFooter(),
    );
  }

  Widget _buildFilters() {
    if (_mode == AppMode.alko) {
      return Wrap(
        spacing: 8,
        alignment: WrapAlignment.center,
        children: [
          FilterChip(
            label: Text(_t.onlyAlcohol),
            selected: _onlyAlcoholShops,
            selectedColor: widget.compassColor.withValues(alpha: 0.4),
            onSelected: (val) => setState(() {
              _onlyAlcoholShops = val;
              _currentIndex = 0;
            }),
          ),
          FilterChip(
            label: Text(_t.onlyOpen),
            selected: _onlyOpenPlaces,
            selectedColor: Colors.green.withValues(alpha: 0.4),
            onSelected: (val) => setState(() {
              _onlyOpenPlaces = val;
              _currentIndex = 0;
            }),
          ),
        ],
      );
    }

    return Wrap(
      spacing: 6,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      children: [
        FilterChip(
          label: Text(_t.filterKebab),
          selected: _gastroFilter == 'kebab',
          selectedColor: widget.compassColor.withValues(alpha: 0.4),
          onSelected: (val) => setState(() {
            _gastroFilter = val ? 'kebab' : null;
            _currentIndex = 0;
          }),
        ),
        FilterChip(
          label: Text(_t.filterPizza),
          selected: _gastroFilter == 'pizza',
          selectedColor: widget.compassColor.withValues(alpha: 0.4),
          onSelected: (val) => setState(() {
            _gastroFilter = val ? 'pizza' : null;
            _currentIndex = 0;
          }),
        ),
        FilterChip(
          label: Text(_t.filterBurger),
          selected: _gastroFilter == 'burger',
          selectedColor: widget.compassColor.withValues(alpha: 0.4),
          onSelected: (val) => setState(() {
            _gastroFilter = val ? 'burger' : null;
            _currentIndex = 0;
          }),
        ),
        FilterChip(
          label: Text(_t.onlyOpen),
          selected: _onlyOpenPlaces,
          selectedColor: Colors.green.withValues(alpha: 0.4),
          onSelected: (val) => setState(() {
            _onlyOpenPlaces = val;
            _currentIndex = 0;
          }),
        ),
      ],
    );
  }

  String _resolveErrorMessage() {
    switch (_errorKey) {
      case 'gps_disabled':
        return _t.gpsDisabled;
      case 'gps_denied':
        return _t.gpsDenied;
      case 'server':
        return '${_t.serverError}: $_errorDetail';
      default:
        return '${_t.fetchError}: $_errorDetail';
    }
  }

  Widget _buildBody() {
    if (_isLoadingGps || _isLoadingPlaces) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: widget.compassColor),
            const SizedBox(height: 16),
            Text(_isLoadingGps ? _t.searchingGps : _t.searchingPlaces),
          ],
        ),
      );
    }

    if (_errorKey != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_resolveErrorMessage(), textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _initLocationAndFetch,
                child: Text(_t.tryAgain),
              ),
            ],
          ),
        ),
      );
    }

    final places = _filteredPlaces;
    if (_currentIndex >= places.length) {
      _currentIndex = 0;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
      child: Column(
        children: [
          SegmentedButton<AppMode>(
            segments: [
              ButtonSegment<AppMode>(
                value: AppMode.alko,
                label: Text(_t.modeAlko),
                icon: const Icon(Icons.local_bar),
              ),
              ButtonSegment<AppMode>(
                value: AppMode.gastro,
                label: Text(_t.modeGastro),
                icon: const Icon(Icons.fastfood),
              ),
            ],
            selected: {_mode},
            style: ButtonStyle(
              visualDensity: VisualDensity.compact,
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return widget.compassColor.withValues(alpha: 0.3);
                }
                return null;
              }),
            ),
            onSelectionChanged: (selected) {
              setState(() {
                _mode = selected.first;
                _currentIndex = 0;
              });
            },
          ),
          const SizedBox(height: 8),
          _buildFilters(),
          const SizedBox(height: 8),
          if (places.isEmpty)
            Expanded(
              child: Center(
                child: Text(
                  _t.noPlaces,
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            Expanded(child: _buildCompassContent(places)),
        ],
      ),
    );
  }

  Widget _buildCompassContent(List<Place> places) {
    final Place target = places[_currentIndex];
    final OpenStatus status =
        OpeningHoursParser.checkStatus(target.openingHours, DateTime.now());
    final double distance =
        _distanceInMeters(_userLat!, _userLon!, target.lat, target.lon);
    final double bearing =
        _bearingInDegrees(_userLat!, _userLon!, target.lat, target.lon);
    final double arrowAngleDeg = (bearing - _phoneHeading + 360) % 360;

    final mutedText = widget.isDarkMode ? Colors.white60 : Colors.black54;

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(
          children: [
            Text(
              '${_t.placeLabel} ${_currentIndex + 1} ${_t.ofLabel} ${places.length} • ${_subTypeLabel(target.subType)}',
              style: TextStyle(color: mutedText, fontSize: 13),
            ),
            const SizedBox(height: 4),
            Text(
              target.name ?? _t.unnamedPlace,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            _buildStatusBadge(status),
            if (target.openingHours != null) ...[
              const SizedBox(height: 4),
              Text(
                target.openingHours!,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: mutedText, fontSize: 12),
              ),
            ],
            const SizedBox(height: 6),
            Text(
              '${distance.round()} m',
              style: TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.w300,
                color: widget.compassColor,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                OutlinedButton(
                  onPressed: _currentIndex > 0
                      ? () => setState(() => _currentIndex--)
                      : null,
                  child: Text(_t.prevBtn),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _currentIndex < places.length - 1
                      ? () => setState(() => _currentIndex++)
                      : null,
                  child: Text(_t.nextBtn),
                ),
              ],
            ),
          ],
        ),
        Column(
          children: [
            Icon(
              Icons.arrow_drop_down,
              color: widget.isDarkMode ? Colors.white : Colors.black87,
              size: 28,
            ),
            SizedBox(
              width: 220,
              height: 220,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Transform.rotate(
                    angle: _toRad(-_phoneHeading),
                    child: CustomPaint(
                      size: const Size(220, 220),
                      painter: CompassDialPainter(
                        isDark: widget.isDarkMode,
                        cardinalLabels: _t.cardinalLabels,
                      ),
                    ),
                  ),
                  Transform.rotate(
                    angle: _toRad(arrowAngleDeg),
                    child: Icon(
                      Icons.navigation,
                      size: 92,
                      color: widget.compassColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        Text(
          '${_t.headingLabel}: ${_phoneHeading.round()}°  •  ${_t.targetLabel}: ${bearing.round()}°',
          style: TextStyle(color: mutedText, fontSize: 13),
        ),
      ],
    );
  }
}

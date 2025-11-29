import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:playoor/bloc/player_bloc.dart';
import 'package:playoor/bloc/settings_bloc.dart';
import 'package:playoor/database_service.dart';
import 'package:playoor/widgets/app.dart';

void main() async {
  // Asegurar que los widgets estén inicializados
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar la base de datos y cargar las canciones iniciales
  try {
    print(' Inicializando base de datos...');
    await DatabaseService.instance.loadInitialAudioItems();

    // Verificar cuántas canciones se cargaron
    final audioItems = await DatabaseService.instance.getAllAudioItems();
    print(' Canciones cargadas: ${audioItems.length}');
    for (var item in audioItems) {
      print(' - ${item.title} (${item.artist})');
    }
  } catch (e) {
    print(' Error al inicializar base de datos: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final playerBloc = PlayerBloc();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: playerBloc),
        BlocProvider(
          create: (context) =>
              SettingsBloc(audioPlayer: playerBloc.audioPlayer),
        ),
      ],
      child: const App(),
    );
  }
}
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import '../services/estudiante_service.dart';
import 'estudiantes_state.dart';

class EstudiantesCubit extends Cubit<EstudiantesState> {
  final EstudianteService _servicio;

  EstudiantesCubit(this._servicio) : super(const EstudiantesInicial());

  Future<void> cargarEstudiantes() async {
    emit(const EstudiantesCarga());
    // Reto 2: varios catch para dar un mensaje distinto según la causa.
    try {
      final datos = await _servicio.obtenerEstudiantes();
      if (datos.isEmpty) {
        emit(const EstudiantesVacio());
      } else {
        emit(EstudiantesExito(datos));
      }
    } on TimeoutException {
      emit(
        const EstudiantesError(
          'Tiempo de espera agotado: el servidor tardó demasiado en responder.',
        ),
      );
    } on http.ClientException {
      emit(
        const EstudiantesError(
          'Sin conexión a internet. Revisa tu red e inténtalo de nuevo.',
        ),
      );
    } catch (e) {
      emit(
        const EstudiantesError(
          'Error del servidor: la API no respondió correctamente.',
        ),
      );
    }
  }

  void reiniciar() => emit(const EstudiantesInicial());
}

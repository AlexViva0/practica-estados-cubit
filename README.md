# Práctica — Estados con Cubit: consulta de estudiantes

Aplicación en Flutter que consulta la API pública [JSONPlaceholder](https://jsonplaceholder.typicode.com/users) y representa en pantalla los cinco estados de una consulta (inicial, carga, éxito, vacío y error) usando Cubit de `flutter_bloc`.

**Desarrollo de Aplicaciones Móviles · Unidad 4: Estados en Flutter · TecNM Instituto Tecnológico de Tlaxiaco**

## Estructura

```
lib/
├── main.dart                        BlocProvider crea el Cubit y lo comparte
├── models/estudiante.dart           id, nombre, correo y ciudad + fromJson
├── services/estudiante_service.dart petición HTTP (con opción simularVacio)
├── cubit/
│   ├── estudiantes_state.dart       los cinco estados (sealed + Equatable)
│   └── estudiantes_cubit.dart       decide qué estado emitir
└── screens/estudiantes_page.dart    BlocBuilder dibuja cada estado
```

Dependencias: `flutter_bloc`, `http` y `equatable`.

## Reto resuelto

| Actividad | Archivo(s) | Cambio |
|---|---|---|
| 1. Ciudad | `estudiante.dart`, `estudiantes_page.dart` | Nuevo campo `ciudad` leído de `json['address']['city']` y mostrado debajo del correo. |
| 2. Mensajes de error | `estudiantes_cubit.dart` | Tres `catch`: `TimeoutException`, `http.ClientException` (sin conexión) y uno general (error del servidor). |
| 3. Reiniciar | `estudiantes_page.dart` | `IconButton` en la barra que llama a `reiniciar()`. |
| 4. Contador | `estudiantes_page.dart` | Un segundo `BlocBuilder` en el título: “Consulta de estudiantes (10)” en Éxito. |
| 5. Cinco estados | `main.dart`, `estudiante_service.dart` | Probados con una espera temporal, `simularVacio: true`, una URL inexistente, un dominio inválido y un timeout de 1 ms. Al terminar todo se regresó a su valor original. |

`flutter analyze` no reporta problemas.

## Ejecutar

```bash
flutter pub get
flutter run
```

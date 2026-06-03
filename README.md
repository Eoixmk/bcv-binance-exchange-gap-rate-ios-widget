# DolarGapTracker

App iOS para monitorear la brecha cambiaria entre la tasa oficial del **Banco Central de Venezuela (BCV)** y la tasa de **Binance P2P (USDT)**, con conversión de USD a Bs. y un widget de Home Screen.

## Características

- Conversión en vivo USD → Bs. con tres tasas: promedio del mercado, BCV y Binance P2P.
- Métrica de **brecha cambiaria** (absoluta y porcentual) entre Binance y el BCV.
- Botón de actualización manual y fetch automático al entrar a la app.
- Long-press sobre cualquier resultado para copiar el monto al portapapeles.
- Widget de pantalla principal (`systemSmall`) que se actualiza cada 45 minutos.
- Endpoint configurable vía `Info.plist` (clave `API_BASE_URL`) con fallback al endpoint por defecto.

## Arquitectura

El proyecto sigue **MVVM** con una capa de servicio inyectable, manejo de estado vía `@Observable` y concurrencia con `async/await`.

```
DolarGapTracker/
├── DolarGapTracker/          # App target
│   ├── DolarGapTrackerApp.swift
│   ├── ContentView.swift     # Composición slim
│   ├── AppConfig.swift       # Lee API_BASE_URL desde Info.plist (con fallback)
│   ├── Models/
│   │   └── ExchangeRates.swift
│   ├── Services/
│   │   └── RatesService.swift   # protocolo RatesServicing + impl URLSession
│   ├── ViewModels/
│   │   └── RatesViewModel.swift # @Observable @MainActor
│   └── Views/
│       ├── AmountInputView.swift
│       ├── BrechaMetricView.swift
│       ├── ResultsListView.swift
│       ├── ResultCard.swift
│       └── ActionButtonsView.swift
├── DolarWidget/              # Widget extension target
│   ├── DolarWidget.swift     # WidgetConfiguration slim
│   ├── AppConfig.swift
│   ├── Models/
│   │   └── ExchangeRates.swift
│   ├── Services/
│   │   └── RatesService.swift
│   ├── Providers/
│   │   └── RatesTimelineProvider.swift
│   └── Views/
│       └── DolarWidgetEntryView.swift
└── DolarGapTracker.xcodeproj
```

### Principios aplicados

- **Single Responsibility**: cada archivo tiene una única razón para cambiar (un view, un servicio, un view model).
- **Dependency Inversion**: `RatesViewModel` y `RatesTimelineProvider` dependen del protocolo `RatesServicing`, no de la implementación concreta — esto facilita testing con un mock.
- **Open/Closed**: el endpoint, los intervalos de refresco y la estrategia de decodificación están encapsulados; añadir una nueva fuente de datos no requiere modificar las views.
- **Async/Await sobre Combine** (per Apple guidance): el servicio expone `func fetchRates() async throws`; el view model usa `Task`.

### Por qué se duplican `Models/` y `Services/` en ambos targets

iOS no permite compartir trivialmente archivos Swift entre un app target y una App Extension sin envolverlos en un Swift Package o Framework. Para mantener el proyecto simple, se duplican los archivos de bajo nivel; cualquier cambio en `ExchangeRates` o `RatesService` debe replicarse en ambos lugares. Si la app crece, conviene extraer un `SharedKit` SPM.

## Configuración del endpoint

Por defecto el app apunta a `https://bcv-binance-exchange-gap-rate.onrender.com`. Para sobreescribirlo sin tocar código:

1. Agrega la clave `API_BASE_URL` al `Info.plist` del target correspondiente.
2. `AppConfig.swift` la lee de `Bundle.main.infoDictionary` y cae al default si está vacía.

Para una ruta más limpia (xcconfig + sustitución `$(API_BASE_URL)` en Info.plist), crea un `Config.xcconfig` con `API_BASE_URL = ...` y enlázalo desde **Project ▸ Info ▸ Configurations**.

## Requisitos

- Xcode 26+
- iOS 26.5+ (target actual; ajustar en `IPHONEOS_DEPLOYMENT_TARGET` si se necesita compatibilidad).
- Swift 5+.

## Ejecutar

1. Abre `DolarGapTracker.xcodeproj` en Xcode.
2. Selecciona el scheme **DolarGapTracker** y un simulador o dispositivo.
3. ⌘R.

Para probar el widget: ejecuta una vez la app, sal al Home Screen, mantén presionado un espacio vacío y agrega el widget **Monitor de Brecha**.

## Backend

El endpoint debe exponer `GET /rates` y devolver:

```json
{
  "bcv": 55.97,
  "binance_p2p": 57.86,
  "promedio": 56.91
}
```

# App 1 — Lector en voz alta de artículos

## ¿La monetización hay que pensarla desde ya?
**Sí, pero SOLO a nivel de arquitectura y UX, no de implementación completa.**

La estrategia correcta es:
- Diseñar el MVP ya con límites claros.
- Implementar la monetización después de validar que la app funciona bien.

Errores comunes:
- ❌ Meter StoreKit + paywalls desde el día 1.
- ✅ Preparar el feature-gating y activar el paywall más adelante.

---

## Concepto (1 frase)
> Convierte cualquier artículo en algo que puedes escuchar mientras caminas.

---

## MVP funcional (versión 0.1)

### Qué SÍ hace
- Pegar un link.
- Extraer texto limpio del artículo.
- Leer el contenido en voz alta.
- Controles básicos de reproducción.
- Guardar progreso de escucha.

### Qué NO hace (a propósito)
- No usa IA externa.
- No requiere cuentas de usuario.
- No exporta audio.
- No ofrece voces premium.

---

## Pantallas mínimas

### 1. Home
- Input para pegar URL.
- Botón principal: **“Escuchar”**.
- Lista de artículos recientes.

### 2. Player
- Play / Pause.
- Slider de progreso.
- Control de velocidad (0.75x – 2x).
- Título del artículo.

### 3. Ajustes
- Selección de voz.
- Velocidad por defecto.

---

## Stack técnico (costo $0)

| Necesidad        | Herramienta                |
|------------------|----------------------------|
| UI               | SwiftUI                    |
| Texto limpio     | Safari Reader / Readability|
| Audio            | AVSpeechSynthesizer        |
| Persistencia     | SwiftData                  |
| Red              | URLSession                 |

Todo es nativo. No requiere servicios externos.

---

## Extracción de texto (parte clave del proyecto)

Opciones recomendadas:
1. Usar **Safari Reader Mode** para obtener texto limpio y estructurado.
2. Fallback: limpieza básica de HTML (párrafos).

Esto ya genera un buen efecto “wow” sin usar IA.

---

## Monetización (pensada desde hoy, activada después)

### Modelo
- **Gratis**
  - Hasta 3 artículos.
  - Velocidad básica.
- **Premium**
  - Artículos ilimitados.
  - Guardar progreso.
  - Más voces.
  - Ajustes avanzados.

### Precios sugeridos
- $1.99 / semana.
- $14.99 / año.

La suscripción anual suele funcionar bien si la experiencia es sólida.

---

## Preparar monetización sin implementarla aún

Desde el día 1, definir el concepto de plan de usuario.

Ejemplo:

```swift
enum UserPlan {
    case free
    case premium
}

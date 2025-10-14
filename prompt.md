
**Descripción general:**
Realiza un análisis exhaustivo del código de la clase `ProfileScreen` con el fin de descomponer su widget monolítico en componentes más pequeños y reutilizables, cada uno con un propósito específico.

**Objetivos de la estrategia:**

1. **Prácticas recomendadas para la composición de widgets:** Crear nuevas clases que hereden de `StatelessWidget` para distintas partes de la interfaz, promoviendo la reutilización y legibilidad.
2. **Separación de responsabilidades:** Asegurar que cada widget tenga una única responsabilidad claramente definida.
3. **Principio DRY (Don’t Repeat Yourself):** Extraer patrones de interfaz repetidos en un único widget configurable.
4. **Tematización:** Utilizar un archivo separado para definir constantes de `Color`, `TextStyle` y `SizedBox`, centralizando el sistema de diseño.

---

### **Detalles de la estrategia**

* Crear nuevos archivos de widget en el directorio
  `lib/src/features/profile/presentation/widgets/`, con los siguientes nombres:

  * `profile_avatar.dart`
  * `user_info_section.dart`
  * `stats_row.dart`
  * `stat_item.dart`

* **Extraer el avatar:**
  Mover el `Stack` que contiene el `CircleAvatar` y la insignia de “verificado” a su propio `StatelessWidget` en `profile_avatar.dart`.

* **Extraer la información del usuario:**
  Mover los `Text` que muestran el nombre y el nombre de usuario a un `StatelessWidget` dentro de `user_info_section.dart`.

* **Crear widget reutilizable para estadísticas:**
  En `stat_item.dart`, crear un widget que acepte como parámetros la etiqueta, el valor y un ícono. Si no se pasa un ícono, debe asignarse uno por defecto.

* **Reconstruir la fila de estadísticas:**
  En `stats_row.dart`, crear un `StatelessWidget` con un `Row` que use tres instancias del nuevo widget `StatItem`.
  Cada `StatItem` debe ir dentro de un `Expanded` para una distribución uniforme.

* **Refactorizar `ProfileScreen`:**
  Su método `build` debe ser más corto y limpio, utilizando los nuevos widgets:
  `ProfileAvatar`, `UserInfoSection`, `StatsRow`, etc.

---

### **Tematización**

* Crear una nueva carpeta y archivo:
  `lib/src/core/theme/app_theme.dart`
* Dentro del archivo, definir constantes estáticas para colores, estilos de texto y espaciados, por ejemplo:

  * `AppTheme.primaryColor`
  * `AppTheme.headlineStyle`
  * `AppTheme.spacingMedium`
* Reemplazar en los widgets todos los valores codificados directamente con referencias a estas constantes (por ejemplo: `style: AppStyles.headline1`).

---

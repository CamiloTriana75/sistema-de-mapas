# Documento de Finalización — Explorador Urbano

**Fecha:** Junio 2026  
**Repositorio:** https://github.com/andresbot/sistema-de-mapas  
**Rama principal:** `main` | Rama de desarrollo: `develop`

---

## 1. Descripción del proyecto

**Explorador Urbano** es una plataforma web interactiva orientada a la comunidad de Zarzal, Valle del Cauca. Permite a los habitantes descubrir, registrar y reseñar lugares locales —negocios, parques, sitios turísticos y servicios— sobre un mapa interactivo construido con Mapbox GL.

El proyecto nació como respuesta a la necesidad de visibilizar el comercio local de municipios pequeños y fue desarrollado como proyecto académico por un equipo de la Universidad del Valle sede Zarzal.

---

## 2. Objetivos y cumplimiento

### Objetivo 1 — MVP funcional
**Meta:** Plataforma web con mapa funcional, sistema de categorías y registro de lugares, lista para pruebas.  
**Estado:** ✅ Cumplido

Plataforma completamente funcional con mapa Mapbox GL, 7 categorías (Restaurante, Parque, Cultura, Tienda, Servicio, Turismo, General), registro de lugares con coordenadas sobre el mapa, y sistema de reseñas operativo.

### Objetivo 2 — Visibilidad de negocios locales
**Meta:** Al menos 20 negocios o lugares registrados y visibles.  
**Estado:** ✅ Cumplido a nivel funcional

La plataforma soporta el registro ilimitado de lugares con nombre, categoría, descripción, dirección, teléfono, horario, sitio web, coordenadas e imágenes.

### Objetivo 3 — Sistema de reseñas
**Meta:** Reseñas de texto con puntuación 1–5 estrellas, fotos y visualización de comentarios de otros usuarios.  
**Estado:** ✅ Cumplido

- Reseñas con puntuación, comentario, fotos (Cloudinary) y fecha de visita
- Visualización de reseñas en el panel de detalle de cada lugar
- Puntuación promedio calculada automáticamente
- Restricción: un usuario, una reseña por lugar
- Funcionalidad de reportar reseñas inapropiadas

### Objetivo 4 — Organización por categorías y filtros
**Meta:** Mínimo 6 categorías con filtros por nombre.  
**Estado:** ✅ Cumplido

7 categorías implementadas con iconos emoji y colores diferenciados en el mapa. Filtro por categoría y búsqueda por nombre en tiempo real desde el panel lateral.

### Objetivo 5 — Equidad en resultados de búsqueda
**Meta:** Algoritmo que garantice visibilidad a lugares con pocas reseñas.  
**Estado:** ✅ Cumplido (HS31)

Sistema de recomendaciones personalizadas que pondera el historial de búsquedas del usuario, la categoría de los lugares y el total de reseñas. Lugares con pocas reseñas tienen mayor peso relativo en el score de recomendación.

---

## 3. Historias de usuario implementadas

| ID | Historia | Estado |
|----|----------|--------|
| HS24 | Recuperación de contraseña por correo | ✅ |
| HS29 | Moderar contenido reportado (panel admin) | ✅ |
| HS30 | Métricas de visibilidad para admin | ✅ |
| HS31 | Recomendaciones personalizadas | ✅ |
| HS32 | Notificaciones de actividad en lugares propios | ✅ |
| — | Registro e inicio de sesión con JWT | ✅ |
| — | Crear y eliminar lugares en el mapa | ✅ |
| — | Reseñas con fotos (Cloudinary) | ✅ |
| — | Favoritos / lugares guardados | ✅ |
| — | Perfil público de usuario | ✅ |
| — | Dark mode / Light mode | ✅ |
| — | Diseño responsive (móvil + desktop) | ✅ |
| — | Reportar reseñas inapropiadas | ✅ |

---

## 4. Decisiones técnicas

### Cambio de MongoDB a MySQL + Prisma
El diseño inicial planteaba MongoDB con Mongoose. Durante el desarrollo se migró a **MySQL + Prisma ORM** por:
- Mayor facilidad para manejar relaciones complejas (lugar ↔ reseña ↔ usuario ↔ categoría)
- Soporte de transacciones para operaciones que afectan múltiples tablas
- Prisma Studio como herramienta de inspección de datos en desarrollo

### Cambio de Leaflet a Mapbox GL
Se migró de Leaflet a **Mapbox GL JS** (`react-map-gl`) para obtener:
- Estilo de mapa personalizado centrado en Zarzal
- Mejor rendimiento en dispositivos móviles
- Marcadores nativos como componentes React con animaciones

### Cloudinary para imágenes
Se eligió **Cloudinary** en lugar de almacenamiento local por:
- El backend puede correr sin disco de almacenamiento propio
- URLs CDN con transformaciones de imagen automáticas
- Plan gratuito suficiente para el volumen del proyecto

### CSS personalizado en lugar de Tailwind
El plan original usaba Tailwind. Se optó por un sistema de **design tokens CSS** propio (`tokens.css`) con variables CSS para soportar dark/light mode de forma nativa sin dependencias adicionales.

---

## 5. Arquitectura final

```
Frontend (React 19 + Vite)
  └── Mapbox GL JS          ← mapa interactivo
  └── Lucide React          ← iconografía
  └── CSS custom tokens     ← dark/light mode

Backend (Node.js + Express)
  └── Prisma ORM            ← acceso a datos
  └── JWT + bcrypt          ← autenticación
  └── Cloudinary SDK        ← firma de uploads
  └── Nodemailer            ← correos de recuperación

Base de datos: MySQL 8
  └── 9 modelos: Usuario, Lugar, Resena, Categoria,
                 Favorito, Reporte, LugarVista,
                 BusquedaLugar, PasswordResetToken
```

---

## 6. Estadísticas del proyecto

- **Commits totales:** 76
- **Ramas:** `main`, `develop` + ramas de feature por desarrollador
- **Archivos de backend:** 20 archivos fuente (controllers, routes, middleware, config)
- **Pantallas frontend:** 6 (Explorer, Detail, AddPlace, Saved, Profile, PublicProfile)
- **Endpoints de API:** 22 endpoints documentados

---

## 7. Limitaciones conocidas

- **Sin paginación en el mapa:** todos los lugares se cargan en una sola petición. Con un volumen alto de datos (>500 lugares) podría impactar el rendimiento.
- **Recomendaciones basadas en búsquedas:** el algoritmo de recomendación requiere historial de búsquedas. Usuarios nuevos ven recomendaciones genéricas.
- **Sin tests automatizados:** el proyecto no cuenta con suite de pruebas unitarias ni de integración. Las funcionalidades fueron verificadas manualmente.
- **Deploy no configurado:** la aplicación funciona en entorno local. No se configuró despliegue en producción (Vercel, Railway, etc.).
- **Sin versión PWA/móvil nativa:** la app es responsive pero no está publicada como PWA ni en tiendas de aplicaciones.

---

## 8. Posibles mejoras futuras

- Paginación o carga progresiva de marcadores en el mapa
- Filtros avanzados (radio de distancia, horario abierto ahora, rango de puntuación)
- Sistema de "me gusta" en reseñas
- Subida de imágenes de portada para lugares
- Compartir lugar (URL directa + Web Share API)
- Integración de Google/Facebook login (OAuth)
- Deploy automatizado con CI/CD (GitHub Actions)
- Tests con Vitest (frontend) y Jest (backend)
- Internacionalización (i18n) para otros municipios

---

## 9. Instrucciones para retomar el proyecto

1. Clonar el repositorio y seguir los pasos del `README.md`
2. La rama activa de desarrollo es `develop`; `main` recibe los merges estables
3. Las variables de entorno necesarias están documentadas en `README.md` (sección *Instalación*)
4. Para inspeccionar la base de datos: `npm run prisma:studio` desde `/backend`
5. Los planes de implementación de historias de usuario están en `docs/superpowers/plans/`

---

*Documento generado al cierre del proyecto — Junio 2026.*

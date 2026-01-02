# Tema WordPress para ASPADIF

## 🎯 Descripción del Proyecto

Este repositorio contiene un tema WordPress personalizado desarrollado específicamente para **ASPADIF** (Asociación sin ánimo de lucro que trabaja con personas con discapacidad intelectual usando el pádel como terapia y vehículo de integración social).

## 📁 Estructura del Proyecto

```
aspadif-theme/
├── style.css                    # Estilos principales y metadata del tema
├── functions.php                # Funcionalidades del tema
├── index.php                    # Template principal
├── header.php                   # Cabecera del sitio
├── footer.php                   # Pie de página
├── sidebar.php                  # Barra lateral
├── single.php                   # Posts individuales
├── page.php                     # Páginas
├── archive.php                  # Archivo de posts
├── search.php                   # Resultados de búsqueda
├── 404.php                      # Página de error
├── comments.php                 # Sistema de comentarios
├── searchform.php               # Formulario de búsqueda
├── editor-style.css             # Estilos para el editor de bloques
├── README.md                    # Documentación del tema
├── INSTALACION.md               # Guía de instalación detallada
├── screenshot.txt               # Placeholder para captura del tema
├── inc/                         # Archivos de funciones
│   ├── customizer.php          # Configuración del Customizer
│   ├── custom-header.php       # Soporte para cabecera personalizada
│   ├── template-tags.php       # Funciones auxiliares de template
│   └── template-functions.php  # Funciones de mejora del tema
├── js/                          # JavaScript
│   ├── navigation.js           # Script de navegación responsive
│   └── customizer.js           # Script para live preview en Customizer
├── template-parts/              # Partes de templates
│   ├── content.php             # Template para posts
│   ├── content-page.php        # Template para páginas
│   ├── content-search.php      # Template para búsqueda
│   └── content-none.php        # Template cuando no hay resultados
├── templates/                   # Templates de página personalizados
│   └── full-width.php          # Template de ancho completo
└── languages/                   # Archivos de traducción
    └── aspadif.pot             # Template de traducción
```

## ✨ Características Principales

### 🎨 Diseño y Apariencia
- **Responsive Design**: Totalmente adaptable a todos los dispositivos
- **Colores personalizables**: A través del Customizer de WordPress
- **Logo personalizable**: Soporte para logo y favicon
- **Cabecera personalizada**: Imagen de cabecera configurable
- **Menú responsive**: Con hamburger menu en móviles

### ♿ Accesibilidad
- **WCAG 2.1 AA compliant**: Cumple estándares de accesibilidad
- **Skip links**: Enlaces de salto para navegación por teclado
- **ARIA labels**: Etiquetas semánticas para lectores de pantalla
- **Contraste optimizado**: Colores con contraste adecuado
- **Soporte para lectores de pantalla**: Textos alternativos y descripciones
- **Modo oscuro**: Soporte automático según preferencias del sistema
- **Movimiento reducido**: Respeta preferencias de animación

### 📱 Funcionalidades
- **Custom Post Types**: 3 tipos de contenido personalizados
  - **Actividades**: Para publicar actividades de pádel y terapia
  - **Equipo**: Para mostrar miembros del equipo
  - **Historias de éxito**: Para compartir testimonios
- **Widget areas**: 4 áreas de widgets (sidebar + 3 footer)
- **Menús**: 2 ubicaciones de menú (principal y footer)
- **Búsqueda**: Sistema de búsqueda integrado
- **Comentarios**: Sistema de comentarios threaded
- **SEO friendly**: Optimizado para motores de búsqueda
- **Editor de bloques**: Compatible con Gutenberg

### 🔧 Características Técnicas
- **WordPress 5.8+**: Compatible con versiones modernas
- **PHP 7.4+**: Código moderno y optimizado
- **HTML5**: Markup semántico
- **CSS3**: Variables CSS, Flexbox, Grid
- **JavaScript ES6**: Código moderno
- **Internacionalización**: Preparado para traducción
- **Child theme ready**: Fácil de extender con child themes

## 🚀 Inicio Rápido

### Requisitos
- WordPress 5.8 o superior
- PHP 7.4 o superior
- MySQL 5.6 o superior

### Instalación

1. **Descargar el tema**:
   ```bash
   git clone <repository-url>
   cd infraestructure/aspadif-theme
   ```

2. **Crear archivo ZIP**:
   ```bash
   zip -r aspadif-theme.zip . -x "*.git*"
   ```

3. **Instalar en WordPress**:
   - Ve a WordPress Admin → Apariencia → Temas
   - Haz clic en "Añadir nuevo" → "Subir tema"
   - Selecciona el archivo ZIP
   - Activa el tema

Para instrucciones detalladas, consulta [INSTALACION.md](aspadif-theme/INSTALACION.md)

## 📖 Documentación

- **[README.md](aspadif-theme/README.md)**: Documentación completa del tema
- **[INSTALACION.md](aspadif-theme/INSTALACION.md)**: Guía paso a paso de instalación
- Comentarios en el código: Todos los archivos están documentados

## 🎨 Personalización

### Colores
El tema utiliza variables CSS que se pueden modificar:

```css
:root {
    --color-primary: #0066CC;      /* Azul principal */
    --color-secondary: #FF6B35;    /* Naranja secundario */
    --color-accent: #4ECDC4;       /* Acento turquesa */
}
```

También se pueden personalizar desde **Apariencia → Personalizar → Colores de ASPADIF**.

### Tipografía
- **Fuente principal**: Sistema (san-serif)
- **Fuente de encabezados**: Georgia (serif)

Se pueden cambiar en `style.css`:
```css
:root {
    --font-primary: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto;
    --font-headings: "Georgia", serif;
}
```

## 🧩 Custom Post Types

### Actividades
```php
URL: /actividades/
Slug: actividad
Soporta: title, editor, thumbnail, excerpt, comments
```

### Equipo
```php
URL: /equipo/
Slug: equipo
Soporta: title, editor, thumbnail
```

### Historias de éxito
```php
URL: /historias/
Slug: historia
Soporta: title, editor, thumbnail, excerpt
```

## 🔌 Plugins Recomendados

### Esenciales
- **Contact Form 7**: Formularios de contacto
- **Yoast SEO**: Optimización SEO
- **Wordfence**: Seguridad

### Opcionales
- **Smush**: Optimización de imágenes
- **WP Super Cache**: Caché
- **UpdraftPlus**: Backups

## 🌐 Navegadores Soportados

- Chrome (últimas 2 versiones)
- Firefox (últimas 2 versiones)
- Safari (últimas 2 versiones)
- Edge (últimas 2 versiones)
- Opera (últimas 2 versiones)

## 🔒 Seguridad

El tema incluye:
- ✅ Validación y sanitización de datos
- ✅ Escape de salida
- ✅ Protección contra XSS
- ✅ Verificación de capacidades
- ✅ Nonces en formularios
- ✅ Sin información de versión expuesta

## 🌍 Internacionalización

- **Text domain**: `aspadif`
- **Traducible**: Todos los strings
- **Formato**: POT/PO/MO
- **Carpeta**: `languages/`

Para crear una traducción:
1. Usa Poedit o similar
2. Abre `languages/aspadif.pot`
3. Traduce los strings
4. Guarda como `aspadif-{locale}.po` (ej: `aspadif-es_ES.po`)
5. Genera el archivo `.mo`

## 🧪 Testing

### Checklist de pruebas
- [ ] Instalación limpia en WordPress
- [ ] Activación del tema sin errores
- [ ] Responsive en móviles/tablets
- [ ] Navegación por teclado
- [ ] Lectura con screen readers
- [ ] Formularios funcionando
- [ ] Custom post types creados
- [ ] Widgets funcionando
- [ ] Menús funcionando
- [ ] Búsqueda funcionando
- [ ] Comentarios funcionando
- [ ] Editor de bloques funcionando
- [ ] Sin errores en consola

## 📊 Rendimiento

El tema está optimizado para:
- ⚡ Carga rápida
- 📦 CSS y JS minificables
- 🖼️ Imágenes responsive
- 🎯 Código limpio y eficiente
- 💾 Sin dependencias externas innecesarias

## 🤝 Contribuir

Este es un tema personalizado para ASPADIF. Para sugerencias o mejoras:

1. Contacta con el equipo de ASPADIF
2. Envía sugerencias a: contacto@aspadif.org
3. Reporta bugs o problemas

## 📄 Licencia

Este tema está licenciado bajo **GNU General Public License v2 or later**.

## 👥 Créditos

- **Desarrollado para**: ASPADIF
- **Sitio web**: https://www.aspadif.org
- **Basado en**: WordPress Theme Standards
- **Iconos**: Dashicons (WordPress core)

## 📞 Soporte

- **Email**: contacto@aspadif.org
- **Web**: https://www.aspadif.org

## 🗺️ Roadmap

### Futuras mejoras (v2.0)
- [ ] Integración con WooCommerce para donaciones
- [ ] Galería de fotos mejorada
- [ ] Calendario de eventos integrado
- [ ] Sistema de voluntarios
- [ ] Área de socios privada
- [ ] Newsletter integrado
- [ ] Más templates de página
- [ ] Page builder compatibility

## 📝 Changelog

### Versión 1.0.0 (2026-01-02)
- ✨ Lanzamiento inicial
- ✨ Diseño responsive completo
- ✨ 3 Custom Post Types (Actividades, Equipo, Historias)
- ✨ Accesibilidad WCAG 2.1 AA
- ✨ Personalización de colores
- ✨ Menús y widgets configurables
- ✨ Soporte completo para WordPress 6.4
- ✨ Editor de bloques integrado
- ✨ Modo oscuro automático
- ✨ Documentación completa

---

## 🎾 Sobre ASPADIF

**ASPADIF** es una asociación sin ánimo de lucro dedicada a trabajar con personas con discapacidad intelectual, utilizando el pádel como terapia y como un vehículo de integración social.

### Misión
Promover la inclusión social y el desarrollo personal de personas con discapacidad intelectual a través del deporte del pádel.

### Valores
- 💙 Inclusión
- 🤝 Solidaridad
- 🎯 Superación
- ❤️ Respeto
- 🏆 Trabajo en equipo

### Contacto
- **Web**: https://www.aspadif.org
- **Email**: contacto@aspadif.org

---

**ASPADIF** - Transformando vidas a través del pádel 🎾❤️

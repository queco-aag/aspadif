# Tema ASPADIF para WordPress

Tema personalizado para ASPADIF - Asociación sin ánimo de lucro que trabaja con personas con discapacidad intelectual usando el pádel como terapia y vehículo de integración social.

## 📋 Descripción

Este tema ha sido diseñado específicamente para ASPADIF.org, con enfoque en:

- **Accesibilidad**: Compatible con WCAG 2.1 AA
- **Responsive Design**: Funciona perfectamente en todos los dispositivos
- **Rendimiento**: Código optimizado y ligero
- **SEO**: Optimizado para motores de búsqueda
- **Multiidioma**: Preparado para traducción

## 🎨 Características

### Funcionalidades principales

- ✅ Soporte completo para el editor de bloques (Gutenberg)
- ✅ Navegación responsive con menú hamburguesa
- ✅ Área de widgets en sidebar y footer (3 columnas)
- ✅ Soporte para logo personalizado
- ✅ Cabecera personalizable
- ✅ Fondo personalizable
- ✅ Colores personalizables desde el Customizer
- ✅ Imágenes destacadas en posts y páginas
- ✅ Breadcrumbs automáticos
- ✅ Comentarios threaded
- ✅ Sistema de búsqueda integrado
- ✅ Páginas de archivo optimizadas

### Custom Post Types

El tema incluye 3 tipos de contenido personalizados:

1. **Actividades** (`actividad`): Para publicar las actividades de pádel y terapia
2. **Equipo** (`equipo`): Para mostrar el equipo de ASPADIF
3. **Historias de éxito** (`historia`): Para compartir historias inspiradoras

### Accesibilidad

- Skip links para navegación por teclado
- ARIA labels en elementos interactivos
- Contraste de colores optimizado
- Soporte para lectores de pantalla
- Textos alternativos en imágenes
- Soporte para modo de alto contraste
- Soporte para preferencia de movimiento reducido
- Soporte para modo oscuro

## 📦 Instalación

### Método 1: Instalación manual

1. Descarga el tema completo
2. Navega a WordPress Admin → Apariencia → Temas
3. Haz clic en "Añadir nuevo" → "Subir tema"
4. Selecciona el archivo ZIP del tema
5. Haz clic en "Instalar ahora"
6. Activa el tema

### Método 2: FTP

1. Descarga el tema completo
2. Descomprime el archivo
3. Sube la carpeta `aspadif-theme` a `/wp-content/themes/` en tu servidor
4. Activa el tema desde WordPress Admin → Apariencia → Temas

## ⚙️ Configuración inicial

### 1. Configurar menús

1. Ve a **Apariencia → Menús**
2. Crea un menú para **Menú principal** y asígnalo a "Primary Menu"
3. Crea un menú para **Pie de página** y asígnalo a "Footer Menu"

### 2. Configurar widgets

1. Ve a **Apariencia → Widgets**
2. Añade widgets a:
   - **Sidebar**: Barra lateral principal
   - **Footer 1, 2, 3**: Tres columnas en el pie de página

### 3. Personalizar colores

1. Ve a **Apariencia → Personalizar → Colores de ASPADIF**
2. Ajusta los colores:
   - **Color primario**: Por defecto #0066CC (azul)
   - **Color secundario**: Por defecto #FF6B35 (naranja)

### 4. Configurar logo y cabecera

1. Ve a **Apariencia → Personalizar**
2. Configura:
   - **Identidad del sitio → Logo**: Sube tu logo
   - **Imagen de cabecera**: Añade una imagen destacada
   - **Fondo**: Personaliza el fondo del sitio

## 🎯 Uso del tema

### Crear actividades

1. Ve a **Actividades → Añadir nueva**
2. Completa:
   - Título de la actividad
   - Descripción completa
   - Imagen destacada
   - Extracto (opcional)

### Añadir miembros del equipo

1. Ve a **Equipo → Añadir nuevo**
2. Completa:
   - Nombre del miembro
   - Biografía/Rol
   - Foto (imagen destacada)

### Publicar historias de éxito

1. Ve a **Historias de éxito → Añadir nueva**
2. Completa:
   - Título de la historia
   - Contenido completo
   - Imagen destacada
   - Extracto breve

## 🎨 Personalización avanzada

### Variables CSS

El tema utiliza variables CSS que puedes personalizar en `style.css`:

```css
:root {
    --color-primary: #0066CC;
    --color-secondary: #FF6B35;
    --color-accent: #4ECDC4;
    --font-primary: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto;
    --font-headings: "Georgia", serif;
}
```

### Child Theme

Para personalizaciones avanzadas, se recomienda crear un child theme:

1. Crea una carpeta `aspadif-child` en `/wp-content/themes/`
2. Crea un archivo `style.css`:

```css
/*
Theme Name: ASPADIF Child
Template: aspadif-theme
*/
```

3. Crea un archivo `functions.php`:

```php
<?php
function aspadif_child_enqueue_styles() {
    wp_enqueue_style('aspadif-parent-style', get_template_directory_uri() . '/style.css');
}
add_action('wp_enqueue_scripts', 'aspadif_child_enqueue_styles');
```

## 📱 Navegación responsive

El tema incluye un menú hamburguesa automático en dispositivos móviles:

- **Desktop** (>768px): Menú horizontal
- **Tablet/Mobile** (≤768px): Menú hamburguesa desplegable

## 🔧 Requisitos del sistema

- **WordPress**: 5.8 o superior
- **PHP**: 7.4 o superior
- **MySQL**: 5.6 o superior (o MariaDB 10.1+)

## 🌐 Navegadores soportados

- Chrome (últimas 2 versiones)
- Firefox (últimas 2 versiones)
- Safari (últimas 2 versiones)
- Edge (últimas 2 versiones)
- Opera (últimas 2 versiones)

## 📄 Estructura de archivos

```
aspadif-theme/
├── style.css                 # Estilos principales y metadata del tema
├── functions.php            # Funciones del tema
├── index.php               # Template principal
├── header.php              # Cabecera
├── footer.php              # Pie de página
├── sidebar.php             # Barra lateral
├── single.php              # Posts individuales
├── page.php                # Páginas
├── archive.php             # Archivos
├── search.php              # Resultados de búsqueda
├── 404.php                 # Página de error
├── comments.php            # Comentarios
├── screenshot.png          # Captura del tema (880x660px)
├── inc/
│   ├── customizer.php      # Opciones del Customizer
│   ├── custom-header.php   # Soporte para cabecera personalizada
│   ├── template-tags.php   # Funciones auxiliares
│   └── template-functions.php
├── js/
│   ├── navigation.js       # JavaScript para navegación
│   └── customizer.js       # JavaScript para Customizer
├── template-parts/
│   ├── content.php         # Template para posts
│   ├── content-page.php    # Template para páginas
│   ├── content-search.php  # Template para búsqueda
│   └── content-none.php    # Sin resultados
└── languages/              # Traducciones
```

## 🔒 Seguridad

El tema incluye medidas de seguridad:

- Validación y sanitización de datos
- Escape de salida
- Nonces en formularios
- Verificación de capacidades de usuario
- Protección contra XSS
- Eliminación de información de versión de WordPress

## 🌍 Internacionalización

El tema está preparado para traducción:

1. Todos los textos usan la función `__()` o `_e()`
2. Text domain: `aspadif`
3. Carpeta para traducciones: `languages/`

### Crear traducción

1. Usa Poedit o similar
2. Genera archivos `.po` y `.mo`
3. Guárdalos en la carpeta `languages/`
4. Nombre: `aspadif-es_ES.po` (ejemplo para español)

## 🐛 Soporte y errores

Para reportar errores o solicitar funcionalidades:

- Sitio web: https://www.aspadif.org
- Email: contacto@aspadif.org

## 📝 Licencia

Este tema está licenciado bajo GNU General Public License v2 o posterior.

## 👥 Créditos

- Desarrollado para ASPADIF
- Basado en las mejores prácticas de WordPress
- Iconos: Dashicons (incluidos en WordPress)

## 📚 Recursos adicionales

- [WordPress Codex](https://codex.wordpress.org/)
- [Theme Developer Handbook](https://developer.wordpress.org/themes/)
- [WordPress Accessibility Handbook](https://make.wordpress.org/accessibility/handbook/)

## 🔄 Changelog

### Versión 1.0.0 (2026-01-02)
- Lanzamiento inicial
- Soporte completo para WordPress 6.4
- Custom Post Types: Actividades, Equipo, Historias
- Diseño responsive
- Accesibilidad mejorada
- Personalización de colores
- Menús y widgets configurables

---

**ASPADIF** - Transformando vidas a través del pádel 🎾❤️

# Guía de Instalación - Tema ASPADIF para WordPress

## 📋 Requisitos previos

Antes de instalar el tema ASPADIF, asegúrate de tener:

1. **WordPress instalado** (versión 5.8 o superior)
2. **PHP 7.4** o superior en tu servidor
3. **Acceso al panel de administración** de WordPress
4. **Permisos de administrador** para instalar temas

## 🚀 Paso 1: Preparar el tema para instalación

### Opción A: Crear archivo ZIP (recomendado)

1. Navega a la carpeta del tema:
   ```bash
   cd /ruta/a/aspadif-theme
   ```

2. Crea un archivo ZIP del tema:
   ```bash
   zip -r aspadif-theme.zip . -x "*.git*" "*.DS_Store" "node_modules/*"
   ```

### Opción B: Usar directamente la carpeta

Si tienes acceso FTP o SSH a tu servidor, puedes subir la carpeta completa.

## 📦 Paso 2: Instalación del tema

### Método 1: Instalación desde WordPress Admin (Recomendado)

1. **Inicia sesión** en tu panel de WordPress (wp-admin)

2. **Navega a Apariencia → Temas**

3. **Haz clic en "Añadir nuevo"** en la parte superior

4. **Haz clic en "Subir tema"**

5. **Haz clic en "Examinar"** y selecciona el archivo `aspadif-theme.zip`

6. **Haz clic en "Instalar ahora"**

7. Espera a que se complete la instalación

8. **Haz clic en "Activar"** para activar el tema

### Método 2: Instalación vía FTP/SFTP

1. **Conecta a tu servidor** usando un cliente FTP (FileZilla, WinSCP, etc.)

2. **Navega a la carpeta de temas** de WordPress:
   ```
   /wp-content/themes/
   ```

3. **Sube la carpeta completa** `aspadif-theme` a esta ubicación

4. **Ve a WordPress Admin → Apariencia → Temas**

5. **Activa el tema ASPADIF**

### Método 3: Instalación vía SSH

Si tienes acceso SSH a tu servidor:

```bash
# Navega a la carpeta de temas
cd /var/www/html/wp-content/themes/

# Copia o sube el tema
# (Ejemplo: usando scp desde tu máquina local)
scp -r /ruta/local/aspadif-theme usuario@servidor:/var/www/html/wp-content/themes/

# O si ya está en el servidor, descomprime el ZIP
unzip aspadif-theme.zip -d aspadif-theme

# Asegúrate de que los permisos sean correctos
chown -R www-data:www-data aspadif-theme
chmod -R 755 aspadif-theme
```

## ⚙️ Paso 3: Configuración inicial

### 3.1 Configurar información básica del sitio

1. Ve a **Ajustes → Generales**
2. Configura:
   - **Título del sitio**: ASPADIF
   - **Descripción**: Tu descripción personalizada
   - **Zona horaria**: España (Madrid)
   - **Idioma**: Español

### 3.2 Configurar enlaces permanentes

1. Ve a **Ajustes → Enlaces permanentes**
2. Selecciona **"Nombre de la entrada"** o **"Estructura personalizada"**
3. Guarda los cambios

### 3.3 Crear y asignar menús

1. Ve a **Apariencia → Menús**

2. **Crear menú principal:**
   - Haz clic en "Crear un menú nuevo"
   - Nombre: "Menú Principal"
   - Marca "Primary Menu" en las ubicaciones
   - Añade páginas al menú
   - Guarda el menú

3. **Crear menú del footer:**
   - Crea otro menú
   - Nombre: "Menú Footer"
   - Marca "Footer Menu" en las ubicaciones
   - Añade enlaces
   - Guarda el menú

### 3.4 Configurar widgets

1. Ve a **Apariencia → Widgets**

2. **Sidebar:**
   - Añade "Buscar"
   - Añade "Categorías"
   - Añade "Entradas recientes"

3. **Footer 1:**
   - Añade "Texto" con información de contacto

4. **Footer 2:**
   - Añade "Menú de navegación" o "Páginas"

5. **Footer 3:**
   - Añade "Texto" con redes sociales o información adicional

### 3.5 Personalizar el tema

1. Ve a **Apariencia → Personalizar**

2. **Identidad del sitio:**
   - Sube un logo (recomendado: 400x100px)
   - Sube un icono de sitio/favicon (512x512px)

3. **Colores de ASPADIF:**
   - Configura el color primario (por defecto: #0066CC)
   - Configura el color secundario (por defecto: #FF6B35)

4. **Imagen de cabecera:**
   - Sube una imagen de cabecera (recomendado: 1920x400px)
   - Imagen relacionada con ASPADIF y pádel

5. **Fondo:**
   - Configura color de fondo o imagen si lo deseas

6. **Haz clic en "Publicar"** para guardar todos los cambios

## 📄 Paso 4: Crear contenido inicial

### 4.1 Crear páginas básicas

Crea las siguientes páginas esenciales:

1. **Inicio** (si usas una página estática como portada)
   - Ve a **Páginas → Añadir nueva**
   - Título: "Inicio"
   - Publica la página

2. **Sobre nosotros**
   - Información sobre ASPADIF
   - Misión y visión

3. **Actividades**
   - Descripción de las actividades que realizan

4. **Equipo**
   - Presentación del equipo

5. **Contacto**
   - Información de contacto
   - Puedes usar un plugin de formularios (Contact Form 7, WPForms)

6. **Política de privacidad**
   - WordPress puede generar una automáticamente

### 4.2 Configurar página de inicio

1. Ve a **Ajustes → Lectura**

2. Selecciona:
   - **"Una página estática"**
   - **Página de inicio**: Selecciona "Inicio"
   - **Página de entradas**: Crea o selecciona "Blog" o "Noticias"

3. Guarda los cambios

### 4.3 Añadir contenido a Custom Post Types

El tema incluye 3 tipos de contenido personalizados:

#### Actividades
1. Ve a **Actividades → Añadir nueva**
2. Añade título, descripción, imagen destacada
3. Publica

#### Equipo
1. Ve a **Equipo → Añadir nuevo**
2. Añade nombre, biografía, foto
3. Publica

#### Historias de éxito
1. Ve a **Historias de éxito → Añadir nueva**
2. Añade historia inspiradora
3. Publica

## 🔌 Paso 5: Plugins recomendados (opcional)

Para mejorar la funcionalidad del sitio:

### Esenciales
- **Contact Form 7** o **WPForms**: Formularios de contacto
- **Yoast SEO**: Optimización SEO
- **Wordfence Security**: Seguridad

### Opcionales
- **Smush**: Optimización de imágenes
- **WP Super Cache** o **W3 Total Cache**: Caché
- **Akismet**: Anti-spam en comentarios
- **UpdraftPlus**: Copias de seguridad
- **Classic Editor**: Si prefieres el editor clásico

## 🎨 Paso 6: Personalización avanzada (opcional)

### Crear un Child Theme

Para personalizaciones que sobrevivan a actualizaciones:

1. Crea una carpeta `aspadif-child` en `/wp-content/themes/`

2. Crea `style.css`:
```css
/*
Theme Name: ASPADIF Child
Template: aspadif-theme
Version: 1.0.0
*/
```

3. Crea `functions.php`:
```php
<?php
function aspadif_child_enqueue_styles() {
    wp_enqueue_style('aspadif-parent-style', 
        get_template_directory_uri() . '/style.css');
    wp_enqueue_style('aspadif-child-style',
        get_stylesheet_directory_uri() . '/style.css',
        array('aspadif-parent-style'),
        wp_get_theme()->get('Version')
    );
}
add_action('wp_enqueue_scripts', 'aspadif_child_enqueue_styles');
```

4. Activa el child theme desde **Apariencia → Temas**

## ✅ Paso 7: Verificación final

Antes de lanzar el sitio, verifica:

- [ ] El tema está activo y funciona correctamente
- [ ] Los menús se muestran correctamente
- [ ] Las páginas básicas están creadas
- [ ] Los widgets están configurados
- [ ] El logo y favicon están cargados
- [ ] Los colores están personalizados
- [ ] El contenido de ejemplo está publicado
- [ ] Los enlaces permanentes funcionan
- [ ] El sitio es responsive (prueba en móvil)
- [ ] Los formularios de contacto funcionan
- [ ] No hay errores en la consola del navegador

## 🔧 Solución de problemas comunes

### El tema no se activa
- Verifica que la versión de PHP sea compatible (≥7.4)
- Asegúrate de que WordPress esté actualizado (≥5.8)
- Revisa los permisos de archivos (755 para carpetas, 644 para archivos)

### Los menús no aparecen
- Ve a **Apariencia → Menús**
- Asegúrate de asignar el menú a "Primary Menu" o "Footer Menu"
- Verifica que el menú tenga elementos

### Las imágenes no se muestran
- Verifica que la carpeta `wp-content/uploads/` tenga permisos de escritura
- Asegúrate de que las imágenes estén correctamente subidas
- Regenera las miniaturas con un plugin como "Regenerate Thumbnails"

### Errores 404 en páginas
- Ve a **Ajustes → Enlaces permanentes**
- Simplemente haz clic en "Guardar cambios" para regenerar las reglas

### El sitio se ve roto en móviles
- Limpia la caché del navegador
- Limpia la caché del plugin de caché si usas uno
- Verifica con las herramientas de desarrollador del navegador

## 📞 Soporte

Si necesitas ayuda adicional:

- **Email**: contacto@aspadif.org
- **Web**: https://www.aspadif.org

## 🎉 ¡Listo!

Tu tema ASPADIF está instalado y configurado. Ahora puedes empezar a añadir contenido y personalizar el sitio según las necesidades de ASPADIF.

---

**ASPADIF** - Transformando vidas a través del pádel 🎾❤️

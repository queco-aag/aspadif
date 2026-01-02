# Cómo Crear un Paquete ZIP del Tema ASPADIF

## 📦 Crear el archivo ZIP para instalación

Para instalar el tema en WordPress, necesitas crear un archivo ZIP. Aquí tienes varias opciones:

### Opción 1: Usando comando ZIP (Linux/Mac/WSL)

```bash
# Navega al directorio del repositorio
cd /ruta/a/infraestructure

# Crea el archivo ZIP excluyendo archivos innecesarios
zip -r aspadif-theme.zip aspadif-theme/ \
    -x "*.git*" \
    -x "*.DS_Store" \
    -x "*node_modules/*" \
    -x "*.txt"

# El archivo aspadif-theme.zip estará listo para instalar
```

### Opción 2: Usando 7-Zip (Windows)

1. Descarga e instala 7-Zip desde https://www.7-zip.org/
2. Navega a la carpeta `aspadif-theme`
3. Haz clic derecho en la carpeta
4. Selecciona 7-Zip → Añadir al archivo...
5. Nombre: `aspadif-theme.zip`
6. Formato: ZIP
7. Haz clic en OK

### Opción 3: Manualmente (Windows/Mac/Linux)

1. Abre el explorador de archivos
2. Navega a la carpeta que contiene `aspadif-theme`
3. Haz clic derecho en la carpeta `aspadif-theme`
4. Selecciona "Comprimir" o "Enviar a → Carpeta comprimida"
5. Renombra el archivo a `aspadif-theme.zip`

### Opción 4: Desde GitHub (recomendado para distribución)

Si el repositorio está en GitHub:

1. Ve a la página del repositorio en GitHub
2. Haz clic en "Code" → "Download ZIP"
3. Descomprime el archivo descargado
4. Navega a la carpeta `aspadif-theme`
5. Comprime solo esta carpeta siguiendo una de las opciones anteriores

## 📋 Contenido del ZIP

El archivo ZIP debe contener la siguiente estructura:

```
aspadif-theme.zip
└── aspadif-theme/
    ├── style.css
    ├── functions.php
    ├── index.php
    ├── header.php
    ├── footer.php
    ├── sidebar.php
    ├── single.php
    ├── page.php
    ├── archive.php
    ├── search.php
    ├── 404.php
    ├── comments.php
    ├── searchform.php
    ├── editor-style.css
    ├── README.md
    ├── INSTALACION.md
    ├── inc/
    ├── js/
    ├── template-parts/
    ├── templates/
    └── languages/
```

## ✅ Verificar el ZIP

Antes de instalar, verifica que:

1. ✅ El ZIP contiene la carpeta `aspadif-theme/` en la raíz
2. ✅ Dentro hay un archivo `style.css` con la metadata del tema
3. ✅ Todos los archivos PHP están incluidos
4. ✅ Las carpetas `inc/`, `js/`, `template-parts/`, `templates/`, `languages/` están presentes
5. ✅ El tamaño del archivo es razonable (< 5MB para este tema básico)

## 🚀 Instalar el tema en WordPress

Una vez creado el ZIP:

1. **Accede a WordPress Admin**
   - URL: `http://tu-sitio.com/wp-admin`

2. **Ve a Apariencia → Temas**

3. **Haz clic en "Añadir nuevo"**

4. **Haz clic en "Subir tema"**

5. **Selecciona el archivo `aspadif-theme.zip`**

6. **Haz clic en "Instalar ahora"**

7. **Espera a que se complete la instalación**

8. **Haz clic en "Activar"**

## 🔧 Solución de problemas

### Error: "El paquete no contiene un tema"

**Causa**: La estructura del ZIP es incorrecta.

**Solución**: Asegúrate de que el ZIP tenga esta estructura:
```
aspadif-theme.zip
└── aspadif-theme/
    └── style.css (y otros archivos)
```

NO debe ser:
```
aspadif-theme.zip
└── style.css (directamente)
```

### Error: "Tamaño de archivo excede el límite"

**Causa**: El límite de subida de PHP es bajo.

**Soluciones**:
1. **Aumentar el límite en php.ini**:
   ```ini
   upload_max_filesize = 10M
   post_max_size = 10M
   ```

2. **O usar FTP** para subir directamente:
   - Descomprime el ZIP
   - Sube la carpeta `aspadif-theme` a `/wp-content/themes/`
   - Activa el tema desde WordPress Admin

### Error: "El tema está roto"

**Causa**: Falta el archivo `style.css` o tiene errores.

**Solución**: Verifica que `style.css` esté en la raíz de la carpeta del tema y tenga la metadata correcta.

## 📚 Recursos adicionales

Para más información, consulta:
- [README.md](README.md) - Documentación del tema
- [INSTALACION.md](INSTALACION.md) - Guía completa de instalación

## 💡 Consejo profesional

Para desarrollo y pruebas, es más rápido usar FTP/SFTP para subir directamente la carpeta del tema. El método ZIP es mejor para:
- Distribución del tema
- Instalación en sitios donde no tienes acceso FTP
- Compartir con clientes o usuarios finales

---

¿Listo para instalar? Crea tu ZIP y sigue la [Guía de Instalación](INSTALACION.md) para configurar todo.

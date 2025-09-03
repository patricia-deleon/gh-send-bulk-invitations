# Script de Automatización para Invitaciones a Organizaciones de GitHub

Este script de Bash te permite invitar a múltiples usuarios a una organización de GitHub de forma masiva, usando la GitHub CLI y la API de GitHub. Es ideal para agilizar la adición de miembros a equipos o proyectos.

## Requisitos

Antes de ejecutar el script, asegúrate de tener lo siguiente:

1.  **GitHub CLI (`gh`):** La interfaz de línea de comandos oficial de GitHub. Si no la tienes, instálala siguiendo las instrucciones en [cli.github.com](https://cli.github.com/).

2.  **Autenticación en GitHub CLI:** Debes estar autenticado con una cuenta que tenga permisos de `administrador` en la organización. Para hacerlo, abre tu terminal y ejecuta:
    ```bash
    gh auth login --scopes admin:org
    ```
    Sigue las instrucciones en pantalla para iniciar sesión a través del navegador.

## Uso

Sigue estos sencillos pasos para usar el script:

### Paso 1: Configurar los archivos

1. **Configuar la organización:** En el archivo `enviar_invitaciones.sh` configurar el nombre de la organización.
   ```
   ORG_NAME="IngSoft-FIS-2025-2"
   ```
   
2.  **Agregar los usuarios:** En el archivo `usuarios.txt` añade los nombres de usuario de GitHub, uno por línea.
    
    **Ejemplo de `usuarios.txt`:**
    
    ```
    usuario1
    usuario2
    usuario3
    ```
    
### Paso 2: Ejecutar el script

1.  **Dale permisos de ejecución:** Abre tu terminal, navega al directorio donde guardaste los archivos y ejecuta el siguiente comando:
    
    ```bash
    chmod +x enviar_invitaciones.sh
    ```
    
2.  **Ejecuta el script:** Ahora puedes ejecutar el script con el siguiente comando:
    
    ```bash
    ./enviar_invitaciones.sh
    ```
    
El script te proporcionará retroalimentación sobre cada usuario, indicando si la invitación fue exitosa o si hubo algún error.

---

### Resolución de Problemas Comunes

* **Error `syntax error: unexpected end of file`:** Asegúrate de que la línea `EOF` al final del script esté completamente sola, sin espacios ni tabulaciones.
* **El script no procesa todos los usuarios:** Esto suele ocurrir si el archivo `usuarios.txt` fue creado en un sistema Windows. El script ya está diseñado para manejar esto, pero si el problema persiste, revisa el archivo con un editor de texto avanzado.
* **Error `gh: HTTP 403`:** Esto significa que tu cuenta no tiene los permisos necesarios. Asegúrate de haberte autenticado con el `scope` `admin:org` (ver la sección de **Requisitos**).

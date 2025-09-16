# drupalcamp-2025-drush-utilities
Algunos ficheros útiles para la implementación de drush en tu entorno local de desarrollo.

## Para entornos que utilizan DDev
Copia el archivo bash_aliases en tu proyecto, en el directorio de configuración de .ddev, en la ruta 
```
./.ddev/homeadditions/.bash_aliases
```
Esto te permitirá usar el autocomplete de drush desde dentro del contenedor de PHP (ddev ssh).

## Para entornos que utilizan docker-compose
En tu servicio de PHP, elimina el atributo de imagen y sustituyelo por:
```
php:
  build: .
...
```
Copia al mismo nivel que tu fichero docker-compose el archivo Dockerfile y lanza docker-compose up --build. 
Esto configurará la variable $PATH automáticamente para utilizar el comando drush desde cualquier lugar del contenedor de PHP, y te permitirá usar el autocomplete de drush desde dentro del contenedor de PHP.

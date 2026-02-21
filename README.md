# Nombre del proyecto

## Descripcion del proyecto
Plantilla para nuevos proyectos

## How to use

### Usando bash y script sh
```bash
mkdir my-new-project
cd my-new-project
source ./init-project.sh
```

### Makefile
El proyecto incluye un `Makefile` para gestionar el entorno de desarrollo y los paquetes.
Los comandos más importantes son:

```bash
# inicializa el proyecto (crea entorno conda, configura poetry, instala dependencias)
make init

# comprueba que las herramientas necesarias (conda) estén disponibles
make check-tools

# sincroniza el nombre del entorno con el nombre del directorio del proyecto
make rewrite-env

# crea el entorno conda según environment.yml
make create-env

# inicializa poetry dentro del entorno
make poetry-init

# configura pyproject.toml para modo paquete false
make ensure-package-mode

# instala dependencias usando poetry dentro del entorno conda
make install

# muestra información del entorno de poetry
make info

# elimina el entorno conda generado (limpieza)
make clean
```

> Para ejecutar cualquiera de los objetivos, simplemente sitúese en la raíz del proyecto y ejecute `make <objetivo>`.

Por ejemplo:

```bash
cd /home/jaime/source/prueba
make init
```
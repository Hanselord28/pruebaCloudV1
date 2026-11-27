================================================================

GUÍA RÁPIDA: GIT Y GITHUB DESDE CONSOLA (LINUX)

================================================================



1. CONFIGURACIÓN EN UNA MÁQUINA NUEVA (Solo se hace una vez)

----------------------------------------------------------------

# Instalar Git y GitHub CLI (elige según tu distribución)

Ubuntu/Debian:  sudo apt update && sudo apt install git gh

Arch/CachyOS:   sudo pacman -S git github-cli



# Configurar tu identidad en Git

git config --global user.name "TuNombreUsuario"

git config --global user.email "tu_correo@ejemplo.com"



# (Opcional) Usar 'main' como rama principal por defecto

git config --global init.defaultBranch main



# Vincular tu cuenta de GitHub en la consola

gh auth login

  -> Selecciona: GitHub.com > HTTPS (o SSH) > Login with a web browser





2. CREAR UN REPOSITORIO EN LOCAL

----------------------------------------------------------------

# Entrar a la carpeta del proyecto (o crearla primero con mkdir)

cd ruta/de/tu/proyecto



# Inicializar Git y hacer el primer commit

git init

git add .

git commit -m "Commit inicial"





3. CREAR EL REPOSITORIO EN GITHUB Y HACER EL PRIMER PUSH

----------------------------------------------------------------

# Crea el repo en GitHub, enlaza 'origin' y sube tu código

gh repo create nombre-del-repo --public --source=. --remote=origin --push



# Nota: Cambia '--public' por '--private' si quieres que sea privado.





4. FLUJO DIARIO: SUBIR NUEVOS CAMBIOS (PUSH)

----------------------------------------------------------------

git status                          # Ver archivos modificados (opcional)

git add .                           # Preparar todos los cambios

git commit -m "Mensaje del cambio"  # Guardar los cambios en local

git push                            # Subir los cambios a GitHub

========================================================================================================================================

================================================================================

         GUIA PASO A PASO: COMANDOS ESENCIALES PARA CONTENEDORES DOCKER

================================================================================



Esta guia organiza los comandos mas utiles de Docker siguiendo el ciclo de vida

completo de un contenedor: desde la preparacion de imagenes hasta la limpieza

del sistema.



--------------------------------------------------------------------------------

PASO 1: VERIFICACION E INFORMACION DEL SISTEMA

--------------------------------------------------------------------------------

Antes de empezar, verifica que Docker este instalado y funcionando correctamente.



1. Ver la version instalada de Docker:

   docker --version



2. Ver informacion detallada del sistema (contenedores, imagenes, almacenamiento):

   docker info



3. Ver el espacio en disco utilizado por Docker:

   docker system df





--------------------------------------------------------------------------------

PASO 2: GESTION DE IMAGENES (LA BASE DE TUS CONTENEDORES)

--------------------------------------------------------------------------------

Un contenedor siempre nace a partir de una imagen.



1. Buscar una imagen publica en Docker Hub:

   docker search <nombre_imagen>

   Ejemplo: docker search nginx



2. Descargar una imagen (si omites la etiqueta, descarga "latest"):

   docker pull <imagen>:<etiqueta>

   Ejemplo: docker pull node:22-alpine



3. Listar todas las imagenes descargadas en tu equipo:

   docker images



4. Construir una imagen propia a partir de un Dockerfile en la carpeta actual:

   docker build -t <nombre_imagen>:<etiqueta> .

   Ejemplo: docker build -t mi-app:1.0 .



5. Eliminar una imagen que ya no necesites:

   docker rmi <nombre_o_id_imagen>





--------------------------------------------------------------------------------

PASO 3: CREACION Y EJECUCION DE CONTENEDORES

--------------------------------------------------------------------------------

El comando "docker run" crea e inicia un contenedor en un solo paso.



1. Ejecutar un contenedor basico (bloquea la terminal):

   docker run <imagen>



2. Ejecutar en segundo plano (modo detached - libera tu terminal):

   docker run -d <imagen>



3. Asignar un nombre personalizado al contenedor:

   docker run -d --name <mi_contenedor> <imagen>



4. Mapear puertos (Puerto de tu PC : Puerto interno del contenedor):

   docker run -d -p 8080:80 --name mi_web nginx



5. Pasar variables de entorno (muy comun en bases de datos y apps):

   docker run -d -e USUARIO=admin -e CLAVE=1234 <imagen>



6. Conectar un volumen o carpeta local para guardar datos persistentes:

   docker run -d -v <volumen_o_ruta_local>:<ruta_en_contenedor> <imagen>

   Ejemplo: docker run -d -v mi_volumen:/var/lib/mysql mariadb



7. Abrir un contenedor en modo interactivo (entrar directo a su terminal):

   docker run -it <imagen> bash

   (Nota: En imagenes Alpine, usa "sh" en lugar de "bash")



8. Crear un contenedor temporal que se borra automaticamente al detenerse:

   docker run --rm -it alpine sh



9. EJEMPLO COMPLETO COMBINADO:

   docker run -d --name mi_db -p 3306:3306 -e MARIADB_ROOT_PASSWORD=root -v db_datos:/var/lib/mysql --restart always mariadb:11





--------------------------------------------------------------------------------

PASO 4: MONITOREO Y DIAGNOSTICO

--------------------------------------------------------------------------------

Una vez creados, usa estos comandos para vigilar su estado y detectar errores.



1. Listar contenedores que estan corriendo actualmente:

   docker ps



2. Listar TODOS los contenedores (incluidos los detenidos):

   docker ps -a



3. Ver los registros (logs) de un contenedor:

   docker logs <nombre_o_id>



4. Ver los logs en tiempo real (presiona Ctrl + C para salir):

   docker logs -f <nombre_o_id>



5. Ver solo las ultimas 50 lineas de los logs:

   docker logs --tail 50 <nombre_o_id>



6. Monitorear consumo de CPU, memoria RAM y red en tiempo real:

   docker stats



7. Ver los procesos que corren dentro de un contenedor:

   docker top <nombre_o_id>



8. Ver los puertos mapeados de un contenedor:

   docker port <nombre_o_id>



9. Inspeccionar toda la configuracion interna (IP, redes, volumenes, variables):

   docker inspect <nombre_o_id>





--------------------------------------------------------------------------------

PASO 5: USO E INTERACCION CON CONTENEDORES EN EJECUCION

--------------------------------------------------------------------------------

Comandos para trabajar dentro de un contenedor que ya esta encendido.



1. Entrar a la terminal interactiva de un contenedor activo:

   docker exec -it <nombre_o_id> bash

   (Para contenedores basados en Alpine Linux, usa "sh"):

   docker exec -it <nombre_o_id> sh



2. Ejecutar un comando puntual sin abrir una sesion interactiva:

   docker exec <nombre_o_id> ls -la /app



3. Copiar un archivo desde tu computadora HACIA el contenedor:

   docker cp ./archivo_local.txt <nombre_o_id>:/ruta/destino/



4. Copiar un archivo DESDE el contenedor hacia tu computadora:

   docker cp <nombre_o_id>:/ruta/origen/archivo.txt ./





--------------------------------------------------------------------------------

PASO 6: ADMINISTRACION DEL CICLO DE VIDA

--------------------------------------------------------------------------------

Controla el encendido, apagado y comportamiento de tus contenedores.



1. Detener un contenedor de forma ordenada:

   docker stop <nombre_o_id>



2. Volver a iniciar un contenedor que estaba detenido:

   docker start <nombre_o_id>



3. Reiniciar un contenedor:

   docker restart <nombre_o_id>



4. Detener forzosamente un contenedor que no responde:

   docker kill <nombre_o_id>



5. Pausar y reanudar los procesos de un contenedor:

   docker pause <nombre_o_id>

   docker unpause <nombre_o_id>



6. Cambiar el nombre de un contenedor:

   docker rename <nombre_actual> <nombre_nuevo>



7. Actualizar la politica de reinicio de un contenedor ya creado:

   docker update --restart always <nombre_o_id>





--------------------------------------------------------------------------------

PASO 7: GESTION DE REDES Y VOLUMENES

--------------------------------------------------------------------------------

Para comunicar contenedores entre si y proteger sus datos.



-- VOLUMENES --

1. Listar volumenes:             docker volume ls

2. Crear un volumen:             docker volume create <nombre_volumen>

3. Eliminar un volumen:          docker volume rm <nombre_volumen>



-- REDES --

1. Listar redes:                 docker network ls

2. Crear una red privada:        docker network create <nombre_red>

3. Conectar contenedor a red:    docker network connect <nombre_red> <contenedor>

4. Eliminar una red:             docker network rm <nombre_red>





--------------------------------------------------------------------------------

PASO 8: ELIMINACION Y LIMPIEZA DEL SISTEMA

--------------------------------------------------------------------------------

Manten tu equipo limpio eliminando contenedores y recursos que ya no usas.



1. Eliminar un contenedor (debe estar detenido primero):

   docker rm <nombre_o_id>



2. Forzar la eliminacion de un contenedor aunque este corriendo:

   docker rm -f <nombre_o_id>



3. Eliminar un contenedor junto con sus volumenes anonimos asociados:

   docker rm -v <nombre_o_id>



4. Eliminar TODOS los contenedores detenidos de una sola vez:

   docker container prune



5. Eliminar imagenes sin etiqueta o sin uso:

   docker image prune



6. Eliminar volumenes que ningun contenedor esta usando (CUIDADO: borra datos):

   docker volume prune



7. LIMPIEZA PROFUNDA (borra contenedores detenidos, redes sin uso e imagenes

   no utilizadas por ningun contenedor):

   docker system prune -a





--------------------------------------------------------------------------------

PASO 9: BONUS - COMANDOS RAPIDOS DE DOCKER COMPOSE

--------------------------------------------------------------------------------

Si administras multiples contenedores con un archivo "docker-compose.yml":



1. Construir y levantar todos los servicios en segundo plano:

   docker compose up -d --build



2. Ver estado de los servicios del proyecto:

   docker compose ps



3. Ver logs en vivo de un servicio:

   docker compose logs -f <nombre_servicio>



4. Entrar a la terminal de un servicio:

   docker compose exec <nombre_servicio> sh



5. Detener y eliminar contenedores y redes (conserva los datos/volumenes):

   docker compose down



6. Detener y eliminar TODO, incluyendo los volumenes (reinicio desde cero):

   docker compose down -v



================================================================================

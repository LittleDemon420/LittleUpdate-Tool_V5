<div align="center">

# Little Update Tool 🐉⚡

### **CLI Manager para Actualizaciones de Kali Linux**

*Herramienta ligera de automatización, mantenimiento y reparación para sistemas Kali Linux.*

![Version](https://img.shields.io/badge/Version-V5-blue?style=for-the-badge)
![Linux](https://img.shields.io/badge/Linux-Kali-557C94?style=for-the-badge&logo=kalilinux&logoColor=white)
![Bash](https://img.shields.io/badge/Language-Bash-black?style=for-the-badge&logo=gnu-bash)

<p align="center">
  <a href="https://square-union-8bc2.littleldemon420.workers.dev/" target="_blank">
    <img src="https://raw.githubusercontent.com/LittleDemon420/LittleDemon420/main/assets/little-suite-btn.svg" alt="Visitar Little Suite - Web Oficial" width="460" />
  </a>
</p>

<!-- Banner -->
<!-- <img src="assets/banner.png" alt="Little Update Tool Banner" width="100%"> -->

</div>

---

# 📖 Descripción

**Little Update Tool** es una herramienta de interfaz de línea de comandos (CLI) desarrollada en **Bash** para facilitar la administración, actualización y mantenimiento de sistemas **Kali Linux**.

Centraliza en un único panel las tareas más habituales relacionadas con **APT**, permitiendo actualizar repositorios, instalar paquetes pendientes, reparar dependencias, limpiar archivos innecesarios y consultar información del sistema sin necesidad de recordar múltiples comandos.

Su interfaz de estilo **retro/ASCII** ofrece un menú intuitivo pensado para administradores de sistemas, profesionales de ciberseguridad, estudiantes y usuarios habituales de Kali Linux.

---

# ✨ Características

- 🚀 Actualización rápida de repositorios.
- 📦 Actualización de paquetes instalados.
- ⬆️ Full Upgrade del sistema.
- 🔧 Reparación automática de paquetes dañados.
- 🧹 Limpieza profunda de paquetes y caché.
- 💾 Consulta del uso del almacenamiento.
- 📊 Dashboard con información del sistema.
- 💻 Interfaz CLI ligera, rápida e intuitiva.

---

# 🛠 Funciones Principales

| Función | Descripción |
|---------|-------------|
| **Sincronizar Repositorios** | Ejecuta `apt update`. |
| **Actualizar Paquetes** | Ejecuta `apt upgrade`. |
| **Pack Estándar** | Ejecuta `apt update && apt upgrade -y`. |
| **Kali Full Upgrade** | Ejecuta `apt full-upgrade -y`. |
| **Reparar Paquetes Rotos** | Ejecuta `dpkg --configure -a` para reparar paquetes pendientes. |
| **Limpieza Profunda** | Ejecuta `autoremove` y `autoclean`. |
| **Ver Almacenamiento** | Muestra el uso de discos mediante `df -h`. |
| **Credenciales** | Información del desarrollador y del proyecto. |
| **Salir** | Finaliza la aplicación. |

---

# 📊 Funciones Destacadas

## 🚀 Gestión de Actualizaciones

Mantén Kali Linux completamente actualizado mediante accesos rápidos.

- Sincronizar repositorios.
- Actualizar paquetes.
- Upgrade estándar.
- Full Upgrade.

---

## 🔧 Reparación del Sistema

Permite solucionar problemas habituales relacionados con APT y DPKG.

- Reparación de paquetes rotos.
- Configuración de paquetes pendientes.
- Recuperación rápida del gestor de paquetes.

---

## 🧹 Mantenimiento

Herramientas para mantener el sistema limpio y optimizado.

- Eliminación de dependencias innecesarias.
- Limpieza de caché de paquetes.
- Liberación de espacio en disco.

---

## 📈 Dashboard del Sistema

Consulta información relevante antes de realizar cualquier mantenimiento.

- Kernel instalado.
- Usuario activo.
- Dirección IP.
- Sistema operativo.
- Estado general del sistema.

---

# 📋 Requisitos

| Requisito | Valor |
|-----------|-------|
| Sistema Operativo | Kali Linux |
| Shell | Bash |
| Gestor de paquetes | APT |
| Privilegios | Root (sudo) |

---

# 🚀 Instalación

1. Descarga **LittleUpdate-Tool_V5.sh**.
2. Dale permisos de ejecución.

```bash
chmod +x LittleUpdate-Tool_V5.sh
```

3. Ejecuta el script como **root** o utilizando **sudo**.

```bash
sudo ./LittleUpdate-Tool_V5.sh
```

---

# 💻 Uso

Una vez iniciado aparecerá un menú interactivo desde el que podrás:

- Actualizar repositorios.
- Actualizar paquetes.
- Ejecutar Full Upgrade.
- Reparar paquetes dañados.
- Limpiar el sistema.
- Consultar el almacenamiento.
- Visualizar información del sistema.

Todo ello desde una única ventana de terminal.

---

# ⚠️ Advertencias

> [!WARNING]
> **Este programa debe ejecutarse con privilegios de administrador (root o sudo)** para realizar modificaciones sobre el sistema.

### Actualizaciones

Algunas operaciones pueden tardar varios minutos dependiendo de:

- La velocidad de Internet.
- La cantidad de paquetes disponibles.
- El rendimiento del equipo.

### Full Upgrade

La opción **Kali Full Upgrade** puede instalar, actualizar o eliminar paquetes para resolver dependencias.

Se recomienda guardar el trabajo antes de ejecutarla.

### Limpieza

La limpieza profunda eliminará:

- Caché de paquetes descargados.
- Dependencias que ya no sean necesarias.

---

# 📌 Recomendaciones

- Ejecuta primero **Actualizar Repositorios** antes de instalar paquetes.
- Mantén Kali Linux actualizado con frecuencia.
- Reinicia el sistema después de un **Full Upgrade** importante.
- Utiliza la limpieza periódicamente para liberar espacio en disco.

---

# 📸 Capturas

<img width="673" height="504" alt="Captura de pantalla 2026-04-25 210720" src="https://github.com/user-attachments/assets/f411eb3e-8726-4ac0-a2f8-ec8e344a6ac5" />

---

# 📝 Changelog

## V5

### Nuevo

- Nuevo panel de control interactivo.
- Dashboard con información del sistema.
- Menú optimizado.
- Reparación automática de paquetes.
- Limpieza profunda integrada.

### Mejorado

- Mayor velocidad en las operaciones.
- Mejor organización del menú.
- Compatibilidad con versiones recientes de Kali Linux.

### Corregido

- Corrección de errores menores.
- Mejor gestión de comandos APT.

---

# 📄 Licencia

Este proyecto se distribuye con fines educativos y de automatización para sistemas basados en Debian, especialmente **Kali Linux**.

---

<div align="center">

⭐ **Si este proyecto te resulta útil, considera darle una estrella al repositorio.**

</div>

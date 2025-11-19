# Terraform para Aprovisionamiento de Machine Learning en Azure

Este módulo contiene la configuración de Terraform para desplegar recursos de Machine Learning en Microsoft Azure. La infraestructura está diseñada para ser desplegada en múltiples entornos con configuraciones específicas para cada uno.

## Estructura de Archivos

### `main.tf`
Contiene la definición principal de los recursos de Azure:
- **Resource Groups**: Gestión de grupos de recursos por entorno
- **Storage Accounts**: Cuentas de almacenamiento con redundancia LRS y TLS 1.2
- **Application Insights**: Para monitoreo y telemetría
- **Key Vault**: Para gestión segura de secretos
- **Machine Learning Workspace**: Espacio de trabajo para proyectos de ML

### `variables.tf`
Define las variables de entrada necesarias para la configuración:
- `name_rg`: Prefijo para el nombre del Resource Group
- `name_stac`: Prefijo para el nombre de la cuenta de almacenamiento
- `name_kv`: Prefijo para el nombre del Key Vault
- `name_appinsights`: Prefijo para el nombre de Application Insights
- `name_ml`: Prefijo para el nombre del Workspace de Machine Learning

### `locals.tf`
Contiene configuraciones locales y valores por defecto:
- Nombres base para recursos
- Región central definida
- Etiquetas estándar para los recursos
- Configuración de entornos (actualmente solo 'utec' en Central US)

### `outputs.tf`
Define las salidas del despliegue:
- **Almacenamiento**:
  - IDs de las cuentas de almacenamiento
  - Nombres de las cuentas de almacenamiento
- **Machine Learning Workspace**:
  - IDs de los espacios de trabajo de ML
  - Workspace IDs de los espacios de trabajo de ML

## Configuración de Entornos

La infraestructura está configurada para desplegarse en el entorno:
- **utec**: Central US

## Recursos Implementados

- **Resource Groups**: Gestión de recursos agrupados
- **Storage Accounts**: Almacenamiento con redundancia LRS y TLS 1.2
- **Application Insights**: Monitoreo de aplicaciones
- **Key Vault**: Almacenamiento seguro de secretos
- **Machine Learning Workspace**: Configuración básica para proyectos de ML

## Requisitos

- Terraform >= 1.0.0
- Cuenta de Azure con los permisos necesarios
- CLI de Azure configurada localmente
- Proveedor de Azure configurado (azurerm)


### Variables requeridas

| Variable | Descripción | Ejemplo |
|----------|-------------|---------|
| `name_rg` | Prefijo para el Resource Group | `mi-rg` |
| `name_stac` | Prefijo para la cuenta de almacenamiento | `micuenta` |
| `name_kv` | Prefijo para el Key Vault | `miclave` |
| `name_appinsights` | Prefijo para Application Insights | `miappinsights` |
| `name_ml` | Prefijo para el Workspace de ML | `miworkspace` |

## Notas

- Todos los recursos incluyen etiquetas estándar para facilitar la gestión
- La configuración actual está preparada para un solo entorno (utec)
- Se recomienda revisar y ajustar las SKUs y configuraciones según los requisitos específicos
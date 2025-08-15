# 🧵 Módulo Sui: Tienda de Ropa Inteligente

Este módulo en Move para Sui representa una tienda de ropa donde cada prenda es un objeto único en la blockchain. Permite **crear, modificar, duplicar y transferir camisas y pantalones** con atributos específicos, todo mediante funciones invocables y transacciones programables.

## ❓ Problemática que resuelve

En el desarrollo de dApps sobre Sui, modelar productos como activos únicos con lógica comercial es complejo. Este módulo resuelve:

- 📦 **Trazabilidad de cada prenda**: Cada objeto tiene identidad única (has key)
- 🔄 **Gestión dinámica del inventario**: Puedes actualizar stock, precios y disponibilidad
- 💸 **Promociones verificables**: Aplicar descuentos como transacciones reales
- 🧍‍♂ **Personalización programable**: Talla, color, tipo, largo, etc.

## 🧩 Estructuras del módulo

### 👕 Camisa
\\\move
public struct Camisa has key {
    id: sui::object::UID,
    nombre: string::String,
    precio: u64,
    stock: u8,
    disponible: bool,
    talla: string::String,
    color: string::String,
}
\\\

### 👖 Pantalon
\\\move
public struct Pantalon has key {
    id: sui::object::UID,
    nombre: string::String,
    precio: u64,
    stock: u8,
    disponible: bool,
    largo: u8,
    tipo: string::String,
}
\\\

## ⚙️ Funciones invocables

### 🛍 Creación
\\\ move
public entry fun crear_camisa(..., ctx: &mut TxContext)
public entry fun crear_pantalon(..., ctx: &mut TxContext)
\\\

### 🔁 Transferencia
\\\ move
public entry fun transferir_camisa(camisa: Camisa, recipient: address)
public entry fun transferir_pantalon(pantalon: Pantalon, recipient: address)
\\\

### 💸 Lógica comercial
\\\move
public fun aplicar_descuento(precio: u64, porcentaje: u8): u64
public fun hay_stock(stock: u8): bool
\\\

### 🧾 Visualización
\\\ move
public fun mostrar_camisa(camisa: &Camisa)
public fun mostrar_pantalon(pantalon: &Pantalon)
\\\

## 🔧 Funciones adicionales
\\\move
public entry fun actualizar_precio_camisa(camisa: &mut Camisa, nuevo_precio: u64)
public entry fun actualizar_stock_camisa(camisa: &mut Camisa, nuevo_stock: u8)
public entry fun marcar_no_disponible(camisa: &mut Camisa)
public entry fun duplicar_camisa(original: &Camisa, ctx: &mut TxContext)
public fun comparar_precios(p1: u64, p2: u64): u64
public fun generar_descripcion(camisa: &Camisa): string::String
\\\

## 🧪 Comandos de prueba (CLI)

### Crear camisa
\\\ash
sui client call \
  --package <package_id> \
  --module tienda \
  --function crear_camisa \
  --args "Camisa Blanca" 5000 10 true "M" "Blanco" \
  --gas-budget 100000000
\\\

### Transferir camisa
\\\ash
sui client call \
  --package <package_id> \
  --module tienda \
  --function transferir_camisa \
  --args <object_id> <recipient_address> \
  --gas-budget 100000000
\\\

### Aplicar descuento
\\\ash
sui client call \
  --package <package_id> \
  --module tienda \
  --function aplicar_descuento \
  --args 5000 20 \
  --gas-budget 100000000
\\\

## 📦 Notas finales

Este módulo demuestra:

✅ Dominio del lenguaje Move y el modelo de objetos en Sui  
✅ Diseño de lógica comercial descentralizada  
✅ Compatibilidad con transacciones programables  
✅ Extensibilidad para nuevos tipos de prendas o funciones

Ideal para portafolio, certificación, integración en dApps comerciales o como base para marketplaces NFT con atributos dinámicos.

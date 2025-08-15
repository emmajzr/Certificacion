module tienda::tienda {
    use std::string;
    use std::debug;

    public struct Camisa has key {
        id: sui::object::UID,
        nombre: string::String,
        precio: u64,
        stock: u8,
        disponible: bool,
        talla: string::String,
        color: string::String,
    }

    public struct Pantalon has key {
        id: sui::object::UID,
        nombre: string::String,
        precio: u64,
        stock: u8,
        disponible: bool,
        largo: u8,
        tipo: string::String,
    }

    public entry fun crear_camisa(
        nombre: string::String,
        precio: u64,
        stock: u8,
        disponible: bool,
        talla: string::String,
        color: string::String,
        ctx: &mut sui::tx_context::TxContext
    ) {
        let id = sui::object::new(ctx);
        let camisa = Camisa {
            id,
            nombre,
            precio,
            stock,
            disponible,
            talla,
            color,
        };
        sui::transfer::transfer(camisa, sui::tx_context::sender(ctx));
    }

    public entry fun crear_pantalon(
        nombre: string::String,
        precio: u64,
        stock: u8,
        disponible: bool,
        largo: u8,
        tipo: string::String,
        ctx: &mut sui::tx_context::TxContext
    ) {
        let id = sui::object::new(ctx);
        let pantalon = Pantalon {
            id,
            nombre,
            precio,
            stock,
            disponible,
            largo,
            tipo,
        };
        sui::transfer::transfer(pantalon, sui::tx_context::sender(ctx));
    }

    public entry fun transferir_camisa(camisa: Camisa, recipient: address) {
        sui::transfer::transfer(camisa, recipient);
    }

    public entry fun transferir_pantalon(pantalon: Pantalon, recipient: address) {
        sui::transfer::transfer(pantalon, recipient);
    }

    public fun aplicar_descuento(precio: u64, porcentaje: u8): u64 {
        let descuento = (precio * (porcentaje as u64)) / 100;
        precio - descuento
    }

    public fun hay_stock(stock: u8): bool {
        stock > 0
    }

    public fun mostrar_camisa(camisa: &Camisa) {
        debug::print(&camisa.nombre);
        debug::print<u64>(&camisa.precio);
        debug::print<u8>(&camisa.stock);
        debug::print<bool>(&camisa.disponible);
        debug::print(&camisa.talla);
        debug::print(&camisa.color);
    }

    public fun mostrar_pantalon(pantalon: &Pantalon) {
        debug::print(&pantalon.nombre);
        debug::print<u64>(&pantalon.precio);
        debug::print<u8>(&pantalon.stock);
        debug::print<bool>(&pantalon.disponible);
        debug::print<u8>(&pantalon.largo);
        debug::print(&pantalon.tipo);
    }

    public entry fun actualizar_precio_camisa(camisa: &mut Camisa, nuevo_precio: u64) {
        camisa.precio = nuevo_precio;
    }

    public entry fun actualizar_stock_camisa(camisa: &mut Camisa, nuevo_stock: u8) {
        camisa.stock = nuevo_stock;
    }

    public entry fun marcar_no_disponible(camisa: &mut Camisa) {
        camisa.disponible = false;
    }

    public entry fun duplicar_camisa(original: &Camisa, ctx: &mut sui::tx_context::TxContext) {
        let nuevo_id = sui::object::new(ctx);
        let copia = Camisa {
            id: nuevo_id,
            nombre: original.nombre,
            precio: original.precio,
            stock: original.stock,
            disponible: original.disponible,
            talla: original.talla,
            color: original.color,
        };
        sui::transfer::transfer(copia, sui::tx_context::sender(ctx));
    }

    public fun comparar_precios(p1: u64, p2: u64): u64 {
        if (p1 > p2) { p1 } else { p2 }
    }

    public fun generar_descripcion(camisa: &Camisa): string::String {
    let mut descripcion = string::utf8(b"Camisa: ");
    string::append(&mut descripcion, camisa.nombre);
    string::append(&mut descripcion, string::utf8(b" - Talla "));
    string::append(&mut descripcion, camisa.talla);
    string::append(&mut descripcion, string::utf8(b" - Color "));
    string::append(&mut descripcion, camisa.color);
    descripcion
    }
}

CREATE TABLE order_items (
    order_num INTEGER NOT NULL,
    order_item INTEGER NOT NULL,
    prod_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    item_price NUMERIC(10, 2) NOT NULL,

    PRIMARY KEY (order_num, order_item),

    CONSTRAINT fk_product
        FOREIGN KEY (prod_id)
        REFERENCES products (prod_id)
        ON DELETE CASCADE
);


/*
order_num (Llave Foránea/Parte de Llave Compuesta): El número de la orden a la que pertenece este renglón.
order_item (Parte de Llave Compuesta): El número de línea dentro de esa orden específica (por ejemplo: línea 1, línea 2, etc.).
prod_id (Llave Foránea): El producto que se está comprando en esta línea.
quantity: Cantidad de piezas compradas de ese producto.
item_price: El precio al que se vendió el artículo en ese momento (puede diferir del precio actual en Products debido a descuentos o promociones).
*/

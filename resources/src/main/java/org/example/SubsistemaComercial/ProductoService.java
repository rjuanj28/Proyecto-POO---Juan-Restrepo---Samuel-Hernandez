package org.example.SubsistemaComercial;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class ProductoService {

    @Autowired
    private ProductoRepository productoRepository;

    public List<Producto> getAllProducts() {
        return productoRepository.findAll();
    }

    public Optional<Producto> getProductById(Integer id){
        return productoRepository.findById(id);
    }

    public Producto saveProducto(Producto producto){
        return productoRepository.save(producto);
    }

    public Producto crearProducto(String nombre, String descripcion, String fechaLanzamiento,
                                  double precio, int stock, Categoria categoria) {

        if (nombre == null || nombre.isEmpty()) {
            throw new IllegalArgumentException("El nombre es obligatorio");
        }
        if (precio < 0) {
            throw new IllegalArgumentException("El precio no puede ser negativo");
        }
        if (stock < 0) {
            throw new IllegalArgumentException("El stock no puede ser negativo");
        }
        if (categoria == null) {
            throw new IllegalArgumentException("La categoría es obligatoria");
        }

        Producto nuevo = new Producto(null, nombre, descripcion, fechaLanzamiento, precio, stock, categoria);

        return productoRepository.save(nuevo);
    }

    public Producto updateProductInfo(Integer id, Producto nuevaInfoProducto){
        return productoRepository.findById(id).map(producto -> {
            if (nuevaInfoProducto.getPrecio() >= 0) {
                producto.setPrecio(nuevaInfoProducto.getPrecio());
            }
            if (nuevaInfoProducto.getStock() >= 0) {
                producto.setStock(nuevaInfoProducto.getStock());
            }
            if (nuevaInfoProducto.getNombre() != null && !nuevaInfoProducto.getNombre().isEmpty()) {
                producto.setNombre(nuevaInfoProducto.getNombre());
            }
            if (nuevaInfoProducto.getDescripcion() != null) {
                producto.setDescripcion(nuevaInfoProducto.getDescripcion());
            }
            if (nuevaInfoProducto.getFechaLanzamiento() != null) {
                producto.setFechaLanzamiento(nuevaInfoProducto.getFechaLanzamiento());
            }
            if (nuevaInfoProducto.getCategoria() != null) {
                producto.setCategoria(nuevaInfoProducto.getCategoria());
            }
            return productoRepository.save(producto);
        }).orElse(null);
    }

    public boolean deleteProductInfo(Integer id){
        if(productoRepository.existsById(id)){
            productoRepository.deleteById(id);
            return true;
        } else {
            return false;
        }
    }

}

package org.example.SubsistemaComercial;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CategoriaService {

    @Autowired
    private CategoriaRepository categoriaRepository;

    public List<Categoria> getAllCategorias() {
        return categoriaRepository.findAll();
    }

    public Categoria saveCategoria(Categoria categoria) {
        if (categoria.getNombre() == null || categoria.getNombre().isEmpty()) {
            throw new IllegalArgumentException("El nombre de la categoría es obligatorio");
        }
        return categoriaRepository.save(categoria);
    }

    public Optional<Categoria> getCategoriaById(Integer id) {
        return categoriaRepository.findById(id);
    }

    public Categoria updateCategoriaInfo(Integer id, Categoria nuevaInfo) {
        return categoriaRepository.findById(id).map(categoria -> {
            if (nuevaInfo.getNombre() != null && !nuevaInfo.getNombre().isEmpty())
                categoria.setNombre(nuevaInfo.getNombre());
            if (nuevaInfo.getDescripcion() != null)
                categoria.setDescripcion(nuevaInfo.getDescripcion());
            return categoriaRepository.save(categoria);
        }).orElse(null);
    }

    public boolean deleteCategoria(Integer id) {
        if (categoriaRepository.existsById(id)) {
            categoriaRepository.deleteById(id);
            return true;
        }
        return false;
    }
}

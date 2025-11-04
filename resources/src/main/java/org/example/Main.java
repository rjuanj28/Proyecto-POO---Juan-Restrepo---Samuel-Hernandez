package org.example;

import org.example.GestionContenido.Usuario;
import org.example.GestionContenido.UsuarioService;
import org.example.SubsistemaComercial.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.context.annotation.Bean;
import org.springframework.boot.SpringApplication;

import java.util.List;
import java.util.Optional;
import java.util.Scanner;

@SpringBootApplication
public class Main {

    private static Usuario usuarioActivo = null;

    public static void main(String[] args) {
        SpringApplication.run(Main.class, args);
        System.out.println("¡Bienvenido a Cabrita Sakura!");
    }

    @Bean
    public CommandLineRunner run(ProductoService productoService, CategoriaService categoriaService,
                                 UsuarioService usuarioService) {
        return args -> {
            Scanner sc = new Scanner(System.in);
            boolean running = true;

            while (running) {
                System.out.println("\n--- MENÚ PRINCIPAL ---");
                if (usuarioActivo == null) {
                    System.out.println("1. Registrar usuario");
                    System.out.println("2. Iniciar sesión");
                    System.out.println("0. Salir");
                    int opcion = leerInt(sc, "Seleccione una opción: ", 0, 2);

                    switch (opcion) {
                        case 1 -> registrarUsuario(sc, usuarioService);
                        case 2 -> login(sc, usuarioService);
                        case 0 -> running = false;
                    }
                } else {
                    System.out.println("Usuario activo: " + usuarioActivo.getNombre());
                    System.out.println("1. Usuarios");
                    System.out.println("2. Productos");
                    System.out.println("3. Categorías");
                    System.out.println("0. Cerrar sesión / Salir");
                    int opcion = leerInt(sc, "Seleccione una opción: ", 0, 3);

                    switch (opcion) {
                        case 1 -> menuUsuarios(sc, usuarioService);
                        case 2 -> menuProductos(sc, productoService, categoriaService);
                        case 3 -> menuCategorias(sc, categoriaService);
                        case 0 -> usuarioActivo = null;
                    }
                }
            }
            sc.close();
        };
    }

    // -------------------- VALIDACIONES --------------------
    private static int leerInt(Scanner sc, String mensaje, int min, int max) {
        int valor;
        while (true) {
            System.out.print(mensaje);
            try {
                valor = Integer.parseInt(sc.nextLine());
                if (valor < min || valor > max) {
                    System.out.println("Ingrese un valor entre " + min + " y " + max);
                } else break;
            } catch (NumberFormatException e) {
                System.out.println("Entrada inválida, ingrese un número.");
            }
        }
        return valor;
    }

    private static double leerDouble(Scanner sc, String mensaje) {
        double valor;
        while (true) {
            System.out.print(mensaje);
            try {
                valor = Double.parseDouble(sc.nextLine());
                break;
            } catch (NumberFormatException e) {
                System.out.println("Entrada inválida, ingrese un número decimal.");
            }
        }
        return valor;
    }

    // -------------------- USUARIOS --------------------
    private static void registrarUsuario(Scanner sc, UsuarioService usuarioService) {
        System.out.print("Nombre: ");
        String nombre = sc.nextLine();
        System.out.print("Email: ");
        String email = sc.nextLine();
        int password = leerInt(sc, "Password (número entero): ", 0, Integer.MAX_VALUE);

        Usuario nuevo = new Usuario(0, nombre, email, "Cliente", "Activo", password);
        usuarioService.saveUser(nuevo);
        System.out.println("Usuario registrado correctamente: " + nombre);
    }

    private static void login(Scanner sc, UsuarioService usuarioService) {
        System.out.print("Email: ");
        String email = sc.nextLine();
        int password = leerInt(sc, "Password (número entero): ", 0, Integer.MAX_VALUE);

        Optional<Usuario> userOpt = usuarioService.getAllUsers().stream()
                .filter(u -> u.getEmail().equals(email) && u.getPasswordHash() == password)
                .findFirst();

        if (userOpt.isPresent()) {
            usuarioActivo = userOpt.get();
            System.out.println("Bienvenido, " + usuarioActivo.getNombre());
        } else {
            System.out.println("Credenciales inválidas.");
        }
    }

    private static void menuUsuarios(Scanner sc, UsuarioService usuarioService) {
        System.out.println("--- MENÚ USUARIOS ---");
        System.out.println("1. Listar usuarios");
        System.out.println("0. Volver al menú principal");
        int opcion = leerInt(sc, "Seleccione una opción: ", 0, 1);

        if (opcion == 1) {
            usuarioService.getAllUsers().forEach(System.out::println);
        }
    }

    // -------------------- PRODUCTOS --------------------
    private static void menuProductos(Scanner sc, ProductoService productoService, CategoriaService categoriaService) {
        boolean menu = true;
        while (menu) {
            System.out.println("\n--- MENÚ PRODUCTOS ---");
            System.out.println("1. Crear producto");
            System.out.println("2. Listar productos");
            System.out.println("3. Actualizar producto");
            System.out.println("4. Eliminar producto");
            System.out.println("0. Volver al menú principal");
            int opcion = leerInt(sc, "Seleccione una opción: ", 0, 4);

            switch (opcion) {
                case 1 -> crearProducto(sc, productoService, categoriaService);
                case 2 -> productoService.getAllProducts().forEach(System.out::println);
                case 3 -> actualizarProducto(sc, productoService, categoriaService);
                case 4 -> eliminarProducto(sc, productoService);
                case 0 -> menu = false;
            }
        }
    }

    private static void crearProducto(Scanner sc, ProductoService productoService, CategoriaService categoriaService) {
        System.out.print("Nombre del producto: ");
        String nombre = sc.nextLine();
        System.out.print("Descripción: ");
        String descripcion = sc.nextLine();
        System.out.print("Fecha de lanzamiento: ");
        String fecha = sc.nextLine();
        double precio = leerDouble(sc, "Precio: ");
        int stock = leerInt(sc, "Stock: ", 0, Integer.MAX_VALUE);

        List<Categoria> categorias = categoriaService.getAllCategorias();
        if (categorias.isEmpty()) {
            System.out.println("No hay categorías disponibles. Primero crea una categoría.");
            return;
        }

        System.out.println("Seleccione categoría:");
        categorias.forEach(c -> System.out.println(c.getId() + ". " + c.getNombre()));
        int catId = leerInt(sc, "Id categoría: ", 1, categorias.size());
        Categoria categoria = categorias.stream().filter(c -> c.getId() == catId).findFirst().orElse(null);

        if (categoria == null) {
            System.out.println("Categoría inválida.");
            return;
        }

        Producto p = new Producto(0, nombre, descripcion, fecha, precio, stock, categoria);
        productoService.saveProducto(p);
        System.out.println("Producto creado: " + p);
    }

    private static void actualizarProducto(Scanner sc, ProductoService productoService, CategoriaService categoriaService) {
        productoService.getAllProducts().forEach(System.out::println);
        int id = leerInt(sc, "Ingrese el ID del producto a actualizar: ", 1, Integer.MAX_VALUE);
        Optional<Producto> pOpt = productoService.getProductById(id);
        if (pOpt.isPresent()) {
            Producto p = pOpt.get();
            System.out.print("Nuevo nombre (" + p.getNombre() + "): ");
            String nombre = sc.nextLine();
            System.out.print("Nueva descripción (" + p.getDescripcion() + "): ");
            String descripcion = sc.nextLine();
            System.out.print("Nueva fecha lanzamiento (" + p.getFechaLanzamiento() + "): ");
            String fecha = sc.nextLine();
            double precio = leerDouble(sc, "Nuevo precio (" + p.getPrecio() + "): ");
            int stock = leerInt(sc, "Nuevo stock (" + p.getStock() + "): ", 0, Integer.MAX_VALUE);

            List<Categoria> categorias = categoriaService.getAllCategorias();
            categorias.forEach(c -> System.out.println(c.getId() + ". " + c.getNombre()));
            int catId = leerInt(sc, "Id categoría: ", 1, categorias.size());
            Categoria categoria = categorias.stream().filter(c -> c.getId() == catId).findFirst().orElse(null);

            Producto nuevo = new Producto(
                    p.getId(),
                    nombre.isEmpty() ? p.getNombre() : nombre,
                    descripcion.isEmpty() ? p.getDescripcion() : descripcion,
                    fecha.isEmpty() ? p.getFechaLanzamiento() : fecha,
                    precio >= 0 ? precio : p.getPrecio(),
                    stock >= 0 ? stock : p.getStock(),
                    categoria != null ? categoria : p.getCategoria()
            );

            productoService.updateProductInfo(id, nuevo);
            System.out.println("Producto actualizado: " + nuevo);
        } else {
            System.out.println("Producto no encontrado.");
        }
    }

    private static void eliminarProducto(Scanner sc, ProductoService productoService) {
        productoService.getAllProducts().forEach(System.out::println);
        int id = leerInt(sc, "Ingrese el ID del producto a eliminar: ", 1, Integer.MAX_VALUE);
        if (productoService.deleteProductInfo(id)) {
            System.out.println("Producto eliminado correctamente.");
        } else {
            System.out.println("No se pudo eliminar el producto.");
        }
    }

    // -------------------- CATEGORÍAS --------------------
    private static void menuCategorias(Scanner sc, CategoriaService categoriaService) {
        boolean menu = true;
        while (menu) {
            System.out.println("\n--- MENÚ CATEGORÍAS ---");
            System.out.println("1. Crear categoría");
            System.out.println("2. Listar categorías");
            System.out.println("3. Actualizar categoría");
            System.out.println("4. Eliminar categoría");
            System.out.println("0. Volver al menú principal");
            int opcion = leerInt(sc, "Seleccione una opción: ", 0, 4);

            switch (opcion) {
                case 1 -> crearCategoria(sc, categoriaService);
                case 2 -> listarCategorias(categoriaService);
                case 3 -> actualizarCategoria(sc, categoriaService);
                case 4 -> eliminarCategoria(sc, categoriaService);
                case 0 -> menu = false;
            }
        }
    }

    private static void crearCategoria(Scanner sc, CategoriaService categoriaService) {
        System.out.print("Nombre categoría: ");
        String nombre = sc.nextLine();
        System.out.print("Descripción categoría: ");
        String desc = sc.nextLine();

        try {
            Categoria c = new Categoria(0, nombre, desc);
            categoriaService.saveCategoria(c);
            System.out.println("Categoría creada: " + c);
        } catch (IllegalArgumentException e) {
            System.out.println("Error: " + e.getMessage());
        }
    }

    private static void listarCategorias(CategoriaService categoriaService) {
        List<Categoria> categorias = categoriaService.getAllCategorias();
        if (categorias.isEmpty()) {
            System.out.println("No hay categorías registradas.");
        } else {
            categorias.forEach(System.out::println);
        }
    }

    private static void actualizarCategoria(Scanner sc, CategoriaService categoriaService) {
        listarCategorias(categoriaService);
        System.out.print("Ingrese el ID de la categoría a actualizar: ");
        int id = Integer.parseInt(sc.nextLine());

        Optional<Categoria> cOpt = categoriaService.getCategoriaById(id);
        if (cOpt.isPresent()) {
            Categoria c = cOpt.get();
            System.out.print("Nuevo nombre (" + c.getNombre() + "): ");
            String nombre = sc.nextLine();
            System.out.print("Nueva descripción (" + c.getDescripcion() + "): ");
            String desc = sc.nextLine();

            Categoria nuevo = new Categoria(c.getId(),
                    nombre.isEmpty() ? c.getNombre() : nombre,
                    desc.isEmpty() ? c.getDescripcion() : desc);

            categoriaService.updateCategoriaInfo(id, nuevo);
            System.out.println("Categoría actualizada: " + nuevo);
        } else {
            System.out.println("Categoría no encontrada.");
        }
    }

    private static void eliminarCategoria(Scanner sc, CategoriaService categoriaService) {
        listarCategorias(categoriaService);
        System.out.print("Ingrese el ID de la categoría a eliminar: ");
        int id = Integer.parseInt(sc.nextLine());
        if (categoriaService.deleteCategoria(id)) {
            System.out.println("Categoría eliminada correctamente.");
        } else {
            System.out.println("No se pudo eliminar la categoría.");
        }
    }

}

import util.Conexion;

public class Main {
    public static void main(String[] args) throws Exception {
        Conexion.iniciarBD();
        System.out.println("¡Conectado y tablas creadas correctamente!");
    }
}

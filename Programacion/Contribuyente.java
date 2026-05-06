package es.ejemplo.clasecontribuyente;

public class Contribuyente {
    private final double ingreso;
    private final int hijos;

    int Nombre;
    String Hola;

    String EntornosRama2;


    public Contribuyente(double ingreso, int hijos) {
        this.ingreso = ingreso;
        this.hijos = hijos;
    }

    public double calcularIrpf() {
        double impuestos = 0;

        if (ingreso > 9800) {
            double tramo = Math.min(ingreso, 16000) - 9800;
            impuestos += tramo * 0.20;
        }

        if (ingreso > 16000) {
            double tramo = Math.min(ingreso, 32000) - 16000;
            impuestos += tramo * 0.33;
        }

        if (ingreso > 32000) {
            double tramo = Math.min(ingreso, 50000) - 32000;
            impuestos += tramo * 0.40;
        }

        if (ingreso > 50000) {
            double tramo = ingreso - 50000;
            impuestos += tramo * 0.54;
        }

        double desgravacion = hijos * 2500;
        impuestos -= desgravacion;

        if (impuestos < 0) {
            impuestos = 0;
        }

        return impuestos;
    }
}

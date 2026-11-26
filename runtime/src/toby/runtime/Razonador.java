package toby.runtime;

import jetbrains.mps.scope.ListScope;
import jetbrains.mps.scope.Scope;
import org.jetbrains.mps.openapi.language.SProperty;
import org.jetbrains.mps.openapi.language.SReferenceLink;
import org.jetbrains.mps.openapi.model.SModel;
import org.jetbrains.mps.openapi.model.SNode;
import org.jetbrains.mps.openapi.persistence.PersistenceFacade;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Simulación y búsqueda sobre los nodos editados en la Sandbox de MPS. */
public final class Razonador {
    private static final String REFERENCIA_CATALOGO =
            "r:58f919b0-8710-4cc4-b26c-2dc6594e8c5b(co.compiladores.toby.catalogo)";

    private Razonador() {}

    private enum Atributo {
        ENERGIA("energía"), PANCITA_LLENA("Pancita llena"), PORCIONES("porciones"),
        SALUD("salud"), FELICIDAD("felicidad");

        private final String etiqueta;

        Atributo(String etiqueta) {
            this.etiqueta = etiqueta;
        }
    }

    private record Estado(int energia, int pancita, int porciones, int salud, int felicidad) {
        int valor(Atributo atributo) {
            return switch (atributo) {
                case ENERGIA -> energia;
                case PANCITA_LLENA -> pancita;
                case PORCIONES -> porciones;
                case SALUD -> salud;
                case FELICIDAD -> felicidad;
            };
        }

        @Override
        public String toString() {
            return "Energía %d | Pancita llena %d | Porciones %d | Salud %d | Felicidad %d"
                    .formatted(energia, pancita, porciones, salud, felicidad);
        }
    }

    private record Condicion(Atributo atributo, boolean minimo, int umbral) {
        boolean cumple(Estado estado) {
            int valor = estado.valor(atributo);
            return minimo ? valor >= umbral : valor <= umbral;
        }

        String incumplimiento(Estado estado) {
            return atributo.etiqueta + " está en " + estado.valor(atributo)
                    + ", se requiere " + (minimo ? "al menos " : "como máximo ") + umbral;
        }
    }

    private record Accion(String nombre, List<Condicion> requisitos, long[] cambios) {
        String bloqueo(Estado estado) {
            for (Condicion requisito : requisitos) {
                if (!requisito.cumple(estado)) {
                    return requisito.incumplimiento(estado);
                }
            }
            return estado.porciones + cambios[Atributo.PORCIONES.ordinal()] < 0
                    ? "no hay porciones suficientes" : null;
        }

        Estado aplicar(Estado estado) {
            int energia = ajustar(estado.energia + cambios[Atributo.ENERGIA.ordinal()]);
            int pancita = ajustar(estado.pancita + cambios[Atributo.PANCITA_LLENA.ordinal()]);
            int felicidad = ajustar(estado.felicidad + cambios[Atributo.FELICIDAD.ordinal()]);
            int salud = ajustar(estado.salud + cambios[Atributo.SALUD.ordinal()]);
            int porciones = (int) (estado.porciones + cambios[Atributo.PORCIONES.ordinal()]);
            int cambioSalud = 0;
            if (energia < 30 || pancita <= 20) {
                cambioSalud = -10;
            } else if (energia >= 60 && pancita >= 70 && felicidad >= 70) {
                cambioSalud = 15;
            }
            return new Estado(energia, pancita, porciones, ajustar(salud + cambioSalud), felicidad);
        }
    }

    private record Conteo(int accion, int cantidad) {}
    private record Problema(String nombre, Estado inicio, List<Accion> acciones,
                            List<Integer> rutina, List<Conteo> conteos, List<Condicion> metas) {}
    private record Clave(Estado estado, List<Integer> conteos) {}
    private record Camino(Clave clave, Camino anterior, int accion) {}

    public static String reporte(SNode modelo) {
        try {
            boolean soloMeta = modelo.getConcept().getName().equals("PlanDeCuidado");
            SNode configuracion = soloMeta ? catalogo(modelo) : modelo;
            List<SNode> rutinas = soloMeta ? List.of() : hijos(modelo, "rutina", 0);
            Problema problema = leer(modelo, configuracion, rutinas);
            return rutinas.isEmpty() ? planificar(problema) : evaluar(problema);
        } catch (IllegalArgumentException fallo) {
            return "Modelo inválido: " + fallo.getMessage() + "\n";
        }
    }

    public static boolean reponePorciones(SNode efecto) {
        return atributo(efecto) == Atributo.PORCIONES && entero(efecto, "cambio") > 0;
    }

    public static Scope alcancePlan(SNode plan) {
        return ListScope.forNamedElements(hijos(catalogo(plan), "acciones", 0));
    }

    private static SNode catalogo(SNode contexto) {
        SModel modelo = contexto.getModel();
        if (modelo != null && modelo.getRepository() != null) {
            SModel catalogo = PersistenceFacade.getInstance().createModelReference(REFERENCIA_CATALOGO)
                    .resolve(modelo.getRepository());
            if (catalogo != null) {
                for (SNode raiz : catalogo.getRootNodes()) {
                    if (raiz.getConcept().getName().equals("ModeloMascota")) {
                        return raiz;
                    }
                }
            }
        }
        throw new IllegalArgumentException("MPS no pudo cargar el catálogo de acciones de Toby");
    }

    private static String planificar(Problema problema) {
        StringBuilder reporte = new StringBuilder("TOBY | ").append(problema.nombre).append("\n\n")
                .append("Estado inicial: ").append(problema.inicio).append("\n");
        return reportarBusqueda(problema, reporte, "Plan mínimo");
    }

    private static String evaluar(Problema problema) {
        Estado estado = problema.inicio;
        int[] conteos = new int[problema.acciones.size()];
        StringBuilder reporte = new StringBuilder("TOBY | ").append(problema.nombre).append("\n\n")
                .append("Estado inicial: ").append(estado).append("\n\nRutina propuesta\n");
        String bloqueo = null;
        for (int i = 0; i < problema.rutina.size(); i++) {
            int indice = problema.rutina.get(i);
            Accion accion = problema.acciones.get(indice);
            bloqueo = accion.bloqueo(estado);
            reporte.append(i + 1).append(". ").append(accion.nombre).append(" | ");
            if (bloqueo != null) {
                reporte.append("BLOQUEO: ").append(bloqueo).append("\n");
                break;
            }
            estado = accion.aplicar(estado);
            conteos[indice]++;
            reporte.append(estado).append("\n");
        }
        reporte.append("\nEstado alcanzado: ").append(estado).append("\n");
        if (bloqueo == null) {
            List<String> faltas = new ArrayList<>();
            for (Conteo meta : problema.conteos) {
                int actual = conteos[meta.accion];
                if (actual != meta.cantidad) {
                    faltas.add(problema.acciones.get(meta.accion).nombre + ": " + actual
                            + " ejecuciones, se requieren exactamente " + meta.cantidad);
                }
            }
            for (Condicion meta : problema.metas) {
                if (!meta.cumple(estado)) {
                    faltas.add(meta.incumplimiento(estado));
                }
            }
            if (faltas.isEmpty()) {
                return reporte.append("\nResultado: CUMPLE LA META\n").toString();
            }
            reporte.append("\nResultado: META INCUMPLIDA\n");
            faltas.forEach(falta -> reporte.append("- ").append(falta).append("\n"));
        }
        return reportarBusqueda(problema, reporte, "Alternativa mínima");
    }

    private static String reportarBusqueda(Problema problema, StringBuilder reporte, String titulo) {
        Camino encontrado = buscar(problema);
        if (encontrado == null) {
            return reporte.append("\nNo existe una rutina que cumpla la meta.\n").toString();
        }
        if (encontrado.anterior == null) {
            return reporte.append("\nLa meta ya se cumple en el estado inicial (0 pasos).\n").toString();
        }
        List<String> alternativa = new ArrayList<>();
        for (Camino paso = encontrado; paso.anterior != null; paso = paso.anterior) {
            alternativa.add(problema.acciones.get(paso.accion).nombre);
        }
        Collections.reverse(alternativa);
        return reporte.append("\n").append(titulo).append(" (").append(alternativa.size()).append(" pasos): ")
                .append(String.join(" → ", alternativa)).append("\n")
                .append("Estado final del plan: ").append(encontrado.clave.estado).append("\n").toString();
    }

    private static Camino buscar(Problema problema) {
        int[] limites = new int[problema.acciones.size()];
        Arrays.fill(limites, -1);
        for (Conteo meta : problema.conteos) {
            int anterior = limites[meta.accion];
            if (anterior >= 0 && anterior != meta.cantidad) {
                return null;
            }
            limites[meta.accion] = meta.cantidad;
        }

        ArrayDeque<Camino> pendientes = new ArrayDeque<>();
        Set<Clave> visitados = new HashSet<>();
        Clave inicio = new Clave(problema.inicio, Collections.nCopies(limites.length, 0));
        visitados.add(inicio);
        pendientes.addLast(new Camino(inicio, null, -1));
        while (!pendientes.isEmpty()) {
            Camino actual = pendientes.removeFirst();
            boolean conteosCorrectos = problema.conteos.stream()
                    .allMatch(meta -> actual.clave.conteos.get(meta.accion) == meta.cantidad);
            boolean recursosCorrectos = problema.metas.stream().allMatch(meta -> meta.cumple(actual.clave.estado));
            if (conteosCorrectos && recursosCorrectos) {
                return actual;
            }
            agregarSucesores(problema, actual, limites, pendientes, visitados);
        }
        return null;
    }

    private static void agregarSucesores(Problema problema, Camino anterior, int[] limites,
                                         ArrayDeque<Camino> pendientes, Set<Clave> visitados) {
        Clave actual = anterior.clave;
        for (int i = 0; i < limites.length; i++) {
            if (limites[i] >= 0 && actual.conteos.get(i) == limites[i]) {
                continue;
            }
            Accion accion = problema.acciones.get(i);
            if (accion.bloqueo(actual.estado) != null) {
                continue;
            }
            List<Integer> conteos = actual.conteos;
            if (limites[i] >= 0) {
                List<Integer> copia = new ArrayList<>(conteos);
                copia.set(i, copia.get(i) + 1);
                conteos = List.copyOf(copia);
            }
            Clave clave = new Clave(accion.aplicar(actual.estado), conteos);
            if (visitados.add(clave)) {
                pendientes.addLast(new Camino(clave, anterior, i));
            }
        }
    }

    private static Problema leer(SNode modelo, SNode configuracion, List<SNode> rutinas) {
        SNode inicial = hijo(configuracion, "estado");
        Estado estado = new Estado(indicador(inicial, "energia"), indicador(inicial, "pancitaLlena"),
                noNegativo(entero(inicial, "porcionesDeComida"), "Las porciones iniciales"),
                indicador(hijo(inicial, "salud"), "valorInicial"),
                indicador(hijo(inicial, "felicidad"), "valorInicial"));
        List<Accion> acciones = new ArrayList<>();
        Map<SNode, Integer> referencias = new HashMap<>();
        for (SNode nodo : hijos(configuracion, "acciones", 1)) {
            List<Condicion> requisitos = hijos(nodo, "requisitos", 0).stream()
                    .map(Razonador::condicion).toList();
            long[] cambios = new long[Atributo.values().length];
            for (SNode efecto : hijos(nodo, "efectos", 1)) {
                if (reponePorciones(efecto)) {
                    throw new IllegalArgumentException("una acción no puede reponer porciones");
                }
                cambios[atributo(efecto).ordinal()] += entero(efecto, "cambio");
            }
            referencias.put(nodo, acciones.size());
            acciones.add(new Accion(nombre(nodo), requisitos, cambios));
        }
        if (rutinas.size() > 1) {
            throw new IllegalArgumentException("se esperaba como máximo una rutina");
        }
        List<Integer> rutina = rutinas.isEmpty() ? List.of() : hijos(rutinas.getFirst(), "pasos", 1).stream()
                .map(paso -> accionReferenciada(paso, referencias)).toList();
        List<Conteo> conteos = new ArrayList<>();
        List<Condicion> metas = new ArrayList<>();
        metas(hijo(modelo, "objetivo"), referencias, conteos, metas);
        return new Problema(nombre(modelo), estado, acciones, rutina, conteos, metas);
    }

    private static void metas(SNode nodo, Map<SNode, Integer> referencias, List<Conteo> conteos,
                              List<Condicion> recursos) {
        switch (nodo.getConcept().getName()) {
            case "ObjetivoDeAccion" -> conteos.add(new Conteo(accionReferenciada(nodo, referencias),
                    noNegativo(entero(nodo, "cantidad"), "La cantidad exacta")));
            case "ObjetivoDeRecurso" -> recursos.add(condicion(nodo));
            case "ObjetivoCompuesto" -> hijos(nodo, "objetivos", 2).forEach(hijo -> metas(hijo, referencias, conteos, recursos));
            default -> throw new IllegalArgumentException("tipo de objetivo no reconocido");
        }
    }

    private static String nombre(SNode nodo) {
        String nombre = propiedad(nodo, "name");
        if (nombre.isBlank()) {
            throw new IllegalArgumentException("falta el nombre de un modelo o una acción");
        }
        return nombre;
    }

    private static int accionReferenciada(SNode origen, Map<SNode, Integer> referencias) {
        for (SReferenceLink enlace : origen.getConcept().getReferenceLinks()) {
            if (enlace.getName().equals("accion")) {
                Integer indice = referencias.get(origen.getReferenceTarget(enlace));
                if (indice != null) {
                    return indice;
                }
            }
        }
        throw new IllegalArgumentException("la referencia debe apuntar a una acción disponible en el catálogo correspondiente");
    }

    private static Atributo atributo(SNode nodo) {
        String valor = propiedad(nodo, "atributo");
        return valor.isEmpty() ? Atributo.ENERGIA : Atributo.valueOf(valor.substring(valor.lastIndexOf('/') + 1));
    }

    private static Condicion condicion(SNode nodo) {
        String operador = propiedad(nodo, "operador");
        return new Condicion(atributo(nodo), operador.isEmpty() || operador.endsWith("AL_MENOS"), entero(nodo, "valor"));
    }

    private static int entero(SNode nodo, String campo) {
        String valor = propiedad(nodo, campo);
        return valor.isEmpty() ? 0 : Integer.parseInt(valor);
    }

    private static String propiedad(SNode nodo, String campo) {
        for (SProperty actual : nodo.getConcept().getProperties()) {
            if (actual.getName().equals(campo)) {
                String valor = nodo.getProperty(actual);
                return valor == null ? "" : valor;
            }
        }
        throw new IllegalArgumentException("falta la propiedad " + campo);
    }

    private static SNode hijo(SNode padre, String rol) {
        List<SNode> nodos = hijos(padre, rol, 1);
        if (nodos.size() != 1) {
            throw new IllegalArgumentException("se esperaba un solo elemento en " + rol);
        }
        return nodos.get(0);
    }

    private static List<SNode> hijos(SNode padre, String rol, int minimo) {
        List<SNode> nodos = new ArrayList<>();
        for (SNode nodo : padre.getChildren()) {
            if (nodo.getContainmentLink().getName().equals(rol)) {
                nodos.add(nodo);
            }
        }
        if (nodos.size() < minimo) {
            throw new IllegalArgumentException("se requieren al menos " + minimo + " elementos en " + rol);
        }
        return nodos;
    }

    private static int indicador(SNode nodo, String campo) {
        int valor = entero(nodo, campo);
        if (valor != ajustar(valor)) {
            throw new IllegalArgumentException(campo + " debe estar entre 0 y 100");
        }
        return valor;
    }

    private static int noNegativo(int valor, String campo) {
        if (valor < 0) {
            throw new IllegalArgumentException(campo + " no puede tomar un valor negativo");
        }
        return valor;
    }

    private static int ajustar(long valor) {
        return (int) Math.max(0, Math.min(100, valor));
    }
}

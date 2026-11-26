import jetbrains.mps.project.Project;
import jetbrains.mps.scope.Scope;
import jetbrains.mps.smodel.constraints.ModelConstraints;
import jetbrains.mps.text.impl.RegularTextUnit;
import jetbrains.mps.tool.environment.EnvironmentConfig;
import jetbrains.mps.tool.environment.MpsEnvironment;
import jetbrains.mps.typesystemEngine.checker.NonTypesystemChecker;
import org.jetbrains.mps.openapi.model.SNode;
import org.jetbrains.mps.openapi.model.SReference;

import java.io.File;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;

final class VerificarToby {
    public static void main(String[] args) {
        File carpeta = new File(args[0]);
        Path reportes = carpeta.toPath().resolve("reportes");
        MpsEnvironment mps = new MpsEnvironment(EnvironmentConfig.emptyConfig()
                .withCorePlugin().withRepositoryPlugin()
                .withBootstrapLibraries().withWorkbenchPath());
        mps.init();
        try {
            Project proyecto = mps.openProject(carpeta);
            proyecto.getModelAccess().runReadAction(() -> verificar(proyecto, mps, reportes));
        } finally {
            mps.dispose();
        }
    }

    private static void verificar(Project proyecto, MpsEnvironment mps, Path reportes) {
        Map<String, SNode> ejemplos = new HashMap<>();
        proyecto.getProjectModules().stream()
                .filter(modulo -> modulo.getModuleName().equals("co.compiladores.toby.sandbox"))
                .forEach(modulo -> modulo.getModels().forEach(modelo -> {
                    String nombre = modelo.getName().getValue();
                    if (nombre.equals("co.compiladores.toby.sandbox.casos")
                            || nombre.equals("co.compiladores.toby.sandbox.invalidos")) {
                        modelo.getRootNodes().forEach(raiz -> ejemplos.put(raiz.getName(), raiz));
                    }
                }));
        exigir(ejemplos.size() == 7, "Se esperaban siete casos en la Sandbox");

        comprobarReporte(ejemplos.get("Valido_00_PlanDesdeMeta"), mps, reportes,
                "Plan mínimo (3 pasos): Dormir → Consentir → Consentir",
                "Energía 90", "Felicidad 80");
        comprobarReporte(ejemplos.get("Valido_01_RutinaCumple"), mps, reportes, "CUMPLE LA META");
        comprobarReporte(ejemplos.get("Valido_02_AlternativaMinima"), mps, reportes,
                "5. Jugar | BLOQUEO", "Alternativa mínima (6 pasos)");
        comprobarReporte(ejemplos.get("Valido_03_MetaImposible"), mps, reportes,
                "Pancita llena está en 50", "No existe una rutina que cumpla la meta.");

        SNode ajena = ejemplos.get("Invalido_01_ReferenciaAjena");
        SNode rutina = hijo(ajena, "rutina");
        SNode paso = hijo(rutina, "pasos");
        SReference referencia = paso.getReferences().iterator().next();
        Scope alcance = ModelConstraints.getScope(referencia);
        exigir(referencia.getTargetNode() != null, "La referencia de prueba debe resolverse");
        exigir(!alcance.contains(referencia.getTargetNode()), "El alcance aceptó una acción ajena");
        exigir(alcance.contains(hijo(ajena, "acciones")), "El alcance rechazó una acción propia");

        NonTypesystemChecker checker = new NonTypesystemChecker();
        comprobarError(checker, proyecto, ejemplos.get("Invalido_02_CantidadNegativa"),
                "La cantidad exacta debe ser un entero no negativo");
        comprobarError(checker, proyecto, ejemplos.get("Invalido_03_EnergiaFueraDeRango"),
                "La energía inicial debe estar entre 0 y 100");
        for (String caso : ejemplos.keySet()) {
            if (caso.startsWith("Valido_")) {
                exigir(checker.getErrors(ejemplos.get(caso), proyecto.getRepository()).isEmpty(),
                        "Tipos incorrectos en " + caso);
            }
        }
        System.out.println("MPS: 4 reportes, alcance de referencias y 2 errores de tipos comprobados.");
    }

    private static SNode hijo(SNode padre, String rol) {
        for (SNode nodo : padre.getChildren()) {
            if (nodo.getContainmentLink().getName().equals(rol)) {
                return nodo;
            }
        }
        throw new AssertionError("Falta el rol " + rol);
    }

    private static void comprobarReporte(SNode raiz, MpsEnvironment mps, Path carpeta, String... esperados) {
        String nombre = raiz.getName() + ".txt";
        RegularTextUnit unidad = new RegularTextUnit(raiz, nombre, null, StandardCharsets.UTF_8, mps.getPlatform());
        unidad.generate();
        String resultado = new String(unidad.getBytes(), unidad.getEncoding());
        for (String esperado : esperados) {
            exigir(resultado.contains(esperado), nombre + " debería contener " + esperado + "\n" + resultado);
        }
        try {
            Files.createDirectories(carpeta);
            Files.writeString(carpeta.resolve(nombre), resultado);
        } catch (IOException error) {
            throw new UncheckedIOException(error);
        }
        System.out.println("OK: " + nombre);
    }

    private static void comprobarError(NonTypesystemChecker checker, Project proyecto, SNode raiz, String mensaje) {
        exigir(checker.getErrors(raiz, proyecto.getRepository()).stream()
                        .anyMatch(error -> error.getMessage().contains(mensaje)),
                "MPS no reportó el error esperado en " + raiz.getName());
        System.out.println("OK: " + raiz.getName());
    }

    private static void exigir(boolean condicion, String mensaje) {
        if (!condicion) {
            throw new AssertionError(mensaje);
        }
    }
}

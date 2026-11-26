<?xml version='1.0' encoding='UTF-8'?>
<model ref="r:58f919b0-8710-4cc4-b26c-2dc6594e8c5b(co.compiladores.toby.catalogo)">
  <persistence version="9" />
  <languages>
    <use id="da96f658-9459-4299-8834-041382b53ff4" name="co.compiladores.toby" version="0" />
  </languages>
  <imports />
  <registry>
    <language id="da96f658-9459-4299-8834-041382b53ff4" name="co.compiladores.toby">
      <concept id="478180000" name="co.compiladores.toby.structure.ModeloMascota" flags="ng" index="sw7aw">
        <child id="478181000" name="estado" index="sw7q8" />
        <child id="478181001" name="acciones" index="sw7q9" />
        <child id="478181002" name="rutina" index="sw7qa" />
        <child id="478181003" name="objetivo" index="sw7qb" />
      </concept>
      <concept id="478180001" name="co.compiladores.toby.structure.EstadoInicial" flags="ng" index="sw7ax">
        <property id="478181004" name="energia" index="sw7qc" />
        <property id="478181005" name="pancitaLlena" index="sw7qd" />
        <property id="478181006" name="porcionesDeComida" index="sw7qe" />
        <child id="478181007" name="salud" index="sw7qf" />
        <child id="478181008" name="felicidad" index="sw7qg" />
      </concept>
      <concept id="478180002" name="co.compiladores.toby.structure.Accion" flags="ng" index="sw7ay">
        <child id="478181009" name="requisitos" index="sw7qh" />
        <child id="478181010" name="efectos" index="sw7qi" />
      </concept>
      <concept id="478180003" name="co.compiladores.toby.structure.Requisito" flags="ng" index="sw7az">
        <property id="478181011" name="atributo" index="sw7qj" />
        <property id="478181012" name="operador" index="sw7qk" />
        <property id="478181013" name="valor" index="sw7ql" />
      </concept>
      <concept id="478180004" name="co.compiladores.toby.structure.Efecto" flags="ng" index="sw7a$">
        <property id="478181014" name="atributo" index="sw7qm" />
        <property id="478181015" name="cambio" index="sw7qn" />
      </concept>
      <concept id="478180005" name="co.compiladores.toby.structure.Rutina" flags="ng" index="sw7a_">
        <child id="478181016" name="pasos" index="sw7qo" />
      </concept>
      <concept id="478180006" name="co.compiladores.toby.structure.Paso" flags="ng" index="sw7aA">
        <reference id="478181017" name="accion" index="sw7qp" />
      </concept>
      <concept id="478180008" name="co.compiladores.toby.structure.ObjetivoDeAccion" flags="ng" index="sw7aC">
        <property id="478181018" name="cantidad" index="sw7qq" />
        <reference id="478181019" name="accion" index="sw7qr" />
      </concept>
      <concept id="478180009" name="co.compiladores.toby.structure.ObjetivoDeRecurso" flags="ng" index="sw7aD">
        <property id="478181020" name="atributo" index="sw7qs" />
        <property id="478181021" name="operador" index="sw7qt" />
        <property id="478181022" name="valor" index="sw7qu" />
      </concept>
      <concept id="478180010" name="co.compiladores.toby.structure.Recurso" flags="ng" index="sw7aE">
        <property id="478181023" name="valorInicial" index="sw7qv" />
      </concept>
      <concept id="478180011" name="co.compiladores.toby.structure.Salud" flags="ng" index="sw7aF" />
      <concept id="478180012" name="co.compiladores.toby.structure.Felicidad" flags="ng" index="sw7aG" />
      <concept id="478180013" name="co.compiladores.toby.structure.ObjetivoCompuesto" flags="ng" index="sw7aH">
        <child id="478181024" name="objetivos" index="sw7qw" />
      </concept>
      <concept id="478180014" name="co.compiladores.toby.structure.PlanDeCuidado" flags="ng" index="sw7aI">
        <child id="478181025" name="objetivo" index="sw7qx" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="sw7aw" id="swb5v">
    <property role="TrG5h" value="ConfiguracionToby" />
    <node concept="sw7ax" id="swb5w" role="sw7q8">
      <property role="sw7qc" value="50" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="swb5x" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="swb5y" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="swb5z" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="swb5$" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="swb5_" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="swb5A" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="swb5B" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="swb5C" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="swb5D" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="swb5E" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="swb5F" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="swb5G" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="swb5H" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="swb5I" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="swb5J" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="swb5K" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7aD" id="swb64" role="sw7qb">
      <property role="sw7qs" value="sw7DL/ENERGIA" />
      <property role="sw7qt" value="sw7Fl/AL_MENOS" />
      <property role="sw7qu" value="0" />
    </node>
  </node>
</model>

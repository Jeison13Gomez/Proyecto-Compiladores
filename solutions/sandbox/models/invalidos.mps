<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:fedbc7a4-2327-5e0e-8670-a97405e461c3(co.compiladores.toby.sandbox.invalidos)">
  <persistence version="9" />
  <languages>
    <use id="da96f658-9459-4299-8834-041382b53ff4" name="co.compiladores.toby" version="0" />
  </languages>
  <imports>
    <import index="blcv" ref="r:d85d42c7-4fd5-5803-a129-6ffb861f5de0(co.compiladores.toby.sandbox.casos)" />
  </imports>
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
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="sw7aw" id="sw9G5">
    <property role="TrG5h" value="Invalido_01_ReferenciaAjena" />
    <node concept="sw7ax" id="sw9G6" role="sw7q8">
      <property role="sw7qc" value="50" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="sw9G7" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="sw9G8" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9G9" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="sw9Ga" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="sw9Gb" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="sw9Gc" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Gd" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="sw9Ge" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="sw9Gf" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9Gg" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Gh" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="sw9Gi" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="sw9Gj" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9Gk" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Gl" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="sw9Gm" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7a_" id="sw9Gn" role="sw7qa">
      <node concept="sw7aA" id="sw9Go" role="sw7qo">
        <ref role="sw7qp" to="blcv:sw9ED" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9Gp" role="sw7qo">
        <ref role="sw7qp" node="sw9Gl" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9Gq" role="sw7qo">
        <ref role="sw7qp" node="sw9G9" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9Gr" role="sw7qo">
        <ref role="sw7qp" node="sw9Gd" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9Gs" role="sw7qo">
        <ref role="sw7qp" node="sw9G9" resolve="Jugar" />
      </node>
    </node>
    <node concept="sw7aH" id="sw9Gt" role="sw7qb">
      <node concept="sw7aC" id="sw9Gu" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9G9" resolve="Jugar" />
      </node>
      <node concept="sw7aC" id="sw9Gv" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9Gl" resolve="Consentir" />
      </node>
      <node concept="sw7aC" id="sw9Gw" role="sw7qw">
        <property role="sw7qq" value="1" />
        <ref role="sw7qr" node="sw9Gd" resolve="Comer" />
      </node>
      <node concept="sw7aD" id="sw9Gx" role="sw7qw">
        <property role="sw7qs" value="sw7DP/FELICIDAD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="80" />
      </node>
    </node>
  </node>
  <node concept="sw7aw" id="sw9Gy">
    <property role="TrG5h" value="Invalido_02_CantidadNegativa" />
    <node concept="sw7ax" id="sw9Gz" role="sw7q8">
      <property role="sw7qc" value="50" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="sw9G$" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="sw9G_" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9GA" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="sw9GB" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="sw9GC" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="sw9GD" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9GE" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="sw9GF" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="sw9GG" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9GH" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9GI" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="sw9GJ" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="sw9GK" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9GL" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9GM" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="sw9GN" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7a_" id="sw9GO" role="sw7qa">
      <node concept="sw7aA" id="sw9GP" role="sw7qo">
        <ref role="sw7qp" node="sw9GM" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9GQ" role="sw7qo">
        <ref role="sw7qp" node="sw9GM" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9GR" role="sw7qo">
        <ref role="sw7qp" node="sw9GA" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9GS" role="sw7qo">
        <ref role="sw7qp" node="sw9GE" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9GT" role="sw7qo">
        <ref role="sw7qp" node="sw9GA" resolve="Jugar" />
      </node>
    </node>
    <node concept="sw7aH" id="sw9GU" role="sw7qb">
      <node concept="sw7aC" id="sw9GV" role="sw7qw">
        <property role="sw7qq" value="-1" />
        <ref role="sw7qr" node="sw9GA" resolve="Jugar" />
      </node>
      <node concept="sw7aC" id="sw9GW" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9GM" resolve="Consentir" />
      </node>
      <node concept="sw7aC" id="sw9GX" role="sw7qw">
        <property role="sw7qq" value="1" />
        <ref role="sw7qr" node="sw9GE" resolve="Comer" />
      </node>
      <node concept="sw7aD" id="sw9GY" role="sw7qw">
        <property role="sw7qs" value="sw7DP/FELICIDAD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="80" />
      </node>
    </node>
  </node>
  <node concept="sw7aw" id="sw9GZ">
    <property role="TrG5h" value="Invalido_03_EnergiaFueraDeRango" />
    <node concept="sw7ax" id="sw9H0" role="sw7q8">
      <property role="sw7qc" value="150" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="sw9H1" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="sw9H2" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9H3" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="sw9H4" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="sw9H5" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="sw9H6" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9H7" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="sw9H8" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="sw9H9" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9Ha" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Hb" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="sw9Hc" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="sw9Hd" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9He" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Hf" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="sw9Hg" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7a_" id="sw9Hh" role="sw7qa">
      <node concept="sw7aA" id="sw9Hi" role="sw7qo">
        <ref role="sw7qp" node="sw9Hf" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9Hj" role="sw7qo">
        <ref role="sw7qp" node="sw9Hf" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9Hk" role="sw7qo">
        <ref role="sw7qp" node="sw9H3" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9Hl" role="sw7qo">
        <ref role="sw7qp" node="sw9H7" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9Hm" role="sw7qo">
        <ref role="sw7qp" node="sw9H3" resolve="Jugar" />
      </node>
    </node>
    <node concept="sw7aH" id="sw9Hn" role="sw7qb">
      <node concept="sw7aC" id="sw9Ho" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9H3" resolve="Jugar" />
      </node>
      <node concept="sw7aC" id="sw9Hp" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9Hf" resolve="Consentir" />
      </node>
      <node concept="sw7aC" id="sw9Hq" role="sw7qw">
        <property role="sw7qq" value="1" />
        <ref role="sw7qr" node="sw9H7" resolve="Comer" />
      </node>
      <node concept="sw7aD" id="sw9Hr" role="sw7qw">
        <property role="sw7qs" value="sw7DP/FELICIDAD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="80" />
      </node>
    </node>
  </node>
</model>


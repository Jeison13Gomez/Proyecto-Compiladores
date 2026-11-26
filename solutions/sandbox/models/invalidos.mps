<?xml version='1.0' encoding='UTF-8'?>
<model ref="r:fedbc7a4-2327-5e0e-8670-a97405e461c3(co.compiladores.toby.sandbox.invalidos)">
  <persistence version="9" />
  <languages>
    <use id="da96f658-9459-4299-8834-041382b53ff4" name="co.compiladores.toby" version="0" />
  </languages>
  <imports>
    <import index="ok" ref="r:d85d42c7-4fd5-5803-a129-6ffb861f5de0(co.compiladores.toby.sandbox.casos)" />
  </imports>
  <registry>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
    <language id="da96f658-9459-4299-8834-041382b53ff4" name="co.compiladores.toby">
      <concept id="478180000" name="co.compiladores.toby.structure.ModeloMascota" flags="ng" index="tsw7aw">
        <child id="478181000" name="estado" index="lsw7q8" />
        <child id="478181001" name="acciones" index="lsw7q9" />
        <child id="478181002" name="rutina" index="lsw7qa" />
        <child id="478181003" name="objetivo" index="lsw7qb" />
      </concept>
      <concept id="478180001" name="co.compiladores.toby.structure.EstadoInicial" flags="ng" index="tsw7ax">
        <property id="478181004" name="energia" index="psw7qc" />
        <property id="478181005" name="pancitaLlena" index="psw7qd" />
        <property id="478181006" name="porcionesDeComida" index="psw7qe" />
        <child id="478181007" name="salud" index="lsw7qf" />
        <child id="478181008" name="felicidad" index="lsw7qg" />
      </concept>
      <concept id="478180002" name="co.compiladores.toby.structure.Accion" flags="ng" index="tsw7ay">
        <child id="478181009" name="requisitos" index="lsw7qh" />
        <child id="478181010" name="efectos" index="lsw7qi" />
      </concept>
      <concept id="478180003" name="co.compiladores.toby.structure.Requisito" flags="ng" index="tsw7az">
        <property id="478181011" name="atributo" index="psw7qj" />
        <property id="478181012" name="operador" index="psw7qk" />
        <property id="478181013" name="valor" index="psw7ql" />
      </concept>
      <concept id="478180004" name="co.compiladores.toby.structure.Efecto" flags="ng" index="tsw7a$">
        <property id="478181014" name="atributo" index="psw7qm" />
        <property id="478181015" name="cambio" index="psw7qn" />
      </concept>
      <concept id="478180005" name="co.compiladores.toby.structure.Rutina" flags="ng" index="tsw7a_">
        <child id="478181016" name="pasos" index="lsw7qo" />
      </concept>
      <concept id="478180006" name="co.compiladores.toby.structure.Paso" flags="ng" index="tsw7aA">
        <reference id="478181017" name="accion" index="lsw7qp" />
      </concept>
      <concept id="478180007" name="co.compiladores.toby.structure.Objetivo" flags="ng" index="tsw7aB" />
      <concept id="478180008" name="co.compiladores.toby.structure.ObjetivoDeAccion" flags="ng" index="tsw7aC">
        <property id="478181018" name="cantidad" index="psw7qq" />
        <reference id="478181019" name="accion" index="lsw7qr" />
      </concept>
      <concept id="478180009" name="co.compiladores.toby.structure.ObjetivoDeRecurso" flags="ng" index="tsw7aD">
        <property id="478181020" name="atributo" index="psw7qs" />
        <property id="478181021" name="operador" index="psw7qt" />
        <property id="478181022" name="valor" index="psw7qu" />
      </concept>
      <concept id="478180010" name="co.compiladores.toby.structure.Recurso" flags="ng" index="tsw7aE">
        <property id="478181023" name="valorInicial" index="psw7qv" />
      </concept>
      <concept id="478180011" name="co.compiladores.toby.structure.Salud" flags="ng" index="tsw7aF" />
      <concept id="478180012" name="co.compiladores.toby.structure.Felicidad" flags="ng" index="tsw7aG" />
      <concept id="478180013" name="co.compiladores.toby.structure.ObjetivoCompuesto" flags="ng" index="tsw7aH">
        <child id="478181024" name="objetivos" index="lsw7qw" />
      </concept>
    </language>
  </registry>
  <node concept="tsw7aw" id="sw9G5">
    <property role="TrG5h" value="Invalido_01_ReferenciaAjena" />
    <node concept="tsw7ax" id="sw9G6" role="lsw7q8">
      <property role="psw7qc" value="50" />
      <property role="psw7qd" value="80" />
      <property role="psw7qe" value="3" />
      <node concept="tsw7aF" id="sw9G7" role="lsw7qf">
        <property role="psw7qv" value="100" />
      </node>
      <node concept="tsw7aG" id="sw9G8" role="lsw7qg">
        <property role="psw7qv" value="40" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9G9" role="lsw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="tsw7az" id="sw9Ga" role="lsw7qh">
        <property role="psw7qj" value="sw7DL/ENERGIA" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="30" />
      </node>
      <node concept="tsw7a$" id="sw9Gb" role="lsw7qi">
        <property role="psw7qm" value="sw7DL/ENERGIA" />
        <property role="psw7qn" value="-30" />
      </node>
      <node concept="tsw7a$" id="sw9Gc" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="-20" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9Gd" role="lsw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="tsw7az" id="sw9Ge" role="lsw7qh">
        <property role="psw7qj" value="sw7DN/PORCIONES" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="1" />
      </node>
      <node concept="tsw7a$" id="sw9Gf" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="40" />
      </node>
      <node concept="tsw7a$" id="sw9Gg" role="lsw7qi">
        <property role="psw7qm" value="sw7DN/PORCIONES" />
        <property role="psw7qn" value="-1" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9Gh" role="lsw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="tsw7az" id="sw9Gi" role="lsw7qh">
        <property role="psw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="70" />
      </node>
      <node concept="tsw7a$" id="sw9Gj" role="lsw7qi">
        <property role="psw7qm" value="sw7DL/ENERGIA" />
        <property role="psw7qn" value="40" />
      </node>
      <node concept="tsw7a$" id="sw9Gk" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="-10" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9Gl" role="lsw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="tsw7a$" id="sw9Gm" role="lsw7qi">
        <property role="psw7qm" value="sw7DP/FELICIDAD" />
        <property role="psw7qn" value="20" />
      </node>
    </node>
    <node concept="tsw7a_" id="sw9Gn" role="lsw7qa">
      <node concept="tsw7aA" id="sw9Go" role="lsw7qo">
        <ref role="lsw7qp" to="ok:sw9ED" resolve="Consentir" />
      </node>
      <node concept="tsw7aA" id="sw9Gp" role="lsw7qo">
        <ref role="lsw7qp" node="sw9Gl" resolve="Consentir" />
      </node>
      <node concept="tsw7aA" id="sw9Gq" role="lsw7qo">
        <ref role="lsw7qp" node="sw9G9" resolve="Jugar" />
      </node>
      <node concept="tsw7aA" id="sw9Gr" role="lsw7qo">
        <ref role="lsw7qp" node="sw9Gd" resolve="Comer" />
      </node>
      <node concept="tsw7aA" id="sw9Gs" role="lsw7qo">
        <ref role="lsw7qp" node="sw9G9" resolve="Jugar" />
      </node>
    </node>
    <node concept="tsw7aH" id="sw9Gt" role="lsw7qb">
      <node concept="tsw7aC" id="sw9Gu" role="lsw7qw">
        <property role="psw7qq" value="2" />
        <ref role="lsw7qr" node="sw9G9" resolve="Jugar" />
      </node>
      <node concept="tsw7aC" id="sw9Gv" role="lsw7qw">
        <property role="psw7qq" value="2" />
        <ref role="lsw7qr" node="sw9Gl" resolve="Consentir" />
      </node>
      <node concept="tsw7aC" id="sw9Gw" role="lsw7qw">
        <property role="psw7qq" value="1" />
        <ref role="lsw7qr" node="sw9Gd" resolve="Comer" />
      </node>
      <node concept="tsw7aD" id="sw9Gx" role="lsw7qw">
        <property role="psw7qs" value="sw7DP/FELICIDAD" />
        <property role="psw7qt" value="sw7Fl/AL_MENOS" />
        <property role="psw7qu" value="80" />
      </node>
    </node>
  </node>
  <node concept="tsw7aw" id="sw9Gy">
    <property role="TrG5h" value="Invalido_02_CantidadNegativa" />
    <node concept="tsw7ax" id="sw9Gz" role="lsw7q8">
      <property role="psw7qc" value="50" />
      <property role="psw7qd" value="80" />
      <property role="psw7qe" value="3" />
      <node concept="tsw7aF" id="sw9G$" role="lsw7qf">
        <property role="psw7qv" value="100" />
      </node>
      <node concept="tsw7aG" id="sw9G_" role="lsw7qg">
        <property role="psw7qv" value="40" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9GA" role="lsw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="tsw7az" id="sw9GB" role="lsw7qh">
        <property role="psw7qj" value="sw7DL/ENERGIA" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="30" />
      </node>
      <node concept="tsw7a$" id="sw9GC" role="lsw7qi">
        <property role="psw7qm" value="sw7DL/ENERGIA" />
        <property role="psw7qn" value="-30" />
      </node>
      <node concept="tsw7a$" id="sw9GD" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="-20" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9GE" role="lsw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="tsw7az" id="sw9GF" role="lsw7qh">
        <property role="psw7qj" value="sw7DN/PORCIONES" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="1" />
      </node>
      <node concept="tsw7a$" id="sw9GG" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="40" />
      </node>
      <node concept="tsw7a$" id="sw9GH" role="lsw7qi">
        <property role="psw7qm" value="sw7DN/PORCIONES" />
        <property role="psw7qn" value="-1" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9GI" role="lsw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="tsw7az" id="sw9GJ" role="lsw7qh">
        <property role="psw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="70" />
      </node>
      <node concept="tsw7a$" id="sw9GK" role="lsw7qi">
        <property role="psw7qm" value="sw7DL/ENERGIA" />
        <property role="psw7qn" value="40" />
      </node>
      <node concept="tsw7a$" id="sw9GL" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="-10" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9GM" role="lsw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="tsw7a$" id="sw9GN" role="lsw7qi">
        <property role="psw7qm" value="sw7DP/FELICIDAD" />
        <property role="psw7qn" value="20" />
      </node>
    </node>
    <node concept="tsw7a_" id="sw9GO" role="lsw7qa">
      <node concept="tsw7aA" id="sw9GP" role="lsw7qo">
        <ref role="lsw7qp" node="sw9GM" resolve="Consentir" />
      </node>
      <node concept="tsw7aA" id="sw9GQ" role="lsw7qo">
        <ref role="lsw7qp" node="sw9GM" resolve="Consentir" />
      </node>
      <node concept="tsw7aA" id="sw9GR" role="lsw7qo">
        <ref role="lsw7qp" node="sw9GA" resolve="Jugar" />
      </node>
      <node concept="tsw7aA" id="sw9GS" role="lsw7qo">
        <ref role="lsw7qp" node="sw9GE" resolve="Comer" />
      </node>
      <node concept="tsw7aA" id="sw9GT" role="lsw7qo">
        <ref role="lsw7qp" node="sw9GA" resolve="Jugar" />
      </node>
    </node>
    <node concept="tsw7aH" id="sw9GU" role="lsw7qb">
      <node concept="tsw7aC" id="sw9GV" role="lsw7qw">
        <property role="psw7qq" value="-1" />
        <ref role="lsw7qr" node="sw9GA" resolve="Jugar" />
      </node>
      <node concept="tsw7aC" id="sw9GW" role="lsw7qw">
        <property role="psw7qq" value="2" />
        <ref role="lsw7qr" node="sw9GM" resolve="Consentir" />
      </node>
      <node concept="tsw7aC" id="sw9GX" role="lsw7qw">
        <property role="psw7qq" value="1" />
        <ref role="lsw7qr" node="sw9GE" resolve="Comer" />
      </node>
      <node concept="tsw7aD" id="sw9GY" role="lsw7qw">
        <property role="psw7qs" value="sw7DP/FELICIDAD" />
        <property role="psw7qt" value="sw7Fl/AL_MENOS" />
        <property role="psw7qu" value="80" />
      </node>
    </node>
  </node>
  <node concept="tsw7aw" id="sw9GZ">
    <property role="TrG5h" value="Invalido_03_EnergiaFueraDeRango" />
    <node concept="tsw7ax" id="sw9H0" role="lsw7q8">
      <property role="psw7qc" value="150" />
      <property role="psw7qd" value="80" />
      <property role="psw7qe" value="3" />
      <node concept="tsw7aF" id="sw9H1" role="lsw7qf">
        <property role="psw7qv" value="100" />
      </node>
      <node concept="tsw7aG" id="sw9H2" role="lsw7qg">
        <property role="psw7qv" value="40" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9H3" role="lsw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="tsw7az" id="sw9H4" role="lsw7qh">
        <property role="psw7qj" value="sw7DL/ENERGIA" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="30" />
      </node>
      <node concept="tsw7a$" id="sw9H5" role="lsw7qi">
        <property role="psw7qm" value="sw7DL/ENERGIA" />
        <property role="psw7qn" value="-30" />
      </node>
      <node concept="tsw7a$" id="sw9H6" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="-20" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9H7" role="lsw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="tsw7az" id="sw9H8" role="lsw7qh">
        <property role="psw7qj" value="sw7DN/PORCIONES" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="1" />
      </node>
      <node concept="tsw7a$" id="sw9H9" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="40" />
      </node>
      <node concept="tsw7a$" id="sw9Ha" role="lsw7qi">
        <property role="psw7qm" value="sw7DN/PORCIONES" />
        <property role="psw7qn" value="-1" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9Hb" role="lsw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="tsw7az" id="sw9Hc" role="lsw7qh">
        <property role="psw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qk" value="sw7Fl/AL_MENOS" />
        <property role="psw7ql" value="70" />
      </node>
      <node concept="tsw7a$" id="sw9Hd" role="lsw7qi">
        <property role="psw7qm" value="sw7DL/ENERGIA" />
        <property role="psw7qn" value="40" />
      </node>
      <node concept="tsw7a$" id="sw9He" role="lsw7qi">
        <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="psw7qn" value="-10" />
      </node>
    </node>
    <node concept="tsw7ay" id="sw9Hf" role="lsw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="tsw7a$" id="sw9Hg" role="lsw7qi">
        <property role="psw7qm" value="sw7DP/FELICIDAD" />
        <property role="psw7qn" value="20" />
      </node>
    </node>
    <node concept="tsw7a_" id="sw9Hh" role="lsw7qa">
      <node concept="tsw7aA" id="sw9Hi" role="lsw7qo">
        <ref role="lsw7qp" node="sw9Hf" resolve="Consentir" />
      </node>
      <node concept="tsw7aA" id="sw9Hj" role="lsw7qo">
        <ref role="lsw7qp" node="sw9Hf" resolve="Consentir" />
      </node>
      <node concept="tsw7aA" id="sw9Hk" role="lsw7qo">
        <ref role="lsw7qp" node="sw9H3" resolve="Jugar" />
      </node>
      <node concept="tsw7aA" id="sw9Hl" role="lsw7qo">
        <ref role="lsw7qp" node="sw9H7" resolve="Comer" />
      </node>
      <node concept="tsw7aA" id="sw9Hm" role="lsw7qo">
        <ref role="lsw7qp" node="sw9H3" resolve="Jugar" />
      </node>
    </node>
    <node concept="tsw7aH" id="sw9Hn" role="lsw7qb">
      <node concept="tsw7aC" id="sw9Ho" role="lsw7qw">
        <property role="psw7qq" value="2" />
        <ref role="lsw7qr" node="sw9H3" resolve="Jugar" />
      </node>
      <node concept="tsw7aC" id="sw9Hp" role="lsw7qw">
        <property role="psw7qq" value="2" />
        <ref role="lsw7qr" node="sw9Hf" resolve="Consentir" />
      </node>
      <node concept="tsw7aC" id="sw9Hq" role="lsw7qw">
        <property role="psw7qq" value="1" />
        <ref role="lsw7qr" node="sw9H7" resolve="Comer" />
      </node>
      <node concept="tsw7aD" id="sw9Hr" role="lsw7qw">
        <property role="psw7qs" value="sw7DP/FELICIDAD" />
        <property role="psw7qt" value="sw7Fl/AL_MENOS" />
        <property role="psw7qu" value="80" />
      </node>
    </node>
  </node>
</model>

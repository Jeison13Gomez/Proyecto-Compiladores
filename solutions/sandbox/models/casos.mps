<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:d85d42c7-4fd5-5803-a129-6ffb861f5de0(co.compiladores.toby.sandbox.casos)">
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
  <node concept="sw7aI" id="swb5u">
    <property role="TrG5h" value="Valido_00_PlanDesdeMeta" />
    <node concept="sw7aH" id="swb5k" role="sw7qx">
      <node concept="sw7aD" id="swb5s" role="sw7qw">
        <property role="sw7qs" value="sw7DL/ENERGIA" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="80" />
      </node>
      <node concept="sw7aD" id="swb5t" role="sw7qw">
        <property role="sw7qs" value="sw7DP/FELICIDAD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="80" />
      </node>
    </node>
  </node>
  <node concept="sw7aw" id="sw9E_">
    <property role="TrG5h" value="Valido_01_RutinaCumple" />
    <node concept="sw7ax" id="sw9EA" role="sw7q8">
      <property role="sw7qc" value="50" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="sw9EB" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="sw9EC" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9ED" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="sw9EE" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="sw9EF" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="sw9EG" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9EH" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="sw9EI" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="sw9EJ" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9EK" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9EL" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="sw9EM" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="sw9EN" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9EO" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9EP" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="sw9EQ" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7a_" id="sw9ER" role="sw7qa">
      <node concept="sw7aA" id="sw9ES" role="sw7qo">
        <ref role="sw7qp" node="sw9ED" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9ET" role="sw7qo">
        <ref role="sw7qp" node="sw9EH" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9EU" role="sw7qo">
        <ref role="sw7qp" node="sw9EL" resolve="Dormir" />
      </node>
      <node concept="sw7aA" id="sw9EV" role="sw7qo">
        <ref role="sw7qp" node="sw9ED" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9EW" role="sw7qo">
        <ref role="sw7qp" node="sw9EL" resolve="Dormir" />
      </node>
      <node concept="sw7aA" id="sw9EX" role="sw7qo">
        <ref role="sw7qp" node="sw9EH" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9EY" role="sw7qo">
        <ref role="sw7qp" node="sw9EL" resolve="Dormir" />
      </node>
      <node concept="sw7aA" id="sw9EZ" role="sw7qo">
        <ref role="sw7qp" node="sw9EP" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9F0" role="sw7qo">
        <ref role="sw7qp" node="sw9EP" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9F1" role="sw7qo">
        <ref role="sw7qp" node="sw9EP" resolve="Consentir" />
      </node>
    </node>
    <node concept="sw7aH" id="sw9F2" role="sw7qb">
      <node concept="sw7aC" id="sw9F3" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9ED" resolve="Jugar" />
      </node>
      <node concept="sw7aC" id="sw9F4" role="sw7qw">
        <property role="sw7qq" value="3" />
        <ref role="sw7qr" node="sw9EP" resolve="Consentir" />
      </node>
      <node concept="sw7aC" id="sw9F5" role="sw7qw">
        <property role="sw7qq" value="3" />
        <ref role="sw7qr" node="sw9EL" resolve="Dormir" />
      </node>
      <node concept="sw7aD" id="sw9F6" role="sw7qw">
        <property role="sw7qs" value="sw7DL/ENERGIA" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="90" />
      </node>
      <node concept="sw7aD" id="sw9F7" role="sw7qw">
        <property role="sw7qs" value="sw7DP/FELICIDAD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="90" />
      </node>
      <node concept="sw7aD" id="sw9F8" role="sw7qw">
        <property role="sw7qs" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="70" />
      </node>
      <node concept="sw7aD" id="sw9F9" role="sw7qw">
        <property role="sw7qs" value="sw7DO/SALUD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="90" />
      </node>
    </node>
  </node>
  <node concept="sw7aw" id="sw9Fa">
    <property role="TrG5h" value="Valido_02_AlternativaMinima" />
    <node concept="sw7ax" id="sw9Fb" role="sw7q8">
      <property role="sw7qc" value="50" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="sw9Fc" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="sw9Fd" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Fe" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="sw9Ff" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="sw9Fg" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="sw9Fh" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Fi" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="sw9Fj" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="sw9Fk" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9Fl" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Fm" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="sw9Fn" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="sw9Fo" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9Fp" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9Fq" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="sw9Fr" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7a_" id="sw9Fs" role="sw7qa">
      <node concept="sw7aA" id="sw9Ft" role="sw7qo">
        <ref role="sw7qp" node="sw9Fq" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9Fu" role="sw7qo">
        <ref role="sw7qp" node="sw9Fq" resolve="Consentir" />
      </node>
      <node concept="sw7aA" id="sw9Fv" role="sw7qo">
        <ref role="sw7qp" node="sw9Fe" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9Fw" role="sw7qo">
        <ref role="sw7qp" node="sw9Fi" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9Fx" role="sw7qo">
        <ref role="sw7qp" node="sw9Fe" resolve="Jugar" />
      </node>
    </node>
    <node concept="sw7aH" id="sw9Fy" role="sw7qb">
      <node concept="sw7aC" id="sw9Fz" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9Fe" resolve="Jugar" />
      </node>
      <node concept="sw7aC" id="sw9F$" role="sw7qw">
        <property role="sw7qq" value="2" />
        <ref role="sw7qr" node="sw9Fq" resolve="Consentir" />
      </node>
      <node concept="sw7aC" id="sw9F_" role="sw7qw">
        <property role="sw7qq" value="1" />
        <ref role="sw7qr" node="sw9Fi" resolve="Comer" />
      </node>
      <node concept="sw7aD" id="sw9FA" role="sw7qw">
        <property role="sw7qs" value="sw7DP/FELICIDAD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="80" />
      </node>
    </node>
  </node>
  <node concept="sw7aw" id="sw9FB">
    <property role="TrG5h" value="Valido_03_MetaImposible" />
    <node concept="sw7ax" id="sw9FC" role="sw7q8">
      <property role="sw7qc" value="50" />
      <property role="sw7qd" value="80" />
      <property role="sw7qe" value="3" />
      <node concept="sw7aF" id="sw9FD" role="sw7qf">
        <property role="sw7qv" value="100" />
      </node>
      <node concept="sw7aG" id="sw9FE" role="sw7qg">
        <property role="sw7qv" value="40" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9FF" role="sw7q9">
      <property role="TrG5h" value="Jugar" />
      <node concept="sw7az" id="sw9FG" role="sw7qh">
        <property role="sw7qj" value="sw7DL/ENERGIA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="30" />
      </node>
      <node concept="sw7a$" id="sw9FH" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="-30" />
      </node>
      <node concept="sw7a$" id="sw9FI" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-20" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9FJ" role="sw7q9">
      <property role="TrG5h" value="Comer" />
      <node concept="sw7az" id="sw9FK" role="sw7qh">
        <property role="sw7qj" value="sw7DN/PORCIONES" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="1" />
      </node>
      <node concept="sw7a$" id="sw9FL" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9FM" role="sw7qi">
        <property role="sw7qm" value="sw7DN/PORCIONES" />
        <property role="sw7qn" value="-1" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9FN" role="sw7q9">
      <property role="TrG5h" value="Dormir" />
      <node concept="sw7az" id="sw9FO" role="sw7qh">
        <property role="sw7qj" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qk" value="sw7Fl/AL_MENOS" />
        <property role="sw7ql" value="70" />
      </node>
      <node concept="sw7a$" id="sw9FP" role="sw7qi">
        <property role="sw7qm" value="sw7DL/ENERGIA" />
        <property role="sw7qn" value="40" />
      </node>
      <node concept="sw7a$" id="sw9FQ" role="sw7qi">
        <property role="sw7qm" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qn" value="-10" />
      </node>
    </node>
    <node concept="sw7ay" id="sw9FR" role="sw7q9">
      <property role="TrG5h" value="Consentir" />
      <node concept="sw7a$" id="sw9FS" role="sw7qi">
        <property role="sw7qm" value="sw7DP/FELICIDAD" />
        <property role="sw7qn" value="20" />
      </node>
    </node>
    <node concept="sw7a_" id="sw9FT" role="sw7qa">
      <node concept="sw7aA" id="sw9FU" role="sw7qo">
        <ref role="sw7qp" node="sw9FN" resolve="Dormir" />
      </node>
      <node concept="sw7aA" id="sw9FV" role="sw7qo">
        <ref role="sw7qp" node="sw9FF" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9FW" role="sw7qo">
        <ref role="sw7qp" node="sw9FF" resolve="Jugar" />
      </node>
      <node concept="sw7aA" id="sw9FX" role="sw7qo">
        <ref role="sw7qp" node="sw9FJ" resolve="Comer" />
      </node>
      <node concept="sw7aA" id="sw9FY" role="sw7qo">
        <ref role="sw7qp" node="sw9FF" resolve="Jugar" />
      </node>
    </node>
    <node concept="sw7aH" id="sw9FZ" role="sw7qb">
      <node concept="sw7aC" id="sw9G0" role="sw7qw">
        <property role="sw7qq" value="3" />
        <ref role="sw7qr" node="sw9FF" resolve="Jugar" />
      </node>
      <node concept="sw7aC" id="sw9G1" role="sw7qw">
        <property role="sw7qq" value="0" />
        <ref role="sw7qr" node="sw9FR" resolve="Consentir" />
      </node>
      <node concept="sw7aC" id="sw9G2" role="sw7qw">
        <property role="sw7qq" value="1" />
        <ref role="sw7qr" node="sw9FJ" resolve="Comer" />
      </node>
      <node concept="sw7aD" id="sw9G3" role="sw7qw">
        <property role="sw7qs" value="sw7DO/SALUD" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="50" />
      </node>
      <node concept="sw7aD" id="sw9G4" role="sw7qw">
        <property role="sw7qs" value="sw7DM/PANCITA_LLENA" />
        <property role="sw7qt" value="sw7Fl/AL_MENOS" />
        <property role="sw7qu" value="60" />
      </node>
    </node>
  </node>
</model>


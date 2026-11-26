<?xml version='1.0' encoding='UTF-8'?>
<model ref="r:84fa7f62-0ddf-5a6f-8c74-aba4b2da7c79(co.compiladores.toby.pruebas.casos@tests)">
  <persistence version="9" />
  <languages>
    <use id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test" version="6" />
    <use id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest" version="1" />
    <use id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage" version="12" />
    <use id="da96f658-9459-4299-8834-041382b53ff4" name="co.compiladores.toby" version="0" />
  </languages>
  <imports>
    <import index="rt" ref="6476d368-1cb4-409c-8bd1-343519a1d6e4/java:toby.runtime(co.compiladores.toby.runtime/)" />
    <import index="jdk" ref="6354ebe7-c22a-4a0f-ac54-50b52ab9b065/java:java.lang(JDK/)" />
  </imports>
  <registry>
    <language id="8585453e-6bfb-4d80-98de-b16074f1d86c" name="jetbrains.mps.lang.test">
      <concept id="1216913645126" name="jetbrains.mps.lang.test.structure.NodesTestCase" flags="lg" index="1lH9Xt">
        <property id="2616911529524314943" name="accessMode" index="3DII0k" />
        <child id="1217501822150" name="nodesToCheck" index="1SKRRt" />
        <child id="1217501895093" name="testMethods" index="tm" />
      </concept>
      <concept id="1216989428737" name="jetbrains.mps.lang.test.structure.TestNode" flags="ng" index="1qefOq">
        <child id="1216989461394" name="nodeToCheck" index="1qenE9" />
      </concept>
      <concept id="1225978065297" name="jetbrains.mps.lang.test.structure.SimpleNodeTest" flags="ng" index="tmethod" />
      <concept id="1210673684636" name="jetbrains.mps.lang.test.structure.TestNodeAnnotation" flags="ng" index="tmark" />
      <concept id="1210674524691" name="jetbrains.mps.lang.test.structure.TestNodeReference" flags="nn" index="tref">
        <reference id="1210674534086" name="declaration" index="tdecl" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1133920641626" name="jetbrains.mps.lang.core.structure.BaseConcept" flags="ng" index="2VYdi">
        <child id="5169995583184591170" name="smodelAttribute" index="lGtFl" />
      </concept>
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1068580123132" name="jetbrains.mps.baseLanguage.structure.BaseMethodDeclaration" flags="ng" index="3clF44">
        <child id="1068580123133" name="returnType" index="3clF45" />
        <child id="1068580123134" name="parameter" index="3clF46" />
        <child id="1068580123135" name="body" index="3clF47" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1202948039474" name="jetbrains.mps.baseLanguage.structure.InstanceMethodCallOperation" flags="nn" index="liA8E" />
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1068581517677" name="jetbrains.mps.baseLanguage.structure.VoidType" flags="in" index="tvoid" />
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
    <language id="f61473f9-130f-42f6-b98d-6c438812c2f6" name="jetbrains.mps.baseLanguage.unitTest">
      <concept id="1171981022339" name="jetbrains.mps.baseLanguage.unitTest.structure.AssertTrue" flags="nn" index="ttrue">
        <child id="1171981057159" name="condition" index="tcond" />
      </concept>
    </language>
  </registry>
  <node concept="1lH9Xt" id="sw9Hs">
    <property role="TrG5h" value="Caso_01_RutinaCumple" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="sw9Ht" role="1SKRRt">
      <node concept="tsw7aw" id="sw9E_" role="1qenE9">
        <property role="TrG5h" value="Valido_01_RutinaCumple" />
        <node concept="tsw7ax" id="sw9EA" role="lsw7q8">
          <property role="psw7qc" value="50" />
          <property role="psw7qd" value="80" />
          <property role="psw7qe" value="3" />
          <node concept="tsw7aF" id="sw9EB" role="lsw7qf">
            <property role="psw7qv" value="100" />
          </node>
          <node concept="tsw7aG" id="sw9EC" role="lsw7qg">
            <property role="psw7qv" value="40" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9ED" role="lsw7q9">
          <property role="TrG5h" value="Jugar" />
          <node concept="tsw7az" id="sw9EE" role="lsw7qh">
            <property role="psw7qj" value="sw7DL/ENERGIA" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="30" />
          </node>
          <node concept="tsw7a$" id="sw9EF" role="lsw7qi">
            <property role="psw7qm" value="sw7DL/ENERGIA" />
            <property role="psw7qn" value="-30" />
          </node>
          <node concept="tsw7a$" id="sw9EG" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="-20" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9EH" role="lsw7q9">
          <property role="TrG5h" value="Comer" />
          <node concept="tsw7az" id="sw9EI" role="lsw7qh">
            <property role="psw7qj" value="sw7DN/PORCIONES" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="1" />
          </node>
          <node concept="tsw7a$" id="sw9EJ" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="40" />
          </node>
          <node concept="tsw7a$" id="sw9EK" role="lsw7qi">
            <property role="psw7qm" value="sw7DN/PORCIONES" />
            <property role="psw7qn" value="-1" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9EL" role="lsw7q9">
          <property role="TrG5h" value="Dormir" />
          <node concept="tsw7az" id="sw9EM" role="lsw7qh">
            <property role="psw7qj" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="70" />
          </node>
          <node concept="tsw7a$" id="sw9EN" role="lsw7qi">
            <property role="psw7qm" value="sw7DL/ENERGIA" />
            <property role="psw7qn" value="40" />
          </node>
          <node concept="tsw7a$" id="sw9EO" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="-10" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9EP" role="lsw7q9">
          <property role="TrG5h" value="Consentir" />
          <node concept="tsw7a$" id="sw9EQ" role="lsw7qi">
            <property role="psw7qm" value="sw7DP/FELICIDAD" />
            <property role="psw7qn" value="20" />
          </node>
        </node>
        <node concept="tsw7a_" id="sw9ER" role="lsw7qa">
          <node concept="tsw7aA" id="sw9ES" role="lsw7qo">
            <ref role="lsw7qp" node="sw9ED" resolve="Jugar" />
          </node>
          <node concept="tsw7aA" id="sw9ET" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EH" resolve="Comer" />
          </node>
          <node concept="tsw7aA" id="sw9EU" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EL" resolve="Dormir" />
          </node>
          <node concept="tsw7aA" id="sw9EV" role="lsw7qo">
            <ref role="lsw7qp" node="sw9ED" resolve="Jugar" />
          </node>
          <node concept="tsw7aA" id="sw9EW" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EL" resolve="Dormir" />
          </node>
          <node concept="tsw7aA" id="sw9EX" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EH" resolve="Comer" />
          </node>
          <node concept="tsw7aA" id="sw9EY" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EL" resolve="Dormir" />
          </node>
          <node concept="tsw7aA" id="sw9EZ" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EP" resolve="Consentir" />
          </node>
          <node concept="tsw7aA" id="sw9F0" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EP" resolve="Consentir" />
          </node>
          <node concept="tsw7aA" id="sw9F1" role="lsw7qo">
            <ref role="lsw7qp" node="sw9EP" resolve="Consentir" />
          </node>
        </node>
        <node concept="tsw7aH" id="sw9F2" role="lsw7qb">
          <node concept="tsw7aC" id="sw9F3" role="lsw7qw">
            <property role="psw7qq" value="2" />
            <ref role="lsw7qr" node="sw9ED" resolve="Jugar" />
          </node>
          <node concept="tsw7aC" id="sw9F4" role="lsw7qw">
            <property role="psw7qq" value="3" />
            <ref role="lsw7qr" node="sw9EP" resolve="Consentir" />
          </node>
          <node concept="tsw7aC" id="sw9F5" role="lsw7qw">
            <property role="psw7qq" value="3" />
            <ref role="lsw7qr" node="sw9EL" resolve="Dormir" />
          </node>
          <node concept="tsw7aD" id="sw9F6" role="lsw7qw">
            <property role="psw7qs" value="sw7DL/ENERGIA" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="90" />
          </node>
          <node concept="tsw7aD" id="sw9F7" role="lsw7qw">
            <property role="psw7qs" value="sw7DP/FELICIDAD" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="90" />
          </node>
          <node concept="tsw7aD" id="sw9F8" role="lsw7qw">
            <property role="psw7qs" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="70" />
          </node>
          <node concept="tsw7aD" id="sw9F9" role="lsw7qw">
            <property role="psw7qs" value="sw7DO/SALUD" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="90" />
          </node>
        </node>
        <node concept="tmark" id="sw9Hu" role="lGtFl">
          <property role="TrG5h" value="modelo" />
        </node>
      </node>
    </node>
    <node concept="tmethod" id="sw9Hv" role="tm">
      <property role="TrG5h" value="resultadoEsperado" />
      <node concept="tvoid" id="sw9Hw" role="3clF45" />
      <node concept="3clFbS" id="sw9Hx" role="3clF47">
        <node concept="ttrue" id="sw9Hy" role="3cqZAp">
          <node concept="2OqwBi" id="sw9Hz" role="tcond">
            <node concept="2YIFZM" id="sw9H$" role="2Oq$k0">
              <ref role="1Pybhc" to="rt:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="rt:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="tref" id="sw9H_" role="37wK5m">
                <ref role="tdecl" node="sw9Hu" resolve="modelo" />
              </node>
            </node>
            <node concept="liA8E" id="sw9HA" role="2OqNvi">
              <ref role="37wK5l" to="jdk:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="sw9HB" role="37wK5m">
                <property role="Xl_RC" value="CUMPLE LA META" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="sw9HC">
    <property role="TrG5h" value="Caso_02_AlternativaMinima" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="sw9HD" role="1SKRRt">
      <node concept="tsw7aw" id="sw9Fa" role="1qenE9">
        <property role="TrG5h" value="Valido_02_AlternativaMinima" />
        <node concept="tsw7ax" id="sw9Fb" role="lsw7q8">
          <property role="psw7qc" value="50" />
          <property role="psw7qd" value="80" />
          <property role="psw7qe" value="3" />
          <node concept="tsw7aF" id="sw9Fc" role="lsw7qf">
            <property role="psw7qv" value="100" />
          </node>
          <node concept="tsw7aG" id="sw9Fd" role="lsw7qg">
            <property role="psw7qv" value="40" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9Fe" role="lsw7q9">
          <property role="TrG5h" value="Jugar" />
          <node concept="tsw7az" id="sw9Ff" role="lsw7qh">
            <property role="psw7qj" value="sw7DL/ENERGIA" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="30" />
          </node>
          <node concept="tsw7a$" id="sw9Fg" role="lsw7qi">
            <property role="psw7qm" value="sw7DL/ENERGIA" />
            <property role="psw7qn" value="-30" />
          </node>
          <node concept="tsw7a$" id="sw9Fh" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="-20" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9Fi" role="lsw7q9">
          <property role="TrG5h" value="Comer" />
          <node concept="tsw7az" id="sw9Fj" role="lsw7qh">
            <property role="psw7qj" value="sw7DN/PORCIONES" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="1" />
          </node>
          <node concept="tsw7a$" id="sw9Fk" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="40" />
          </node>
          <node concept="tsw7a$" id="sw9Fl" role="lsw7qi">
            <property role="psw7qm" value="sw7DN/PORCIONES" />
            <property role="psw7qn" value="-1" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9Fm" role="lsw7q9">
          <property role="TrG5h" value="Dormir" />
          <node concept="tsw7az" id="sw9Fn" role="lsw7qh">
            <property role="psw7qj" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="70" />
          </node>
          <node concept="tsw7a$" id="sw9Fo" role="lsw7qi">
            <property role="psw7qm" value="sw7DL/ENERGIA" />
            <property role="psw7qn" value="40" />
          </node>
          <node concept="tsw7a$" id="sw9Fp" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="-10" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9Fq" role="lsw7q9">
          <property role="TrG5h" value="Consentir" />
          <node concept="tsw7a$" id="sw9Fr" role="lsw7qi">
            <property role="psw7qm" value="sw7DP/FELICIDAD" />
            <property role="psw7qn" value="20" />
          </node>
        </node>
        <node concept="tsw7a_" id="sw9Fs" role="lsw7qa">
          <node concept="tsw7aA" id="sw9Ft" role="lsw7qo">
            <ref role="lsw7qp" node="sw9Fq" resolve="Consentir" />
          </node>
          <node concept="tsw7aA" id="sw9Fu" role="lsw7qo">
            <ref role="lsw7qp" node="sw9Fq" resolve="Consentir" />
          </node>
          <node concept="tsw7aA" id="sw9Fv" role="lsw7qo">
            <ref role="lsw7qp" node="sw9Fe" resolve="Jugar" />
          </node>
          <node concept="tsw7aA" id="sw9Fw" role="lsw7qo">
            <ref role="lsw7qp" node="sw9Fi" resolve="Comer" />
          </node>
          <node concept="tsw7aA" id="sw9Fx" role="lsw7qo">
            <ref role="lsw7qp" node="sw9Fe" resolve="Jugar" />
          </node>
        </node>
        <node concept="tsw7aH" id="sw9Fy" role="lsw7qb">
          <node concept="tsw7aC" id="sw9Fz" role="lsw7qw">
            <property role="psw7qq" value="2" />
            <ref role="lsw7qr" node="sw9Fe" resolve="Jugar" />
          </node>
          <node concept="tsw7aC" id="sw9F$" role="lsw7qw">
            <property role="psw7qq" value="2" />
            <ref role="lsw7qr" node="sw9Fq" resolve="Consentir" />
          </node>
          <node concept="tsw7aC" id="sw9F_" role="lsw7qw">
            <property role="psw7qq" value="1" />
            <ref role="lsw7qr" node="sw9Fi" resolve="Comer" />
          </node>
          <node concept="tsw7aD" id="sw9FA" role="lsw7qw">
            <property role="psw7qs" value="sw7DP/FELICIDAD" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="80" />
          </node>
        </node>
        <node concept="tmark" id="sw9HE" role="lGtFl">
          <property role="TrG5h" value="modelo" />
        </node>
      </node>
    </node>
    <node concept="tmethod" id="sw9HF" role="tm">
      <property role="TrG5h" value="resultadoEsperado" />
      <node concept="tvoid" id="sw9HG" role="3clF45" />
      <node concept="3clFbS" id="sw9HH" role="3clF47">
        <node concept="ttrue" id="sw9HI" role="3cqZAp">
          <node concept="2OqwBi" id="sw9HJ" role="tcond">
            <node concept="2YIFZM" id="sw9HK" role="2Oq$k0">
              <ref role="1Pybhc" to="rt:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="rt:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="tref" id="sw9HL" role="37wK5m">
                <ref role="tdecl" node="sw9HE" resolve="modelo" />
              </node>
            </node>
            <node concept="liA8E" id="sw9HM" role="2OqNvi">
              <ref role="37wK5l" to="jdk:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="sw9HN" role="37wK5m">
                <property role="Xl_RC" value="5. Jugar | BLOQUEO" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ttrue" id="sw9HO" role="3cqZAp">
          <node concept="2OqwBi" id="sw9HP" role="tcond">
            <node concept="2YIFZM" id="sw9HQ" role="2Oq$k0">
              <ref role="1Pybhc" to="rt:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="rt:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="tref" id="sw9HR" role="37wK5m">
                <ref role="tdecl" node="sw9HE" resolve="modelo" />
              </node>
            </node>
            <node concept="liA8E" id="sw9HS" role="2OqNvi">
              <ref role="37wK5l" to="jdk:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="sw9HT" role="37wK5m">
                <property role="Xl_RC" value="Alternativa mínima (6 pasos)" />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="1lH9Xt" id="sw9HU">
    <property role="TrG5h" value="Caso_03_MetaImposible" />
    <property role="3DII0k" value="2hh8MJdVwqX/command" />
    <node concept="1qefOq" id="sw9HV" role="1SKRRt">
      <node concept="tsw7aw" id="sw9FB" role="1qenE9">
        <property role="TrG5h" value="Valido_03_MetaImposible" />
        <node concept="tsw7ax" id="sw9FC" role="lsw7q8">
          <property role="psw7qc" value="50" />
          <property role="psw7qd" value="80" />
          <property role="psw7qe" value="3" />
          <node concept="tsw7aF" id="sw9FD" role="lsw7qf">
            <property role="psw7qv" value="100" />
          </node>
          <node concept="tsw7aG" id="sw9FE" role="lsw7qg">
            <property role="psw7qv" value="40" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9FF" role="lsw7q9">
          <property role="TrG5h" value="Jugar" />
          <node concept="tsw7az" id="sw9FG" role="lsw7qh">
            <property role="psw7qj" value="sw7DL/ENERGIA" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="30" />
          </node>
          <node concept="tsw7a$" id="sw9FH" role="lsw7qi">
            <property role="psw7qm" value="sw7DL/ENERGIA" />
            <property role="psw7qn" value="-30" />
          </node>
          <node concept="tsw7a$" id="sw9FI" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="-20" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9FJ" role="lsw7q9">
          <property role="TrG5h" value="Comer" />
          <node concept="tsw7az" id="sw9FK" role="lsw7qh">
            <property role="psw7qj" value="sw7DN/PORCIONES" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="1" />
          </node>
          <node concept="tsw7a$" id="sw9FL" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="40" />
          </node>
          <node concept="tsw7a$" id="sw9FM" role="lsw7qi">
            <property role="psw7qm" value="sw7DN/PORCIONES" />
            <property role="psw7qn" value="-1" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9FN" role="lsw7q9">
          <property role="TrG5h" value="Dormir" />
          <node concept="tsw7az" id="sw9FO" role="lsw7qh">
            <property role="psw7qj" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qk" value="sw7Fl/AL_MENOS" />
            <property role="psw7ql" value="70" />
          </node>
          <node concept="tsw7a$" id="sw9FP" role="lsw7qi">
            <property role="psw7qm" value="sw7DL/ENERGIA" />
            <property role="psw7qn" value="40" />
          </node>
          <node concept="tsw7a$" id="sw9FQ" role="lsw7qi">
            <property role="psw7qm" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qn" value="-10" />
          </node>
        </node>
        <node concept="tsw7ay" id="sw9FR" role="lsw7q9">
          <property role="TrG5h" value="Consentir" />
          <node concept="tsw7a$" id="sw9FS" role="lsw7qi">
            <property role="psw7qm" value="sw7DP/FELICIDAD" />
            <property role="psw7qn" value="20" />
          </node>
        </node>
        <node concept="tsw7a_" id="sw9FT" role="lsw7qa">
          <node concept="tsw7aA" id="sw9FU" role="lsw7qo">
            <ref role="lsw7qp" node="sw9FN" resolve="Dormir" />
          </node>
          <node concept="tsw7aA" id="sw9FV" role="lsw7qo">
            <ref role="lsw7qp" node="sw9FF" resolve="Jugar" />
          </node>
          <node concept="tsw7aA" id="sw9FW" role="lsw7qo">
            <ref role="lsw7qp" node="sw9FF" resolve="Jugar" />
          </node>
          <node concept="tsw7aA" id="sw9FX" role="lsw7qo">
            <ref role="lsw7qp" node="sw9FJ" resolve="Comer" />
          </node>
          <node concept="tsw7aA" id="sw9FY" role="lsw7qo">
            <ref role="lsw7qp" node="sw9FF" resolve="Jugar" />
          </node>
        </node>
        <node concept="tsw7aH" id="sw9FZ" role="lsw7qb">
          <node concept="tsw7aC" id="sw9G0" role="lsw7qw">
            <property role="psw7qq" value="3" />
            <ref role="lsw7qr" node="sw9FF" resolve="Jugar" />
          </node>
          <node concept="tsw7aC" id="sw9G1" role="lsw7qw">
            <property role="psw7qq" value="0" />
            <ref role="lsw7qr" node="sw9FR" resolve="Consentir" />
          </node>
          <node concept="tsw7aC" id="sw9G2" role="lsw7qw">
            <property role="psw7qq" value="1" />
            <ref role="lsw7qr" node="sw9FJ" resolve="Comer" />
          </node>
          <node concept="tsw7aD" id="sw9G3" role="lsw7qw">
            <property role="psw7qs" value="sw7DO/SALUD" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="50" />
          </node>
          <node concept="tsw7aD" id="sw9G4" role="lsw7qw">
            <property role="psw7qs" value="sw7DM/PANCITA_LLENA" />
            <property role="psw7qt" value="sw7Fl/AL_MENOS" />
            <property role="psw7qu" value="60" />
          </node>
        </node>
        <node concept="tmark" id="sw9HW" role="lGtFl">
          <property role="TrG5h" value="modelo" />
        </node>
      </node>
    </node>
    <node concept="tmethod" id="sw9HX" role="tm">
      <property role="TrG5h" value="resultadoEsperado" />
      <node concept="tvoid" id="sw9HY" role="3clF45" />
      <node concept="3clFbS" id="sw9HZ" role="3clF47">
        <node concept="ttrue" id="sw9I0" role="3cqZAp">
          <node concept="2OqwBi" id="sw9I1" role="tcond">
            <node concept="2YIFZM" id="sw9I2" role="2Oq$k0">
              <ref role="1Pybhc" to="rt:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="rt:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="tref" id="sw9I3" role="37wK5m">
                <ref role="tdecl" node="sw9HW" resolve="modelo" />
              </node>
            </node>
            <node concept="liA8E" id="sw9I4" role="2OqNvi">
              <ref role="37wK5l" to="jdk:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="sw9I5" role="37wK5m">
                <property role="Xl_RC" value="Pancita llena está en 50" />
              </node>
            </node>
          </node>
        </node>
        <node concept="ttrue" id="sw9I6" role="3cqZAp">
          <node concept="2OqwBi" id="sw9I7" role="tcond">
            <node concept="2YIFZM" id="sw9I8" role="2Oq$k0">
              <ref role="1Pybhc" to="rt:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="rt:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="tref" id="sw9I9" role="37wK5m">
                <ref role="tdecl" node="sw9HW" resolve="modelo" />
              </node>
            </node>
            <node concept="liA8E" id="sw9Ia" role="2OqNvi">
              <ref role="37wK5l" to="jdk:~String.contains(java.lang.CharSequence)" resolve="contains" />
              <node concept="Xl_RD" id="sw9Ib" role="37wK5m">
                <property role="Xl_RC" value="No existe una rutina que cumpla la meta." />
              </node>
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

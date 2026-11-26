<?xml version='1.0' encoding='UTF-8'?>
<model ref="r:8f746103-9548-506b-aaa0-6849167be37d(co.compiladores.toby.typesystem)">
  <persistence version="9" />
  <languages>
    <devkit ref="00000000-0000-4000-0000-1de82b3a4936(jetbrains.mps.devkit.aspect.typesystem)" />
  </languages>
  <imports>
    <import index="toby" ref="r:94356c92-e859-5723-a110-dba7bcd4d7bd(co.compiladores.toby.structure)" />
    <import index="rt" ref="6476d368-1cb4-409c-8bd1-343519a1d6e4/java:toby.runtime(co.compiladores.toby.runtime/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1197027756228" name="jetbrains.mps.baseLanguage.structure.DotExpression" flags="nn" index="2OqwBi">
        <child id="1197027771414" name="operand" index="2Oq$k0" />
        <child id="1197027833540" name="operation" index="2OqNvi" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1068580123159" name="jetbrains.mps.baseLanguage.structure.IfStatement" flags="nn" index="3clFbJ">
        <child id="1082485599094" name="ifFalseStatement" index="9aQIa" />
        <child id="1068580123160" name="condition" index="3clFbw" />
        <child id="1068580123161" name="ifTrue" index="3clFbx" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1068580320020" name="jetbrains.mps.baseLanguage.structure.IntegerConstant" flags="nn" index="3cmrfG">
        <property id="1068580320021" name="value" index="3cmrfH" />
      </concept>
      <concept id="1081506762703" name="jetbrains.mps.baseLanguage.structure.GreaterThanExpression" flags="nn" index="3eOSWO" />
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
      <concept id="1081773326031" name="jetbrains.mps.baseLanguage.structure.BinaryOperation" flags="nn" index="3uHJSO">
        <child id="1081773367579" name="rightExpression" index="3uHU7w" />
        <child id="1081773367580" name="leftExpression" index="3uHU7B" />
      </concept>
      <concept id="1081506773034" name="jetbrains.mps.baseLanguage.structure.LessThanExpression" flags="nn" index="3eOVzh" />
    </language>
    <language id="7a5dda62-9140-4668-ab76-d5ed1746f2b2" name="jetbrains.mps.lang.typesystem">
      <concept id="1175517767210" name="jetbrains.mps.lang.typesystem.structure.ReportErrorStatement" flags="nn" index="2MkqsV">
        <child id="1175517851849" name="errorString" index="2MkJ7o" />
      </concept>
      <concept id="1195213580585" name="jetbrains.mps.lang.typesystem.structure.AbstractCheckingRule" flags="ig" index="18hYwZ">
        <child id="1195213635060" name="body" index="18ibNy" />
      </concept>
      <concept id="1195214364922" name="jetbrains.mps.lang.typesystem.structure.NonTypesystemRule" flags="ig" index="18kY7G" />
      <concept id="3937244445246642777" name="jetbrains.mps.lang.typesystem.structure.AbstractReportStatement" flags="ng" index="1urrMJ">
        <child id="4151386225412414934" name="issueType" index="3iHb8g" />
        <child id="3937244445246643221" name="helginsIntention" index="1urrFz" />
        <child id="3937244445246642781" name="nodeToReport" index="1urrMF" />
      </concept>
      <concept id="1174642788531" name="jetbrains.mps.lang.typesystem.structure.ConceptReference" flags="ig" index="1YaCAy">
        <reference id="1174642800329" name="concept" index="1YaFvo" />
      </concept>
      <concept id="1174648085619" name="jetbrains.mps.lang.typesystem.structure.AbstractRule" flags="ng" index="1YuPPy">
        <child id="1174648101952" name="applicableNode" index="1YuTPh" />
      </concept>
      <concept id="1174650418652" name="jetbrains.mps.lang.typesystem.structure.ApplicableNodeReference" flags="nn" index="1YBJjd">
        <reference id="1174650432090" name="applicableNode" index="1YBMHb" />
      </concept>
    </language>
    <language id="7866978e-a0f0-4cc7-81bc-4d213d9375e1" name="jetbrains.mps.lang.smodel">
      <concept id="1138056022639" name="jetbrains.mps.lang.smodel.structure.SPropertyAccess" flags="nn" index="3TrcHB">
        <reference id="1138056395725" name="property" index="3TsBF5" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="18kY7G" id="sw9Cw">
    <property role="TrG5h" value="CantidadNoNegativa" />
    <node concept="1YaCAy" id="sw9Cx" role="1YuTPh">
      <property role="TrG5h" value="elemento" />
      <ref role="1YaFvo" to="toby:sw7aC" resolve="ObjetivoDeAccion" />
    </node>
    <node concept="3clFbS" id="sw9Cy" role="18ibNy">
      <node concept="3clFbJ" id="sw9Cz" role="3cqZAp">
        <node concept="3eOVzh" id="sw9C$" role="3clFbw">
          <node concept="2OqwBi" id="sw9C_" role="3uHU7B">
            <node concept="1YBJjd" id="sw9CA" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9Cx" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9CB" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qq" resolve="cantidad" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9CC" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9CD" role="3clFbx">
          <node concept="2MkqsV" id="sw9CE" role="3cqZAp">
            <node concept="Xl_RD" id="sw9CF" role="2MkJ7o">
              <property role="Xl_RC" value="La cantidad exacta debe ser un entero no negativo." />
            </node>
            <node concept="1YBJjd" id="sw9CG" role="1urrMF">
              <ref role="1YBMHb" node="sw9Cx" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="sw9CH">
    <property role="TrG5h" value="EstadoInicialEnRango" />
    <node concept="1YaCAy" id="sw9CI" role="1YuTPh">
      <property role="TrG5h" value="elemento" />
      <ref role="1YaFvo" to="toby:sw7ax" resolve="EstadoInicial" />
    </node>
    <node concept="3clFbS" id="sw9CJ" role="18ibNy">
      <node concept="3clFbJ" id="sw9CK" role="3cqZAp">
        <node concept="3eOVzh" id="sw9CL" role="3clFbw">
          <node concept="2OqwBi" id="sw9CM" role="3uHU7B">
            <node concept="1YBJjd" id="sw9CN" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9CO" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qc" resolve="energia" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9CP" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9CQ" role="3clFbx">
          <node concept="2MkqsV" id="sw9CR" role="3cqZAp">
            <node concept="Xl_RD" id="sw9CS" role="2MkJ7o">
              <property role="Xl_RC" value="La energía inicial debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9CT" role="1urrMF">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="sw9CU" role="3cqZAp">
        <node concept="3eOSWO" id="sw9CV" role="3clFbw">
          <node concept="2OqwBi" id="sw9CW" role="3uHU7B">
            <node concept="1YBJjd" id="sw9CX" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9CY" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qc" resolve="energia" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9CZ" role="3uHU7w">
            <property role="3cmrfH" value="100" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9D0" role="3clFbx">
          <node concept="2MkqsV" id="sw9D1" role="3cqZAp">
            <node concept="Xl_RD" id="sw9D2" role="2MkJ7o">
              <property role="Xl_RC" value="La energía inicial debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9D3" role="1urrMF">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="sw9D4" role="3cqZAp">
        <node concept="3eOVzh" id="sw9D5" role="3clFbw">
          <node concept="2OqwBi" id="sw9D6" role="3uHU7B">
            <node concept="1YBJjd" id="sw9D7" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9D8" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qd" resolve="pancitaLlena" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9D9" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9Da" role="3clFbx">
          <node concept="2MkqsV" id="sw9Db" role="3cqZAp">
            <node concept="Xl_RD" id="sw9Dc" role="2MkJ7o">
              <property role="Xl_RC" value="La Pancita llena inicial debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9Dd" role="1urrMF">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="sw9De" role="3cqZAp">
        <node concept="3eOSWO" id="sw9Df" role="3clFbw">
          <node concept="2OqwBi" id="sw9Dg" role="3uHU7B">
            <node concept="1YBJjd" id="sw9Dh" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9Di" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qd" resolve="pancitaLlena" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9Dj" role="3uHU7w">
            <property role="3cmrfH" value="100" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9Dk" role="3clFbx">
          <node concept="2MkqsV" id="sw9Dl" role="3cqZAp">
            <node concept="Xl_RD" id="sw9Dm" role="2MkJ7o">
              <property role="Xl_RC" value="La Pancita llena inicial debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9Dn" role="1urrMF">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="sw9Do" role="3cqZAp">
        <node concept="3eOVzh" id="sw9Dp" role="3clFbw">
          <node concept="2OqwBi" id="sw9Dq" role="3uHU7B">
            <node concept="1YBJjd" id="sw9Dr" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9Ds" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qe" resolve="porcionesDeComida" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9Dt" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9Du" role="3clFbx">
          <node concept="2MkqsV" id="sw9Dv" role="3cqZAp">
            <node concept="Xl_RD" id="sw9Dw" role="2MkJ7o">
              <property role="Xl_RC" value="Las porciones iniciales deben ser no negativas." />
            </node>
            <node concept="1YBJjd" id="sw9Dx" role="1urrMF">
              <ref role="1YBMHb" node="sw9CI" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="sw9Dy">
    <property role="TrG5h" value="RangoSalud" />
    <node concept="1YaCAy" id="sw9Dz" role="1YuTPh">
      <property role="TrG5h" value="elemento" />
      <ref role="1YaFvo" to="toby:sw7aF" resolve="Salud" />
    </node>
    <node concept="3clFbS" id="sw9D$" role="18ibNy">
      <node concept="3clFbJ" id="sw9D_" role="3cqZAp">
        <node concept="3eOVzh" id="sw9DA" role="3clFbw">
          <node concept="2OqwBi" id="sw9DB" role="3uHU7B">
            <node concept="1YBJjd" id="sw9DC" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9Dz" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9DD" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qv" resolve="valorInicial" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9DE" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9DF" role="3clFbx">
          <node concept="2MkqsV" id="sw9DG" role="3cqZAp">
            <node concept="Xl_RD" id="sw9DH" role="2MkJ7o">
              <property role="Xl_RC" value="Salud debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9DI" role="1urrMF">
              <ref role="1YBMHb" node="sw9Dz" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="sw9DJ" role="3cqZAp">
        <node concept="3eOSWO" id="sw9DK" role="3clFbw">
          <node concept="2OqwBi" id="sw9DL" role="3uHU7B">
            <node concept="1YBJjd" id="sw9DM" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9Dz" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9DN" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qv" resolve="valorInicial" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9DO" role="3uHU7w">
            <property role="3cmrfH" value="100" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9DP" role="3clFbx">
          <node concept="2MkqsV" id="sw9DQ" role="3cqZAp">
            <node concept="Xl_RD" id="sw9DR" role="2MkJ7o">
              <property role="Xl_RC" value="Salud debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9DS" role="1urrMF">
              <ref role="1YBMHb" node="sw9Dz" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="sw9DT">
    <property role="TrG5h" value="RangoFelicidad" />
    <node concept="1YaCAy" id="sw9DU" role="1YuTPh">
      <property role="TrG5h" value="elemento" />
      <ref role="1YaFvo" to="toby:sw7aG" resolve="Felicidad" />
    </node>
    <node concept="3clFbS" id="sw9DV" role="18ibNy">
      <node concept="3clFbJ" id="sw9DW" role="3cqZAp">
        <node concept="3eOVzh" id="sw9DX" role="3clFbw">
          <node concept="2OqwBi" id="sw9DY" role="3uHU7B">
            <node concept="1YBJjd" id="sw9DZ" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9DU" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9E0" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qv" resolve="valorInicial" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9E1" role="3uHU7w">
            <property role="3cmrfH" value="0" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9E2" role="3clFbx">
          <node concept="2MkqsV" id="sw9E3" role="3cqZAp">
            <node concept="Xl_RD" id="sw9E4" role="2MkJ7o">
              <property role="Xl_RC" value="Felicidad debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9E5" role="1urrMF">
              <ref role="1YBMHb" node="sw9DU" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
      <node concept="3clFbJ" id="sw9E6" role="3cqZAp">
        <node concept="3eOSWO" id="sw9E7" role="3clFbw">
          <node concept="2OqwBi" id="sw9E8" role="3uHU7B">
            <node concept="1YBJjd" id="sw9E9" role="2Oq$k0">
              <ref role="1YBMHb" node="sw9DU" resolve="elemento" />
            </node>
            <node concept="3TrcHB" id="sw9Ea" role="2OqNvi">
              <ref role="3TsBF5" to="toby:sw7qv" resolve="valorInicial" />
            </node>
          </node>
          <node concept="3cmrfG" id="sw9Eb" role="3uHU7w">
            <property role="3cmrfH" value="100" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9Ec" role="3clFbx">
          <node concept="2MkqsV" id="sw9Ed" role="3cqZAp">
            <node concept="Xl_RD" id="sw9Ee" role="2MkJ7o">
              <property role="Xl_RC" value="Felicidad debe estar entre 0 y 100." />
            </node>
            <node concept="1YBJjd" id="sw9Ef" role="1urrMF">
              <ref role="1YBMHb" node="sw9DU" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="18kY7G" id="sw9Eg">
    <property role="TrG5h" value="PorcionesSinReposicion" />
    <node concept="1YaCAy" id="sw9Eh" role="1YuTPh">
      <property role="TrG5h" value="elemento" />
      <ref role="1YaFvo" to="toby:sw7a$" resolve="Efecto" />
    </node>
    <node concept="3clFbS" id="sw9Ei" role="18ibNy">
      <node concept="3clFbJ" id="sw9Ej" role="3cqZAp">
        <node concept="2YIFZM" id="sw9Ek" role="3clFbw">
          <ref role="1Pybhc" to="rt:~Razonador" resolve="Razonador" />
          <ref role="37wK5l" to="rt:~Razonador.reponePorciones(org.jetbrains.mps.openapi.model.SNode)" resolve="reponePorciones" />
          <node concept="1YBJjd" id="sw9El" role="37wK5m">
            <ref role="1YBMHb" node="sw9Eh" resolve="elemento" />
          </node>
        </node>
        <node concept="3clFbS" id="sw9Em" role="3clFbx">
          <node concept="2MkqsV" id="sw9En" role="3cqZAp">
            <node concept="Xl_RD" id="sw9Eo" role="2MkJ7o">
              <property role="Xl_RC" value="Un efecto no puede reponer porciones de comida." />
            </node>
            <node concept="1YBJjd" id="sw9Ep" role="1urrMF">
              <ref role="1YBMHb" node="sw9Eh" resolve="elemento" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>

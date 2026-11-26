<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:7f7ecf88-bdf1-5654-a9a9-143cf1966b7e(co.compiladores.toby.textGen)">
  <persistence version="9" />
  <languages>
    <devkit ref="fa73d85a-ac7f-447b-846c-fcdc41caa600(jetbrains.mps.devkit.aspect.textgen)" />
  </languages>
  <imports>
    <import index="gwiz" ref="r:94356c92-e859-5723-a110-dba7bcd4d7bd(co.compiladores.toby.structure)" />
    <import index="727w" ref="6476d368-1cb4-409c-8bd1-343519a1d6e4/java:toby.runtime(co.compiladores.toby.runtime/)" />
  </imports>
  <registry>
    <language id="f3061a53-9226-4cc5-a443-f952ceaf5816" name="jetbrains.mps.baseLanguage">
      <concept id="1137021947720" name="jetbrains.mps.baseLanguage.structure.ConceptFunction" flags="in" index="2VMwT0">
        <child id="1137022507850" name="body" index="2VODD2" />
      </concept>
      <concept id="1070475926800" name="jetbrains.mps.baseLanguage.structure.StringLiteral" flags="nn" index="Xl_RD">
        <property id="1070475926801" name="value" index="Xl_RC" />
      </concept>
      <concept id="1081236700937" name="jetbrains.mps.baseLanguage.structure.StaticMethodCall" flags="nn" index="2YIFZM">
        <reference id="1144433194310" name="classConcept" index="1Pybhc" />
      </concept>
      <concept id="1068580123155" name="jetbrains.mps.baseLanguage.structure.ExpressionStatement" flags="nn" index="3clFbF">
        <child id="1068580123156" name="expression" index="3clFbG" />
      </concept>
      <concept id="1068580123136" name="jetbrains.mps.baseLanguage.structure.StatementList" flags="sn" stub="5293379017992965193" index="3clFbS">
        <child id="1068581517665" name="statement" index="3cqZAp" />
      </concept>
      <concept id="1204053956946" name="jetbrains.mps.baseLanguage.structure.IMethodCall" flags="ngI" index="1ndlxa">
        <reference id="1068499141037" name="baseMethodDeclaration" index="37wK5l" />
        <child id="1068499141038" name="actualArgument" index="37wK5m" />
      </concept>
    </language>
    <language id="b83431fe-5c8f-40bc-8a36-65e25f4dd253" name="jetbrains.mps.lang.textGen">
      <concept id="8931911391946696733" name="jetbrains.mps.lang.textGen.structure.ExtensionDeclaration" flags="in" index="9MYSb" />
      <concept id="1237305334312" name="jetbrains.mps.lang.textGen.structure.NodeAppendPart" flags="ng" index="l9hG8">
        <child id="1237305790512" name="value" index="lb14g" />
      </concept>
      <concept id="1237306079178" name="jetbrains.mps.lang.textGen.structure.AppendOperation" flags="nn" index="lc7rE">
        <child id="1237306115446" name="part" index="lcghm" />
      </concept>
      <concept id="1233670071145" name="jetbrains.mps.lang.textGen.structure.ConceptTextGenDeclaration" flags="ig" index="WtQ9Q">
        <reference id="1233670257997" name="conceptDeclaration" index="WuzLi" />
        <child id="1233749296504" name="textGenBlock" index="11c4hB" />
        <child id="7991274449437422201" name="extension" index="33IsuW" />
      </concept>
      <concept id="1233748055915" name="jetbrains.mps.lang.textGen.structure.NodeParameter" flags="nn" index="117lpO" />
      <concept id="1233749247888" name="jetbrains.mps.lang.textGen.structure.GenerateTextDeclaration" flags="in" index="11bSqf" />
    </language>
  </registry>
  <node concept="WtQ9Q" id="sw9Eq">
    <ref role="WuzLi" to="gwiz:sw7aw" resolve="ModeloMascota" />
    <node concept="9MYSb" id="sw9Er" role="33IsuW">
      <node concept="3clFbS" id="sw9Es" role="2VODD2">
        <node concept="3clFbF" id="sw9Et" role="3cqZAp">
          <node concept="Xl_RD" id="sw9Eu" role="3clFbG">
            <property role="Xl_RC" value="txt" />
          </node>
        </node>
      </node>
    </node>
    <node concept="11bSqf" id="sw9Ev" role="11c4hB">
      <node concept="3clFbS" id="sw9Ew" role="2VODD2">
        <node concept="lc7rE" id="sw9Ex" role="3cqZAp">
          <node concept="l9hG8" id="sw9Ey" role="lcghm">
            <node concept="2YIFZM" id="sw9Ez" role="lb14g">
              <ref role="1Pybhc" to="727w:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="727w:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="117lpO" id="sw9E$" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
  <node concept="WtQ9Q" id="swb59">
    <ref role="WuzLi" to="gwiz:sw7aI" resolve="PlanDeCuidado" />
    <node concept="9MYSb" id="swb5a" role="33IsuW">
      <node concept="3clFbS" id="swb5b" role="2VODD2">
        <node concept="3clFbF" id="swb5c" role="3cqZAp">
          <node concept="Xl_RD" id="swb5d" role="3clFbG">
            <property role="Xl_RC" value="txt" />
          </node>
        </node>
      </node>
    </node>
    <node concept="11bSqf" id="swb5e" role="11c4hB">
      <node concept="3clFbS" id="swb5f" role="2VODD2">
        <node concept="lc7rE" id="swb5g" role="3cqZAp">
          <node concept="l9hG8" id="swb5h" role="lcghm">
            <node concept="2YIFZM" id="swb5i" role="lb14g">
              <ref role="1Pybhc" to="727w:~Razonador" resolve="Razonador" />
              <ref role="37wK5l" to="727w:~Razonador.reporte(org.jetbrains.mps.openapi.model.SNode)" resolve="reporte" />
              <node concept="117lpO" id="swb5j" role="37wK5m" />
            </node>
          </node>
        </node>
      </node>
    </node>
  </node>
</model>


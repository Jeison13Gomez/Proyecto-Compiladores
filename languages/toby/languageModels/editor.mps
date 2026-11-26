<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:03da24bc-158a-545e-bd24-d96b2dfb4023(co.compiladores.toby.editor)">
  <persistence version="9" />
  <languages>
    <use id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor" version="15" />
    <devkit ref="fbc25dd2-5da4-483a-8b19-70928e1b62d7(jetbrains.mps.devkit.general-purpose)" />
  </languages>
  <imports>
    <import index="gwiz" ref="r:94356c92-e859-5723-a110-dba7bcd4d7bd(co.compiladores.toby.structure)" />
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="18bc6592-03a6-4e29-a83a-7ff23bde13ba" name="jetbrains.mps.lang.editor">
      <concept id="1071666914219" name="jetbrains.mps.lang.editor.structure.ConceptEditorDeclaration" flags="ig" index="24kQdi" />
      <concept id="1140524381322" name="jetbrains.mps.lang.editor.structure.CellModel_ListWithRole" flags="ng" index="2czfm3">
        <child id="1140524464360" name="cellLayout" index="2czzBx" />
      </concept>
      <concept id="1106270549637" name="jetbrains.mps.lang.editor.structure.CellLayout_Horizontal" flags="nn" index="2iRfu4" />
      <concept id="1106270571710" name="jetbrains.mps.lang.editor.structure.CellLayout_Vertical" flags="nn" index="2iRkQZ" />
      <concept id="1080736578640" name="jetbrains.mps.lang.editor.structure.BaseEditorComponent" flags="ig" index="2wURMF">
        <child id="1080736633877" name="cellModel" index="2wV5jI" />
      </concept>
      <concept id="1239814640496" name="jetbrains.mps.lang.editor.structure.CellLayout_VerticalGrid" flags="nn" index="2EHx9g" />
      <concept id="1088013125922" name="jetbrains.mps.lang.editor.structure.CellModel_RefCell" flags="sg" stub="730538219795941030" index="1iCGBv">
        <child id="1088186146602" name="editorComponent" index="1sWHZn" />
      </concept>
      <concept id="1088185857835" name="jetbrains.mps.lang.editor.structure.InlineEditorComponent" flags="ig" index="1sVBvm" />
      <concept id="1139848536355" name="jetbrains.mps.lang.editor.structure.CellModel_WithRole" flags="ng" index="1$h60E">
        <property id="1140017977771" name="readOnly" index="1Intyy" />
        <reference id="1140103550593" name="relationDeclaration" index="1NtTu8" />
      </concept>
      <concept id="1073389446423" name="jetbrains.mps.lang.editor.structure.CellModel_Collection" flags="sn" stub="3013115976261988961" index="3EZMnI">
        <child id="1106270802874" name="cellLayout" index="2iSdaV" />
        <child id="1073389446424" name="childCellModel" index="3EZMnx" />
      </concept>
      <concept id="1073389577006" name="jetbrains.mps.lang.editor.structure.CellModel_Constant" flags="sn" stub="3610246225209162225" index="3F0ifn">
        <property id="1073389577007" name="text" index="3F0ifm" />
      </concept>
      <concept id="1073389658414" name="jetbrains.mps.lang.editor.structure.CellModel_Property" flags="sg" stub="730538219796134133" index="3F0A7n" />
      <concept id="1073389882823" name="jetbrains.mps.lang.editor.structure.CellModel_RefNode" flags="sg" stub="730538219795960754" index="3F1sOY" />
      <concept id="1073390211982" name="jetbrains.mps.lang.editor.structure.CellModel_RefNodeList" flags="sg" stub="2794558372793454595" index="3F2HdR" />
      <concept id="1166049232041" name="jetbrains.mps.lang.editor.structure.AbstractComponent" flags="ng" index="1XWOmA">
        <reference id="1166049300910" name="conceptDeclaration" index="1XX52x" />
      </concept>
    </language>
  </registry>
  <node concept="24kQdi" id="sw9B2">
    <ref role="1XX52x" to="gwiz:sw7aw" resolve="ModeloMascota" />
    <node concept="3EZMnI" id="sw9B0" role="2wV5jI">
      <node concept="3EZMnI" id="sw9AP" role="3EZMnx">
        <node concept="3F0ifn" id="sw9AN" role="3EZMnx">
          <property role="3F0ifm" value="TOBY  /  Modelo de cuidado" />
        </node>
        <node concept="3F0A7n" id="sw9AO" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
        <node concept="2iRfu4" id="sw9AQ" role="2iSdaV" />
      </node>
      <node concept="3F0ifn" id="sw9AR" role="3EZMnx">
        <property role="3F0ifm" value="ESTADO INICIAL" />
      </node>
      <node concept="3F1sOY" id="sw9AS" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7q8" resolve="estado" />
      </node>
      <node concept="3F0ifn" id="sw9AT" role="3EZMnx">
        <property role="3F0ifm" value="ACCIONES" />
      </node>
      <node concept="3F2HdR" id="sw9AU" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7q9" resolve="acciones" />
        <node concept="2EHx9g" id="sw9AV" role="2czzBx" />
      </node>
      <node concept="3F0ifn" id="sw9AW" role="3EZMnx">
        <property role="3F0ifm" value="RUTINA A EVALUAR (OPCIONAL)" />
      </node>
      <node concept="3F1sOY" id="sw9AX" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qa" resolve="rutina" />
      </node>
      <node concept="3F0ifn" id="sw9AY" role="3EZMnx">
        <property role="3F0ifm" value="META" />
      </node>
      <node concept="3F1sOY" id="sw9AZ" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qb" resolve="objetivo" />
      </node>
      <node concept="2iRkQZ" id="sw9B1" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9Bj">
    <ref role="1XX52x" to="gwiz:sw7ax" resolve="EstadoInicial" />
    <node concept="3EZMnI" id="sw9Bh" role="2wV5jI">
      <node concept="3EZMnI" id="sw9B5" role="3EZMnx">
        <node concept="3F0ifn" id="sw9B3" role="3EZMnx">
          <property role="3F0ifm" value="Energía" />
        </node>
        <node concept="3F0A7n" id="sw9B4" role="3EZMnx">
          <ref role="1NtTu8" to="gwiz:sw7qc" resolve="energia" />
        </node>
        <node concept="2iRfu4" id="sw9B6" role="2iSdaV" />
      </node>
      <node concept="3EZMnI" id="sw9B9" role="3EZMnx">
        <node concept="3F0ifn" id="sw9B7" role="3EZMnx">
          <property role="3F0ifm" value="Pancita llena" />
        </node>
        <node concept="3F0A7n" id="sw9B8" role="3EZMnx">
          <ref role="1NtTu8" to="gwiz:sw7qd" resolve="pancitaLlena" />
        </node>
        <node concept="2iRfu4" id="sw9Ba" role="2iSdaV" />
      </node>
      <node concept="3EZMnI" id="sw9Bd" role="3EZMnx">
        <node concept="3F0ifn" id="sw9Bb" role="3EZMnx">
          <property role="3F0ifm" value="Porciones" />
        </node>
        <node concept="3F0A7n" id="sw9Bc" role="3EZMnx">
          <ref role="1NtTu8" to="gwiz:sw7qe" resolve="porcionesDeComida" />
        </node>
        <node concept="2iRfu4" id="sw9Be" role="2iSdaV" />
      </node>
      <node concept="3F1sOY" id="sw9Bf" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qf" resolve="salud" />
      </node>
      <node concept="3F1sOY" id="sw9Bg" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qg" resolve="felicidad" />
      </node>
      <node concept="2iRkQZ" id="sw9Bi" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9Bo">
    <ref role="1XX52x" to="gwiz:sw7aF" resolve="Salud" />
    <node concept="3EZMnI" id="sw9Bm" role="2wV5jI">
      <node concept="3F0ifn" id="sw9Bk" role="3EZMnx">
        <property role="3F0ifm" value="Salud" />
      </node>
      <node concept="3F0A7n" id="sw9Bl" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qv" resolve="valorInicial" />
      </node>
      <node concept="2iRfu4" id="sw9Bn" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9Bt">
    <ref role="1XX52x" to="gwiz:sw7aG" resolve="Felicidad" />
    <node concept="3EZMnI" id="sw9Br" role="2wV5jI">
      <node concept="3F0ifn" id="sw9Bp" role="3EZMnx">
        <property role="3F0ifm" value="Felicidad" />
      </node>
      <node concept="3F0A7n" id="sw9Bq" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qv" resolve="valorInicial" />
      </node>
      <node concept="2iRfu4" id="sw9Bs" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9BI">
    <ref role="1XX52x" to="gwiz:sw7ay" resolve="Accion" />
    <node concept="3EZMnI" id="sw9BG" role="2wV5jI">
      <node concept="3EZMnI" id="sw9Bw" role="3EZMnx">
        <node concept="3F0ifn" id="sw9Bu" role="3EZMnx">
          <property role="3F0ifm" value="Acción" />
        </node>
        <node concept="3F0A7n" id="sw9Bv" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
        <node concept="2iRkQZ" id="sw9Bx" role="2iSdaV" />
      </node>
      <node concept="3EZMnI" id="sw9B_" role="3EZMnx">
        <node concept="3F0ifn" id="sw9By" role="3EZMnx">
          <property role="3F0ifm" value="Requisitos" />
        </node>
        <node concept="3F2HdR" id="sw9Bz" role="3EZMnx">
          <ref role="1NtTu8" to="gwiz:sw7qh" resolve="requisitos" />
          <node concept="2iRkQZ" id="sw9B$" role="2czzBx" />
        </node>
        <node concept="2iRkQZ" id="sw9BA" role="2iSdaV" />
      </node>
      <node concept="3EZMnI" id="sw9BE" role="3EZMnx">
        <node concept="3F0ifn" id="sw9BB" role="3EZMnx">
          <property role="3F0ifm" value="Efectos" />
        </node>
        <node concept="3F2HdR" id="sw9BC" role="3EZMnx">
          <ref role="1NtTu8" to="gwiz:sw7qi" resolve="efectos" />
          <node concept="2iRkQZ" id="sw9BD" role="2czzBx" />
        </node>
        <node concept="2iRkQZ" id="sw9BF" role="2iSdaV" />
      </node>
      <node concept="2iRfu4" id="sw9BH" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9BO">
    <ref role="1XX52x" to="gwiz:sw7az" resolve="Requisito" />
    <node concept="3EZMnI" id="sw9BM" role="2wV5jI">
      <node concept="3F0A7n" id="sw9BJ" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qj" resolve="atributo" />
      </node>
      <node concept="3F0A7n" id="sw9BK" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qk" resolve="operador" />
      </node>
      <node concept="3F0A7n" id="sw9BL" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7ql" resolve="valor" />
      </node>
      <node concept="2iRfu4" id="sw9BN" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9BU">
    <ref role="1XX52x" to="gwiz:sw7a$" resolve="Efecto" />
    <node concept="3EZMnI" id="sw9BS" role="2wV5jI">
      <node concept="3F0A7n" id="sw9BP" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qm" resolve="atributo" />
      </node>
      <node concept="3F0ifn" id="sw9BQ" role="3EZMnx">
        <property role="3F0ifm" value="cambia en" />
      </node>
      <node concept="3F0A7n" id="sw9BR" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qn" resolve="cambio" />
      </node>
      <node concept="2iRfu4" id="sw9BT" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9BX">
    <ref role="1XX52x" to="gwiz:sw7a_" resolve="Rutina" />
    <node concept="3F2HdR" id="sw9BV" role="2wV5jI">
      <ref role="1NtTu8" to="gwiz:sw7qo" resolve="pasos" />
      <node concept="2iRkQZ" id="sw9BW" role="2czzBx" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9C4">
    <ref role="1XX52x" to="gwiz:sw7aA" resolve="Paso" />
    <node concept="3EZMnI" id="sw9C2" role="2wV5jI">
      <node concept="3F0ifn" id="sw9BY" role="3EZMnx">
        <property role="3F0ifm" value="Ejecutar" />
      </node>
      <node concept="1iCGBv" id="sw9BZ" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qp" resolve="accion" />
        <node concept="1sVBvm" id="sw9C0" role="1sWHZn">
          <node concept="3F0A7n" id="sw9C1" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="2iRfu4" id="sw9C3" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9Cd">
    <ref role="1XX52x" to="gwiz:sw7aC" resolve="ObjetivoDeAccion" />
    <node concept="3EZMnI" id="sw9Cb" role="2wV5jI">
      <node concept="1iCGBv" id="sw9C5" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qr" resolve="accion" />
        <node concept="1sVBvm" id="sw9C6" role="1sWHZn">
          <node concept="3F0A7n" id="sw9C7" role="2wV5jI">
            <property role="1Intyy" value="true" />
            <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
          </node>
        </node>
      </node>
      <node concept="3F0ifn" id="sw9C8" role="3EZMnx">
        <property role="3F0ifm" value="=" />
      </node>
      <node concept="3F0A7n" id="sw9C9" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qq" resolve="cantidad" />
      </node>
      <node concept="3F0ifn" id="sw9Ca" role="3EZMnx">
        <property role="3F0ifm" value="veces" />
      </node>
      <node concept="2iRfu4" id="sw9Cc" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9Cj">
    <ref role="1XX52x" to="gwiz:sw7aD" resolve="ObjetivoDeRecurso" />
    <node concept="3EZMnI" id="sw9Ch" role="2wV5jI">
      <node concept="3F0A7n" id="sw9Ce" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qs" resolve="atributo" />
      </node>
      <node concept="3F0A7n" id="sw9Cf" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qt" resolve="operador" />
      </node>
      <node concept="3F0A7n" id="sw9Cg" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qu" resolve="valor" />
      </node>
      <node concept="2iRfu4" id="sw9Ci" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="sw9Cp">
    <ref role="1XX52x" to="gwiz:sw7aH" resolve="ObjetivoCompuesto" />
    <node concept="3EZMnI" id="sw9Cn" role="2wV5jI">
      <node concept="3F0ifn" id="sw9Ck" role="3EZMnx">
        <property role="3F0ifm" value="Cumplir todas" />
      </node>
      <node concept="3F2HdR" id="sw9Cl" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qw" resolve="objetivos" />
        <node concept="2iRkQZ" id="sw9Cm" role="2czzBx" />
      </node>
      <node concept="2iRkQZ" id="sw9Co" role="2iSdaV" />
    </node>
  </node>
  <node concept="24kQdi" id="swb4y">
    <ref role="1XX52x" to="gwiz:sw7aI" resolve="PlanDeCuidado" />
    <node concept="3EZMnI" id="swb4z" role="2wV5jI">
      <node concept="3EZMnI" id="swb4$" role="3EZMnx">
        <node concept="3F0ifn" id="swb4_" role="3EZMnx">
          <property role="3F0ifm" value="TOBY / PLAN DESDE LA META" />
        </node>
        <node concept="3F0A7n" id="swb4A" role="3EZMnx">
          <ref role="1NtTu8" to="tpck:h0TrG11" resolve="name" />
        </node>
        <node concept="2iRfu4" id="swb4B" role="2iSdaV" />
      </node>
      <node concept="3F0ifn" id="swb4J" role="3EZMnx">
        <property role="3F0ifm" value="META DE TOBY" />
      </node>
      <node concept="3F1sOY" id="swb4K" role="3EZMnx">
        <ref role="1NtTu8" to="gwiz:sw7qx" resolve="objetivo" />
      </node>
      <node concept="2iRkQZ" id="swb4L" role="2iSdaV" />
    </node>
  </node>
</model>


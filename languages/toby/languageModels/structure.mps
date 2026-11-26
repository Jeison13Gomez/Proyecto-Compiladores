<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:94356c92-e859-5723-a110-dba7bcd4d7bd(co.compiladores.toby.structure)">
  <persistence version="9" />
  <languages>
    <devkit ref="78434eb8-b0e5-444b-850d-e7c4ad2da9ab(jetbrains.mps.devkit.aspect.structure)" />
  </languages>
  <imports>
    <import index="tpck" ref="r:00000000-0000-4000-0000-011c89590288(jetbrains.mps.lang.core.structure)" />
  </imports>
  <registry>
    <language id="c72da2b9-7cce-4447-8389-f407dc1158b7" name="jetbrains.mps.lang.structure">
      <concept id="3348158742936976480" name="jetbrains.mps.lang.structure.structure.EnumerationMemberDeclaration" flags="ng" index="25R33">
        <property id="1421157252384165432" name="memberId" index="3tVfz5" />
      </concept>
      <concept id="3348158742936976479" name="jetbrains.mps.lang.structure.structure.EnumerationDeclaration" flags="ng" index="25R3W">
        <reference id="1075010451642646892" name="defaultMember" index="1H5jkz" />
        <child id="3348158742936976577" name="members" index="25R1y" />
      </concept>
      <concept id="1082978164218" name="jetbrains.mps.lang.structure.structure.DataTypeDeclaration" flags="ng" index="AxPO6">
        <property id="7791109065626895363" name="datatypeId" index="3F6X1D" />
      </concept>
      <concept id="1169125787135" name="jetbrains.mps.lang.structure.structure.AbstractConceptDeclaration" flags="ig" index="PkWjJ">
        <property id="6714410169261853888" name="conceptId" index="EcuMT" />
        <property id="4628067390765956802" name="abstract" index="R5$K7" />
        <property id="5092175715804935370" name="conceptAlias" index="34LRSv" />
        <child id="1071489727083" name="linkDeclaration" index="1TKVEi" />
        <child id="1071489727084" name="propertyDeclaration" index="1TKVEl" />
      </concept>
      <concept id="1169127622168" name="jetbrains.mps.lang.structure.structure.InterfaceConceptReference" flags="ig" index="PrWs8">
        <reference id="1169127628841" name="intfc" index="PrY4T" />
      </concept>
      <concept id="1071489090640" name="jetbrains.mps.lang.structure.structure.ConceptDeclaration" flags="ig" index="1TIwiD">
        <property id="1096454100552" name="rootable" index="19KtqR" />
        <reference id="1071489389519" name="extends" index="1TJDcQ" />
        <child id="1169129564478" name="implements" index="PzmwI" />
      </concept>
      <concept id="1071489288299" name="jetbrains.mps.lang.structure.structure.PropertyDeclaration" flags="ig" index="1TJgyi">
        <property id="241647608299431129" name="propertyId" index="IQ2nx" />
        <reference id="1082985295845" name="dataType" index="AX2Wp" />
      </concept>
      <concept id="1071489288298" name="jetbrains.mps.lang.structure.structure.LinkDeclaration" flags="ig" index="1TJgyj">
        <property id="1071599776563" name="role" index="20kJfa" />
        <property id="1071599893252" name="sourceCardinality" index="20lbJX" />
        <property id="1071599937831" name="metaClass" index="20lmBu" />
        <property id="241647608299431140" name="linkId" index="IQ2ns" />
        <reference id="1071599976176" name="target" index="20lvS9" />
      </concept>
    </language>
    <language id="ceab5195-25ea-4f22-9b92-103b95ca8c0c" name="jetbrains.mps.lang.core">
      <concept id="1169194658468" name="jetbrains.mps.lang.core.structure.INamedConcept" flags="ngI" index="TrEIO">
        <property id="1169194664001" name="name" index="TrG5h" />
      </concept>
    </language>
  </registry>
  <node concept="1TIwiD" id="sw7aw">
    <property role="TrG5h" value="ModeloMascota" />
    <property role="EcuMT" value="478180000" />
    <property role="19KtqR" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="sw9AK" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="PrWs8" id="sw9AL" role="PzmwI">
      <ref role="PrY4T" to="tpck:3fifI_xCcJN" resolve="ScopeProvider" />
    </node>
    <node concept="1TJgyj" id="sw7q8" role="1TKVEi">
      <property role="20kJfa" value="estado" />
      <property role="IQ2ns" value="478181000" />
      <property role="20lbJX" value="fLJekj4/1" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7ax" resolve="EstadoInicial" />
    </node>
    <node concept="1TJgyj" id="sw7q9" role="1TKVEi">
      <property role="20kJfa" value="acciones" />
      <property role="IQ2ns" value="478181001" />
      <property role="20lbJX" value="fLJekj6/1..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7ay" resolve="Accion" />
    </node>
    <node concept="1TJgyj" id="sw7qa" role="1TKVEi">
      <property role="20kJfa" value="rutina" />
      <property role="IQ2ns" value="478181002" />
      <property role="20lbJX" value="fLJekj3/0..1" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7a_" resolve="Rutina" />
    </node>
    <node concept="1TJgyj" id="sw7qb" role="1TKVEi">
      <property role="20kJfa" value="objetivo" />
      <property role="IQ2ns" value="478181003" />
      <property role="20lbJX" value="fLJekj4/1" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7aB" resolve="Objetivo" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7ax">
    <property role="TrG5h" value="EstadoInicial" />
    <property role="EcuMT" value="478180001" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="sw7qc" role="1TKVEl">
      <property role="TrG5h" value="energia" />
      <property role="IQ2nx" value="478181004" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyi" id="sw7qd" role="1TKVEl">
      <property role="TrG5h" value="pancitaLlena" />
      <property role="IQ2nx" value="478181005" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyi" id="sw7qe" role="1TKVEl">
      <property role="TrG5h" value="porcionesDeComida" />
      <property role="IQ2nx" value="478181006" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyj" id="sw7qf" role="1TKVEi">
      <property role="20kJfa" value="salud" />
      <property role="IQ2ns" value="478181007" />
      <property role="20lbJX" value="fLJekj4/1" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7aF" resolve="Salud" />
    </node>
    <node concept="1TJgyj" id="sw7qg" role="1TKVEi">
      <property role="20kJfa" value="felicidad" />
      <property role="IQ2ns" value="478181008" />
      <property role="20lbJX" value="fLJekj4/1" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7aG" resolve="Felicidad" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7ay">
    <property role="TrG5h" value="Accion" />
    <property role="EcuMT" value="478180002" />
    <property role="34LRSv" value="Acción" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="sw9AM" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="1TJgyj" id="sw7qh" role="1TKVEi">
      <property role="20kJfa" value="requisitos" />
      <property role="IQ2ns" value="478181009" />
      <property role="20lbJX" value="fLJekj5/0..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7az" resolve="Requisito" />
    </node>
    <node concept="1TJgyj" id="sw7qi" role="1TKVEi">
      <property role="20kJfa" value="efectos" />
      <property role="IQ2ns" value="478181010" />
      <property role="20lbJX" value="fLJekj6/1..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7a$" resolve="Efecto" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7az">
    <property role="TrG5h" value="Requisito" />
    <property role="EcuMT" value="478180003" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="sw7qj" role="1TKVEl">
      <property role="TrG5h" value="atributo" />
      <property role="IQ2nx" value="478181011" />
      <ref role="AX2Wp" node="sw7DK" resolve="AtributoMascota" />
    </node>
    <node concept="1TJgyi" id="sw7qk" role="1TKVEl">
      <property role="TrG5h" value="operador" />
      <property role="IQ2nx" value="478181012" />
      <ref role="AX2Wp" node="sw7Fk" resolve="Comparador" />
    </node>
    <node concept="1TJgyi" id="sw7ql" role="1TKVEl">
      <property role="TrG5h" value="valor" />
      <property role="IQ2nx" value="478181013" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7a$">
    <property role="TrG5h" value="Efecto" />
    <property role="EcuMT" value="478180004" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="sw7qm" role="1TKVEl">
      <property role="TrG5h" value="atributo" />
      <property role="IQ2nx" value="478181014" />
      <ref role="AX2Wp" node="sw7DK" resolve="AtributoMascota" />
    </node>
    <node concept="1TJgyi" id="sw7qn" role="1TKVEl">
      <property role="TrG5h" value="cambio" />
      <property role="IQ2nx" value="478181015" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7a_">
    <property role="TrG5h" value="Rutina" />
    <property role="EcuMT" value="478180005" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="sw7qo" role="1TKVEi">
      <property role="20kJfa" value="pasos" />
      <property role="IQ2ns" value="478181016" />
      <property role="20lbJX" value="fLJekj6/1..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7aA" resolve="Paso" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7aA">
    <property role="TrG5h" value="Paso" />
    <property role="EcuMT" value="478180006" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyj" id="sw7qp" role="1TKVEi">
      <property role="20kJfa" value="accion" />
      <property role="IQ2ns" value="478181017" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="sw7ay" resolve="Accion" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7aB">
    <property role="TrG5h" value="Objetivo" />
    <property role="EcuMT" value="478180007" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
  </node>
  <node concept="1TIwiD" id="sw7aC">
    <property role="TrG5h" value="ObjetivoDeAccion" />
    <property role="EcuMT" value="478180008" />
    <property role="34LRSv" value="Conteo exacto" />
    <ref role="1TJDcQ" node="sw7aB" resolve="Objetivo" />
    <node concept="1TJgyi" id="sw7qq" role="1TKVEl">
      <property role="TrG5h" value="cantidad" />
      <property role="IQ2nx" value="478181018" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
    <node concept="1TJgyj" id="sw7qr" role="1TKVEi">
      <property role="20kJfa" value="accion" />
      <property role="IQ2ns" value="478181019" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="sw7ay" resolve="Accion" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7aD">
    <property role="TrG5h" value="ObjetivoDeRecurso" />
    <property role="EcuMT" value="478180009" />
    <property role="34LRSv" value="Umbral de recurso" />
    <ref role="1TJDcQ" node="sw7aB" resolve="Objetivo" />
    <node concept="1TJgyi" id="sw7qs" role="1TKVEl">
      <property role="TrG5h" value="atributo" />
      <property role="IQ2nx" value="478181020" />
      <ref role="AX2Wp" node="sw7DK" resolve="AtributoMascota" />
    </node>
    <node concept="1TJgyi" id="sw7qt" role="1TKVEl">
      <property role="TrG5h" value="operador" />
      <property role="IQ2nx" value="478181021" />
      <ref role="AX2Wp" node="sw7Fk" resolve="Comparador" />
    </node>
    <node concept="1TJgyi" id="sw7qu" role="1TKVEl">
      <property role="TrG5h" value="valor" />
      <property role="IQ2nx" value="478181022" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7aE">
    <property role="TrG5h" value="Recurso" />
    <property role="EcuMT" value="478180010" />
    <property role="R5$K7" value="true" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="1TJgyi" id="sw7qv" role="1TKVEl">
      <property role="TrG5h" value="valorInicial" />
      <property role="IQ2nx" value="478181023" />
      <ref role="AX2Wp" to="tpck:fKAQMTA" resolve="integer" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7aF">
    <property role="TrG5h" value="Salud" />
    <property role="EcuMT" value="478180011" />
    <ref role="1TJDcQ" node="sw7aE" resolve="Recurso" />
  </node>
  <node concept="1TIwiD" id="sw7aG">
    <property role="TrG5h" value="Felicidad" />
    <property role="EcuMT" value="478180012" />
    <ref role="1TJDcQ" node="sw7aE" resolve="Recurso" />
  </node>
  <node concept="1TIwiD" id="sw7aH">
    <property role="TrG5h" value="ObjetivoCompuesto" />
    <property role="EcuMT" value="478180013" />
    <property role="34LRSv" value="Todos los objetivos" />
    <ref role="1TJDcQ" node="sw7aB" resolve="Objetivo" />
    <node concept="1TJgyj" id="sw7qw" role="1TKVEi">
      <property role="20kJfa" value="objetivos" />
      <property role="IQ2ns" value="478181024" />
      <property role="20lbJX" value="fLJekj6/1..n" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <ref role="20lvS9" node="sw7aB" resolve="Objetivo" />
    </node>
  </node>
  <node concept="25R3W" id="sw7DK">
    <property role="TrG5h" value="AtributoMascota" />
    <property role="3F6X1D" value="478182000" />
    <ref role="1H5jkz" node="sw7DL" resolve="ENERGIA" />
    <node concept="25R33" id="sw7DL" role="25R1y">
      <property role="TrG5h" value="ENERGIA" />
      <property role="3tVfz5" value="478182001" />
    </node>
    <node concept="25R33" id="sw7DM" role="25R1y">
      <property role="TrG5h" value="PANCITA_LLENA" />
      <property role="3tVfz5" value="478182002" />
    </node>
    <node concept="25R33" id="sw7DN" role="25R1y">
      <property role="TrG5h" value="PORCIONES" />
      <property role="3tVfz5" value="478182003" />
    </node>
    <node concept="25R33" id="sw7DO" role="25R1y">
      <property role="TrG5h" value="SALUD" />
      <property role="3tVfz5" value="478182004" />
    </node>
    <node concept="25R33" id="sw7DP" role="25R1y">
      <property role="TrG5h" value="FELICIDAD" />
      <property role="3tVfz5" value="478182005" />
    </node>
  </node>
  <node concept="25R3W" id="sw7Fk">
    <property role="TrG5h" value="Comparador" />
    <property role="3F6X1D" value="478182100" />
    <ref role="1H5jkz" node="sw7Fl" resolve="AL_MENOS" />
    <node concept="25R33" id="sw7Fl" role="25R1y">
      <property role="TrG5h" value="AL_MENOS" />
      <property role="3tVfz5" value="478182101" />
    </node>
    <node concept="25R33" id="sw7Fm" role="25R1y">
      <property role="TrG5h" value="A_LO_SUMO" />
      <property role="3tVfz5" value="478182102" />
    </node>
  </node>
  <node concept="1TIwiD" id="sw7aI">
    <property role="TrG5h" value="PlanDeCuidado" />
    <property role="EcuMT" value="478180014" />
    <property role="19KtqR" value="true" />
    <property role="34LRSv" value="Plan de cuidado" />
    <ref role="1TJDcQ" to="tpck:gw2VY9q" resolve="BaseConcept" />
    <node concept="PrWs8" id="swb4w" role="PzmwI">
      <ref role="PrY4T" to="tpck:h0TrEE$" resolve="INamedConcept" />
    </node>
    <node concept="PrWs8" id="swb4x" role="PzmwI">
      <ref role="PrY4T" to="tpck:3fifI_xCcJN" resolve="ScopeProvider" />
    </node>
    <node concept="1TJgyj" id="sw7qx" role="1TKVEi">
      <property role="20kJfa" value="objetivo" />
      <property role="IQ2ns" value="478181025" />
      <property role="20lmBu" value="fLJjDmT/aggregation" />
      <property role="20lbJX" value="fLJekj4/1" />
      <ref role="20lvS9" node="sw7aB" resolve="Objetivo" />
    </node>
  </node>
</model>


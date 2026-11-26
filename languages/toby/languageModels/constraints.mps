<?xml version="1.0" encoding="UTF-8"?>
<model ref="r:f6eaf840-2a2f-5315-a594-06fce9ac1878(co.compiladores.toby.constraints)">
  <persistence version="9" />
  <languages>
    <devkit ref="00000000-0000-4000-0000-5604ebd4f22c(jetbrains.mps.devkit.aspect.constraints)" />
  </languages>
  <imports>
    <import index="gwiz" ref="r:94356c92-e859-5723-a110-dba7bcd4d7bd(co.compiladores.toby.structure)" />
  </imports>
  <registry>
    <language id="3f4bc5f5-c6c1-4a28-8b10-c83066ffa4a1" name="jetbrains.mps.lang.constraints">
      <concept id="8401916545537438642" name="jetbrains.mps.lang.constraints.structure.InheritedNodeScopeFactory" flags="ng" index="1dDu$B">
        <reference id="8401916545537438643" name="kind" index="1dDu$A" />
      </concept>
      <concept id="1213093968558" name="jetbrains.mps.lang.constraints.structure.ConceptConstraints" flags="ng" index="1M2fIO">
        <reference id="1213093996982" name="concept" index="1M2myG" />
        <child id="1213100494875" name="referent" index="1Mr941" />
      </concept>
      <concept id="1148687176410" name="jetbrains.mps.lang.constraints.structure.NodeReferentConstraint" flags="ng" index="1N5Pfh">
        <reference id="1148687202698" name="applicableLink" index="1N5Vy1" />
        <child id="1148687345559" name="searchScopeFactory" index="1N6uqs" />
      </concept>
    </language>
  </registry>
  <node concept="1M2fIO" id="sw9Cq">
    <ref role="1M2myG" to="gwiz:sw7aA" resolve="Paso" />
    <node concept="1N5Pfh" id="sw9Cr" role="1Mr941">
      <ref role="1N5Vy1" to="gwiz:sw7qp" resolve="accion" />
      <node concept="1dDu$B" id="sw9Cs" role="1N6uqs">
        <ref role="1dDu$A" to="gwiz:sw7ay" resolve="Accion" />
      </node>
    </node>
  </node>
  <node concept="1M2fIO" id="sw9Ct">
    <ref role="1M2myG" to="gwiz:sw7aC" resolve="ObjetivoDeAccion" />
    <node concept="1N5Pfh" id="sw9Cu" role="1Mr941">
      <ref role="1N5Vy1" to="gwiz:sw7qr" resolve="accion" />
      <node concept="1dDu$B" id="sw9Cv" role="1N6uqs">
        <ref role="1dDu$A" to="gwiz:sw7ay" resolve="Accion" />
      </node>
    </node>
  </node>
</model>


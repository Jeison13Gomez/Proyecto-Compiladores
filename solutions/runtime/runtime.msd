<?xml version='1.0' encoding='UTF-8'?>
<solution name="co.compiladores.toby.runtime" uuid="6476d368-1cb4-409c-8bd1-343519a1d6e4" moduleVersion="0">
  <models>
    <modelRoot contentPath="${module}" type="java_classes">
      <sourceRoot location="lib/toby-runtime.jar" />
    </modelRoot>
  </models>
  <facets>
    <facet type="java" compile="ext" classes="mps" ext="no">
      <classes generated="false" />
      <library location="${module}/lib/toby-runtime.jar" />
    </facet>
  </facets>
  <dependencies>
    <dependency reexport="false">8865b7a8-5271-43d3-884c-6fd1d9cfdd34(MPS.OpenAPI)</dependency>
    <dependency reexport="false">6354ebe7-c22a-4a0f-ac54-50b52ab9b065(JDK)</dependency>
  </dependencies>
</solution>

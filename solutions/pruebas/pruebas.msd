<?xml version="1.0" encoding="UTF-8"?>
<solution name="co.compiladores.toby.pruebas" uuid="a760dc7f-32b8-4d06-a32d-7317c584efaa" moduleVersion="0">
  <models>
    <modelRoot contentPath="${module}" type="default">
      <sourceRoot location="models" />
    </modelRoot>
  </models>
  <facets>
    <facet type="java" compile="mps" classes="mps" ext="no">
      <classes generated="true" path="${module}/classes_gen" />
    </facet>
    <facet type="tests" />
  </facets>
  <dependencies>
    <dependency reexport="false">e57b627e-b84f-44bc-888e-db5edc01424d(co.compiladores.toby.sandbox)</dependency>
    <dependency reexport="false">6476d368-1cb4-409c-8bd1-343519a1d6e4(co.compiladores.toby.runtime)</dependency>
    <dependency reexport="false">8865b7a8-5271-43d3-884c-6fd1d9cfdd34(MPS.OpenAPI)</dependency>
  </dependencies>
  <languageVersions>
    <language slang="l:da96f658-9459-4299-8834-041382b53ff4:co.compiladores.toby" version="0" />
    <language slang="l:f3061a53-9226-4cc5-a443-f952ceaf5816:jetbrains.mps.baseLanguage" version="12" />
    <language slang="l:443f4c36-fcf5-4eb6-9500-8d06ed259e3e:jetbrains.mps.baseLanguage.classifiers" version="0" />
    <language slang="l:f61473f9-130f-42f6-b98d-6c438812c2f6:jetbrains.mps.baseLanguage.unitTest" version="1" />
    <language slang="l:4caf0310-491e-41f5-8a9b-2006b3a94898:jetbrains.mps.execution.util" version="0" />
    <language slang="l:ceab5195-25ea-4f22-9b92-103b95ca8c0c:jetbrains.mps.lang.core" version="2" />
    <language slang="l:8585453e-6bfb-4d80-98de-b16074f1d86c:jetbrains.mps.lang.test" version="6" />
    <language slang="l:9ded098b-ad6a-4657-bfd9-48636cfe8bc3:jetbrains.mps.lang.traceable" version="0" />
  </languageVersions>
  <dependencyVersions>
    <module reference="3f233e7f-b8a6-46d2-a57f-795d56775243(Annotations)" version="0" />
    <module reference="6354ebe7-c22a-4a0f-ac54-50b52ab9b065(JDK)" version="0" />
    <module reference="8865b7a8-5271-43d3-884c-6fd1d9cfdd34(MPS.OpenAPI)" version="0" />
    <module reference="a760dc7f-32b8-4d06-a32d-7317c584efaa(co.compiladores.toby.pruebas)" version="0" />
    <module reference="6476d368-1cb4-409c-8bd1-343519a1d6e4(co.compiladores.toby.runtime)" version="0" />
    <module reference="e57b627e-b84f-44bc-888e-db5edc01424d(co.compiladores.toby.sandbox)" version="0" />
  </dependencyVersions>
</solution>


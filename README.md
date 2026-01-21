# Portfolio XML/XSLT Project

## How to Generate HTML Pages

Use the following commands in your terminal (from your project directory) to generate each HTML page from your XML and XSL files using Saxon:

```
java -jar saxon-pe-10.9.jar -s:portfolio.xml -xsl:portfolio.xsl -o:index.html sectionId=home
java -jar saxon-pe-10.9.jar -s:portfolio.xml -xsl:portfolio.xsl -o:about.html sectionId=about
java -jar saxon-pe-10.9.jar -s:portfolio.xml -xsl:portfolio.xsl -o:projects.html sectionId=projects
java -jar saxon-pe-10.9.jar -s:portfolio.xml -xsl:portfolio.xsl -o:contact.html sectionId=contact
```

- Make sure `saxon-pe-10.9.jar`, `portfolio.xml`, and `portfolio.xsl` are in the same directory.
- The `sectionId` parameter determines which section of your XML is rendered to each HTML file.
- The output files (`index.html`, `about.html`, `projects.html`, `contact.html`) will be created in your project directory.

## Requirements
- Java (JRE) installed
- Saxon-PE 10.9 JAR file (or Saxon-HE if you do not need PE features)
- Your XML (`portfolio.xml`) and XSL (`portfolio.xsl`) files




<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <biblioteca>
      <llibres>
        <xsl:apply-templates select="biblioteca/llibre"/>
      </llibres>
      <revistes>
        <xsl:apply-templates select="biblioteca/revista"/>
      </revistes>
    </biblioteca>
  </xsl:template>

  <xsl:template match="llibre">
    <llibre><xsl:value-of select="titol"/></llibre>
  </xsl:template>

  <xsl:template match="revista">
    <revista codi="{@codi}"><xsl:value-of select="titol"/></revista>
  </xsl:template>

</xsl:stylesheet>
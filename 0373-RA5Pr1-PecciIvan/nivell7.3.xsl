<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:template match="/">
    <html>
      <head>
        <title>Estat dels llibres</title>
        <style>
          .disponible { color: green; }
          .prestat { color: red; }
        </style>
      </head>
      <body>
        <ul>
          <xsl:for-each select="biblioteca/llibre">
            <li class="{@estat}">
              <xsl:value-of select="titol"/> (<xsl:value-of select="@estat"/>)
            </li>
          </xsl:for-each>
        </ul>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>
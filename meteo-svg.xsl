<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns="http://www.w3.org/2000/svg">
<xsl:output method="xml" encoding="UTF-8" indent="yes"/>
<xsl:template match="/">
<svg width="900" height="520" viewBox="0 0 900 520">
  <rect width="900" height="520" fill="white"/>
  <text x="450" y="35" text-anchor="middle" font-family="Arial" font-size="24">Histogramme des températures</text>
  <line x1="60" y1="430" x2="850" y2="430" stroke="black"/>
  <line x1="60" y1="60" x2="60" y2="430" stroke="black"/>
  <xsl:for-each select="meteo/mesure[1]/ville">
    <xsl:variable name="x" select="80 + (position()-1)*95"/>
    <xsl:variable name="h" select="@temperature * 10"/>
    <rect x="{$x}" y="{430 - $h}" width="55" height="0" fill="#2196F3">
      <animate attributeName="height" from="0" to="{$h}" dur="1.5s" fill="freeze"/>
      <animate attributeName="y" from="430" to="{430 - $h}" dur="1.5s" fill="freeze"/>
    </rect>
    <text x="{$x + 27}" y="455" text-anchor="middle" font-family="Arial" font-size="12"><xsl:value-of select="@nom"/></text>
    <text x="{$x + 27}" y="{420 - $h}" text-anchor="middle" font-family="Arial" font-size="12"><xsl:value-of select="@temperature"/>°C</text>
  </xsl:for-each>
</svg>
</xsl:template></xsl:stylesheet>

<?xml version="1.0"?>
<xsl:transform version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xi="http://www.w3.org/2001/XInclude">
   <xsl:output method="xml" doctype-system="navit.dtd" cdata-section-elements="gui"/>

   <xsl:template match="/config/navit/@center">
      <xsl:attribute name="center">13.4050 52.5200</xsl:attribute>
   </xsl:template>
   <xsl:template match="/config/navit/graphics">
      <graphics type="cocoa"/>
   </xsl:template>
   <!-- A desktop installation can browse maps without a GPS receiver. -->
   <xsl:template match="/config/navit/vehicle[@name='Local GPS']|/config/navit/speech"/>
   <xsl:template match="/config/navit/vehicle[@source='demo://']">
      <vehicle name="Demo" profilename="car" enabled="yes" active="1" source="demo://"/>
   </xsl:template>
   <xsl:template match="/config/navit/mapset/xi:include">
      <xsl:copy-of select="."/>
      <map type="binfile" enabled="yes" data="$NAVIT_USER_DATADIR/*.bin"/>
   </xsl:template>
   <xsl:template match="@*|node()">
      <xsl:copy><xsl:apply-templates select="@*|node()"/></xsl:copy>
   </xsl:template>
</xsl:transform>

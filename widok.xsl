<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:variable name="tytul_strony" select="/moje_hobby/@nazwa"/>
    <xsl:variable name="liczba_figur" select="count(//figura)"/>

    <xsl:template match="/">
        <html>
            <head>
                <title><xsl:value-of select="$tytul_strony"/></title>
                <style>
                    body { font-family: Arial; margin: 20px; background: #f0f0f0; }
                    .tabelka { border-collapse: collapse; width: 50%; background: white; }
                    .tabelka td, .tabelka th { border: 1px solid black; padding: 8px; }
                    .foto { width: 50px; }
                </style>
            </head>
            <body>
                <h1>Pasja: <xsl:value-of select="$tytul_strony"/></h1>
                <p><xsl:value-of select="moje_hobby/meta/opis"/></p>
                <p>Łączna liczba zdefiniowanych figur: <xsl:value-of select="$liczba_figur"/></p>

                <xsl:apply-templates select="moje_hobby/meta/fazy_gry"/>
                
                <h2>Figury Szachowe</h2>
                <table class="tabelka">
                    <tr><th>Lp</th><th>Nazwa</th><th>Wartość</th><th>Grafika</th></tr>
                   <xsl:apply-templates select="//figura"/>
                </table>

                <h2>Otwarcia (Posortowane)</h2>
                <ul>
                    <xsl:for-each select="moje_hobby/otwarcia/otwarcie">
                        <xsl:sort select="." order="ascending"/>
                        <li>
                            <xsl:number value="position()" format="1. "/>
                            <xsl:value-of select="."/> (<xsl:value-of select="@typ"/>)
                        </li>
                    </xsl:for-each>
                </ul>

                <xsl:apply-templates select="moje_hobby/top_gracze"/>
                <xsl:apply-templates select="moje_hobby/system_tytulow"/>
                
                <h3>Przydatne linki:</h3>
                <xsl:apply-templates select="//link"/>

                <xsl:call-template name="stopka"/>
            </body>
        </html>
    </xsl:template>

    <xsl:template match="fazy_gry">
        <h3>Etapy partii:</h3>
        <ol>
            <xsl:apply-templates select="faza"/>
        </ol>
    </xsl:template>

    <xsl:template match="faza">
        <li><xsl:value-of select="."/></li>
    </xsl:template>

  <xsl:template match="figura">
    <tr>
        <td><xsl:number count="figura" format="1."/></td> 
        <td><xsl:value-of select="nazwa"/></td>
        <td>
            <xsl:choose>
                <xsl:when test="number(wartosc)">
                    <xsl:value-of select="format-number(wartosc, '#.00')"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="wartosc"/>
                </xsl:otherwise>
            </xsl:choose>
        </td>
        <td>
            <img class="foto" src="{grafika}" alt="{nazwa}"/>
        </td>
    </tr>
</xsl:template>

    <xsl:template match="top_gracze">
        <h2>Topowi Gracze </h2>
        <xsl:apply-templates select="gracz[@ranking > 2000]"/>
    </xsl:template>

    <xsl:template match="gracz">
        <p><b><xsl:value-of select="."/></b> - Ranking: <xsl:value-of select="@ranking"/></p>
    </xsl:template>

    <xsl:template match="system_tytulow">
        <h2>Wymagania na tytuły</h2>
        <xsl:apply-templates select="tytul"/>
    </xsl:template>

    <xsl:template match="tytul">
        <div>
            <xsl:choose>
                <xsl:when test="contains(., 'Arcymistrz')">
                    <strong>PRESTIŻOWY: <xsl:value-of select="."/></strong>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="."/>
                </xsl:otherwise>
            </xsl:choose>
            - od <xsl:value-of select="@min_elo"/> ELO.
        </div>
    </xsl:template>

  
  
    <xsl:template name="stopka">
        <hr/>
        <p>Natalia Wiśniewska 208146 2 projekt na hih 2026  <xsl:value-of select="concat('rok ', '2026')"/></p>
    </xsl:template>

</xsl:stylesheet>
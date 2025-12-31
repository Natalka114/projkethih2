<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <xsl:element name="KolekcjaSzachowa">
            <xsl:attribute name="dziedzina">Edukacja i Sport</xsl:attribute>

            <xsl:element name="KlasyfikacjaGry">
                <xsl:attribute name="typ_zasobow">Baza Wiedzy</xsl:attribute>

                <xsl:element name="ZestawienieBierek">
                    <xsl:attribute name="poziom_szczegolow">wysoki</xsl:attribute>

                    <xsl:element name="{moje_hobby/figury/figura[1]/nazwa}">
                        <xsl:attribute name="{moje_hobby/meta/fazy_gry/faza[1]}">
                            <xsl:value-of select="moje_hobby/meta/fazy_gry/faza[1]/@id"/>
                        </xsl:attribute>
                        
                        <xsl:for-each select="moje_hobby/meta/opis">
                            <xsl:copy>
                                <xsl:value-of select="."/>
                            </xsl:copy>
                        </xsl:for-each>
                    </xsl:element>

                    <xsl:element name="RankingMistrzowski">
                         Najwyższy ranking: <xsl:value-of select="moje_hobby/top_gracze/gracz[1]/@ranking"/>
                    </xsl:element>

                </xsl:element>
            </xsl:element>

            <xsl:copy-of select="moje_hobby/system_tytulow"/>

        </xsl:element>
    </xsl:template>

</xsl:stylesheet>
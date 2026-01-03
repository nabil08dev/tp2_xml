<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"

    version="3.0">
    <xsl:output method="html" encoding="UTF-8" indent="yes"/>
    
    <!-- Template principal -->
    <xsl:template match="/releve">
        <html>
            <head>
                <title>Relevé bancaire - Opérations CREDIT</title>
                <style>
                    table {
                    border-collapse: collapse;
                    width: 70%;
                    margin: 20px auto;
                    }
                    th, td {
                    border: 1px solid black;
                    padding: 8px;
                    text-align: center;
                    }
                    th {
                    background-color: #e0e0e0;
                    }
                    h2 {
                    text-align: center;
                    }
                </style>
            </head>
            <body>
                
                <h2>Opérations de type CREDIT</h2>
                
                <table>
                    <tr>
                        <th>Date</th>
                        <th>Montant</th>
                        <th>Description</th>
                    </tr>
                    
                    <!-- Sélection des opérations CREDIT -->
                    <xsl:for-each select="operations/operation[@type='CREDIT']">
                        <tr>
                            <td><xsl:value-of select="@date"/></td>
                            <td><xsl:value-of select="@montant"/></td>
                            <td><xsl:value-of select="@desciption"/></td>
                        </tr>
                    </xsl:for-each>
                    
                </table>
                
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
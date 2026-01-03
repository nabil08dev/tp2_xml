<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    version="3.0">
 <xsl:template match="/">
     <html>
        
             <title>bank</title>
             <style>
                 table { border-collapse: collapse; width: 64%; }
                 th, td { border: 1px solid black; padding: 5px; text-align: left; }
                 th { background-color: #f2f2f2; }
             </style>
         <body>
             <h1>relvet bancaire</h1>
             <xsl:for-each select="releve/operations">
                 <table>
                     <tr>
                         <th>type</th>
                         <th>date</th>
                         <th>montant</th>
                         <th>description</th>
                     </tr>
                     <xsl:for-each select="operation">
                         <tr>
                             <td><xsl:value-of select="@type"/></td>
                             <td><xsl:value-of select="@date"/></td>
                             <td><xsl:value-of select="@montant"/></td>
                             <td><xsl:value-of select="@desciption"/></td>
                         </tr>
                     </xsl:for-each>
                 </table>
             </xsl:for-each>
         </body>
        
     </html>
     
 </xsl:template>
</xsl:stylesheet>
<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:fn="http://www.w3.org/2005/xpath-functions"
    exclude-result-prefixes="#all"
    xmlns:wd1="urn:com.workday/bsvc"
    xmlns:wd="urn:com.workday.report/CR_INT1003A02_Student_External_Transcripts_2"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    version="3.0">
    
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    
    
    <xsl:template match="/">
        
        <H1>
            
            <xsl:apply-templates select="wd:Report_Data/wd:Report_Entry"/>
            
            </H1>
        

        </xsl:template>
    
    
    
    <xsl:template match="wd:Report_Entry">
        
        <xsl:variable name="Record" select="fn:copy-of()"/>
        
        <xsl:variable name="joinedString" select="string-join($Record/wd:Educational_Credential_group/wd:degrees_awarded_External, '|')"/>
                
              
                
        <Data1>
            
        
            <student_id><xsl:value-of select="$Record/wd:Student_group/wd:Student_ID"/></student_id>
            
            
            <!-- <Name><xsl:value-of select="$Record/wd:Student/@wd:Descriptor"/></Name> -->
            
            <!-- <test><xsl:value-of select="$Record/wd:Educational_Credential_group/wd:Educational_Credential_Name"/></test> -->
            
            
            <degrees_awarded_External><xsl:value-of select="$joinedString"/></degrees_awarded_External>
          
          
            <xsl:variable name="formatted-dates" as="xs:string*">
            
                <xsl:for-each select="$Record/wd:Student_External_Credential_group[wd:date_degrees_awarded_External]">
                    
                <xsl:variable name="raw_date" select="wd:date_degrees_awarded_External"/>
                        
                <xsl:variable name="year" select="xs:integer(substring($raw_date, 1,4))"/>
                <xsl:variable name="month" select="xs:integer(substring($raw_date, 6,2))"/>
                <xsl:variable name="day" select="xs:integer(substring($raw_date, 9,2))"/>
                            
                            
                <xsl:value-of select="concat($month, '/', $day, '/', $year)"/>
                    
          
            </xsl:for-each>
                
                
            </xsl:variable>
            
            
            <date_degrees_awarded_External><xsl:value-of select="string-join($formatted-dates, '|')"/></date_degrees_awarded_External>
      
           
            </Data1>
        
        </xsl:template>
    
    
</xsl:stylesheet>    
    
    
    
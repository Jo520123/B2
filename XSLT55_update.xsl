<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:fn="http://www.w3.org/2005/xpath-functions"
    exclude-result-prefixes="#all"
    xmlns:wd1="urn:com.workday/bsvc"
    xmlns:wd="urn:com.workday.report/CR_INT1003A02_Academic_Records_2"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    version="3.0">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
    
    <xsl:template match="/">
        <H1>
            
            <xsl:apply-templates select="wd:Report_Data/wd:Report_Entry"/>
            
        </H1>
        
    </xsl:template> 
    
    
    <xsl:variable name="lowercase" select="'abcdefghijklmnopqrstuvwxyz'"/>
    <xsl:variable name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'"/>
    
        
    <xsl:template match="wd:Report_Entry">
        
        
        <xsl:variable name="Record" select="fn:copy-of()"/>
        
        <xsl:variable name="joinedString" select="string-join($Record/wd:Student_Program_of_Study_Record_group/wd:degrees_awarded_XXX/@wd:Descriptor,'|')" />
        
        
        <!-- <Date1><xsl:value-of select="format-date(xs:date(substring($Record/wd:Student_Program_of_Study_Record_group/wd:Conferral_Date, 1, 10)), '[M]/[D]/[Y]')"/></Date1> -->      
        <!-- <xsl:variable name="joinedString2" select="string-join($Record/wd:Student_Program_of_Study_Record_group/date_degrees_awarded_XXX,'|')"/> -->
        
        
        
      
        <Data>
            
            <student_id><xsl:value-of select="$Record/wd:student_id"/></student_id>
            
            <high_school_grad_date1><xsl:value-of select="format-date(xs:date($Record/wd:Most_Recent_Secondary_Earned_Credential_LRV_CF_group/wd:high_school_grad_date1), '[M]/[D]/[Y]')"/></high_school_grad_date1>
           
            <high_school_grad_date2><xsl:text></xsl:text></high_school_grad_date2>
            
            <high_school_grad_date3><xsl:text></xsl:text></high_school_grad_date3>
                 
            <fafsa><xsl:value-of select="$Record/wd:Student_Has_an_ISIR_on_File_LRV_CF_group/wd:fafsa"/></fafsa>
            
            <default_status><xsl:value-of select="$Record/wd:Student_Has_an_ISIR_on_File_LRV_CF_group/wd:default_status"/></default_status>
                
            <degrees_awarded_XXX><xsl:value-of select="$joinedString"/></degrees_awarded_XXX>
            
            <!-- <Conferral_Date><xsl:value-of select="$joinedString2"/></Conferral_Date> -->
            
            <xsl:variable name="formatted-dates" as="xs:string*">
                
                <xsl:for-each select="$Record/wd:Student_Program_of_Study_Record_group[wd:date_degrees_awarded_XXX]">
                
                <xsl:variable name="raw_date" select="wd:date_degrees_awarded_XXX"/>
                <xsl:variable name="year" select="xs:integer(substring($raw_date, 1,4))"/>
                <xsl:variable name="month" select="xs:integer(substring($raw_date, 6,2))"/>
                <xsl:variable name="day" select="xs:integer(substring($raw_date, 9,2))"/>
                <xsl:value-of select="concat($month, '/', $day, '/', $year)"/>
                    
            </xsl:for-each>
                
            </xsl:variable>
           
            
            <!-- <Conferral_Date1><xsl:value-of select="format-date(xs:date(substring($joinedString2, 1, 10)), '[M]/[D]/[Y]')"/></Conferral_Date1> -->
            
            <date_degrees_awarded_XXX><xsl:value-of select="string-join($formatted-dates, '|')"/></date_degrees_awarded_XXX>
>
            
        </Data>
        
    </xsl:template> 
    
</xsl:stylesheet>
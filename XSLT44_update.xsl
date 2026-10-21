<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:fn="http://www.w3.org/2005/xpath-functions"
    exclude-result-prefixes="#all"
    xmlns:wd1="urn:com.workday/bsvc"
    xmlns:wd="urn:com.workday.report/CR_INT1003A02_Academic_Period_Records"
    xmlns:env="http://schemas.xmlsoap.org/soap/envelope/"
    version="3.0">
    
    <xsl:output method="xml" indent="yes"/>
    
    <xsl:mode streamable="yes" on-no-match="shallow-skip"/>
        
        <xsl:template match="/">
            <H1>
                
                <xsl:apply-templates select="wd:Report_Data/wd:Report_Entry"/>
                
                </H1>
            
        </xsl:template> 
    
    
    <xsl:variable name="lowercase" select="'abcdefghijklmnopqrstuvwxyz'" />
    <xsl:variable name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZ'" />
            
            
            <xsl:template match="wd:Report_Entry">
                
                
                <xsl:variable name="Record" select="fn:copy-of()"/>
                <!-- <xsl:variable name="Name_Detail_Data" select="$Record/t8:Student_ID"/> -->
                
                <Data>
                
                    <student_id><xsl:value-of select="$Record/wd:student_id"/></student_id>
                             
                    <dplm_code1><xsl:value-of select="$Record/wd:Academic_Record_group/wd:dplm_code1/@wd:Descriptor"/></dplm_code1>
                    
                    <dplm_code2><xsl:text></xsl:text></dplm_code2>
                    
                    <dplm_code3><xsl:text></xsl:text></dplm_code3>
                    
                    <degc_code><xsl:value-of select="$Record/wd:Primary_Educational_Credentials_group/wd:degc_code"/></degc_code>
                    
                    <high_school1><xsl:value-of select="$Record/wd:Academic_Record_group/wd:high_school1/@wd:Descriptor"/></high_school1>
                    
                    <high_school2><xsl:text></xsl:text></high_school2>
                    
                    <high_school3><xsl:text></xsl:text></high_school3>
                                 
                    <academic_standing><xsl:value-of select="$Record/wd:Transcript_Period_Line_group/wd:academic_standing"/></academic_standing>
                                    
                    <hours_currently_enrolled><xsl:value-of select="$Record/wd:Transcript_Period_Line_group/wd:hours_currently_enrolled"/></hours_currently_enrolled>
                                        
                    <credit_hours_completed><xsl:value-of select="$Record/wd:Transcript_Period_Line_group/wd:credit_hours_completed"/></credit_hours_completed>

                    <credits_completed_toward_major><xsl:value-of select="$Record/wd:Transcript_Period_Line_group/wd:credits_completed_toward_major"/></credits_completed_toward_major>
                                                
                    <transfer_credits><xsl:value-of select="$Record/wd:Academic_Record_group/wd:transfer_credits"/></transfer_credits>
                                                    
                    <cumulative_gpa><xsl:value-of select="$Record/wd:Transcript_Period_Line_group/wd:cumulative_gpa"/></cumulative_gpa>


               </Data>
                        
          </xsl:template> 
                      
</xsl:stylesheet>
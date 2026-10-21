<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:fn="http://www.w3.org/2005/xpath-functions"
    exclude-result-prefixes="#all"
    xmlns:wd1="urn:com.workday/bsvc"
    xmlns:wd="urn:com.workday.report/CR_INT1003A02_Financial_Aid_Period_Records"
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
                 
                <Data>
                
                    <student_id><xsl:value-of select="$Record/wd:student_id"/></student_id>
                    
                    <efc><xsl:value-of select="$Record/wd:efc"/></efc>
                    
                    <unmet_need><xsl:value-of select="$Record/wd:Academic_Record_group/wd:unmet_need"/></unmet_need>
                    
                    <nm_resident><xsl:value-of select="translate($Record/wd:nm_resident,$lowercase, $uppercase)"/></nm_resident>
                    
                    <sapr_code><xsl:value-of select="$Record/wd:sapr_code/wd:ID[@wd:type='Satisfactory_Academic_Progress_Status_ID']"/></sapr_code>
                    
                    <xsl:choose>
                        
                        <xsl:when test="$Record/wd:foster_care_student = '0'">
                            <foster_care_student>N</foster_care_student>
                        </xsl:when>
                        
                        <xsl:otherwise>
                            <foster_care_student>Y</foster_care_student>
                        </xsl:otherwise>
                        
                    </xsl:choose>
                        
                    <!-- <foster_care_student><xsl:value-of select="$Record/wd:foster_care_student"/></foster_care_student> -->
                    
                    <cumulative_completion_rate><xsl:value-of select="$Record/wd:cumulative_completion_rate"/></cumulative_completion_rate>
                    
                    <classification><xsl:value-of select="translate($Record/wd:classification/@wd:Descriptor,$lowercase, $uppercase)"/></classification>
                    
                    
                    <xsl:choose>
                        
                        <xsl:when test="$Record/wd:Student_Financials_Period_Record_group/wd:employee_waiver = '0'">
                            <employee_waiver>N</employee_waiver>
                        </xsl:when>
                        
                        <xsl:otherwise>
                            <employee_waiver>Y</employee_waiver>
                        </xsl:otherwise>
                        
                        </xsl:choose>
                    
                    <!-- <employee_waiver><xsl:value-of select=""/></employee_waiver> -->
                    
                    <xsl:choose>
                        
                        <xsl:when test="$Record/wd:Student_Financials_Period_Record_group/wd:dependent_waiver">
                            <dependent_waiver>N</dependent_waiver>
                        </xsl:when>
                        
                        <xsl:otherwise>
                            <dependent_waiver>Y</dependent_waiver>
                            </xsl:otherwise>
                      
                    </xsl:choose>
                        
                    
                    <!-- <dependent_waiver><xsl:value-of select="$Record/wd:Student_Financials_Period_Record_group/wd:dependent_waiver"/></dependent_waiver> -->
                    
  
               </Data>
                        
          </xsl:template> 
                      
</xsl:stylesheet>
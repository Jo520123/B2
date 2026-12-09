<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:math="http://www.w3.org/2005/xpath-functions/math"
    xmlns:fn="http://www.w3.org/2005/xpath-functions"
    exclude-result-prefixes="#all"
    xmlns:wd1="urn:com.workday/bsvc"
    xmlns:wd="urn:com.workday.report/CR_INT1003A02_Students_2000"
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
               
                <xsl:variable name="joinedString" select="string-join($Record/wd:Student_group/wd:ethnicity/@wd:Descriptor, ',')"/>
                
                <Data>
                
                    <student_id><xsl:value-of select="translate($Record/wd:student_id,$lowercase, $uppercase)"/></student_id>
                    
                    <email><xsl:value-of select="$Record/wd:email"/></email>
                    
                    <SSO_username><xsl:value-of select="$Record/wd:SSO_username"/></SSO_username>

                    <first_name><xsl:value-of select="translate($Record/wd:first_name,$lowercase, $uppercase)"/></first_name>
                    
                    <middle_name><xsl:value-of select="translate($Record/wd:middle_name,$lowercase, $uppercase)"/></middle_name>
                    
                    <last_name><xsl:value-of select="translate($Record/wd:last_name,$lowercase, $uppercase)"/></last_name>
                   
                    <permanent_address_line1><xsl:value-of select="translate($Record/wd:Primary_Home_Address_group/wd:permanent_address_line1,$lowercase, $uppercase)"/></permanent_address_line1>
                    
                    <permanent_address_line2><xsl:text></xsl:text></permanent_address_line2>
                   
                    <permanent_city><xsl:value-of select="translate($Record/wd:Student_group/wd:permanent_city,$lowercase, $uppercase)"/></permanent_city>
                   
                    <permanent_state><xsl:value-of select="$Record/wd:Student_group/wd:permanent_state/wd:ID[@wd:type='ISO_3166-2_Code']"/></permanent_state>
                    
                    <current_phone><xsl:value-of select="replace(translate($Record/wd:Student_group/wd:current_phone/@wd:Descriptor,'()',''),' ','-')"/></current_phone>
                                       
                    <gender><xsl:value-of select="$Record/wd:Student_group/wd:gender"/></gender>
                                  
                    <ethnicity><xsl:value-of select="upper-case($joinedString)"/></ethnicity>
                    
                    <new_ethnicity><xsl:value-of select="$Record/wd:Student_group/wd:new_ethnicity"/></new_ethnicity>
                    
                    <race><xsl:value-of select="translate($Record/wd:Student_group/wd:race,$lowercase, $uppercase)"/></race>
                     
                    <date_of_birth><xsl:value-of select="format-date($Record/wd:Student_group/wd:date_of_birth,'[M]/[D]/[Y0001]')"/></date_of_birth>
                    
                    <age><xsl:value-of select="$Record/wd:Student_group/wd:age"/></age>
                    
                    <veteran><xsl:value-of select="$Record/wd:Student_group/wd:veteran"/></veteran>
                    
                    <program_major><xsl:value-of select="translate($Record/wd:academicRecords_group/wd:program_major/@wd:Descriptor,$lowercase, $uppercase)"/></program_major>
                    
                    <composite_act_score><xsl:value-of select="$Record/wd:Student_group/wd:composite_act_score"/></composite_act_score>
                    
                    <sat_score><xsl:value-of select="$Record/wd:Student_group/wd:sat_score"/></sat_score>
                                      
                    <high_school_state_code1><xsl:value-of select="$Record/wd:Student_group/wd:high_school_state_code1/wd:ID[@wd:type='ISO_3166-2_Code']"/></high_school_state_code1>
                    
                    <high_school_state_code2><xsl:text></xsl:text></high_school_state_code2>
                    
                    <high_school_state_code3><xsl:text></xsl:text></high_school_state_code3>
                    
                    <citizenship><xsl:value-of select="$Record/wd:Student_group/wd:citizenship"/></citizenship>
                    
                    <school><xsl:value-of select="$Record/wd:Academic_Unit_group/wd:school"/></school>
                          
                    <dual_credit><xsl:value-of select="$Record/wd:Student_group/wd:dual_credit"/></dual_credit>
                    
               </Data>
                        
          </xsl:template> 
                      
</xsl:stylesheet>
Profile:        GenomicAnnotation
Parent:         GenomicImplication
Id:             genomic-annotation
Title:          "Genomic Annotation"
Description:    "Profile for communicating miscellaneous genomic annotations that are neither Diagnostic Implications, Therapeutic Implications, nor Molecular Consequences." 
* . ^short = "Genomic Annotation"
* ^copyright = "This material contains content from LOINC (http://loinc.org). LOINC is copyright © 1995-2020, Regenstrief Institute, Inc. and the Logical Observation Identifiers Names and Codes (LOINC) Committee and is available at no cost under the license at http://loinc.org/license. LOINC® is a registered United States trademark of Regenstrief Institute, Inc."
* code = TbdCodesCS#genomic-annotation
* code ^short = "genomic-annotation"
// * component ^slicing.discriminator.type = #pattern
// * component ^slicing.discriminator.path = "value"
// * component ^slicing.rules = #open
// * component ^slicing.description = "Slice based on the component.code pattern"
* component contains
	population-allele-frequency 0..* and 
	conservation-score 0..* and
    annotation-score 0..*

* component.extension contains KnowledgebaseAncestryGroup named knowledgebase-ancestry-group 0..1
* component.extension[KnowledgebaseAncestryGroup] ^requirements = "This SHOULD be used to identify the sample ancestry group according to the referenced knowledgebase"

* component[population-allele-frequency].code = $LNC#92821-8
* component[population-allele-frequency].code ^short = "population-allele-frequency"
* component[population-allele-frequency] ^short = "Population Allele Frequency"
* component[population-allele-frequency] ^definition = "The observed rate of appearance a frequency has in a given sample population"
* component[population-allele-frequency].value[x] only Quantity
* component[population-allele-frequency].value[x] 1..1

* component[conservation-score].code = TbdCodesCS#conservation-score
* component[conservation-score].code ^short = "conservation-score"
* component[conservation-score] ^short = "conservation score"
* component[conservation-score] ^definition = "The measure of evolutionary conservation at an individual alignment site"
* component[conservation-score].value[x] only Quantity
* component[conservation-score].value[x] 1..1

* component[annotationScore] ^short = "annotation-score"
* component[annotationScore].code from AnnotationScoreComponentVS (extensible)
* component[annotationScore].value[x] only Quantity or CodeableConcept
* component[annotationScore].value[x] 1..1
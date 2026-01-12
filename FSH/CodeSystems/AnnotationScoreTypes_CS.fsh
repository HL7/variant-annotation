CodeSystem: AnnotationScoreTypes
Id: annotation-score-type-cs
Title: "Annotation Score Type Codes"
Description: "Code system defining types of annotation scores that can be reported for genomic variants"
* ^url = "http://hl7.org/fhir/uv/genomics-reporting/CodeSystem/annotation-score-type-cs"
* ^caseSensitive = true
* #cadd-phred-score "CADD Phred Score" "Phred-scaled CADD score (higher = more deleterious)"
* #cadd-raw-score "CADD Raw Score" "Unscaled CADD score based on SVM model"
* #oncokb-oncogenicity "OncoKB Oncogenicity" "OncoKB oncogenicity classification"
* #oncokb-therapeutic-level "OncoKB Therapeutic Level" "OncoKB therapeutic level of evidence"
* #oncokb-diagnostic-level "OncoKB Diagnostic Level" "OncoKB diagnostic level of evidence"
* #oncokb-prognostic-level "OncoKB Prognostic Level" "OncoKB prognostic level of evidence"
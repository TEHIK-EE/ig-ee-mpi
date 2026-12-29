CodeSystem: EEMPIContactSource
Id: contact-source
Title: "EE MPI Contact Source"
Description: "Data source of the contact"
* ^url = "https://fhir.ee/mpi/CodeSystem/contact-source"
* ^status = #draft
* ^experimental = false
* ^publisher = "HL7 Estonia"
* ^caseSensitive = true
* #RR "Rahvastikuregister"

ValueSet: EEMPIContactSourceVS
Id: contact-source
Title: "EE MPI Contact Source Value Set"
Description: "Data sources of the contact"
* ^url = "https://fhir.ee/mpi/ValueSet/contact-source"
* ^status = #draft
* ^experimental = false
* ^publisher = "HL7 Estonia"
* include codes from system EEMPIContactSource

Extension: EEMPIContactPointSource
Id: ee-mpi-contactpoint-source
Title: "EE MPI ContactPoint Source"
Description: "Data source of the contact. Returned only for contacts received from the population register, ignored on save."
Context: ContactPoint
* ^url = "https://fhir.ee/mpi/StructureDefinition/ee-mpi-contactpoint-source"
* ^status = #draft
* ^publisher = "HL7 Estonia"
* value[x] only Coding
* value[x] 1..1
* value[x] from EEMPIContactSourceVS (required)
* value[x] ^short = "Data source of the contact"

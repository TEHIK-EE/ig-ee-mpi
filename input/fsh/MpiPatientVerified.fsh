Profile: EEMPIPatientVerified
Parent: EEMPIPatient
Id: ee-mpi-patient-verified
Title: "EE MPI Patient Verified"
Description: "MPI Patient identified upon admission."
* ^status = #draft
* ^publisher = "HL7 Estonia"
* name 1..* MS
* name[official] 1.. MS
* name[official] ^short = "Official name"
* gender ^short = "Sex"
// keeled as an additional required binding: replacing the core all-languages binding fails the IG Publisher subset check
* communication.language ^binding.additional[+].purpose = #required
* communication.language ^binding.additional[=].valueSet = $langs-VS



Instance: PatientIndrekBambus
InstanceOf: EEMPIPatientVerified
Description: "Patient with different identifiers"
Usage: #example
* id = "pat1"
* identifier[0]
  * system = "https://fhir.ee/sid/pid/est/ni"
  * value = "37302102711"
* identifier[+]
  * system = "https://fhir.ee/sid/pid/fin/ni"
  * value = "31002736540023"
* identifier[+]
  * system = "https://fhir.ee/sid/pid/est/ppn"
  * value = "K0307337"
  * period.end = "2023-12-28"
* identifier[+]
  * system = "https://fhir.ee/sid/pid/est/mr"
  * value = "82746127612"
* identifier[+]
  * system = "https://fhir.ee/sid/pid/est/prn/90006399"
  * value = "123e4567-e89b-12d3-a456-426614174000"
* name[official]
  * use = #official
  * given = "Indrek"
  * family = "Bambus"
* gender = #male
* birthDate = "1973-02-10"
* telecom[phone]
  * extension[source].valueCoding = https://fhir.ee/mpi/CodeSystem/contact-source#RR "Rahvastikuregister"
  * system = #phone
  * value = "+37255555555"
  * use = #mobile
  * period.start = "2024-03-01"
* telecom[email]
  * system = #email
  * value = "indrek.bambus@example.ee"
  * period.start = "2026-10-12"
* address[0]
  * use = #work
  * country = "EE"
  * postalCode = "14215"
  * text = "Valukoja 10, Tallinn"
  * extension[adsAdrId].valueCoding = https://fhir.ee/base/CodeSystem/ads-adr-id#2280361
  * extension[adsOid].valueCoding = https://fhir.ee/base/CodeSystem/ads-oid#ME03379409
* communication[0]
  * language.coding[0]
    * system = "urn:ietf:bcp:47"
    * code = #en-US
    * display = "English (United States)"
  * preferred = false

* communication[1]
  * language.coding[0]
    * system = "urn:ietf:bcp:47"
    * code = #et
//    * display = "Eesti"
  * preferred = true

Instance: PatientJohnDoe
InstanceOf: EEBasePatient
Description: "Foreigner with minimal dataset."
Usage: #example
* id = "pat2"
* identifier[0]
  * system = "https://fhir.ee/sid/pid/usa/ppn"
  * value = "N857623628"
* name[0]
  * use = #usual
  * given = "John"
  * family = "Doe"
* gender = #male

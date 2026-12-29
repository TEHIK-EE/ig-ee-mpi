Profile: EEMPIPatient
Parent: EEBasePatient
Id: ee-mpi-patient
Title: "EE MPI Patient"
Description: "Common MPI limitations on Patient resource"
* ^status = #draft
* ^publisher = "HL7 Estonia"
* ^abstract = true
* photo ..0
* generalPractitioner ..0
* managingOrganization ..0
* link ^short = "Link to another patient record. Ignored on save, can only be changed using the $link operation."
* contact ..0
* gender from $administrative-gender-VS (required)

* identifier.period MS
* identifier.period ^short = "The validity period of the identifier. If absent, the identifier is valid."

* maritalStatus ..0

* communication MS
* communication ^short = "Communication languages"
* communication.language ^binding.additional.purpose = #preferred
* communication.language ^binding.additional.valueSet = $langs-VS

* active ^short = "The status of the patient record, determines whether the record is valid or entered incorrectly. For patients with an Estonian personal identification code, changing the value is not allowed. The default is true (active)."

* telecom MS
* telecom.value 1..1 MS
* telecom.period MS
* telecom ^slicing.discriminator.type = #value
* telecom ^slicing.discriminator.path = "system"
* telecom ^slicing.rules = #closed
* telecom ^short = "Patient contact information."
* telecom.extension contains EEMPIContactPointSource named source 0..1 MS
* telecom.extension[source] ^short = "Data source of the contact. Ignored on save."
* telecom contains phone 0..* MS and email 0..* MS
* telecom[phone].system = #phone
* telecom[phone].system 1..1 MS
* telecom[phone].use 0..1 MS
* telecom[phone].rank 0..1 MS
* telecom[phone] ^short = "Phone number"
* telecom[phone].value obeys phone-regex

* telecom[email].system = #email
* telecom[email].system 1..1 MS
* telecom[email].use 0..1 MS
* telecom[email].rank 0..1 MS
* telecom[email] ^short = "E-Mail"
* telecom[email].value obeys email-regex

Invariant: phone-regex
Description: "The phone number must be in the correct Estonian format (landline, mobile or international number)"
Expression: "value.matches('(^\\\\+(?!372)[1-9]\\\\d{1,14}$)|(^(\\\\+372|00372)?5(\\\\d{6,7})$)|(^(\\\\+372|00372)?8[1-4](\\\\d{6})$)|(^(\\\\+372|00372)?(32|33|35|38|39|4[3-8]|6[0-9]|7[1-9]|88)(\\\\d{5})$)')"
Severity: #error

Invariant: email-regex
Description: "The email address must be in the correct format."
Expression: "value.matches('^(?=.{1,64}@)[A-Za-z0-9_+-]+(\\\\.[A-Za-z0-9_+-]+)*@([A-Za-z0-9]([A-Za-z0-9-]{0,61}[A-Za-z0-9])?\\\\.)+[A-Za-z]{2,}$')"
Severity: #error


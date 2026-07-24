# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
  #user = User.create(first_name: " " , last_name: " ", email: "system@verysecure.co", password: "admin1234")
  #preferences = Preference.create(organization_name: "Verysecure", phone: "123-456-7890", website_url: "www.verysecure.io", address: "123 Main St, Anytown, USA", logo_url: "https://www.jayoswald.com/logo.png", notifications: { "email" => true, "sms" => false, "slack" => true, "slack_channel_id" =>  "1234567890" })
#   Character.create(name: "Luke", movie: movies.first)

#providers = [
 # { name: "google", is_active: true },
  #{ name: "github", is_active: true },
  #{ name: "gcp", is_active: true }
#]

#providers.each do |provider_data|
 # Provider.find_or_create_by(name: provider_data[:name]) do |provider|
  #  provider.is_active = provider_data[:is_active]
  #end
#end

# db/seeds.rb

# Create Frameworks
frameworks = {
  "ISO 27001" => Framework.create(name: "ISO 27001"),
  "SOC 2" => Framework.create(name: "SOC 2"),
  "GDPR" => Framework.create(name: "GDPR")
}

# Create Policies and Associate with Frameworks
policies = [
  { name: "Information Security Policy", description: "Defines the organization's approach to managing information security and ensuring the protection of data assets.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Acceptable Use Policy", description: "Outlines acceptable and unacceptable use of the organization's information systems and resources.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Security Roles and Responsibilities Policy", description: "Specifies the roles and responsibilities related to information security and the structure of the security organization.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Human Resource Policy", description: "Covers pre-employment screening, security awareness and training, and termination/change of employment procedures.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Asset Management Policy", description: "Manages the lifecycle of information assets, including classification and media handling.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Access Control Policy", description: "Controls access to information systems, including user access management and password management.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Cryptography Policy", description: "Provides guidelines on the use of cryptographic controls to protect sensitive information.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Physical and Environmental Security Policy", description: "Ensures the physical and environmental protection of information systems.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Operations Security Policy", description: "Defines standard operating procedures, change management, malware protection, backup management, and logging and monitoring.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Communications Security Policy", description: "Protects the organization's networks and ensures secure transfer of information.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Secure Development Policy", description: "Integrates security into the software development lifecycle and manages supplier security.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Supplier and Third-Party Management Policy", description: "Manages the security aspects of supplier relationships and assesses third-party risks.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Incident Management Policy", description: "Establishes procedures for responding to security incidents and managing data breaches.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Business Continuity and Disaster Recovery Policy", description: "Ensures the organization can continue operations and recover from disruptions.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Compliance and Internal Audit Policy", description: "Ensures compliance with relevant laws and regulations and regularly audits information security practices.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Risk Management Policy", description: "Identifies, assesses, and mitigates risks to the organization's information assets.", frameworks: ["ISO 27001", "SOC 2"] },
  { name: "Data Protection Policy", description: "Ensures the protection of personal data and manages data protection impact assessments, data subject rights, and data retention and deletion.", frameworks: ["GDPR"] },
  { name: "Privacy Policy", description: "Defines the organization's approach to privacy, including privacy by design.", frameworks: ["GDPR"] },
  { name: "Data Classification and Handling Policy", description: "Provides guidelines for classifying and handling data based on sensitivity and importance.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Code of Conduct Policy", description: "Outlines the expected behaviors and responsibilities of employees to ensure ethical and professional conduct.", frameworks: ["ISO 27001", "SOC 2", "GDPR"] },
  { name: "Data Retention Policy", description: "Establishes guidelines for retaining and deleting data.", frameworks: ["GDPR"] },
  { name: "Change Management Policy", description: "Manages changes to information systems in a controlled manner.", frameworks: ["ISO 27001", "SOC 2"] }
]

policies.each do |policy_data|
  policy = Policy.create(name: policy_data[:name], description: policy_data[:description])
  policy_data[:frameworks].each do |framework_name|
    framework = Framework.find_by(name: framework_name)
    policy.frameworks << framework if framework
  end
  puts policy.errors.full_messages unless policy.persisted?
end

puts "Seeded #{policies.count} policies with frameworks."

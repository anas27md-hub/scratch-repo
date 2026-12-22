public with sharing class InitiativeService {

    public static List<Initiative__c> getInitiatives() {
        return [
            SELECT Id, Name
            FROM Initiative__c
            ORDER BY CreatedDate DESC
        ];
    }

    public static void createInitiative(String initiativeName) {
        Initiative__c record = new Initiative__c(
            Name = initiativeName
        );
        insert record;
    }
}
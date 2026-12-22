@IsTest
private class InitiativeServiceTest {

    @IsTest
    static void testCreateInitiative() {

        Test.startTest();

        InitiativeService.createInitiative('Test Initiative');

        Test.stopTest();

        List<Initiative__c> records = [
            SELECT Id, Name
            FROM Initiative__c
        ];

        System.assertEquals(1, records.size());
        System.assertEquals('Test Initiative', records[0].Name);
    }

    @IsTest
    static void testGetInitiatives() {

        insert new Initiative__c(
            Name = 'Sample Initiative'
        );

        Test.startTest();

        List<Initiative__c> records =
            InitiativeService.getInitiatives();

        Test.stopTest();

        System.assertEquals(1, records.size());
    }
}
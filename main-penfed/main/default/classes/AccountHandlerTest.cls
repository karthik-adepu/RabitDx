@isTest
public class AccountHandlerTest {

    @isTest
    static void testInsertNewAccount_success() {
        // Arrange
        String accountName = 'Test Account';

        // Act
        Test.startTest();
        Account result = AccountHandler.insertNewAccount(accountName);
        Test.stopTest();

        // Assert
        System.assertNotEquals(null, result, 'Account should not be null');
        System.assertNotEquals(null, result.Id, 'Account Id should be generated');
        System.assertEquals(accountName, result.Name, 'Account name should match');

        // Verify from database
        Account inserted = [SELECT Id, Name FROM Account WHERE Id = :result.Id];
        System.assertEquals(accountName, inserted.Name);
    }
}
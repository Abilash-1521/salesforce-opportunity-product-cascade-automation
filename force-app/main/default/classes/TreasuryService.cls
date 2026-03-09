public with sharing class TreasuryService {

    public static void createTreasuryRecords(Set<Id> opportunityIds){

        List<OpportunityLineItem> products = [
            SELECT Id, OpportunityId, Product2Id
            FROM OpportunityLineItem
            WHERE OpportunityId IN :opportunityIds
        ];

        List<Product_Package__c> packages = new List<Product_Package__c>();
        List<Treasury_Service__c> services = new List<Treasury_Service__c>();

        for(OpportunityLineItem oli : products){

            Product_Package__c pkg = new Product_Package__c();
            pkg.Opportunity__c = oli.OpportunityId;
            pkg.Product__c = oli.Product2Id;

            packages.add(pkg);

            Treasury_Service__c service = new Treasury_Service__c();
            service.Opportunity__c = oli.OpportunityId;
            service.Product__c = oli.Product2Id;

            services.add(service);

        }

        if(!packages.isEmpty())
            insert packages;

        if(!services.isEmpty())
            insert services;

    }

}

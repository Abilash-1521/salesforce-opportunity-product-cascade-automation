public with sharing class OpportunityTriggerHandler {

    public static void handleStageUpdate(
        List<Opportunity> newList,
        Map<Id,Opportunity> oldMap){

        Set<Id> opportunityIds = new Set<Id>();

        for(Opportunity opp : newList){

            if(opp.StageName == 'Closed Won' &&
               oldMap.get(opp.Id).StageName != 'Closed Won'){

                opportunityIds.add(opp.Id);

            }

        }

        if(!opportunityIds.isEmpty()){

            TreasuryService.createTreasuryRecords(opportunityIds);

        }

    }

}
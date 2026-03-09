trigger OpportunityTrigger on Opportunity (after update) {

    if(Trigger.isAfter && Trigger.isUpdate){

        OpportunityTriggerHandler.handleStageUpdate(
            Trigger.new,
            Trigger.oldMap
        );

    }

}
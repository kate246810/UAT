trigger KnowledgeTrigger on Knowledge__kav (after insert, after update) {
    if( trigger.isAfter ){
        if( trigger.isUpdate || trigger.isInsert ){
            KnowledgeConnector.updateAndCreateArticles((List<Knowledge__kav>)Trigger.new);
        }
        
    }
}
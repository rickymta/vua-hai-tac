package game.modules.task.commands
{
   import game.modules.task.proxys.TaskProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TaskCommand extends SimpleCommand
   {
      
      public function TaskCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TaskProxy = this.facade.retrieveProxy(TaskProxy.NAME) as TaskProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CLICKNPC:
               _loc2_.sendClickNpc(uint(param1.getBody()));
               break;
            case NoticeConst.CS_FINISHTASK:
               _loc2_.sendFinishTask(uint(param1.getBody()));
               break;
            case NoticeConst.CS_ACCEPTTASK:
               _loc2_.sendAccpetTask(uint(param1.getBody()));
               break;
            case NoticeConst.CS_ABORTTASK:
               _loc2_.sendAbandonTask(uint(param1.getBody()));
         }
      }
   }
}


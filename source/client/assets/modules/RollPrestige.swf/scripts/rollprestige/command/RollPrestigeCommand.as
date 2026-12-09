package rollprestige.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import rollprestige.proxy.RollPrestigeProxy;
   
   public class RollPrestigeCommand extends SimpleCommand
   {
      
      public function RollPrestigeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RollPrestigeProxy = facade.retrieveProxy(RollPrestigeProxy.NAME) as RollPrestigeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ROLL_PRESTIGE_GET_INIT_INFO:
               _loc2_.init();
               break;
            case NoticeConst.CS_ROLL_PRESTIGE_START:
               _loc2_.start();
               break;
            case NoticeConst.CS_ROLL_PRESTIGE_BATCH:
               _loc2_.batch(param1.getBody().times,param1.getBody().count);
               break;
            case NoticeConst.CS_ROLL_PRESTIGE_RECIEVE_EXP:
               _loc2_.recieve(int(param1.getBody()));
         }
      }
   }
}


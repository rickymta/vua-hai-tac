package game.modules.pirateArena.command
{
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class pirateArenaCommand extends SimpleCommand
   {
      
      public function pirateArenaCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PirateArenaProxy = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_FIGHTINGRANK_INIT:
               _loc2_.sendRankInFo();
               break;
            case NoticeConst.SEND_BULLFIGHTARENACHANGEFORMATION:
               _loc2_.changeFormation();
         }
      }
   }
}


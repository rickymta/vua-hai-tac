package game.modules.battle.commands
{
   import game.modules.battle.proxy.TeamWarPreloadProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public final class TeamWarSingleBattleDataCompleteCommand extends SimpleCommand
   {
      
      public function TeamWarSingleBattleDataCompleteCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc4_:TeamWarPreloadProxy = null;
         if(param1.getName() == NoticeConst.RECEIVED_BATTLE_DATA)
         {
            _loc2_ = param1.getBody() as Array;
            _loc3_ = String(_loc2_[0]);
            if(int(_loc3_) > 0)
            {
               _loc4_ = AppFacade.instance.retrieveProxy(TeamWarPreloadProxy.NAME) as TeamWarPreloadProxy;
               _loc4_.pushBattleString(_loc3_,_loc2_[1]);
            }
         }
      }
   }
}


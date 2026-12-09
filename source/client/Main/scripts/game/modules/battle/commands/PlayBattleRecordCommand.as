package game.modules.battle.commands
{
   import game.clientTrace;
   import game.modules.battle.proxy.BattleRecordPlayProxy;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayBattleRecordCommand extends SimpleCommand
   {
      
      public function PlayBattleRecordCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:BattleRecordPlayProxy = facade.retrieveProxy(BattleRecordPlayProxy.NAME) as BattleRecordPlayProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_PLAY_BATTLE_RECORD:
               _loc3_ = String(param1.getBody());
               if(_loc3_ == "")
               {
                  throw new Error("error code 战斗id 为 0::bug id : 2012-12-15 18:19:22");
               }
               clientTrace("战斗id:" + _loc3_,null,null,true);
               if(_loc2_)
               {
                  _loc2_.requestBattleString(String(param1.getBody()),true);
               }
               break;
            case NoticeConst.CS_PLAY_TEAM_WAR_RECORD:
               if(_loc2_)
               {
                  _loc2_.requestTeamWarListString(String(param1.getBody()));
               }
               break;
            case NoticeConst.CS_PLAY_CROSSTEAM_BATTLE_RECORD:
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.TEAM_CONQUEST_WINDOWN))
               {
                  _loc4_ = String(param1.getBody());
                  if(_loc4_ == "")
                  {
                     throw new Error("error code 战斗id 为 0::bug id : 2012-12-15 18:19:22");
                  }
                  clientTrace("战斗id:" + _loc4_,null,null,true);
                  if(_loc2_)
                  {
                     _loc2_.requestBattleString(String(param1.getBody()),true);
                  }
               }
         }
      }
   }
}


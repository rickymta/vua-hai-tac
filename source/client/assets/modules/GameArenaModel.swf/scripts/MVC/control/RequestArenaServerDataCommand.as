package MVC.control
{
   import MVC.model.ArenaMainDataProxy;
   import MVC.model.GameArenaProxy;
   import arenaConst.ArenaConst;
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import netVO.BattleRequestVOOfArena;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class RequestArenaServerDataCommand extends SimpleCommand
   {
      
      public function RequestArenaServerDataCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:VIPData = null;
         var _loc4_:int = 0;
         var _loc5_:BattleRequestVOOfArena = null;
         var _loc6_:ArenaMainDataProxy = null;
         var _loc7_:int = 0;
         var _loc2_:GameArenaProxy = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
         if(_loc2_ == null)
         {
            PopUpCenter.alertWin("竞技场未检索到GameArenaProxy");
            return;
         }
         switch(param1.getName())
         {
            case ArenaConst.ARENA_REQUEST_LUCKY_LIST:
               _loc2_.getLuckyList();
               break;
            case ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME:
               _loc3_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
               _loc4_ = int(_loc3_.getArenaBuyPlayTimeCost());
               if(MainData.getInstance().userData.gold_num >= _loc3_.getArenaBuyPlayTimeCost())
               {
                  _loc2_.buyBattleTime();
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("arena.61"),_loc4_.toString()),
                     "textFormat":TextFormatLib.greenbig_14px
                  });
               }
               break;
            case ArenaConst.ARENA_REQUEST_BATTLE:
               _loc5_ = param1.getBody() as BattleRequestVOOfArena;
               if(_loc5_ != null)
               {
                  _loc2_.requestBattle(_loc5_.postion,_loc5_.uid,_loc5_.bugChallengeNum,_loc5_.autoClearCD);
               }
               break;
            case ArenaConst.ARENA_REQUEST_REFRESH_CD_TIME:
               _loc6_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
               _loc7_ = _loc6_.getClearCDCostGold;
               if(MainData.getInstance().userData.gold_num >= _loc7_)
               {
                  _loc2_.clearCD(param1.getBody() as BattleRequestVOOfArena);
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Globalization.385"),
                     "textFormat":TextFormatLib.greenbig_14px
                  });
               }
               break;
            case ArenaConst.ARENA_REQUEST_QUIT:
               this.sendNotification(ArenaConst.QUIT_ARENA);
         }
      }
   }
}


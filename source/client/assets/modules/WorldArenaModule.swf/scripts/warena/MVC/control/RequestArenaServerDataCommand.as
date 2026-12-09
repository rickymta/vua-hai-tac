package warena.MVC.control
{
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.MVC.model.GameArenaProxy;
   import warena.arenaConst.ArenaConst;
   import warena.netVO.BattleRequestVOOfArena;
   
   public class RequestArenaServerDataCommand extends SimpleCommand
   {
      
      public function RequestArenaServerDataCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:VIPData = null;
         var _loc3_:int = 0;
         var _loc4_:BattleRequestVOOfArena = null;
         var _loc5_:ArenaMainDataProxy = null;
         var _loc6_:int = 0;
         var _loc7_:GameArenaProxy = AppFacade.instance.retrieveProxy(GameArenaProxy.NAME) as GameArenaProxy;
         if(_loc7_ == null)
         {
            PopUpCenter.alertWin("竞技场未检索到GameArenaProxy");
            return;
         }
         switch(param1.getName())
         {
            case ArenaConst.ARENA_REQUEST_LUCKY_LIST:
               _loc7_.getLuckyList();
               break;
            case ArenaConst.ARENA_REQUEST_MORE_BATTLE_TIME:
               _loc2_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
               _loc3_ = int(_loc2_.getArenaBuyPlayTimeCost());
               if(MainData.getInstance().userData.gold_num >= _loc2_.getArenaBuyPlayTimeCost())
               {
                  _loc7_.buyBattleTime();
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("arena.61"),_loc3_.toString()),
                     "textFormat":TextFormatLib.greenbig_14px
                  });
               }
               break;
            case ArenaConst.ARENA_REQUEST_BATTLE:
               _loc4_ = param1.getBody() as BattleRequestVOOfArena;
               if(_loc4_ != null)
               {
                  _loc7_.requestBattle(_loc4_.postion,_loc4_.uid,_loc4_.bugChallengeNum,_loc4_.autoClearCD);
               }
               break;
            case ArenaConst.ARENA_REQUEST_REFRESH_CD_TIME:
               _loc5_ = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
               _loc6_ = _loc5_.getClearCDCostGold;
               if(MainData.getInstance().userData.gold_num >= _loc6_)
               {
                  _loc7_.clearCD(param1.getBody() as BattleRequestVOOfArena);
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


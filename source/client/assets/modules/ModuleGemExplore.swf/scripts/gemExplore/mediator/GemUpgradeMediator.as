package gemExplore.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.NoticeConst;
   import gemExplore.command.GemUpgradeCommand;
   import gemExplore.proxy.GemIntegralProxy;
   import gemExplore.util.ExploreUtil;
   import gemExplore.view.GemUpgradeWin;
   import gemExplore.view.ui.component.IntegralGem;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class GemUpgradeMediator extends PirateMediator
   {
      
      public static const NAME:String = "gemExplore.mediator.GemUpgradeMediator";
      
      private var _gemUpgradeWin:GemUpgradeWin;
      
      public function GemUpgradeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._gemUpgradeWin = param1 as GemUpgradeWin;
         this._gemUpgradeWin.showHander = this.showHandler;
         this._gemUpgradeWin.gemUpgradeUI.clickGridHandler = this.clickGridHandler;
         this._gemUpgradeWin.gemUpgradeUI.upgradeHandler = this.upgradeMazeHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step25));
         this._gemUpgradeWin.gemUpgradeUI.setComposeBtn(_loc2_);
         sendNotification(NoticeConst.CS_GEM_INTEGRAL_INFO);
      }
      
      private function clickGridHandler(param1:int, param2:int, param3:int) : void
      {
         var proxy:GemIntegralProxy;
         var userBelly:Number;
         var userGold:Number;
         var costArr:Array;
         var getArr:Array;
         var selGem:IntegralGem;
         var scoreVip:int;
         var userVip:int;
         var totalScore:Number = NaN;
         var totalExp:Number = NaN;
         var totalCream:Number = NaN;
         var selPoint:Point = null;
         var tipsStr:String = null;
         var win:ConfirmSwitchShowWindow = null;
         var clickCheckHandler:Function = null;
         var space:int = param1;
         var pointX:int = param2;
         var pointY:int = param3;
         clickCheckHandler = function(param1:Event = null):void
         {
            var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_GEM_MAZE_GOLD,win.cbAlertAgain.isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
         };
         if(!this._gemUpgradeWin.gemUpgradeUI.isCanSelect)
         {
            return;
         }
         if(this._gemUpgradeWin.disappearGemArr.length == 0)
         {
            return;
         }
         proxy = facade.retrieveProxy(GemIntegralProxy.NAME) as GemIntegralProxy;
         userBelly = Number(MainData.getInstance().userData.belly_num);
         userGold = Number(MainData.getInstance().userData.gold_num);
         costArr = ExploreUtil.getCostBySpace(proxy.gemMazeId,space);
         getArr = ExploreUtil.getDisapperScore(this._gemUpgradeWin.disappearGemArr);
         totalScore = Number(getArr[0]);
         totalExp = Number(getArr[1]);
         totalCream = Number(getArr[2]);
         if(proxy.surplusTimes <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.82"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userBelly < costArr[0])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.83"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userGold < costArr[1])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.84"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         selGem = this._gemUpgradeWin.gemUpgradeUI.fetchGem(pointX,pointY);
         selPoint = selGem.localToGlobal(new Point(0,0));
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_GEM_MAZE_GOLD))
         {
            sendNotification(NoticeConst.CS_GEM_INTEGRAL_EXPLODE,{
               "space":space,
               "pointStr":pointX + "," + pointY,
               "totalScore":totalScore,
               "totalExp":totalExp,
               "point":selPoint,
               "totalCream":totalCream
            });
            return;
         }
         if(costArr[1] <= 0)
         {
            sendNotification(NoticeConst.CS_GEM_INTEGRAL_EXPLODE,{
               "space":space,
               "pointStr":pointX + "," + pointY,
               "totalScore":totalScore,
               "totalExp":totalExp,
               "point":selPoint
            });
            return;
         }
         scoreVip = ExploreUtil.getCanSeeTotalScoreVip();
         userVip = int(MainData.getInstance().userData.vip);
         if(userVip >= scoreVip)
         {
            if(totalCream > 0)
            {
               tipsStr = StringUtil.substitute(Globalization.getString("explore.120"),totalScore,totalExp,costArr[1],totalCream);
            }
            else
            {
               tipsStr = StringUtil.substitute(Globalization.getString("explore.86"),totalScore,totalExp,costArr[1]);
            }
         }
         else
         {
            tipsStr = Globalization.getString("explore.85");
         }
         win = PopUpCenter.getWinByName(this._gemUpgradeWin.name + "confirmSwitchShowWindowgoldExplore") as ConfirmSwitchShowWindow;
         win && (win.cbAlertAgain.isCheck = false);
         win = PopUpCenter.confirmSwitchShowWin(this._gemUpgradeWin,"gemMaze",tipsStr,function():void
         {
            sendNotification(NoticeConst.CS_GEM_INTEGRAL_EXPLODE,{
               "space":space,
               "pointStr":pointX + "," + pointY,
               "totalScore":totalScore,
               "totalExp":totalExp,
               "point":selPoint,
               "totalCream":totalCream
            });
         },clickCheckHandler,0,true);
         win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
      }
      
      private function upgradeMazeHandler() : void
      {
         var proxy:GemIntegralProxy = facade.retrieveProxy(GemIntegralProxy.NAME) as GemIntegralProxy;
         var userLv:int = int(MainData.getInstance().groupData.roleModle.level);
         var needLv:int = ExploreUtil.getUpgradeNeedLevel(proxy.gemMazeId);
         if(userLv < needLv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.119"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         PopUpCenter.confirmWin(Globalization.getString("explore.123"),function():void
         {
            sendNotification(NoticeConst.CS_GEM_INTEGRAL_UPGRADE);
         });
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(GemIntegralProxy.NAME))
         {
            facade.registerProxy(new GemIntegralProxy());
         }
         facade.registerCommand(NoticeConst.CS_GEM_INTEGRAL_INFO,GemUpgradeCommand);
         facade.registerCommand(NoticeConst.CS_GEM_INTEGRAL_EXPLODE,GemUpgradeCommand);
         facade.registerCommand(NoticeConst.CS_GEM_INTEGRAL_UPGRADE,GemUpgradeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GEM_INTEGRAL_INFO);
         facade.removeCommand(NoticeConst.CS_GEM_INTEGRAL_EXPLODE);
         facade.removeCommand(NoticeConst.CS_GEM_INTEGRAL_UPGRADE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:GemIntegralProxy = facade.retrieveProxy(GemIntegralProxy.NAME) as GemIntegralProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_GEM_INTEGRAL_INFO:
               this._gemUpgradeWin.gemUpgradeUI.enterSetData(_loc2_.gemInfo,_loc2_.score,_loc2_.surplusTimes,_loc2_.gemExp,_loc2_.luckily,_loc2_.gemCream);
               this._gemUpgradeWin.gemUpgradeUI.updateDispelCost(_loc2_.gemMazeId);
               this._gemUpgradeWin.gemUpgradeUI.setUpgradeBtn(_loc2_.gemMazeId);
               break;
            case NoticeConst.SC_GEM_INTEGRAL_EXPLODE:
               this._gemUpgradeWin.gemUpgradeUI.updateUIData(_loc2_.surplusTimes,_loc2_.gemExp,_loc2_.gemCream);
               this._gemUpgradeWin.updateDisapper(_loc2_.gemInfo,_loc2_.luckily,_loc2_.score);
               break;
            case NoticeConst.SC_GEM_INTEGRAL_UPGRADE:
               this._gemUpgradeWin.playAllExplode();
               this._gemUpgradeWin.gemUpgradeUI.updateDispelCost(_loc2_.gemMazeId);
               this._gemUpgradeWin.gemUpgradeUI.setUpgradeBtn(_loc2_.gemMazeId);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GEM_INTEGRAL_INFO,NoticeConst.SC_GEM_INTEGRAL_EXPLODE,NoticeConst.SC_GEM_INTEGRAL_UPGRADE];
      }
   }
}


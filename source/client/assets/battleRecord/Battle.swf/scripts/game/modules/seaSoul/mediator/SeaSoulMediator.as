package game.modules.seaSoul.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.seaSoul.SeaSoulData;
   import game.modules.CommonProxy;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.seaSoul.command.SeaSoulCommand;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.proxy.SeaSoulProxy;
   import game.modules.seaSoul.view.SeaSoulScene;
   import game.modules.seaSoul.view.SeaSoulSetWin;
   import game.mvc.NoticeConst;
   import game.mvc.module.events.ModuleEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class SeaSoulMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.seaSoul.mediator.SeaSoulMediator";
      
      private var _seaSoulWin:SeaSoulScene;
      
      public function SeaSoulMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._seaSoulWin = param1 as SeaSoulScene;
         this._seaSoulWin.addEventListener(ModuleEvent.modulePart_Show,this.showHandler);
         this._seaSoulWin.starfishPanel.refineHandler = this.refineHandler;
         this._seaSoulWin.starfishPanel.upgradeHandler = this.lightenStarHandler;
         this._seaSoulWin.palaceNavigate.upgradeHandler = this.openBigPalaceHandler;
         this._seaSoulWin.palacePanel.palaceUpgrade = this.palaceUpgrade;
      }
      
      private function showHandler(param1:Object) : void
      {
         var _loc2_:SeaSoulProxy = facade.retrieveProxy(SeaSoulProxy.NAME) as SeaSoulProxy;
         _loc2_.regCallBacker();
         MainData.getInstance().seaSoulData.resetAvailable();
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:SeaSoulData = MainData.getInstance().seaSoulData;
         this._seaSoulWin.refinePanel.updateRefinePanel();
         var _loc2_:int = MainData.getInstance().seaSoulData.curBigPalaceId;
         this._seaSoulWin.palaceNavigate.selectPalaceId = _loc2_;
         this._seaSoulWin.palacePanel.updatePalacePanel(_loc2_,true);
         this._seaSoulWin.starfishPanel.updateSeaSoulNum(_loc1_.seaSoulNum);
         this._seaSoulWin.palaceNavigate.updatePalaceName(_loc2_);
         this._seaSoulWin.palaceNavigate.setUpgradeBtn(_loc1_.canUpgradeBigPalace);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().seaSoulData];
      }
      
      private function refineHandler(param1:int) : void
      {
         var costGold:int = 0;
         var userGold:int = 0;
         var check:Function = null;
         var refineNum:int = param1;
         check = function():void
         {
            if(costGold > 0 && userGold < costGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("seaSoul.14"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_REFINE_SEASOUL,refineNum);
         };
         costGold = SeaSoulManager.getRefineSeaSoulCost(refineNum);
         var tips:String = SeaSoulManager.getRefineTips(refineNum);
         userGold = MainData.getInstance().userData.gold_num;
         if(refineNum == 1)
         {
            PopUpCenter.confirmWin(tips,check,null,0,true);
         }
         else
         {
            check();
         }
      }
      
      private function lightenStarHandler(param1:int) : void
      {
         var palaceInfo:PalaceInfo;
         var starfishIds:Array;
         var startIndex:int;
         var endIndex:int;
         var proxy:CommonProxy;
         var seaSoulData:SeaSoulData = null;
         var canOpenArr:Array = null;
         var costTotal:int = 0;
         var check:Function = null;
         var starfishId:int = param1;
         check = function():void
         {
            if(seaSoulData.seaSoulNum < costTotal)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("seaSoul.8"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_LIGHTEN_STARFISH,{
               "id":starfishId,
               "canOpen":canOpenArr,
               "cost":costTotal
            });
         };
         seaSoulData = MainData.getInstance().seaSoulData;
         var allOopenStarfishIds:Array = MainData.getInstance().seaSoulData.allOpenStarfishIds;
         if(allOopenStarfishIds.indexOf(starfishId) != -1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("seaSoul.28"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         palaceInfo = SeaSoulManager.getPalaceInfoById(seaSoulData.curPalaceId);
         if(!palaceInfo)
         {
            return;
         }
         starfishIds = palaceInfo.starfishIds;
         startIndex = starfishIds.indexOf(seaSoulData.curStarfishId);
         endIndex = starfishIds.indexOf(starfishId);
         canOpenArr = starfishIds.slice(startIndex,endIndex + 1);
         costTotal = SeaSoulManager.getLightenStarfishCost(starfishId);
         proxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         if(proxy.userConfigDic.hasOwnProperty(SeaSoulSetWin.SET_KEY))
         {
            if(proxy.userConfigDic[SeaSoulSetWin.SET_KEY])
            {
               check();
               return;
            }
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("seaSoul.29"),costTotal,endIndex + 1),check,null,0,true);
      }
      
      private function palaceUpgrade(param1:int) : void
      {
         var endIndex:int;
         var seaSoulData:SeaSoulData = null;
         var canOpenArr:Array = null;
         var costTotal:int = 0;
         var id:int = 0;
         var lastPalaceInfo:PalaceInfo = null;
         var proxy:CommonProxy = null;
         var check:Function = null;
         var palaceInfo:PalaceInfo = null;
         var index:int = 0;
         var arr:Array = null;
         var palaceId:int = param1;
         check = function():void
         {
            if(seaSoulData.seaSoulNum < costTotal)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("seaSoul.8"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_LIGHTEN_PALACE,{
               "id":palaceId,
               "canOpen":canOpenArr,
               "cost":costTotal
            });
         };
         seaSoulData = MainData.getInstance().seaSoulData;
         var bigPalaceInfo:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(seaSoulData.curBigPalaceId);
         var palaceIds:Array = bigPalaceInfo.palaceIds;
         var startIndex:int = palaceIds.indexOf(seaSoulData.curPalaceId);
         if(startIndex == -1)
         {
            return;
         }
         endIndex = palaceIds.indexOf(palaceId);
         canOpenArr = palaceIds.slice(startIndex,endIndex + 1);
         costTotal = 0;
         for each(id in canOpenArr)
         {
            palaceInfo = SeaSoulManager.getPalaceInfoById(id);
            if(seaSoulData.openStarfishIds.length == 0 || id != seaSoulData.curPalaceId)
            {
               costTotal += palaceInfo.getOpenSeafishCost();
            }
            else if(id == seaSoulData.curPalaceId)
            {
               index = palaceInfo.starfishIds.indexOf(seaSoulData.curStarfishId);
               arr = palaceInfo.starfishIds.slice(index,palaceInfo.starfishIds.length);
               costTotal += palaceInfo.getOpenSeafishCost(arr);
            }
         }
         lastPalaceInfo = SeaSoulManager.getPalaceInfoById(palaceId);
         proxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         if(proxy.userConfigDic.hasOwnProperty(SeaSoulSetWin.SET_KEY))
         {
            if(proxy.userConfigDic[SeaSoulSetWin.SET_KEY])
            {
               check();
               return;
            }
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("seaSoul.30"),costTotal,lastPalaceInfo.palaceName),check,null,0,true);
      }
      
      private function openBigPalaceHandler() : void
      {
         var needLv:int;
         var hasNum:int = 0;
         var needItemNum:int = 0;
         var costItemName:String = null;
         var tips:String = null;
         var seaSoulData:SeaSoulData = MainData.getInstance().seaSoulData;
         var userLv:int = MainData.getInstance().groupData.roleModle.level;
         var curPalaceInfo:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(seaSoulData.curBigPalaceId);
         var nextOpenId:int = curPalaceInfo.nextOpenPalaceId;
         var nextBigPalaceInfo:PalaceBigInfo = SeaSoulManager.getBigPalaceInfoById(nextOpenId);
         if(nextBigPalaceInfo == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("seaSoul.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         needLv = nextBigPalaceInfo.openNeedLevel;
         if(userLv < needLv)
         {
            hasNum = MainData.getInstance().bagData.userBag.numItems(int(nextBigPalaceInfo.openNeedItem[0]));
            needItemNum = int(nextBigPalaceInfo.openNeedItem[1]);
            costItemName = MessageReceive.getItemColorName(int(nextBigPalaceInfo.openNeedItem[0]));
            tips = needItemNum > hasNum ? Globalization.getString("seaSoul.24") : Globalization.getString("seaSoul.25");
            PopUpCenter.confirmWin(StringUtil.substitute(tips,needLv,costItemName,hasNum,needItemNum),function():void
            {
               if(needItemNum > hasNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("GroupSwitch.10"),costItemName),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_OPEN_NEXT_SOUL_PALACE);
            },null,0,true);
         }
         else
         {
            sendNotification(NoticeConst.CS_OPEN_NEXT_SOUL_PALACE);
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.retrieveProxy(SeaSoulProxy.NAME))
         {
            facade.registerProxy(new SeaSoulProxy());
         }
         facade.registerCommand(NoticeConst.CS_LIGHTEN_PALACE,SeaSoulCommand);
         facade.registerCommand(NoticeConst.CS_OPEN_NEXT_SOUL_PALACE,SeaSoulCommand);
         facade.registerCommand(NoticeConst.CS_REFINE_SEASOUL,SeaSoulCommand);
         facade.registerCommand(NoticeConst.CS_LIGHTEN_STARFISH,SeaSoulCommand);
      }
      
      override public function onRemove() : void
      {
         var _loc1_:SeaSoulProxy = facade.retrieveProxy(SeaSoulProxy.NAME) as SeaSoulProxy;
         _loc1_.removeCallBacker();
         facade.removeCommand(NoticeConst.CS_LIGHTEN_PALACE);
         facade.removeCommand(NoticeConst.CS_OPEN_NEXT_SOUL_PALACE);
         facade.removeCommand(NoticeConst.CS_REFINE_SEASOUL);
         facade.removeCommand(NoticeConst.CS_LIGHTEN_STARFISH);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SeaSoulData = MainData.getInstance().seaSoulData;
         switch(param1.getName())
         {
            case NoticeConst.SC_OPEN_NEXT_SOUL_PALACE:
               this._seaSoulWin.palaceNavigate.updatePalaceName(_loc2_.curBigPalaceId);
               this._seaSoulWin.palaceNavigate.setUpgradeBtn(_loc2_.canUpgradeBigPalace);
               this._seaSoulWin.palacePanel.graduallyLockPalace();
               this._seaSoulWin.starfishPanel.onTimerHandler(null);
               break;
            case NoticeConst.SC_REFINE_SEASOUL:
               this._seaSoulWin.refinePanel.updateRefinePanel();
               this._seaSoulWin.starfishPanel.updateSeaSoulNum(_loc2_.seaSoulNum);
               break;
            case NoticeConst.SC_LIGHTEN_SEASTAR:
            case NoticeConst.SC_LIGHTEN_PALACE:
               this._seaSoulWin.starfishPanel.updateSeaSoulNum(_loc2_.seaSoulNum);
               this._seaSoulWin.palaceNavigate.setUpgradeBtn(_loc2_.canUpgradeBigPalace);
               this._seaSoulWin.refinePanel.updateRefinePanel();
               this._seaSoulWin.palacePanel.updatePalacePanel(_loc2_.curBigPalaceId);
               if(_loc2_.openStarfishIds.length == 0)
               {
                  this._seaSoulWin.starfishPanel.graduallyLockStarfish();
               }
               else
               {
                  this._seaSoulWin.starfishPanel.updateStarfish(_loc2_.curBigPalaceId,_loc2_.curPalaceId,true);
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this._seaSoulWin.resizeStage();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_OPEN_NEXT_SOUL_PALACE,NoticeConst.SC_REFINE_SEASOUL,NoticeConst.SC_LIGHTEN_SEASTAR,NoticeConst.STAGE_RESIZE,NoticeConst.SC_LIGHTEN_PALACE];
      }
   }
}


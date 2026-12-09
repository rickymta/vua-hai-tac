package treasure.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.mvc.NoticeConst;
   import game.xmlParsers.treasure.TreasureLevelManager;
   import game.xmlParsers.treasure.TreasureManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import treasure.command.CmdHunt;
   import treasure.command.CmdRefresh;
   import treasure.command.GoldOpenMapCommand;
   import treasure.events.TreasureEvent;
   import treasure.proxy.TreasureProxy;
   import treasure.ui.MapUI;
   import treasure.ui.TreasureMapChooseWindow;
   import util.Globalization;
   
   public class TreasureMapChooseMediator extends PirateMediator
   {
      
      public static const NAME:String = "TreasureMapChooseMediator";
      
      private var _vc:TreasureMapChooseWindow = null;
      
      private var showGoldTips:Boolean = true;
      
      private const OCEAN:int = 2;
      
      private const WILD:int = 1;
      
      private var showTips:Boolean = true;
      
      private var swithWinName:String = "TreasureModule";
      
      public function TreasureMapChooseMediator(param1:TreasureMapChooseWindow)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.addEventListener(TreasureEvent.WILD_REFRESH,this.onWildRefresh);
         this._vc.addEventListener(TreasureEvent.OCEAN_REFRESH,this.onOceanRefresh);
         this._vc.addEventListener(TreasureEvent.SEARCH,this.onSearch);
         this._vc.addEventListener(MapUI.GOLDOPENMAP_EVENT,this.goldOpenMapHandler);
         this._vc.showHander = this.onVCShowHandler;
      }
      
      private function goldOpenMapHandler(param1:DataEvent) : void
      {
         var tips:String;
         var needGold:int = 0;
         var win:ConfirmSwitchShowWindow = null;
         var event:DataEvent = param1;
         needGold = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getOpenMapNeedGold());
         this.showGoldTips = !MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Treasure_OpenMap);
         if(!this.showGoldTips)
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("treasure.21")});
               return;
            }
            sendNotification(NoticeConst.CS_TEASURE_OPENMAPBYGOLD,{
               "line":this._vc.line,
               "pos":event.data.split("_")[0]
            });
            return;
         }
         tips = StringUtil.substitute(Globalization.getString("treasure.22"),needGold);
         win = PopUpCenter.getWinByName(TreasureMapChooseWindow(viewComponent).name + "confirmSwitchShowWindowgoldOpenMap") as ConfirmSwitchShowWindow;
         win && (win.cbAlertAgain.isCheck = false);
         win = PopUpCenter.confirmSwitchShowWin(TreasureMapChooseWindow(viewComponent),"goldOpenMap",tips,function():void
         {
            showGoldTips = win.isAlertAgain;
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("treasure.21")});
               return;
            }
            sendNotification(NoticeConst.CS_TEASURE_OPENMAPBYGOLD,{
               "line":_vc.line,
               "pos":event.data.split("_")[0]
            });
         },function():void
         {
            win.cbAlertAgain.isCheck = false;
            clickCheckHandler(null);
         },0,true);
         win.cbAlertAgain.addEventListener(MouseEvent.CLICK,this.clickCheckHandler);
      }
      
      private function clickCheckHandler(param1:Event) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Boolean = param1 ? Boolean(param1.currentTarget.isCheck) : false;
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Treasure_OpenMap) != _loc2_)
         {
            _loc3_ = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_Treasure_OpenMap,_loc2_);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc3_);
         }
      }
      
      private function onSearch(param1:TreasureEvent) : void
      {
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         if(_loc2_.myTreasureModel.residueHuntTimes == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasure.30"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_TREASURE_HUNT,{
            "line":this._vc.line,
            "pos":this._vc.pos
         });
      }
      
      private function onVCShowHandler(param1:Object) : void
      {
         this.checkDataAvialable(this.onCheckOK);
      }
      
      private function onCheckOK() : void
      {
         var _loc1_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         this._vc.pos = _loc1_.myTreasureModel.wildOpenIndex;
         this._vc.setContent(_loc1_.myTreasureModel);
      }
      
      private function onOceanRefresh(param1:TreasureEvent) : void
      {
         this.refreshHandle(this.OCEAN);
      }
      
      private function onWildRefresh(param1:TreasureEvent) : void
      {
         this.refreshHandle(this.WILD);
      }
      
      private function refreshHandle(param1:int) : void
      {
         var win:ConfirmSwitchShowWindow = null;
         var refreshTypeValue:int = param1;
         var p:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         if(p.myTreasureModel.residueHuntTimes == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasure.30"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(p.isTopLevelByLine(refreshTypeValue))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.yidadaozuigao,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         this.showTips = !MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Treasure_GoldFresh);
         if(p.isExperienceRefreshOver)
         {
            if(!p.isGoldEnough)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.jinbibuzu_xunbao,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(this.showTips)
            {
               win = PopUpCenter.getWinByName(TreasureMapChooseWindow(viewComponent).name + "confirmSwitchShowWindowfreshTreasure") as ConfirmSwitchShowWindow;
               win && (win.cbAlertAgain.isCheck = false);
               win = PopUpCenter.confirmSwitchShowWin(TreasureMapChooseWindow(viewComponent),"freshTreasure",Globalization.getString("treasure.16"),function():void
               {
                  showTips = win.isAlertAgain;
                  sendNotification(NoticeConst.CS_TREASURE_REFRESH,{"type":refreshTypeValue});
               },function():void
               {
                  win.cbAlertAgain.isCheck = false;
                  checkFreshTreasureHandler(null);
               },0,true);
               win.cbAlertAgain.addEventListener(MouseEvent.CLICK,this.checkFreshTreasureHandler);
               return;
            }
         }
         else
         {
            if(refreshTypeValue == this.WILD)
            {
               if(MainData.getInstance().userData.experience_num < p.refreshWildCostExperience)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.yuelibuzu_xunbao,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  return;
               }
            }
            if(refreshTypeValue == this.OCEAN)
            {
               if(MainData.getInstance().userData.experience_num < p.refreshOceanCostExperience)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.yuelibuzu_xunbao,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  return;
               }
            }
         }
         sendNotification(NoticeConst.CS_TREASURE_REFRESH,{"type":refreshTypeValue});
      }
      
      private function checkFreshTreasureHandler(param1:Event) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Boolean = param1 ? Boolean(param1.currentTarget.isCheck) : false;
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Treasure_GoldFresh) != _loc2_)
         {
            _loc3_ = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_Treasure_GoldFresh,_loc2_);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc3_);
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_TREASURE_REFRESH,CmdRefresh);
         facade.registerCommand(NoticeConst.CS_TREASURE_HUNT,CmdHunt);
         facade.registerCommand(NoticeConst.CS_TEASURE_OPENMAPBYGOLD,GoldOpenMapCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_TEASURE_OPENMAPBYGOLD);
         facade.removeCommand(NoticeConst.CS_TREASURE_HUNT);
         facade.removeCommand(NoticeConst.CS_TREASURE_REFRESH);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TREASURE_REFRESH,NoticeConst.SC_TEASURE_OPENMAPBYGOLD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc5_:VIPData = null;
         var _loc6_:int = 0;
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_TREASURE_REFRESH:
               if(_loc3_.type == this.OCEAN && _loc2_.myTreasureModel.oceanOpenIndex == 0)
               {
                  this._vc.setWildMapsAndBtnRefreshEnable(false);
                  this._vc.ui.oceanMaps.mapUIs[0].dispatchEvent(new TreasureEvent(TreasureEvent.SELECT_TREASURE_MAP,this._vc.ui.oceanMaps.mapUIs[0].treasureId));
               }
               if(_loc3_.type == this.WILD && _loc2_.myTreasureModel.wildOpenIndex == 0)
               {
                  this._vc.setOceanMapsAndBtnRefreshEnable(false);
                  this._vc.ui.wildMaps.mapUIs[0].dispatchEvent(new TreasureEvent(TreasureEvent.SELECT_TREASURE_MAP,this._vc.ui.wildMaps.mapUIs[0].treasureId));
               }
               if(_loc2_.isExperienceRefreshOver)
               {
                  ++_loc2_.myTreasureModel.goldFefreshTimes;
                  if(MainData.getInstance().userData.available)
                  {
                     _loc5_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
                     MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc5_.getTreasureRefreshGold();
                  }
               }
               else
               {
                  ++_loc2_.myTreasureModel.expRefreshTimes;
                  if(MainData.getInstance().userData.available)
                  {
                     if(_loc3_.type == this.WILD)
                     {
                        _loc6_ = _loc2_.refreshWildCostExperience;
                     }
                     if(_loc3_.type == this.OCEAN)
                     {
                        _loc6_ = _loc2_.refreshOceanCostExperience;
                     }
                     MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - _loc6_;
                  }
               }
               this._vc.setTextContent(_loc2_.myTreasureModel);
               if(_loc3_.openNext == 0)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.weinengkaiqixindecangbaotu,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  break;
               }
               _loc4_ = 0;
               if(_loc3_.type == this.WILD)
               {
                  _loc4_ = ++_loc2_.myTreasureModel.wildOpenIndex;
               }
               else
               {
                  _loc4_ = ++_loc2_.myTreasureModel.oceanOpenIndex;
               }
               this.updateTreasureMapInfo(_loc3_.type,_loc4_);
               break;
            case NoticeConst.SC_TEASURE_OPENMAPBYGOLD:
               this.updateTreasureMapInfo(_loc3_.line,_loc3_.pos);
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
      
      private function updateTreasureMapInfo(param1:int, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         if(param1 == this.OCEAN)
         {
            _loc3_.myTreasureModel.oceanOpenIndex = param2;
            this._vc.changeOceanTreasureMap(_loc3_.myTreasureModel);
            this._vc.setWildMapsAndBtnRefreshEnable(false);
            _loc4_ = TreasureManager.getTreasure(TreasureLevelManager.getTreasureLevelById(_loc3_.myTreasureModel.treasureLevel).hatIds[_loc3_.myTreasureModel.oceanOpenIndex]).name;
         }
         else if(param1 == this.WILD)
         {
            _loc3_.myTreasureModel.wildOpenIndex = param2;
            this._vc.changeWildTreasureMap(_loc3_.myTreasureModel);
            this._vc.setOceanMapsAndBtnRefreshEnable(false);
            _loc4_ = TreasureManager.getTreasure(TreasureLevelManager.getTreasureLevelById(_loc3_.myTreasureModel.treasureLevel).cloakIds[_loc3_.myTreasureModel.wildOpenIndex]).name;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.chenggongkaiqixxx,_loc4_),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
   }
}


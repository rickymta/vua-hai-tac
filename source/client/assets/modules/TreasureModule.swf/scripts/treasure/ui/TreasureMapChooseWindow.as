package treasure.ui
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.treasure.Treasure;
   import game.xmlParsers.treasure.TreasureConfigManager;
   import game.xmlParsers.treasure.TreasureLevel;
   import game.xmlParsers.treasure.TreasureLevelManager;
   import game.xmlParsers.treasure.TreasureManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import treasure.events.TreasureEvent;
   import treasure.mediator.TreasureMapChooseMediator;
   import treasure.proxy.MyTreasureModel;
   import treasure.proxy.TreasureProxy;
   import util.Globalization;
   
   public class TreasureMapChooseWindow extends PopUpWindow
   {
      
      public var line:uint = 1;
      
      public var pos:int = 0;
      
      public var ui:TreasureUI;
      
      public function TreasureMapChooseWindow()
      {
         super(700,500);
         this.setTitleImageData(UIManager.getUISkin("title_treasure").bitmapData);
         this.isLive = false;
         this.ui = new TreasureUI();
         this.ui.btnClose.addEventListener(MouseEvent.CLICK,this.onBtnCloseClick);
         this.ui.btnRefreshWild.addEventListener(MouseEvent.CLICK,this.onBtmRefreshWildClick);
         this.ui.btnRefreshOcean.addEventListener(MouseEvent.CLICK,this.onBtnRefreshOceanClick);
         this.ui.btnStratSearch.addEventListener(MouseEvent.CLICK,this.onSearch);
         this.ui.wildMaps.addEventListener(TreasureEvent.SELECT_TREASURE_MAP,this.onSelectWildTreasureMap);
         this.ui.oceanMaps.addEventListener(TreasureEvent.SELECT_TREASURE_MAP,this.onSelectOceanTreasureMap);
         this.ui.wildMaps.addEventListener(MapUI.GOLDOPENMAP_EVENT,this.wildGoldOpenHandler);
         this.ui.oceanMaps.addEventListener(MapUI.GOLDOPENMAP_EVENT,this.oceanGoldOpenHandler);
         addChild(this.ui);
         AppFacade.instance.registerMediator(new TreasureMapChooseMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(TreasureMapChooseMediator.NAME);
      }
      
      private function oceanGoldOpenHandler(param1:DataEvent) : void
      {
         this.ui.treasureMapDetailUI.setContent(param1.data.split("_")[1]);
         this.line = 2;
      }
      
      private function wildGoldOpenHandler(param1:DataEvent) : void
      {
         this.ui.treasureMapDetailUI.setContent(param1.data.split("_")[1]);
         this.line = 1;
      }
      
      private function onBtnCloseClick(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function onBtnRefreshOceanClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.OCEAN_REFRESH));
      }
      
      private function onBtmRefreshWildClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.WILD_REFRESH));
      }
      
      private function onSelectOceanTreasureMap(param1:TreasureEvent) : void
      {
         this.ui.treasureMapDetailUI.setContent(param1.treasureId);
         this.ui.wildMaps.hideAllBorder();
         this.line = 2;
         this.pos = this.ui.oceanMaps.selectIndex;
      }
      
      private function onSelectWildTreasureMap(param1:TreasureEvent) : void
      {
         this.ui.treasureMapDetailUI.setContent(param1.treasureId);
         this.ui.oceanMaps.hideAllBorder();
         this.line = 1;
         this.pos = this.ui.wildMaps.selectIndex;
      }
      
      private function onSearch(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.SEARCH));
      }
      
      public function changeWildTreasureMap(param1:MyTreasureModel) : void
      {
         var _loc2_:TreasureProxy = AppFacade.instance.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc3_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(_loc2_.myTreasureModel.treasureLevel);
         this.changeMapModifyText(1,_loc3_.hatIds,_loc2_.myTreasureModel.wildOpenIndex,_loc2_.myTreasureModel.expRefreshTimes);
         this.changeToTreasureMap(this.ui.wildMaps,param1.wildOpenIndex);
         this.line = 1;
      }
      
      private function changeMapModifyText(param1:int, param2:Array, param3:int, param4:int) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:uint = 0;
         var _loc9_:VIPData = null;
         var _loc5_:TreasureProxy = AppFacade.instance.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         if(_loc5_.isTopLevelByLine(param1))
         {
            this.ui.lblRefreshSpendDes.text = Globalization.getString("treasure.7");
         }
         else
         {
            _loc6_ = int(param2[param3 + 1]);
            _loc7_ = int(TreasureManager.getTreasure(_loc6_).refreshCostExperience);
            this.ui.lblRefreshSpendDes.text = StringUtil.substitute(Globalization.shuaxinhuafeiyueli,_loc7_);
            _loc8_ = uint(TreasureConfigManager.getExperienceRefreshTimesByLevel(MainData.getInstance().groupData.roleModle.level));
            if(param4 >= _loc8_)
            {
               _loc9_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
               if(_loc9_.getTreasureRefreshTimes() != 0)
               {
                  this.ui.lblRefreshSpendDes.text = StringUtil.substitute(Globalization.shuaxinhuafeijinbi,_loc9_.getTreasureRefreshGold());
               }
            }
         }
      }
      
      public function changeOceanTreasureMap(param1:MyTreasureModel) : void
      {
         var _loc2_:TreasureProxy = AppFacade.instance.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         var _loc3_:TreasureLevel = TreasureLevelManager.getTreasureLevelById(_loc2_.myTreasureModel.treasureLevel);
         this.changeMapModifyText(2,_loc3_.cloakIds,_loc2_.myTreasureModel.oceanOpenIndex,_loc2_.myTreasureModel.expRefreshTimes);
         this.changeToTreasureMap(this.ui.oceanMaps,param1.oceanOpenIndex);
         this.line = 2;
      }
      
      private function changeToTreasureMap(param1:MapsUI, param2:int) : void
      {
         param1.hideAllBorderAndOpenShadow();
         var _loc3_:MapUI = param1.mapUIs[param2] as MapUI;
         this.ui.oceanMaps.hideAllBorder();
         this.ui.wildMaps.hideAllBorder();
         _loc3_.border.visible = true;
         _loc3_.shadow.visible = false;
         _loc3_.btn_open.visible = false;
         this.ui.treasureMapDetailUI.setContent(_loc3_.treasureId);
         this.pos = param2;
      }
      
      public function setContent(param1:MyTreasureModel) : void
      {
         var _loc3_:MapUI = null;
         var _loc5_:int = 0;
         var _loc6_:Treasure = null;
         var _loc2_:TreasureLevel = TreasureLevelManager.getTreasureLevelByLevel(param1.treasureLevel);
         var _loc4_:uint = uint(_loc2_.cloakIds.length);
         var _loc7_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc8_:int = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getOpenMapNeedGold());
         var _loc9_:uint = 0;
         while(_loc9_ < _loc4_)
         {
            _loc3_ = this.ui.wildMaps.mapUIs[_loc9_] as MapUI;
            _loc3_.setContent(_loc2_.hatIds[_loc9_],param1.oceanOpenIndex,_loc7_,_loc8_,MainData.getInstance().userData.vip);
            _loc9_++;
         }
         _loc4_ = uint(_loc2_.hatIds.length);
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc3_ = this.ui.oceanMaps.mapUIs[_loc9_] as MapUI;
            _loc3_.setContent(_loc2_.cloakIds[_loc9_],param1.wildOpenIndex,_loc7_,_loc8_,MainData.getInstance().userData.vip);
            _loc9_++;
         }
         this.setAllMpasAndBtnRefreshEnable(true);
         if(param1.oceanOpenIndex == 0 && param1.wildOpenIndex == 0)
         {
            this.changeWildTreasureMap(param1);
         }
         if(param1.oceanOpenIndex == -1)
         {
            this.changeWildTreasureMap(param1);
            this.setOceanMapsAndBtnRefreshEnable(false);
         }
         if(param1.wildOpenIndex == -1)
         {
            this.changeOceanTreasureMap(param1);
            this.setWildMapsAndBtnRefreshEnable(false);
         }
         this.setTextContent(param1);
      }
      
      public function setTextContent(param1:MyTreasureModel) : void
      {
         var _loc4_:VIPData = null;
         var _loc2_:TextFormat = new TextFormat(null,12,16772489,null,null,null,null,null,"center");
         var _loc3_:uint = uint(TreasureConfigManager.getExperienceRefreshTimesByLevel(MainData.getInstance().groupData.roleModle.level));
         this.ui.lblRefreshTimesDes.text = StringUtil.substitute(Globalization.shengyuyuelishuaxin,param1.residueExperienceRerefreshTimes,_loc3_);
         if(param1.expRefreshTimes >= _loc3_)
         {
            _loc4_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
            if(_loc4_.getTreasureRefreshTimes() == 0)
            {
               this.ui.lblRefreshSpendDes.text = "";
               this.setAllMpasAndBtnRefreshEnable(false);
               if(this.line == 1)
               {
                  this.ui.wildMaps.enabled = true;
               }
               if(this.line == 2)
               {
                  this.ui.oceanMaps.enabled = true;
               }
            }
            else
            {
               this.ui.lblRefreshTimesDes.text = StringUtil.substitute(Globalization.shengyujinbishuaxin,param1.residueGoldRerefreshTimes,_loc4_.getTreasureRefreshTimes());
               if(param1.residueGoldRerefreshTimes != 0)
               {
                  this.ui.lblRefreshSpendDes.text = StringUtil.substitute(Globalization.shuaxinhuafeijinbi,_loc4_.getTreasureRefreshGold());
               }
               else
               {
                  this.setAllMpasAndBtnRefreshEnable(false);
                  if(this.line == 1)
                  {
                     this.ui.wildMaps.enabled = true;
                  }
                  if(this.line == 2)
                  {
                     this.ui.oceanMaps.enabled = true;
                  }
               }
            }
         }
         this.ui.lblSearchTimesDes.htmlText = StringUtil.substitute(Globalization.getString("treasure.31"),"<font color=\'#ffed89\'>" + param1.residueHuntTimes + "</font>");
      }
      
      private function setAllMpasAndBtnRefreshEnable(param1:Boolean) : void
      {
         this.setWildMapsAndBtnRefreshEnable(param1);
         this.setOceanMapsAndBtnRefreshEnable(param1);
      }
      
      public function setWildMapsAndBtnRefreshEnable(param1:Boolean) : void
      {
         this.ui.wildMaps.enabled = this.ui.btnRefreshWild.enabled = param1;
      }
      
      public function setOceanMapsAndBtnRefreshEnable(param1:Boolean) : void
      {
         this.ui.btnRefreshOcean.enabled = this.ui.oceanMaps.enabled = param1;
      }
   }
}


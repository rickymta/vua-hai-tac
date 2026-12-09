package blacksmith.ui.gemRefresh
{
   import blacksmith.events.treasure.TreasureReplaceEvent;
   import blacksmith.events.treasure.TreasureSmithEvent;
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.mc.ConsumeStoneMC;
   import blacksmith.ui.treasureRefresh.TreasurePropertyComponet;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormatAlign;
   import game.data.MainData;
   import game.items.framework.items.Gem;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GemRefreshPanel extends Sprite
   {
      
      private static const WIDTH:int = 632;
      
      private static const HEIGHT:int = 325;
      
      private var _refreshTypeTab:TabPane;
      
      private var _originalPropertyComponet:GemRefreshPropertyComponent;
      
      private var _refreshPropertyComponet:GemRefreshPropertyComponent;
      
      private var _gemIntegralSprite:Sprite;
      
      private var _integralValue:Label;
      
      private var _gemCreamSprite:Sprite;
      
      private var _creamValue:Label;
      
      private var _refreshCostContainer:Sprite;
      
      private var _costTitle:Label;
      
      private var _costGoldImg:UISkin;
      
      private var _costCreamImg:UISkin;
      
      private var _costIntegralImg:UISkin;
      
      private var _costValueLabel1:Label;
      
      private var _costValueLabel2:Label;
      
      private var _refreshCostContainer2:Sprite;
      
      private var _itemRefreshBG:Sprite;
      
      public var refreshBtn:Button;
      
      private var _consumeMcArr:Array = [];
      
      private var _viewPropertyBtn:Button;
      
      private var _selectItem:Gem;
      
      public function GemRefreshPanel()
      {
         var _loc14_:UISkin = null;
         var _loc15_:UISkin = null;
         var _loc16_:ConsumeStoneMC = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(WIDTH,HEIGHT);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("gemSmith.6"),TextFormatLib.format_0xebce82_12px);
         _loc2_.width = WIDTH;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.y = 3;
         this.addChild(_loc2_);
         var _loc3_:Array = [Globalization.getString("treasureSmith.30"),Globalization.getString("gemSmith.7"),Globalization.getString("treasureSmith.32")];
         this._refreshTypeTab = new TabPane(_loc3_,0,80,377,100,UIManager.getMultiUISkin("button2"),0);
         this._refreshTypeTab.Gap = 70;
         this._refreshTypeTab.x = WIDTH - this._refreshTypeTab.width >> 1;
         this._refreshTypeTab.y = 55;
         this.addChild(this._refreshTypeTab);
         this._refreshTypeTab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
         this._originalPropertyComponet = new GemRefreshPropertyComponent();
         this._originalPropertyComponet.x = 10;
         this._originalPropertyComponet.y = 60;
         this.addChild(this._originalPropertyComponet);
         this._originalPropertyComponet.changePropertyFun = this.selectPropertyHandler;
         var _loc4_:UISkin = UIManager.getUISkin("arrow");
         _loc4_.x = 305;
         _loc4_.y = 165;
         this.addChild(_loc4_);
         this._refreshPropertyComponet = new GemRefreshPropertyComponent(false);
         this._refreshPropertyComponet.x = 330;
         this._refreshPropertyComponet.y = 60;
         this.addChild(this._refreshPropertyComponet);
         this._refreshPropertyComponet.replaceFun = this.replaceHandler;
         var _loc5_:Icon = new Icon();
         _loc5_.x = 4;
         _loc5_.y = HEIGHT + 2;
         _loc5_.setData(UrlManager.getTreasureSmithIMG("stoveSmith"));
         this.addChild(_loc5_);
         this._gemIntegralSprite = new Sprite();
         this._gemIntegralSprite.x = 323;
         this._gemIntegralSprite.y = HEIGHT + 10;
         this.addChild(this._gemIntegralSprite);
         this._gemIntegralSprite.visible = false;
         var _loc6_:UISkin = UIManager.getUISkin("level_bg");
         _loc6_.setSize(140,20);
         this._gemIntegralSprite.addChild(_loc6_);
         var _loc7_:UISkin = UIManager.getUISkin("gemIntegralSmall");
         _loc7_.x = 3;
         _loc7_.y = 1;
         this._gemIntegralSprite.addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.getString("gemSmith.10"),TextFormatLib.format_0xffb932_12px);
         _loc8_.x = 18;
         this._gemIntegralSprite.addChild(_loc8_);
         this._integralValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
         this._integralValue.x = 60;
         this._integralValue.width = 80;
         this._integralValue.autoSize = TextFormatAlign.CENTER;
         this._gemIntegralSprite.addChild(this._integralValue);
         this._gemCreamSprite = new Sprite();
         this._gemCreamSprite.x = 168;
         this._gemCreamSprite.y = HEIGHT + 10;
         this.addChild(this._gemCreamSprite);
         this._gemCreamSprite.visible = false;
         var _loc9_:UISkin = UIManager.getUISkin("level_bg");
         _loc9_.setSize(140,20);
         this._gemCreamSprite.addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("gemCreamSmall");
         _loc10_.x = 3;
         _loc10_.y = 1;
         this._gemCreamSprite.addChild(_loc10_);
         var _loc11_:Label = new Label(Globalization.getString("explore.117"),TextFormatLib.format_0xffb932_12px);
         _loc11_.x = 18;
         this._gemCreamSprite.addChild(_loc11_);
         this._creamValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
         this._creamValue.x = 60;
         this._creamValue.width = 80;
         this._creamValue.autoSize = TextFormatAlign.CENTER;
         this._gemCreamSprite.addChild(this._creamValue);
         this._refreshCostContainer = new Sprite();
         this._refreshCostContainer.y = HEIGHT + 35;
         this.addChild(this._refreshCostContainer);
         var _loc12_:int = 0;
         while(_loc12_ < 3)
         {
            _loc14_ = UIManager.getUISkin("text_bg_2");
            _loc14_.setSize(200,24);
            _loc14_.y = _loc12_ * 27;
            this._refreshCostContainer.addChild(_loc14_);
            _loc12_++;
         }
         this._refreshCostContainer.x = WIDTH - 200 >> 1;
         this._costTitle = new Label(Globalization.getString("treasureSmith.36"),TextFormatLib.format_0xffb932_12px);
         this._costTitle.width = 200;
         this._costTitle.autoSize = TextFormatAlign.CENTER;
         this._costTitle.y = 2;
         this._refreshCostContainer.addChild(this._costTitle);
         this._costGoldImg = UIManager.getUISkin("gold");
         this._costGoldImg.x = 30;
         this._costGoldImg.y = 32;
         this._refreshCostContainer.addChild(this._costGoldImg);
         this._costCreamImg = UIManager.getUISkin("gemCreamSmall");
         this._costCreamImg.x = 30;
         this._costCreamImg.y = 32;
         this._refreshCostContainer.addChild(this._costCreamImg);
         this._costCreamImg.visible = false;
         this._costIntegralImg = UIManager.getUISkin("gemIntegralSmall");
         this._costIntegralImg.x = 30;
         this._costIntegralImg.y = 58;
         this._refreshCostContainer.addChild(this._costIntegralImg);
         this._costValueLabel1 = new Label("",TextFormatLib.format_0xffb932_12px);
         this._costValueLabel1.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.37"),0);
         this._costValueLabel1.x = 64;
         this._costValueLabel1.y = 30;
         this._refreshCostContainer.addChild(this._costValueLabel1);
         this._costValueLabel2 = new Label("",TextFormatLib.format_0xffb932_12px);
         this._costValueLabel2.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.38"),0);
         this._costValueLabel2.x = 64;
         this._costValueLabel2.y = 56;
         this._refreshCostContainer.addChild(this._costValueLabel2);
         this._refreshCostContainer2 = new Sprite();
         this._refreshCostContainer2.y = HEIGHT + 10;
         this.addChild(this._refreshCostContainer2);
         this._refreshCostContainer2.visible = false;
         this._itemRefreshBG = new Sprite();
         this._refreshCostContainer2.addChild(this._itemRefreshBG);
         this._itemRefreshBG.visible = false;
         _loc12_ = 0;
         while(_loc12_ < 5)
         {
            _loc15_ = UIManager.getUISkin("text_bg_2");
            _loc15_.setSize(270,22);
            _loc15_.y = _loc12_ * 24;
            this._refreshCostContainer2.addChild(_loc15_);
            if(_loc12_ > 0)
            {
               this._itemRefreshBG.addChild(_loc15_);
            }
            _loc12_++;
         }
         this._refreshCostContainer2.x = WIDTH - 270 >> 1;
         var _loc13_:Label = new Label(Globalization.getString("treasureSmith.34"),TextFormatLib.format_0xffb932_12px);
         _loc13_.width = 270;
         _loc13_.autoSize = TextFormatAlign.CENTER;
         this._refreshCostContainer2.addChild(_loc13_);
         _loc12_ = 0;
         while(_loc12_ < TreasurePropertyComponet.MAX_PROPERTY_NUM)
         {
            _loc16_ = new ConsumeStoneMC();
            _loc16_.x = 10 + _loc12_ % 2 * 132;
            _loc16_.y = 25 + int(_loc12_ / 2) * 24;
            this._refreshCostContainer2.addChild(_loc16_);
            this._consumeMcArr.push(_loc16_);
            _loc12_++;
         }
         this.refreshBtn = new Button(Globalization.getString("treasureSmith.35"),null,70);
         this.refreshBtn.x = 235;
         this.addChild(this.refreshBtn);
         this.refreshBtn.addEventListener(MouseEvent.CLICK,this.onRefreshHandler);
         this._viewPropertyBtn = new Button(Globalization.getString("treasureSmith.58"),null,80);
         this._viewPropertyBtn.x = this.refreshBtn.x + this.refreshBtn.width + 10;
         this.addChild(this._viewPropertyBtn);
         this._viewPropertyBtn.addEventListener(MouseEvent.CLICK,this.viewPropertyHandler);
         this._refreshTypeTab.selectedIndex = 0;
      }
      
      private function viewPropertyHandler(param1:MouseEvent) : void
      {
         if(this._selectItem == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gemSmith.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:GemPropertyViewWin = new GemPropertyViewWin();
         _loc2_.setSmithProperty(this._selectItem);
         PopUpCenter.addPopUp(GemPropertyViewWin.NAME,_loc2_,true,true);
      }
      
      private function onTabChange(param1:Event) : void
      {
         this.updateSmithCost(this._selectItem,this._refreshTypeTab.selectedIndex);
      }
      
      private function selectPropertyHandler() : void
      {
         this.updateSmithCost(this._selectItem,this._refreshTypeTab.selectedIndex);
      }
      
      private function replaceHandler(param1:int) : void
      {
         if(this._selectItem == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("treasureSmith.21"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.dispatchEvent(new TreasureReplaceEvent(TreasureReplaceEvent.TREASURE_SMITH_REPLACE,this._selectItem.item_id,param1));
      }
      
      private function onRefreshHandler(param1:MouseEvent) : void
      {
         if(this._selectItem == null)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gemSmith.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            return;
         }
         if(this.selectLayerArr != null && this.selectLayerArr.length != 0)
         {
            if(this._refreshPropertyComponet.isProterty(this._selectItem,this.selectLayerArr))
            {
               PopUpCenter.confirmWin(Globalization.getString("treasureSmith.62"),this.okFun,null,0,true);
               return;
            }
         }
         this.dispatchEvent(new TreasureSmithEvent(TreasureSmithEvent.TREASURE_SMITH,this._selectItem.item_id,this._refreshTypeTab.selectedIndex,this.selectLayerArr));
      }
      
      public function okFun() : void
      {
         this.dispatchEvent(new TreasureSmithEvent(TreasureSmithEvent.TREASURE_SMITH,this._selectItem.item_id,this._refreshTypeTab.selectedIndex,this.selectLayerArr));
      }
      
      private function updateSmithCost(param1:Gem, param2:int) : void
      {
         var _loc5_:ConsumeStoneMC = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param2 == 0)
         {
            this._gemIntegralSprite.visible = true;
            this._gemIntegralSprite.x = 246;
            this._gemCreamSprite.visible = false;
            this._refreshCostContainer.visible = true;
            this._refreshCostContainer2.visible = false;
            this._costGoldImg.visible = true;
            this._costCreamImg.visible = false;
            this.refreshBtn.y = 446;
            this._viewPropertyBtn.y = 446;
            this._costTitle.text = Globalization.getString("gemSmith.8");
            if(param1 != null)
            {
               _loc3_ = int(TreasureSmithManager.getGemSmithCost(param1,this.selectLayerArr,0)[0]);
               _loc4_ = int(TreasureSmithManager.getGemSmithCost(param1,this.selectLayerArr,0)[1]);
            }
            this._costValueLabel1.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.37"),_loc3_);
            this._costValueLabel2.htmlText = StringUtil.substitute(Globalization.getString("gemSmith.11"),_loc4_);
         }
         else if(param2 == 1)
         {
            this._gemIntegralSprite.visible = true;
            this._gemIntegralSprite.x = 323;
            this._gemCreamSprite.visible = true;
            this._refreshCostContainer.visible = true;
            this._refreshCostContainer2.visible = false;
            this._costGoldImg.visible = false;
            this._costCreamImg.visible = true;
            this.refreshBtn.y = 446;
            this._viewPropertyBtn.y = 446;
            this._costTitle.text = Globalization.getString("gemSmith.9");
            if(param1 != null)
            {
               _loc3_ = int(TreasureSmithManager.getGemSmithCost(param1,this.selectLayerArr,1)[0]);
               _loc4_ = int(TreasureSmithManager.getGemSmithCost(param1,this.selectLayerArr,1)[1]);
            }
            this._costValueLabel1.htmlText = StringUtil.substitute(Globalization.getString("gemSmith.12"),_loc3_);
            this._costValueLabel2.htmlText = StringUtil.substitute(Globalization.getString("gemSmith.11"),_loc4_);
         }
         else if(param2 == 2)
         {
            this._gemIntegralSprite.visible = false;
            this._gemCreamSprite.visible = false;
            this._refreshCostContainer.visible = false;
            this._refreshCostContainer2.visible = true;
            this.refreshBtn.y = 451;
            this._viewPropertyBtn.y = 451;
            if(param1 != null)
            {
               this._itemRefreshBG.visible = true;
               _loc6_ = TreasureSmithManager.getGemSmithCostByItem(param1,this.selectLayerArr);
               _loc7_ = 0;
               while(_loc7_ < TreasurePropertyComponet.MAX_PROPERTY_NUM)
               {
                  _loc8_ = 0;
                  _loc5_ = this._consumeMcArr[_loc7_];
                  if(_loc7_ < this.selectLayerArr.length)
                  {
                     _loc5_.visible = true;
                     _loc8_ = int(MainData.getInstance().bagData.userBag.numItems(_loc6_[_loc7_].itemId));
                     _loc5_.setConsumeData(_loc6_[_loc7_].itemId,_loc8_,_loc6_[_loc7_].num);
                  }
                  else
                  {
                     _loc5_.visible = false;
                  }
                  _loc7_++;
               }
            }
            else
            {
               this._itemRefreshBG.visible = false;
            }
         }
      }
      
      public function setRefreshData(param1:Gem) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._selectItem = param1;
         this._originalPropertyComponet.setPropertyData(param1,1);
         this._refreshPropertyComponet.setPropertyData(param1,2);
         this.updateSmithCost(param1,this._refreshTypeTab.selectedIndex);
      }
      
      public function updateRefreshData(param1:Array) : void
      {
         this._refreshPropertyComponet.updateLayerBySmith(this._selectItem,param1);
         if(this._refreshTypeTab.selectedIndex == 2)
         {
            this.updateSmithCost(this._selectItem,this._refreshTypeTab.selectedIndex);
         }
      }
      
      public function updateReplaceData(param1:Array) : void
      {
         this._originalPropertyComponet.updateLayerByReplace(this._selectItem,param1,1);
         this._refreshPropertyComponet.updateLayerByReplace(this._selectItem,param1,2);
      }
      
      public function clearRefreshData() : void
      {
         var _loc2_:ConsumeStoneMC = null;
         this._selectItem = null;
         this._originalPropertyComponet.clearPropertyInfo();
         this._refreshPropertyComponet.clearPropertyInfo();
         this.updateSmithCost(this._selectItem,this._refreshTypeTab.selectedIndex);
         var _loc1_:int = 0;
         while(_loc1_ < TreasurePropertyComponet.MAX_PROPERTY_NUM)
         {
            _loc2_ = this._consumeMcArr[_loc1_];
            _loc2_.visible = false;
            _loc1_++;
         }
      }
      
      public function resetLayerStatus() : void
      {
         this._originalPropertyComponet.resetLayerSelect();
      }
      
      public function updateNum(param1:Number, param2:Number) : void
      {
         this._integralValue.text = String(param1);
         this._creamValue.text = String(param2);
      }
      
      public function get selectLayerArr() : Array
      {
         return this._originalPropertyComponet.selectLayerArr;
      }
   }
}


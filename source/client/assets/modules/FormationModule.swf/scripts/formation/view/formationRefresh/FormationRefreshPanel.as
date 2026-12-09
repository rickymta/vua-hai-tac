package formation.view.formationRefresh
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormatAlign;
   import formation.events.FormationReplaceEvent;
   import formation.events.FormationSmithEvent;
   import game.data.MainData;
   import game.data.formation.FormationsOwnData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.UrlManager;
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
   
   public class FormationRefreshPanel extends Sprite
   {
      
      private static const WIDTH:int = 632;
      
      private static const HEIGHT:int = 305;
      
      private var _refreshTypeTab:TabPane;
      
      private var _originalPropertyComponet:FormationPropertyComponet;
      
      private var _refreshPropertyComponet:FormationPropertyComponet;
      
      private var _refreshCostContainer:Sprite;
      
      private var _costTitle:Label;
      
      private var _costGoldImg:UISkin;
      
      private var _costBellyImg:UISkin;
      
      private var _costValueLabel1:Label;
      
      private var _costValueLabel2:Label;
      
      private var _itemRefreshBG:Sprite;
      
      public var refreshBtn:Button;
      
      private var _f:FormationsOwnData;
      
      private var _energySprite:Sprite;
      
      private var _energyBg:UISkin;
      
      private var _energyImg:Icon;
      
      private var _energyLabel:Label;
      
      private var _energyValue:Label;
      
      private var washableBtn:Button;
      
      private var _costEnergyImg:Icon;
      
      public function FormationRefreshPanel()
      {
         var _loc7_:UISkin = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(WIDTH,HEIGHT);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("formation.33"),TextFormatLib.format_0xebce82_12px);
         _loc2_.width = WIDTH;
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.y = 3;
         this.addChild(_loc2_);
         var _loc3_:Array = [Globalization.getString("treasureSmith.30"),Globalization.getString("treasureSmith.32")];
         this._refreshTypeTab = new TabPane(_loc3_,0,72,377,100,UIManager.getMultiUISkin("button2"),0);
         this._refreshTypeTab.Gap = 70;
         this._refreshTypeTab.x = WIDTH - this._refreshTypeTab.width >> 1;
         this._refreshTypeTab.y = 55;
         this.addChild(this._refreshTypeTab);
         this._refreshTypeTab.selectedIndex = 1;
         this._refreshTypeTab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
         this._originalPropertyComponet = new FormationPropertyComponet();
         this._originalPropertyComponet.x = 10;
         this._originalPropertyComponet.y = 60;
         this.addChild(this._originalPropertyComponet);
         this._originalPropertyComponet.changePropertyFun = this.selectPropertyHandler;
         var _loc4_:UISkin = UIManager.getUISkin("arrow");
         _loc4_.x = 305;
         _loc4_.y = 165;
         this.addChild(_loc4_);
         this._refreshPropertyComponet = new FormationPropertyComponet(false);
         this._refreshPropertyComponet.x = 330;
         this._refreshPropertyComponet.y = 60;
         this.addChild(this._refreshPropertyComponet);
         this._refreshPropertyComponet.replaceFun = this.replaceHandler;
         var _loc5_:Icon = new Icon();
         _loc5_.x = 4;
         _loc5_.y = HEIGHT + 2;
         _loc5_.setData(UrlManager.getTreasureSmithIMG("stoveSmith"));
         this.addChild(_loc5_);
         this._energySprite = new Sprite();
         this._energySprite.y = 315;
         this.addChild(this._energySprite);
         this._energySprite.visible = false;
         this._energyBg = UIManager.getUISkin("level_bg");
         this._energyBg.setSize(140,20);
         this._energySprite.addChild(this._energyBg);
         this._energySprite.x = WIDTH - this._energyBg.width >> 1;
         this._energyImg = new Icon();
         this._energyImg.x = -1;
         this._energyImg.y = 3;
         this._energySprite.addChild(this._energyImg);
         this._energyLabel = new Label("",TextFormatLib.format_0xffb932_12px);
         this._energyLabel.autoSize = "center";
         this._energyLabel.x = 4;
         this._energyLabel.width = 60;
         this._energySprite.addChild(this._energyLabel);
         this._energyValue = new Label("",TextFormatLib.format_0xFFF600_12px_center);
         this._energyValue.x = 60;
         this._energyValue.width = 80;
         this._energyValue.autoSize = TextFormatAlign.CENTER;
         this._energySprite.addChild(this._energyValue);
         this._refreshCostContainer = new Sprite();
         this._refreshCostContainer.y = 340;
         this.addChild(this._refreshCostContainer);
         var _loc6_:int = 0;
         while(_loc6_ < 3)
         {
            _loc7_ = UIManager.getUISkin("text_bg_2");
            _loc7_.setSize(200,24);
            _loc7_.y = _loc6_ * 27;
            this._refreshCostContainer.addChild(_loc7_);
            _loc6_++;
         }
         this._refreshCostContainer.x = WIDTH - 200 >> 1;
         this._costEnergyImg = new Icon();
         this._costEnergyImg.x = 30;
         this._costEnergyImg.y = 32;
         this._refreshCostContainer.addChild(this._costEnergyImg);
         this._costEnergyImg.visible = false;
         this._costTitle = new Label(Globalization.getString("treasureSmith.36"),TextFormatLib.format_0xffb932_12px);
         this._costTitle.width = 200;
         this._costTitle.autoSize = TextFormatAlign.CENTER;
         this._costTitle.y = 2;
         this._refreshCostContainer.addChild(this._costTitle);
         this._costGoldImg = UIManager.getUISkin("gold");
         this._costGoldImg.x = 30;
         this._costGoldImg.y = 32;
         this._refreshCostContainer.addChild(this._costGoldImg);
         this._costBellyImg = UIManager.getUISkin("belly");
         this._costBellyImg.x = 30;
         this._costBellyImg.y = 58;
         this._refreshCostContainer.addChild(this._costBellyImg);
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
         this.washableBtn = new Button(Globalization.getString("treasureSmith.58"),null,80);
         this.washableBtn.x = 340;
         this.washableBtn.y = 426;
         this.addChild(this.washableBtn);
         this.washableBtn.addEventListener(MouseEvent.CLICK,this.onWashableBtnBtnClick);
         this.refreshBtn = new Button(Globalization.getString("treasureSmith.35"),null,70);
         this.refreshBtn.x = (WIDTH - this.refreshBtn.width >> 1) - 40;
         this.refreshBtn.y = 255;
         this.addChild(this.refreshBtn);
         this.refreshBtn.addEventListener(MouseEvent.CLICK,this.onRefreshHandler);
      }
      
      private function onWashableBtnBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:FormatViewPropertyWin = new FormatViewPropertyWin();
         _loc2_.setSmithProperty(this._f.changedFormationData);
         PopUpCenter.addPopUp(FormatViewPropertyWin.NAME,_loc2_,true,true);
      }
      
      private function onTabChange(param1:Event) : void
      {
         this.updateSmithCost(this._refreshTypeTab.selectedIndex);
      }
      
      private function selectPropertyHandler() : void
      {
         this.updateSmithCost(this._refreshTypeTab.selectedIndex);
      }
      
      private function replaceHandler(param1:int) : void
      {
         var _loc2_:Array = [];
         if(param1 == 0)
         {
            _loc2_ = this._f.needReplaceLayers;
         }
         else
         {
            _loc2_ = [param1];
         }
         this.dispatchEvent(new FormationReplaceEvent(FormationReplaceEvent.FORMATION_SMITH_REPLACE,_loc2_));
      }
      
      private function onRefreshHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new FormationSmithEvent(FormationSmithEvent.FORMATION_SMITH,this._refreshTypeTab.selectedIndex,this.selectLayerArr));
      }
      
      private function updateSmithCost(param1:int) : void
      {
         var _loc4_:IBasicInterface = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1 == 0)
         {
            this._energySprite.visible = false;
            this._refreshCostContainer.visible = true;
            this._costGoldImg.visible = true;
            this._costEnergyImg.visible = false;
            this.refreshBtn.y = 426;
            this._costTitle.text = Globalization.getString("treasureSmith.36");
            if(this._f != null)
            {
               _loc2_ = this.getSmithCost(this._f.costGold,this.selectLayerArr);
               _loc3_ = this.getSmithCost(this._f.costBelly,this.selectLayerArr);
            }
            this._costValueLabel1.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.37"),_loc2_);
            this._costValueLabel2.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.38"),_loc3_);
         }
         else if(param1 == 1)
         {
            this._energySprite.visible = true;
            this._refreshCostContainer.visible = true;
            this._costGoldImg.visible = false;
            this._costEnergyImg.visible = true;
            _loc4_ = ItemManager.getInstance().getItemTemplate(this._f.costItem.toString());
            this._energyImg.setData(UrlManager.getItemImgUrl(_loc4_.smallSmallitem));
            this._costEnergyImg.setData(UrlManager.getItemImgUrl(_loc4_.smallSmallitem));
            this.refreshBtn.y = 426;
            if(this._f != null)
            {
               _loc2_ = this.getSmithCost(this._f.costItemsNum,this.selectLayerArr);
               _loc3_ = this.getSmithCost(this._f.costBelly,this.selectLayerArr);
            }
            this._energyLabel.text = _loc4_.name;
            this.updateEnergyNum(MainData.getInstance().bagData.userBag.numItems(this._f.costItem));
            this._costTitle.text = StringUtil.substitute(Globalization.getString("formation.31"),_loc4_.name);
            this._costValueLabel1.htmlText = StringUtil.substitute(Globalization.getString("formation.32"),_loc2_,_loc4_.name);
            this._costValueLabel2.htmlText = StringUtil.substitute(Globalization.getString("treasureSmith.38"),_loc3_);
         }
      }
      
      public function getSmithCost(param1:Array, param2:Array) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         for each(_loc4_ in param2)
         {
            _loc3_ += int(param1[_loc4_ - 1]);
         }
         return _loc3_;
      }
      
      public function setRefreshData(param1:FormationsOwnData) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._f = param1;
         this._originalPropertyComponet.setPropertyData(param1,1);
         this._refreshPropertyComponet.setPropertyData(param1,2);
         this.updateSmithCost(this._refreshTypeTab.selectedIndex);
      }
      
      public function updateRefreshData(param1:Array) : void
      {
         this._refreshPropertyComponet.updateLayerBySmith(this._f,param1);
         if(this._refreshTypeTab.selectedIndex == 1)
         {
            this.updateSmithCost(this._refreshTypeTab.selectedIndex);
         }
      }
      
      public function updateReplaceData(param1:Array) : void
      {
         this._originalPropertyComponet.updateLayerByReplace(this._f,param1,1);
         this._refreshPropertyComponet.updateLayerByReplace(this._f,param1,2);
      }
      
      public function clearRefreshData() : void
      {
         this._originalPropertyComponet.clearPropertyInfo();
         this._refreshPropertyComponet.clearPropertyInfo();
         this.updateSmithCost(this._refreshTypeTab.selectedIndex);
      }
      
      public function resetLayerStatus() : void
      {
         this._originalPropertyComponet.resetLayerSelect();
      }
      
      public function updateEnergyNum(param1:int) : void
      {
         this._energyValue.text = String(param1);
      }
      
      public function get selectLayerArr() : Array
      {
         return this._originalPropertyComponet.selectLayerArr;
      }
   }
}


package game.modules.elementLevelUp.view
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.elementLevelUp.mediator.ElementLevelUpMediator;
   import game.modules.elementLevelUp.view.component.ElementBagPanel;
   import game.modules.elementLevelUp.view.component.ElementEquipPanel;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.mvc.AppFacade;
   import game.xmlParsers.elementLevelUp.ElementLevelUpManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ElementLevelUpWin extends PopUpWindow
   {
      
      public var heropanel:HeroPanel;
      
      private var _elementList:ElementEquipPanel;
      
      private var _elementBag:ElementBagPanel;
      
      private var _expLabel:Label;
      
      private var _expImg:UISkin;
      
      private var _pourExpWin:ElementPourExpWindow;
      
      public var buyExpWin:BuyElementExpWindow;
      
      public var buyHandler:Function;
      
      public var buyBtn:Button;
      
      private var _selectIndex:int;
      
      public function ElementLevelUpWin()
      {
         super(695,475);
         this.isLive = false;
         pane.x += 14;
         pane.y -= 12;
         this.setTitleImageData(UIManager.getUISkin("elementLevelUpTitle").bitmapData,-20);
         this.addUI();
         if(AppFacade.instance.hasMediator(ElementLevelUpMediator.NAME))
         {
            AppFacade.instance.removeMediator(ElementLevelUpMediator.NAME);
            AppFacade.instance.registerMediator(new ElementLevelUpMediator(this));
         }
         else
         {
            AppFacade.instance.registerMediator(new ElementLevelUpMediator(this));
         }
      }
      
      private function addUI() : void
      {
         var _loc1_:HeroInfoPanelBlockBackSkin = new HeroInfoPanelBlockBackSkin();
         _loc1_.x = 112;
         _loc1_.y = 10;
         _loc1_.width = 550;
         _loc1_.height = 180;
         _loc1_.tileString = Globalization.getString("hero.162");
         pane.addChild(_loc1_);
         var _loc2_:HeroInfoPanelBlockBackSkin = new HeroInfoPanelBlockBackSkin();
         _loc2_.x = 112;
         _loc2_.y = 195;
         _loc2_.width = 550;
         _loc2_.height = 237;
         _loc2_.tileString = Globalization.getString("element.1");
         pane.addChild(_loc2_);
         this.heropanel = new HeroPanel();
         this.heropanel.addEventListener(DataEvent.DATA,this.onSelectChange);
         this.heropanel.x = -6;
         this.heropanel.y = 10;
         pane.addChild(this.heropanel);
         this._elementList = new ElementEquipPanel();
         this._elementList.x = 130;
         this._elementList.y = 40;
         pane.addChild(this._elementList);
         this._elementBag = new ElementBagPanel(this._elementList);
         this._elementBag.x = 100;
         this._elementBag.y = 225;
         pane.addChild(this._elementBag);
         this._pourExpWin = new ElementPourExpWindow();
         this._pourExpWin.addEventListener(ElementPourExpWindow.BUY_GEM_EXP,this.onPopUpBuyWin);
         this._elementList.show(this._elementBag,this._pourExpWin);
         var _loc3_:Label = new Label(Globalization.getString("element.3"),TextFormatLib.format_0xFFB932_12px);
         _loc3_.x = 460;
         _loc3_.y = 405;
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("element.2"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 135;
         _loc4_.y = 163;
         pane.addChild(_loc4_);
         this.buyBtn = new Button(Globalization.getString("gem.26"),null,65,UIManager.getMultiUISkin("button3"));
         this.buyBtn.x = 360;
         this.buyBtn.y = 140;
         this.buyBtn.setTextOffset(0,-3);
         this.buyBtn.addEventListener(MouseEvent.CLICK,this.onBuyBtnClickHandler);
         this.buyBtn.setToolTip(Globalization.getString("element.17"));
         this.buyBtn.visible = true;
         pane.addChild(this.buyBtn);
         this.heropanel.setData(MainData.getInstance().groupData.list);
      }
      
      private function onBuyBtnClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = MainData.getInstance().userData.vip;
         var _loc3_:int = ElementLevelUpManager.getBuyItemNum(_loc2_);
         this.buyExpWin = new BuyElementExpWindow(_loc3_);
         PopUpCenter.addPopUp(BuyElementExpWindow.NAME,this.buyExpWin,true,true);
         this.buyExpWin.buyHandler = this.onBuyExpHandler;
      }
      
      private function onBuyExpHandler(param1:int) : void
      {
         this.buyHandler && this.buyHandler(param1);
      }
      
      private function onPopUpBuyWin(param1:Event) : void
      {
         this.onBuyBtnClickHandler(null);
      }
      
      protected function onSelectChange(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         this._selectIndex = int(param1.data);
         this._elementList.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.data));
      }
      
      public function playGemMovie(param1:Array = null) : void
      {
         this._elementBag.playElementEffect(param1);
      }
      
      public function updateBag(param1:Boolean = true) : void
      {
         this._elementList.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(this._selectIndex);
         this._elementList.updateUI();
         this._elementBag.updataSlot(param1);
      }
      
      public function setData() : void
      {
         this._elementList.heroData = MainData.getInstance().groupData.getHeroDataByHeroID(this._selectIndex);
         this._elementList.updateUI();
         this._elementBag.updataSlot(true);
      }
      
      public function updatePour(param1:int, param2:Boolean) : void
      {
         this._expLabel.text = String(param1);
         if(!param2)
         {
            return;
         }
         this._pourExpWin.setPourElementInfo(this._pourExpWin.elementItemId,this._pourExpWin.hid,param1);
         this._pourExpWin.playEffect();
         this._pourExpWin.expBallToGem();
      }
      
      public function setPourBtn(param1:Boolean, param2:int) : void
      {
         if(param1)
         {
            if(!this._expImg)
            {
               this._expImg = UIManager.getUISkin("elementExpIcon");
               this._expImg.x = 500;
               this._expImg.y = 221;
               this.addChild(this._expImg);
            }
            if(!this._expLabel)
            {
               this._expLabel = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
               this._expLabel.x = this._expImg.x + this._expImg.width + 2;
               this._expLabel.y = 220;
               this.addChild(this._expLabel);
            }
            this._expLabel.text = String(param2);
            this._elementList.pourBtn.setToolTip(Globalization.getString("element.11"));
         }
      }
      
      override public function get posHeight() : Number
      {
         return 525;
      }
      
      override public function dispose() : void
      {
         this._pourExpWin.dispose();
         super.dispose();
         AppFacade.instance.removeMediator(ElementLevelUpMediator.NAME);
      }
   }
}


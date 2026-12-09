package allBlue.view.levelUp
{
   import allBlue.dataManager.AllBlueManager;
   import allBlue.mediator.AllblueLevelUpMediator;
   import allBlue.proxy.AllblueLevelUpProxy;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.control.window.WindowModel;
   import util.Globalization;
   import util.openModule;
   
   public class AllblueLevelUpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "allBlue.view.levelUp.AllblueLevelUpWindow";
      
      public var curLevelLabel:Label;
      
      public var curPointLabel:Label;
      
      public var needLevelLabel:Label;
      
      public var collectLabel:Label;
      
      public var goldLabel:Label;
      
      private var _donateItemBtn:ImgButton;
      
      private var _donateGoldBtn:ImgButton;
      
      private var _guessGameBtn:ImgButton;
      
      public var fingerGuessWin:FishingGameWin;
      
      public function AllblueLevelUpWindow()
      {
         super(416,374);
         this.isLive = false;
         setTitleImageData(UIManager.getUISkin("allblueUpgradeTitle").bitmapData,-30);
         this.initUI();
         AppFacade.instance.registerMediator(new AllblueLevelUpMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(392,318);
         pane.addChild(_loc1_);
         var _loc2_:Label = new Label("",TextFormatLib.format_0xffdb14_12px);
         _loc2_.x = 105;
         _loc2_.y = 12;
         _loc2_.htmlText = Globalization.getString("AllBlue.26");
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("AllBlue.28"),TextFormatLib.format_0xffdb14_12px);
         _loc3_.x = 105;
         _loc3_.y = 32;
         pane.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("AllBlue.29"),TextFormatLib.format_0xffdb14_12px);
         _loc4_.x = 105;
         _loc4_.y = 52;
         pane.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("AllBlue.30"),TextFormatLib.format_0xffdb14_12px);
         _loc5_.x = 105;
         _loc5_.y = 72;
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("AllBlue.81"),TextFormatLib.format_0xffdb14_12px);
         _loc6_.x = 105;
         _loc6_.y = 92;
         pane.addChild(_loc6_);
         this.curLevelLabel = new Label("",TextFormatLib.format_0x21cdd8_12px);
         this.curLevelLabel.x = 220;
         this.curLevelLabel.y = 12;
         pane.addChild(this.curLevelLabel);
         this.curPointLabel = new Label("",TextFormatLib.format_0x21cdd8_12px);
         this.curPointLabel.x = 161;
         this.curPointLabel.y = 32;
         pane.addChild(this.curPointLabel);
         this.needLevelLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.needLevelLabel.x = 226;
         this.needLevelLabel.y = 52;
         pane.addChild(this.needLevelLabel);
         this.collectLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.collectLabel.x = 226;
         this.collectLabel.y = 72;
         pane.addChild(this.collectLabel);
         this.goldLabel = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.goldLabel.x = 226;
         this.goldLabel.y = 92;
         pane.addChild(this.goldLabel);
         var _loc7_:Sprite = new Sprite();
         _loc7_.x = 18;
         _loc7_.y = 120;
         pane.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("train_bg");
         _loc8_.setSize(357,188);
         _loc7_.addChild(_loc8_);
         var _loc9_:UISkin = UIManager.getUISkin("allblueDonateBtn1");
         _loc9_.x = 25;
         _loc9_.y = -8;
         _loc7_.addChild(_loc9_);
         var _loc10_:UISkin = UIManager.getUISkin("allblueDonateBtn2");
         _loc10_.x = 131;
         _loc10_.y = -8;
         _loc7_.addChild(_loc10_);
         var _loc11_:UISkin = UIManager.getUISkin("allblueDonateBtn3");
         _loc11_.x = 247;
         _loc11_.y = -8;
         _loc7_.addChild(_loc11_);
         this._donateItemBtn = new Button(Globalization.getString("AllBlue.74"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this._donateItemBtn.x = 40;
         this._donateItemBtn.y = 66;
         this._donateItemBtn.setTextOffset(0,-1.5);
         _loc7_.addChild(this._donateItemBtn);
         this._donateItemBtn.addEventListener(MouseEvent.CLICK,this.donateItemHandler);
         this._donateGoldBtn = new Button(Globalization.getString("AllBlue.75"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this._donateGoldBtn.x = 148;
         this._donateGoldBtn.y = 66;
         this._donateGoldBtn.setTextOffset(0,-1.5);
         _loc7_.addChild(this._donateGoldBtn);
         this._donateGoldBtn.addEventListener(MouseEvent.CLICK,this.donateGoldHandler);
         this._guessGameBtn = new Button(Globalization.getString("AllBlue.76"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this._guessGameBtn.x = 266;
         this._guessGameBtn.y = 66;
         this._guessGameBtn.setTextOffset(0,-1.5);
         _loc7_.addChild(this._guessGameBtn);
         this._guessGameBtn.addEventListener(MouseEvent.CLICK,this.fishingGameHandler);
         var _loc12_:Label = new Label(Globalization.getString("changeName.3"),TextFormatLib.format_0xFF0000_12px_s);
         _loc12_.x = 26;
         _loc12_.y = 100;
         _loc7_.addChild(_loc12_);
         var _loc13_:Label = new Label(Globalization.getString("AllBlue.77"),TextFormatLib.format_0xFFED89_12px);
         _loc13_.x = 26;
         _loc13_.y = 117;
         _loc13_.width = 318;
         _loc13_.wordWrap = true;
         _loc7_.addChild(_loc13_);
      }
      
      private function donateItemHandler(param1:MouseEvent) : void
      {
         var _loc2_:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         var _loc3_:Object = {
            "donateStr":AllBlueManager.instance.getDonateLevelLimit(),
            "num":_loc2_.surplusItemNum,
            "level":_loc2_.curLevel
         };
         openModule(ModuleName.DONATE_ITEM_BAG,false,_loc3_,true,true);
         openModule(ModuleName.DONATE_ITEMS_PANEL,false,{
            "donateNum":_loc2_.surplusItemNum,
            "buyNum":_loc2_.surplusItemBuyNum,
            "level":_loc2_.curLevel
         });
      }
      
      private function donateGoldHandler(param1:MouseEvent) : void
      {
         var _loc3_:WindowModel = null;
         var _loc2_:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         if(PopUpCenter.containsWin(DonateGoldWindow.NAME))
         {
            PopUpCenter.removePopUp(DonateGoldWindow.NAME);
         }
         else
         {
            _loc3_ = new DonateGoldWindow();
            PopUpCenter.addPopUp(DonateGoldWindow.NAME,_loc3_,true,true,_loc2_.surplusGoldNum);
         }
      }
      
      private function fishingGameHandler(param1:MouseEvent) : void
      {
         var _loc2_:AllblueLevelUpProxy = AppFacade.instance.retrieveProxy(AllblueLevelUpProxy.NAME) as AllblueLevelUpProxy;
         if(PopUpCenter.containsWin(FishingGameWin.NAME))
         {
            PopUpCenter.removePopUp(FishingGameWin.NAME);
         }
         else
         {
            if(!this.fingerGuessWin)
            {
               this.fingerGuessWin = new FishingGameWin();
            }
            PopUpCenter.addPopUp(FishingGameWin.NAME,this.fingerGuessWin,true,false,_loc2_.surplusFishingNum);
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(AllblueLevelUpMediator.NAME);
         this.fingerGuessWin && this.fingerGuessWin.dispose();
         super.dispose();
      }
   }
}


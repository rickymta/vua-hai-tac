package worldShop.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import worldShop.mediator.StrongWorldShopMediator;
   
   public class StrongWorldShopWin extends PopUpWindow
   {
      
      private var underBg:UISkin;
      
      public var stShopCom:ShopCompUI;
      
      private var pointLb:Label;
      
      public var pointNum:int;
      
      public var refreshButton:Button;
      
      private var tipsLb:Label;
      
      private var freeNumTxtLb:Label;
      
      private var goldNumLeftLb:Label;
      
      public var freeNum:int;
      
      public var goldNum:int;
      
      private var lookAwardBtn:Button;
      
      public function StrongWorldShopWin()
      {
         super(570,510 - 30);
         this.setTitleImageData(UIManager.getUISkin("bloodStarShopTitle").bitmapData,-10);
         this.underBg = UIManager.getUISkin("strongWorldShopBg");
         this.underBg.x = 13;
         this.underBg.y = 65;
         addChild(this.underBg);
         this.initUI();
         AppFacade.instance.registerMediator(new StrongWorldShopMediator(this));
      }
      
      public function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc1_.x = 10;
         _loc1_.y = 15 + 18;
         _loc1_.height = 30;
         _loc1_.width = 550;
         this.addChild(_loc1_);
         this.pointLb = new Label("",TextFormatLib.format_0xffed89_14px);
         this.pointLb.x = 220;
         this.pointLb.y = _loc1_.y + 5;
         addChild(this.pointLb);
         this.stShopCom = new ShopCompUI();
         addChild(this.stShopCom);
         this.stShopCom.x = 3;
         this.stShopCom.y = 10;
         this.refreshButton = new Button(Globalization.getString("Gl.71"),TextFormatLib.format_0xffed89_12px,90,UIManager.getMultiUISkin("button_big"));
         this.refreshButton.x = 230 + 215;
         this.refreshButton.y = _loc1_.y + 325 + 10;
         addChild(this.refreshButton);
         this.tipsLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         var _loc2_:String = XmlManager.strongWorldShopXml.children()[0].attribute("introduce");
         this.tipsLb.htmlText = decodeURIComponent(_loc2_.replace(/\\n/g,"\n"));
         this.tipsLb.width = 400;
         this.tipsLb.wordWrap = true;
         this.tipsLb.x = 25;
         this.tipsLb.y = this.refreshButton.y + 10;
         addChild(this.tipsLb);
         this.freeNumTxtLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.freeNumTxtLb.x = 25;
         this.freeNumTxtLb.y = this.tipsLb.y + 40;
         addChild(this.freeNumTxtLb);
         this.goldNumLeftLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.goldNumLeftLb.x = this.freeNumTxtLb.x + 200;
         this.goldNumLeftLb.y = this.freeNumTxtLb.y;
         addChild(this.goldNumLeftLb);
         this.lookAwardBtn = new Button(Globalization.getString("unionShop.30"),TextFormatLib.format_0xffed89_12px,90,UIManager.getMultiUISkin("button_big"));
         this.lookAwardBtn.x = this.refreshButton.x;
         this.lookAwardBtn.y = this.refreshButton.y + 38;
         addChild(this.lookAwardBtn);
         this.lookAwardBtn.addEventListener(MouseEvent.CLICK,this.lookItemHandler);
      }
      
      private function lookItemHandler(param1:MouseEvent) : void
      {
         var _loc2_:ShopRwardShowWin = new ShopRwardShowWin();
         PopUpCenter.addPopUp(ShopRwardShowWin.NAME,_loc2_,true,true);
      }
      
      public function refreshNum() : void
      {
         this.pointLb.htmlText = StringUtil.substitute(Globalization.getString("StrongWorldFight.16"),this.pointNum);
         this.freeNumTxtLb.text = StringUtil.substitute(Globalization.getString("unionShop.20"),this.freeNum);
         this.goldNumLeftLb.text = StringUtil.substitute(Globalization.getString("unionShop.21"),this.goldNum);
      }
      
      public function setShopInfo(param1:Object) : void
      {
         var _loc2_:* = undefined;
         this.stShopCom.removeItem();
         for(_loc2_ in param1)
         {
            this.stShopCom.initCompItem(param1[_loc2_]);
            this.stShopCom.viewBox.refresh();
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(StrongWorldShopMediator.NAME);
         super.dispose();
      }
      
      override public function get posWidth() : Number
      {
         return 570;
      }
   }
}


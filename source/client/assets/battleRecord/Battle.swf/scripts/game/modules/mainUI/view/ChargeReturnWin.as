package game.modules.mainUI.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ChargeReturnWin extends PopUpWindow implements IModulePart
   {
      
      public static const NAME:String = "game.modules.mainUI.view.ChargeReturnWin";
      
      public var okBtn:Button;
      
      public var vipBtn:Button;
      
      public function ChargeReturnWin()
      {
         super(524,370);
         pane.x += 5;
         this.setTitleImageData(AssetManager.getImgData("title_chargeReturn"),-20);
         var _loc1_:UISkin = UIManager.getUISkin("chargeReturnBg");
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("charge_return1");
         _loc1_.x = 25;
         _loc1_.y = 17;
         pane.addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(466,196);
         _loc2_.x = 25;
         _loc2_.y = 84;
         pane.addChild(_loc2_);
         _loc2_.addToPane(UIManager.getUISkin("chargeDesc"));
         this.okBtn = new Button(Globalization.getString("ui.22"),TextFormatLib.format_0xFFB932_12px,78,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.okBtn.x = this.width / 2 - this.okBtn.width - 10;
         this.okBtn.y = 334;
         addChild(this.okBtn);
         this.okBtn.addEventListener(MouseEvent.CLICK,this.okHandler);
         this.vipBtn = new Button(Globalization.getString("ui.23"),null,90,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.vipBtn.y = 334;
         this.vipBtn.x = this.width / 2 + 10;
         this.vipBtn.addEventListener(MouseEvent.CLICK,this.doVip);
         addChild(this.vipBtn);
      }
      
      private function doVip(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ONLINE_GIVE_GOLD);
         this.close();
      }
      
      private function okHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
         this.close();
      }
      
      override public function get posWidth() : Number
      {
         return 524;
      }
      
      override public function get posHeight() : Number
      {
         return 370;
      }
   }
}


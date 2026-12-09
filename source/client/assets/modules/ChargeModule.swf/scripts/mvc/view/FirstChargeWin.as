package mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mvc.mediator.PayReawrdMediator;
   import util.Globalization;
   
   public class FirstChargeWin extends PopUpWindow
   {
      
      public var receivebtn:Button;
      
      private var prizes:Array = [45025,45026,45029,45027,45031,20018];
      
      public function FirstChargeWin()
      {
         var _loc7_:Slot = null;
         var _loc8_:SlotTemplete = null;
         super(524,368,UIManager.getUISkin("win_guide"));
         closeBtn.name = "closeBtn";
         setTitleImageData(AssetManager.getImgData("firstChargeTitle"),-22);
         var _loc1_:UISkin = UIManager.getUISkin("firstCharge_bg");
         _loc1_.x = -106;
         _loc1_.y = -35;
         pane.addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("firstCharge_desc");
         _loc1_.x = 205;
         _loc1_.y = 10;
         pane.addChild(_loc1_);
         var _loc2_:Button = new Button("",null,139,UIManager.getMultiUISkin("promptlyCharge"));
         _loc2_.x = 292;
         _loc2_.y = 174;
         pane.addChild(_loc2_);
         _loc2_.addEventListener(MouseEvent.CLICK,this.clickHandler);
         var _loc3_:Button = new Button(Globalization.queding,TextFormatLib.format_0xFFB932_12px,76);
         _loc3_.name = "okBtn";
         _loc3_.x = 224;
         _loc3_.y = 295;
         pane.addChild(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.okHandler);
         this.receivebtn = new Button(Globalization.getString("charge.2"),TextFormatLib.format_0xFFB932_12px,78);
         this.receivebtn.x = 415;
         this.receivebtn.y = 243;
         this.receivebtn.enabled = false;
         pane.addChild(this.receivebtn);
         var _loc4_:UIBox = new UIBox();
         _loc4_.rowSpace = 4;
         _loc4_.x = 100;
         _loc4_.y = 235;
         pane.addChild(_loc4_);
         var _loc5_:int = int(this.prizes.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = new Slot();
            _loc8_ = new SlotTemplete();
            _loc8_.tempID = this.prizes[_loc6_];
            _loc7_.setItem(_loc8_,false,false,false,false);
            _loc4_.addChild(_loc7_);
            _loc6_++;
         }
         AppFacade.instance.registerMediator(new PayReawrdMediator(this));
      }
      
      private function okHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHARGEGOLD_QUEST);
      }
      
      override public function dispose() : void
      {
         this.prizes = null;
         AppFacade.instance.removeMediator(PayReawrdMediator.NAME);
         super.dispose();
      }
   }
}


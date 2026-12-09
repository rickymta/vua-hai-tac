package game.modules.PackPassWordLock.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.mediator.PackPassWordLockAMediator;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PackPassWordLockA extends PopUpWindow
   {
      
      public static const NAME:String = "PackPassWordLockAWindow";
      
      private var chekBox:CheckBox;
      
      public function PackPassWordLockA()
      {
         super(617,356,UIManager.getUISkin("PackPassWordLock_Bg"));
         this.setTitleImageData(UIManager.getUISkin("TitlePrompt").bitmapData);
         titleBmp.x += 50;
         titleBmp.y = 25;
         closeBtn.x = this.width - closeBtn.width - 58;
         closeBtn.y = 31;
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.leading = 10;
         var _loc2_:Label = new Label();
         _loc2_.htmlText = Globalization.getString("PackPassWordLock.1");
         _loc2_.wordWrap = true;
         _loc2_.setTextFormat(_loc1_);
         _loc2_.width = 255;
         _loc2_.x = 290;
         _loc2_.y = 90;
         this.addChild(_loc2_);
         var _loc3_:Button = new Button(Globalization.getString("PackPassWordLock.4"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc3_.x = 310;
         _loc3_.y = _loc2_.y + 125;
         _loc3_.addEventListener(MouseEvent.CLICK,this.onOkClick);
         this.addChild(_loc3_);
         var _loc4_:Button = new Button(Globalization.getString("PackPassWordLock.5"),null,80,UIManager.getMultiUISkin("button_big"));
         _loc4_.x = _loc3_.x + _loc3_.width + 30;
         _loc4_.y = _loc3_.y;
         _loc4_.addEventListener(MouseEvent.CLICK,this.onNoClick);
         this.addChild(_loc4_);
         this.chekBox = new CheckBox(Globalization.getString("PackPassWordLock.2"),TextFormatLib.format_0xFFED89_12px);
         this.chekBox.x = _loc4_.x;
         this.chekBox.y = _loc4_.y + 60;
         this.chekBox.textFilters = [FilterLib.glow_0x272727];
         this.chekBox.addEventListener(MouseEvent.CLICK,this.onCheckHandler);
         this.chekBox.isCheck = false;
         this.addChild(this.chekBox);
         AppFacade.instance.registerMediator(new PackPassWordLockAMediator(this));
      }
      
      private function onOkClick(param1:MouseEvent) : void
      {
         var _loc2_:PackPassWordLockC = null;
         this.close();
         if(!PopUpCenter.containsWin(PackPassWordLockC.NAME))
         {
            _loc2_ = new PackPassWordLockC();
            PopUpCenter.addPopUp(PackPassWordLockC.NAME,_loc2_,true,true);
         }
      }
      
      private function onNoClick(param1:MouseEvent) : void
      {
         var _loc2_:PackPassWordLockB = null;
         if(this.chekBox.isCheck)
         {
            if(!PopUpCenter.containsWin(PackPassWordLockB.NAME))
            {
               _loc2_ = new PackPassWordLockB();
               PopUpCenter.addPopUp(PackPassWordLockB.NAME,_loc2_,true,true);
            }
            PackPassWordLockDataManager.getProxy().setState(4);
         }
         else
         {
            PackPassWordLockDataManager.getProxy().setState(1);
         }
      }
      
      private function onCheckHandler(param1:MouseEvent) : void
      {
         trace(param1.target.isCheck);
      }
      
      public function returnSetState(param1:String) : void
      {
         if(param1 == "ok")
         {
            this.close();
         }
      }
      
      override public function close() : void
      {
         AppFacade.instance.removeMediator(PackPassWordLockAMediator.NAME);
         super.close();
      }
   }
}


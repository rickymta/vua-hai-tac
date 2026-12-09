package user.view.userInfoBox
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PacksWindow extends PopUpWindow
   {
      
      public static const NAME:String = "PacksWindow";
      
      public static const GET_PACKBYCODE:String = "getPackByCode";
      
      private var txt:TextInput;
      
      public function PacksWindow()
      {
         super(316,94);
         setTitleImageData(UIManager.getUISkin("title_gift").bitmapData);
         pane.x += 10;
         var _loc1_:Label = new Label(Globalization.getString("user.66"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         pane.addChild(_loc1_);
         this.txt = new TextInput("",200,TextFormatLib.format_0xFFB932_12px,22);
         this.txt.maxChars = 32;
         pane.addChild(this.txt);
         this.txt.y = 20;
         var _loc2_:Button = new Button(Globalization.getString("user.67"),TextFormatLib.format_0xFFB932_12px,84);
         pane.addChild(_loc2_);
         _loc2_.x = 210;
         _loc2_.y = 14;
         _loc2_.addEventListener(MouseEvent.CLICK,this.receivePack_Handler);
      }
      
      private function receivePack_Handler(param1:MouseEvent) : void
      {
         if(this.txt.text == "")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("user.68"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         dispatchEvent(new DataEvent(GET_PACKBYCODE,false,false,this.txt.text));
      }
   }
}


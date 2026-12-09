package kingChat.mvc.view
{
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import kingChat.mvc.util.SelectionColor;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.tab.MouseTabButton;
   import util.Globalization;
   
   public class ChatPanelMC extends Sprite
   {
      
      public var btn_send:Button;
      
      public var btn_all:MouseTabButton;
      
      public var chatUser:ChatTextInput;
      
      public var bg:UISkin;
      
      public var input_bg:UISkin;
      
      public var btn_speak:Button;
      
      public var btn_jion:MouseTabButton;
      
      public function ChatPanelMC()
      {
         super();
         this.btn_all = this.createMouseTabButton(Globalization.getString("peakKingFight.3"),85);
         this.btn_all.x = 22;
         this.btn_all.y = -278;
         addChildAt(this.btn_all,0);
         this.btn_jion = this.createMouseTabButton(Globalization.getString("peakKingFight.4"),115);
         this.btn_jion.x = 114;
         this.btn_jion.y = this.btn_all.y;
         addChildAt(this.btn_jion,0);
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,190,230,10,10);
         _loc1_.graphics.endFill();
         this.bg = new UISkin(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         this.bg.bitmapData.draw(_loc1_);
         this.bg.setSize(285,160);
         this.bg.y = -256;
         addChildAt(this.bg,0);
         this.input_bg = UIManager.getUISkin("peakChatBg");
         this.input_bg.y = -118;
         this.input_bg.x = 8;
         addChild(this.input_bg);
         this.btn_send = new Button("",null,29,UIManager.getMultiUISkin("btn_send"));
         this.btn_send.x = 242;
         this.btn_send.y = -116;
         addChild(this.btn_send);
         this.chatUser = new ChatTextInput("",59,null,19);
         SelectionColor.setFieldSelectionColor(this.chatUser.textLabel,ColorLib.grey);
         this.chatUser.x = 35;
         this.chatUser.y = -22.2;
         addChild(this.chatUser);
      }
      
      private function createMouseTabButton(param1:String, param2:Number = 75, param3:Number = 20, param4:Vector.<UISkin> = null) : MouseTabButton
      {
         param4 = param4 ? param4 : UIManager.getMultiUISkin("chat_tab");
         var _loc5_:MouseTabButton = new MouseTabButton(param1,false,false,param4);
         _loc5_.offsetY = 2.5;
         _loc5_.setSize(param2,param3);
         _loc5_.setStateFormat(TextFormatLib.format_0xFFED89_12px,TextFormatLib.format_0xFFED89_12px);
         return _loc5_;
      }
   }
}


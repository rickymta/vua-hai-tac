package mvc.view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GiftPackMC extends UISprite
   {
      
      public static const RECIEVED:int = 0;
      
      public static const CANRECIEVE:int = 1;
      
      public static const NOTCANRECEIVE:int = 2;
      
      private var txt_chargeGold:Label;
      
      private var _packID:int;
      
      private var icon:Icon;
      
      public var btn_recieve:Button;
      
      private var selectedMC:UISkin;
      
      public function GiftPackMC()
      {
         super();
         buttonMode = true;
         var _loc1_:UISkin = UIManager.getUISkin("charity_pack_bg");
         addChild(_loc1_);
         this.txt_chargeGold = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_chargeGold.autoSize = "center";
         this.txt_chargeGold.x = 4;
         this.txt_chargeGold.y = 6;
         this.txt_chargeGold.width = 92;
         addChild(this.txt_chargeGold);
         _loc1_ = UIManager.getUISkin("slot_bg");
         _loc1_.x = 28;
         _loc1_.y = 42;
         addChild(_loc1_);
         this.icon = new Icon();
         this.icon.x = 28;
         this.icon.y = 42;
         addChild(this.icon);
         this.btn_recieve = new Button(Globalization.lingqu,TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.btn_recieve.x = 25;
         this.btn_recieve.y = 100;
         this.btn_recieve.enabled = false;
         this.btn_recieve.name = "btn_recieve";
         addChild(this.btn_recieve);
      }
      
      public function updateState(param1:int) : void
      {
         var _loc2_:UISkin = null;
         switch(param1)
         {
            case CANRECIEVE:
               this.btn_recieve.enabled = true;
               this.btn_recieve.visible = true;
               break;
            case RECIEVED:
               _loc2_ = UIManager.getUISkin("receieved");
               _loc2_.x = 32;
               _loc2_.y = 71;
               addChild(_loc2_);
               this.btn_recieve.enabled = false;
               this.btn_recieve.visible = false;
               break;
            case NOTCANRECEIVE:
               this.btn_recieve.enabled = false;
               this.btn_recieve.visible = true;
         }
      }
      
      public function setData(param1:int, param2:int, param3:int) : void
      {
         this.name = param1.toString();
         this._packID = param1;
         this.updateState(param3);
         this.icon.setData(UIManager.getUISkin("charity_" + param1));
         this.txt_chargeGold.htmlText = StringUtil.substitute(Globalization.getString("vipSalary.6"),param2);
      }
      
      public function get packID() : int
      {
         return this._packID;
      }
      
      public function showMC() : void
      {
         this.selectedMC = this.selectedMC || UIManager.getUISkin("selected_general");
         this.selectedMC.x = -2;
         this.selectedMC.y = -2;
         this.selectedMC.setSize(106,140);
         addChild(this.selectedMC);
      }
      
      public function hideMC() : void
      {
         this.selectedMC && this.selectedMC.parent && removeChild(this.selectedMC);
      }
   }
}


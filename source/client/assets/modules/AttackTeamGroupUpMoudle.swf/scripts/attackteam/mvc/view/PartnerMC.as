package attackteam.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import util.Globalization;
   
   public class PartnerMC extends UISprite
   {
      
      public var icon:PersonSlot;
      
      public var txt_name:Label;
      
      public var bg:UISkin;
      
      public var overBg:UISkin;
      
      public var selectedbg:UISkin;
      
      public var descbg:UISkin;
      
      private var selectSp:UISprite;
      
      public var lbl:Label;
      
      public var id:int;
      
      public var battleUI:UISkin;
      
      private var str:String = "ATTACK_TEAMSLOT";
      
      public function PartnerMC()
      {
         super();
         this.descbg = UIManager.getUISkin("descBorder");
         this.descbg.setSize(64,22);
         this.descbg.y = 50;
         addChild(this.descbg);
         this.bg = UIManager.getUISkin("icon_bg");
         this.bg.setSize(50,50);
         this.bg.x = 8;
         addChild(this.bg);
         this.overBg = UIManager.getUISkin("focus_general");
         this.overBg.setSize(50,50);
         this.overBg.x = 8;
         this.overBg.visible = false;
         addChild(this.overBg);
         this.selectedbg = UIManager.getUISkin("selected_general");
         this.selectedbg.x = 4;
         this.selectedbg.y = -4;
         this.selectedbg.setSize(50,50);
         this.icon = new PersonSlot(this.str);
         this.icon.x = 8;
         this.icon.y = 0;
         addChild(this.icon);
         this.battleUI = UIManager.getUISkin("intoBattle");
         this.battleUI.x = 3;
         this.battleUI.y = -6;
         this.battleUI.visible = false;
         addChild(this.battleUI);
         this.txt_name = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = "center";
         this.txt_name.x = 5;
         this.txt_name.y = 49;
         this.txt_name.width = 60;
         addChild(this.txt_name);
         this.selectSp = new UISprite();
         addChild(this.selectSp);
         this.lbl = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lbl.text = Globalization.getString("tavern.24");
         this.lbl.width = 120;
         this.lbl.multiline = true;
         this.lbl.wordWrap = true;
         this.lbl.x = 6;
         this.lbl.y = -34;
         addChild(this.lbl);
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.overBg.visible = false;
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         this.overBg.visible = true;
      }
      
      override public function set filters(param1:Array) : void
      {
         super.filters = [];
         if(param1[0] == null)
         {
            this.selectedbg.parent && this.selectSp.removeChild(this.selectedbg);
         }
         else if(param1[0] == FilterLib.glow_inner_0xFF9900)
         {
            this.selectedbg.parent || this.selectSp.addChild(this.selectedbg);
         }
      }
      
      override public function get width() : Number
      {
         return 54;
      }
      
      override public function get height() : Number
      {
         return 60;
      }
   }
}


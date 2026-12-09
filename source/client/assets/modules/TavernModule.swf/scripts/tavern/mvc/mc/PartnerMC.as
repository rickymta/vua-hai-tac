package tavern.mvc.mc
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PartnerMC extends UISprite
   {
      
      public var icon:Icon;
      
      public var txt_name:Label;
      
      public var bg:UISkin;
      
      public var teach_bj:UISkin;
      
      public var overBg:UISkin;
      
      public var selectedbg:UISkin;
      
      public var descbg:UISkin;
      
      private var selectSp:Sprite;
      
      public var bg1:UISkin;
      
      public var lbl:Label;
      
      public function PartnerMC()
      {
         super();
         this.descbg = UIManager.getUISkin("descBorder");
         this.descbg.setSize(78,22);
         this.descbg.y = 69;
         addChild(this.descbg);
         this.bg = UIManager.getUISkin("icon_bg");
         this.bg.x = 5;
         addChild(this.bg);
         this.overBg = UIManager.getUISkin("focus_general");
         this.overBg.setSize(70,70);
         this.overBg.x = 5;
         this.overBg.visible = false;
         addChild(this.overBg);
         this.selectedbg = UIManager.getUISkin("selected_general");
         this.selectedbg.x = 1;
         this.selectedbg.y = -4;
         this.selectedbg.setSize(78,78);
         this.icon = new Icon();
         this.icon.setMask(68,68);
         this.icon.x = 5;
         this.icon.y = 0;
         addChild(this.icon);
         this.txt_name = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.txt_name.autoSize = "center";
         this.txt_name.x = 2;
         this.txt_name.y = 70;
         this.txt_name.width = 74;
         addChild(this.txt_name);
         this.selectSp = new Sprite();
         addChild(this.selectSp);
         this.teach_bj = UIManager.getUISkin("bj_teach");
         this.teach_bj.x = 45;
         this.teach_bj.y = -10;
         this.teach_bj.visible = false;
         addChild(this.teach_bj);
         this.bg1 = UIManager.getUISkin("petSayWord_bg");
         this.bg1.setSize(113,60);
         this.bg1.y = -35;
         addChild(this.bg1);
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
         return 78;
      }
      
      override public function get height() : Number
      {
         return 92;
      }
   }
}


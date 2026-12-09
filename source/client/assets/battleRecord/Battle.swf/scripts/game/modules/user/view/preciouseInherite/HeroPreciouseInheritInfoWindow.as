package game.modules.user.view.preciouseInherite
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.modules.user.HeroPreciouseInheritConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ScaleWindow;
   
   public class HeroPreciouseInheritInfoWindow extends ScaleWindow
   {
      
      public static const NAME:String = "HeroPreciouseInheritInfoWindow";
      
      public var group_bg:UISkin;
      
      public var okButton:Button;
      
      public var titleLabel:Label;
      
      public var line1:Label;
      
      public var line2:Label;
      
      public var line3:Label;
      
      public var line4:Label;
      
      public var spliteLine:UISkin;
      
      private const w:uint = 440;
      
      private const h:uint = 220;
      
      public function HeroPreciouseInheritInfoWindow()
      {
         super(UIManager.getUISkin("win_guide"));
         this.setSize(this.w,this.h);
         this.addUI();
         this.pane.x = 4;
         this.pane.y = 35;
         this.allowDrag = false;
      }
      
      private function addUI() : void
      {
         this.group_bg = UIManager.getUISkin("pane_bg_light");
         this.group_bg.x = 6;
         this.group_bg.y = -3;
         this.group_bg.width = 416;
         this.group_bg.height = 146;
         this.pane.addChild(this.group_bg);
         this.okButton = new Button(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_17,null,120,UIManager.getMultiUISkin("button_big"));
         this.okButton.x = 174;
         this.okButton.y = 147;
         this.okButton.width = 70;
         this.okButton.height = 28;
         this.pane.addChild(this.okButton);
         this.okButton.addEventListener(MouseEvent.CLICK,this.onClick);
         this.titleLabel = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_3,TextFormatLib.greenbig_14px,[FilterLib.glow_0x272727]);
         this.titleLabel.x = 178;
         this.titleLabel.y = 7;
         this.pane.addChild(this.titleLabel);
         this.line1 = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_12,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line1.x = 38;
         this.line1.y = 40;
         this.pane.addChild(this.line1);
         this.line2 = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_13,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line2.x = 38;
         this.line2.y = 63;
         this.pane.addChild(this.line2);
         this.line3 = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_14,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line3.x = 38;
         this.line3.y = 86;
         this.pane.addChild(this.line3);
         this.line4 = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_15,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line4.x = 38;
         this.line4.y = 109;
         this.pane.addChild(this.line4);
         this.spliteLine = UIManager.getUISkin("split_line2");
         this.spliteLine.x = 22;
         this.spliteLine.y = 32;
         this.spliteLine.width = 385;
         this.spliteLine.height = 2;
         this.pane.addChild(this.spliteLine);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}


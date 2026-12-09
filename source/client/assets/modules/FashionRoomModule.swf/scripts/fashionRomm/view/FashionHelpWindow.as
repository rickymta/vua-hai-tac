package fashionRomm.view
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class FashionHelpWindow extends PopUpWindow
   {
      
      public static const NAME:String = "FashionHelpWindow";
      
      private var titleLb:Label;
      
      private var helpTitleLbl:Label;
      
      private var helpLbl:Label;
      
      private var helpLastLbl:Label;
      
      public var confirmBtn:Button;
      
      private var groupBg:UISkin;
      
      public function FashionHelpWindow()
      {
         super(425,230,UIManager.getUISkin("win_guide"),true);
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.groupBg = UIManager.getUISkin("group_bg");
         addChild(this.groupBg);
         this.groupBg.width = 410;
         this.groupBg.height = 195;
         this.groupBg.x = 8;
         this.groupBg.y = 25;
         this.titleLb = new Label(Globalization.getString("fashionRoom.11"),TextFormatLib.format_0x00FF00_14px);
         addChild(this.titleLb);
         this.titleLb.x = 180;
         this.titleLb.y = 28;
         this.helpTitleLbl = new Label(Globalization.getString("fashionRoom.8"),TextFormatLib.format_0xffed89_14px);
         addChild(this.helpTitleLbl);
         this.helpTitleLbl.x = 20;
         this.helpTitleLbl.y = 50;
         this.helpLbl = new Label(Globalization.getString("fashionRoom.9"),TextFormatLib.format_0xffed89_14px);
         addChild(this.helpLbl);
         this.helpLbl.x = 20;
         this.helpLbl.y = 80;
         this.helpLbl.width = 350;
         this.helpLbl.multiline = true;
         this.helpLbl.wordWrap = true;
         this.helpLastLbl = new Label(Globalization.getString("fashionRoom.10"),TextFormatLib.format_0xffed89_14px);
         addChild(this.helpLastLbl);
         this.helpLastLbl.x = 20;
         this.helpLastLbl.y = this.helpLbl.y + this.helpLbl.height + 10;
         this.confirmBtn = new Button(Globalization.getString("Gl.161"),null,80,UIManager.getMultiUISkin("button_big"));
         addChild(this.confirmBtn);
         this.confirmBtn.x = 170;
         this.confirmBtn.y = this.helpLastLbl.y + 60;
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}


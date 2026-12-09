package view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class BigTowerTipOfTowerFight extends UISprite
   {
      
      public var textBg:UISkin;
      
      public var txt:Label;
      
      public function BigTowerTipOfTowerFight()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.textBg = UIManager.getUISkin("info_bg");
         this.textBg.setSize(200,200);
         this.textBg.x = 10;
         this.textBg.y = 10;
         addChild(this.textBg);
         this.txt = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.txt.multiline = true;
         this.txt.wordWrap = true;
         this.txt.width = 190;
         this.txt.x = 20;
         this.txt.y = 15;
         addChild(this.txt);
      }
   }
}


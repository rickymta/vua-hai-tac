package dailySign
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class DateList extends UISprite
   {
      
      public var bg:UISkin;
      
      public var dateNumTxt:Label;
      
      public var dateTxt:Label;
      
      public var sign:UISkin;
      
      public function DateList()
      {
         super();
         this.bg = UIManager.getUISkin("signDayBg");
         this.bg.setSize(47,27);
         addChild(this.bg);
         this.dateNumTxt = new Label("",TextFormatLib.format_0x633911_18px,[FilterLib.glow_0xfff8be]);
         this.dateNumTxt.x = 2;
         this.dateNumTxt.autoSize = "center";
         this.dateNumTxt.width = 47;
         addChild(this.dateNumTxt);
         this.dateTxt = new Label("",new TextFormat("Verdana",18,11706452),[FilterLib.glow_0xf6e9b1]);
         this.dateTxt.x = 2;
         this.dateTxt.autoSize = "center";
         this.dateTxt.width = 47;
         addChild(this.dateTxt);
         this.sign = UIManager.getUISkin("signDay");
         this.sign.setSize(47,27);
         this.sign.visible = false;
         addChild(this.sign);
      }
      
      public function setDate(param1:int, param2:Boolean = false) : void
      {
         if(param2)
         {
            this.dateNumTxt.visible = false;
            this.dateTxt.text = String(param1);
         }
         else
         {
            this.dateTxt.visible = false;
            this.dateNumTxt.text = String(param1);
         }
      }
   }
}


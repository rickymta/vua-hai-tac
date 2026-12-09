package kingPeakRank.mvc.view.contribPrize
{
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class PopularItem extends UISprite
   {
      
      public var bg:UISkin;
      
      public var rank_label:Label;
      
      public var prize_label:Label;
      
      public function PopularItem()
      {
         super();
         this.bg = UIManager.getUISkin("stridePrizeBg");
         this.bg.setSize(273,22);
         this.addChild(this.bg);
         this.rank_label = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.rank_label.autoSize = TextFieldAutoSize.CENTER;
         this.rank_label.x = 0;
         this.rank_label.width = 100;
         addChild(this.rank_label);
         this.prize_label = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.prize_label.autoSize = TextFieldAutoSize.CENTER;
         this.prize_label.x = 110;
         this.prize_label.width = 150;
         addChild(this.prize_label);
      }
      
      public function setData(param1:Object, param2:int) : void
      {
         this.rank_label.text = "" + int(param2 + 1);
         var _loc3_:int = int(param1);
         this.prize_label.text = "" + _loc3_;
         this.rank_label.y = this.bg.height - this.rank_label.height >> 1;
         this.prize_label.y = this.bg.height - this.prize_label.height >> 1;
      }
   }
}


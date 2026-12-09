package answerActivity.view
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class AwardLbContent extends UISprite
   {
      
      public var lab1:Label;
      
      public var lab2:Label;
      
      public var lab3:Label;
      
      public function AwardLbContent()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.lab1 = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         addChild(this.lab1);
         this.lab2 = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         addChild(this.lab2);
         this.lab2.y = this.lab1.y + 30;
         this.lab3 = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         addChild(this.lab3);
         this.lab3.y = this.lab2.y + 30;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}


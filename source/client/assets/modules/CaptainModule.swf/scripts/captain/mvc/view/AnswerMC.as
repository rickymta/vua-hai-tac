package captain.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class AnswerMC extends UISprite
   {
      
      private var bg:UISkin;
      
      private var txt_answer:Label;
      
      private var txt_prize:Label;
      
      public function AnswerMC()
      {
         super();
         this.buttonMode = true;
         this.bg = UIManager.getUISkin("npcDialogSelect");
         this.bg.y = -2;
         this.bg.width = 280;
         this.bg.visible = false;
         addChild(this.bg);
         addChild(UIManager.getUISkin("arrow_radio"));
         this.txt_answer = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_answer.x = 15;
         addChild(this.txt_answer);
         this.txt_prize = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_prize.x = 170;
         addChild(this.txt_prize);
         addEventListener(MouseEvent.ROLL_OVER,this.overHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.outHandler);
      }
      
      private function outHandler(param1:MouseEvent) : void
      {
         this.bg.visible = false;
      }
      
      private function overHandler(param1:MouseEvent) : void
      {
         this.bg.visible = true;
      }
      
      public function setData(param1:String, param2:String) : void
      {
         this.txt_answer.htmlText = param1;
         this.txt_prize.text = param2;
      }
   }
}


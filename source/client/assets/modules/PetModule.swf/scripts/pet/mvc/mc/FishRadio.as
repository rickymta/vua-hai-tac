package pet.mvc.mc
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   
   public class FishRadio extends RadioButton
   {
      
      private var txt_cost:Label;
      
      private var bg:UISkin = UIManager.getUISkin("line2");
      
      public function FishRadio(param1:UISkin, param2:String, param3:TextFormat = null, param4:TextFormat = null, param5:String = null)
      {
         this.bg.width = 185;
         this.bg.x = -2;
         this.bg.y = 30;
         addChild(this.bg);
         if(param1)
         {
            param1.x = 25;
            addChild(param1);
         }
         super(param2,param3,param5,selfClose,UIManager.getMultiUISkin("btn_radio2"));
         _textLabel.y = 10;
         _textLabel.x += 5;
         this.txt_cost = new Label("",param4,[FilterLib.glow_0x272727]);
         this.txt_cost.x = 70;
         this.txt_cost.y = _textLabel.y - 5;
         addChild(this.txt_cost);
      }
      
      public function setCost(param1:String) : void
      {
         this.txt_cost.htmlText = param1;
      }
      
      override public function get width() : Number
      {
         return Number(this.txt_cost.x + this.txt_cost.width + 10);
      }
   }
}


package game.modules.pet.mvc.view.mc
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   
   public class DescRadioButton extends RadioButton
   {
      
      private var txt_cost:Label;
      
      private var bg:UISkin = UIManager.getUISkin("text_bg");
      
      private var _txtSpace:Number;
      
      public function DescRadioButton(param1:String, param2:TextFormat = null, param3:TextFormat = null, param4:String = null, param5:int = 54, param6:Number = 324)
      {
         this._txtSpace = param5;
         this.bg.setSize(param6,22);
         this.bg.x = -8;
         this.bg.y = -1;
         addChild(this.bg);
         super(param1,param2,param4,selfClose,UIManager.getMultiUISkin("btn_radio2"));
         this.txt_cost = new Label("",param3,[FilterLib.glow_0x272727]);
         this.txt_cost.x = _textLabel.x + _textLabel.textWidth + param5;
         this.txt_cost.y = _textLabel.y;
         addChild(this.txt_cost);
      }
      
      public function setCost(param1:String) : void
      {
         this.txt_cost.htmlText = param1;
      }
      
      override public function get width() : Number
      {
         return Number(this.txt_cost.x + this.txt_cost.width);
      }
      
      override public function set text(param1:String) : void
      {
         super.text = param1;
         if(!this.txt_cost)
         {
            return;
         }
         this.txt_cost.x = _textLabel.x + _textLabel.textWidth + this._txtSpace;
         this.txt_cost.y = _textLabel.y;
      }
   }
}


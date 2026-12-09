package partner.mvc.view
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   
   public class ModelRadioButton extends RadioButton
   {
      
      private var txt_cost:Label;
      
      private var bg:UISkin = UIManager.getUISkin("text_bg");
      
      public function ModelRadioButton(param1:String, param2:String, param3:TextFormat = null, param4:TextFormat = null, param5:String = null, param6:Boolean = false, param7:int = 0)
      {
         this.bg.setSize(196,22);
         this.bg.x = -8;
         this.bg.y = -3;
         addChild(this.bg);
         super(param1,param3,param5,param6,UIManager.getMultiUISkin("btn_radio2"));
         param7 = param7 ? param7 : 15;
         this.txt_cost = new Label(param2,param4,[FilterLib.glow_0x272727]);
         this.txt_cost.x = _textLabel.x + _textLabel.textWidth + param7;
         this.txt_cost.y = _textLabel.y;
         addChild(this.txt_cost);
      }
   }
}


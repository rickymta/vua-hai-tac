package spirit.mvc.mc
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   
   public class TxtRadioButton extends RadioButton
   {
      
      private var txt_add:Label;
      
      private var bg:UISkin;
      
      private var _addSpace:Number;
      
      public function TxtRadioButton(param1:String, param2:TextFormat = null, param3:TextFormat = null, param4:String = null, param5:int = 10)
      {
         this._addSpace = param5;
         super(param1,param2,param4,selfClose,UIManager.getMultiUISkin("btn_radio2"));
         this.txt_add = new Label("",param3,[FilterLib.glow_0x272727]);
         this.txt_add.x = _textLabel.x + _textLabel.textWidth + this._addSpace;
         this.txt_add.y = _textLabel.y;
         addChild(this.txt_add);
      }
      
      public function setAddTxt(param1:String) : void
      {
         this.txt_add.htmlText = param1;
      }
      
      override public function get width() : Number
      {
         return Number(this.txt_add.x + this.txt_add.width);
      }
      
      override public function set text(param1:String) : void
      {
         super.text = param1;
         if(!this.txt_add)
         {
            return;
         }
         this.txt_add.x = _textLabel.x + _textLabel.textWidth + this._addSpace;
         this.txt_add.y = _textLabel.y;
      }
      
      public function setBgSkin(param1:String = "", param2:Number = 0, param3:Number = 0, param4:Number = 0, param5:Number = 0) : void
      {
         this.bg && this.bg.parent && this.bg.parent.removeChild(this.bg);
         this.bg = UIManager.getUISkin(param1);
         if(!this.bg)
         {
            return;
         }
         this.bg.x = param2;
         this.bg.y = param3;
         this.bg.setSize(param4,param5);
         addChildAt(this.bg,0);
      }
   }
}


package devilfruittreemodule.mvc.view.components
{
   import flash.text.TextFormat;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TopItemComp extends UISprite
   {
      
      private var _idLabel:Label;
      
      private var _nameLabel:Label;
      
      private var _valueLabel:Label;
      
      public function TopItemComp(param1:TextFormat, param2:Number = 22, param3:Number = 132)
      {
         super();
         this._idLabel = addChild(new Label("",param1)) as Label;
         this._idLabel.x = 0;
         this._idLabel.y = 0;
         this._nameLabel = addChild(new Label("",param1)) as Label;
         this._nameLabel.x = param2;
         this._valueLabel = addChild(new Label("",param1)) as Label;
         this._valueLabel.x = param3;
      }
      
      public function setData(param1:String, param2:String, param3:String, param4:String = null) : void
      {
         this._idLabel.text = param1;
         this._nameLabel.text = param2;
         this._valueLabel.text = param3;
         if(int(param1) > 99)
         {
            this._nameLabel.x = this._idLabel.x + this._idLabel.textWidth + 4;
         }
         if(Boolean(param4) && param4 != "")
         {
            setToolTip(param4,UISprite.CENTER_MIDDLE);
         }
      }
      
      public function get valueLabel() : Label
      {
         return this._valueLabel;
      }
   }
}


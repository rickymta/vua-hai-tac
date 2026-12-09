package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.text.TextFormat;
   import flash.utils.getDefinitionByName;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import mmo.ui.control.label.Label;
   
   public class TipAbleLabel extends UISprite implements IToolTipAble
   {
      
      public var label:Label;
      
      public var value:String = "2.0";
      
      private var _num:Bitmap;
      
      private var _valueString:String;
      
      private var _propertyEffect:MovieClip;
      
      public function TipAbleLabel(param1:String = "", param2:TextFormat = null)
      {
         super();
         CustomToolTipManager.instance.add(this);
         this._num = new Bitmap();
         this._num.y = 2;
         this.addChild(this._num);
      }
      
      public function get toolTipData() : Object
      {
         return this.value as Object;
      }
      
      public function get toolTipContentClass() : Class
      {
         return SingleToolTip;
      }
      
      public function set text(param1:String) : void
      {
         var _loc2_:Class = null;
         CustomToolTipManager.instance.remove(this);
         CustomToolTipManager.instance.add(this);
         if(this._valueString == null || this._valueString.toLocaleUpperCase() != param1.toLocaleUpperCase())
         {
            this._valueString = param1;
            this.resetbitmap();
            try
            {
               _loc2_ = getDefinitionByName(this._valueString) as Class;
               if(this._valueString.indexOf("SSSS") != -1)
               {
                  this._propertyEffect = new _loc2_() as MovieClip;
                  this._propertyEffect.y = 10;
                  this._propertyEffect.x = 15;
                  this.addChild(this._propertyEffect);
               }
               else if(this._valueString.indexOf("X") != -1)
               {
                  this._propertyEffect = new _loc2_() as MovieClip;
                  this._propertyEffect.y = 10;
                  this._propertyEffect.x = 15;
                  this.addChild(this._propertyEffect);
               }
               else
               {
                  this._num.bitmapData = new _loc2_() as BitmapData;
               }
            }
            catch(e:*)
            {
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.resetbitmap();
         CustomToolTipManager.instance.remove(this);
      }
      
      private function resetbitmap() : void
      {
         if(Boolean(this._num) && Boolean(this._num.bitmapData))
         {
            this._num.bitmapData.dispose();
            this._num.bitmapData = null;
         }
         if(this._propertyEffect)
         {
            this._propertyEffect.stop();
            this._propertyEffect.parent && this._propertyEffect.parent.removeChild(this._propertyEffect);
            this._propertyEffect = null;
         }
      }
   }
}


package application.view.components
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import mmo.ui.control.input.TextInput;
   import mmo.ui.control.label.Label;
   
   public class PropertySetter extends Sprite
   {
      
      private var _input:TextInput;
      
      private var _label:Label;
      
      private var _propertyTextName:String;
      
      private var _propertyName:String;
      
      private var _adt:PropertyADT;
      
      private var _data:Object;
      
      public var defaultWidth:uint = 100;
      
      public function PropertySetter(param1:String, param2:String, param3:Object, param4:PropertyADT = null, param5:uint = 100)
      {
         var _loc6_:TextField = null;
         var _loc7_:TextFormat = null;
         super();
         this.defaultWidth = param5;
         this._data = param3;
         this._propertyTextName = param1;
         this._propertyName = param2;
         if(param3 as Array)
         {
            if(param3[0] < 0)
            {
               this._input = new TextInput("",param5);
            }
            else
            {
               this._input = new TextInput(param3.toString(),param5);
            }
            this._adt = param4;
            _loc7_ = new TextFormat();
            _loc7_.size = 12;
            _loc7_.color = 16777215;
            this._label = new Label(this._propertyTextName,_loc7_);
            this.addChild(this._label);
            this.addChild(this._input);
            this._input.x = 90;
         }
      }
      
      public function saveADT() : void
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         if(this._input)
         {
            _loc1_ = this._input.text;
            if(_loc1_.indexOf(",") >= 0)
            {
               _loc2_ = _loc1_.split(",");
               this._adt.defaultValue = _loc2_;
            }
            else if(int(_loc1_) >= 0)
            {
               if(Boolean(this._adt.datatype) && this._adt.datatype == "array")
               {
                  this._adt.defaultValue = [_loc1_];
               }
               else
               {
                  this._adt.defaultValue = _loc1_;
               }
            }
            else
            {
               this._adt.defaultValue = [];
            }
         }
      }
      
      public function get value() : Object
      {
         return this._data;
      }
      
      public function get propertyName() : String
      {
         return this._propertyName;
      }
      
      public function get adt() : PropertyADT
      {
         return this._adt;
      }
   }
}


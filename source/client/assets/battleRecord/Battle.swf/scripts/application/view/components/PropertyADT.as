package application.view.components
{
   public class PropertyADT
   {
      
      public static const SHOW_BY_INPUT:String = "input";
      
      public static const SHOW_BY_LIST:String = "list";
      
      private var _propertyTextName:String;
      
      private var _propertyName:String;
      
      private var _defaultValue:Object;
      
      private var _showType:String = "input";
      
      private var _defaultList:Array;
      
      private var data:Object;
      
      private const TAG_TEXT_NAME:String = "nickName";
      
      private const TAG_NAME:String = "name";
      
      private const TAG_DEFAULT_VALUE:String = "defaultValue";
      
      private const TAG_SHOW_TYPE:String = "showType";
      
      private const TAG_DATA_TYPE:String = "datatype";
      
      public function PropertyADT(param1:Object)
      {
         super();
         this.data = param1;
         this.getValue();
      }
      
      private function getValue() : void
      {
         this._propertyTextName = this.data[this.TAG_TEXT_NAME];
         this._propertyName = this.data[this.TAG_NAME];
         this._defaultValue = this.data[this.TAG_DEFAULT_VALUE];
         this._showType = this.data[this.TAG_SHOW_TYPE];
      }
      
      public function get propertyTextName() : String
      {
         return this._propertyTextName;
      }
      
      public function set propertyTextName(param1:String) : void
      {
         this._propertyTextName = param1;
      }
      
      public function get propertyName() : String
      {
         return this._propertyName;
      }
      
      public function set propertyName(param1:String) : void
      {
         this._propertyName = param1;
      }
      
      public function get defaultValue() : Object
      {
         return this._defaultValue;
      }
      
      public function set defaultValue(param1:Object) : void
      {
         this._defaultValue = param1;
      }
      
      public function get showType() : String
      {
         return this._showType;
      }
      
      public function set showType(param1:String) : void
      {
         this._showType = param1;
      }
      
      public function get defaultList() : Array
      {
         return this._defaultList;
      }
      
      public function set defaultList(param1:Array) : void
      {
         this._defaultList = param1;
      }
      
      public function get datatype() : String
      {
         if(Boolean(this.data) && this.data.hasOwnProperty(this.TAG_DATA_TYPE))
         {
            return this.data[this.TAG_DATA_TYPE];
         }
         return null;
      }
   }
}


package game.items
{
   import flash.utils.Dictionary;
   
   public class ItemFunction implements IDescription
   {
      
      private static var _xml:XML;
      
      private static var ITEM_FUNCTIONS_DIC:Dictionary = new Dictionary();
      
      private var _data:XML;
      
      public function ItemFunction(param1:XML, param2:Multiton)
      {
         super();
         if(!param2)
         {
            throw new Error("多例不能实例化");
         }
         this._data = param1;
      }
      
      public static function initialization(param1:XML) : void
      {
         var _loc2_:XML = null;
         _xml = param1;
         for each(_loc2_ in _xml.children())
         {
            addFunction(new ItemFunction(_loc2_,new Multiton()));
         }
      }
      
      private static function addFunction(param1:ItemFunction) : void
      {
         var _loc2_:String = param1.id;
         if(hasFunction(_loc2_))
         {
            throw new Error("templateID:" + _loc2_ + " 已经存在.");
         }
         ITEM_FUNCTIONS_DIC[_loc2_] = param1;
      }
      
      private static function hasFunction(param1:String) : Boolean
      {
         return Boolean(ITEM_FUNCTIONS_DIC[param1]);
      }
      
      public static function getFunction(param1:String) : ItemFunction
      {
         if(!hasFunction(param1))
         {
            throw new Error("功能" + param1 + "不存在.");
         }
         return ITEM_FUNCTIONS_DIC[param1];
      }
      
      public static function listFunctions() : Vector.<ItemFunction>
      {
         var _loc2_:ItemFunction = null;
         var _loc1_:Vector.<ItemFunction> = Vector.<ItemFunction>([]);
         for each(_loc2_ in ITEM_FUNCTIONS_DIC)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public static function listFunctionStrings() : String
      {
         var _loc2_:ItemFunction = null;
         var _loc1_:String = "";
         for each(_loc2_ in ITEM_FUNCTIONS_DIC)
         {
            if(_loc1_)
            {
               _loc1_ += "\n" + _loc2_.toString();
            }
            else
            {
               _loc1_ += _loc2_.toString();
            }
         }
         return _loc1_;
      }
      
      public static function numFunctions() : int
      {
         return listFunctionID().length;
      }
      
      public static function listFunctionID() : Vector.<uint>
      {
         var _loc2_:* = undefined;
         var _loc1_:Vector.<uint> = Vector.<uint>([]);
         for(_loc2_ in ITEM_FUNCTIONS_DIC)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get id() : String
      {
         return this._data.@id;
      }
      
      public function get properties() : Vector.<String>
      {
         return Vector.<String>(this._data.@properties.split(","));
      }
      
      public function get description() : String
      {
         return this._data.@description;
      }
      
      public function get name() : String
      {
         return this._data.@name;
      }
      
      public function toString() : String
      {
         return "[id:" + this.id + "\tproperties:" + this.properties + "\tname:" + this.name + "\tdescription:" + this.description + "]";
      }
      
      public function getProperties() : Vector.<ItemProperty>
      {
         var _loc3_:String = null;
         var _loc1_:Vector.<ItemProperty> = Vector.<ItemProperty>([]);
         var _loc2_:Vector.<String> = this.properties;
         for each(_loc3_ in _loc2_)
         {
            _loc1_.push(ItemProperty.getProperty(_loc3_));
         }
         return _loc1_;
      }
      
      public function printProperties() : String
      {
         var _loc3_:ItemProperty = null;
         var _loc1_:String = "";
         var _loc2_:Vector.<ItemProperty> = this.getProperties();
         for each(_loc3_ in _loc2_)
         {
            if(_loc1_ == "")
            {
               _loc1_ += _loc3_;
            }
            else
            {
               _loc1_ += "\n" + _loc3_;
            }
         }
         return _loc1_;
      }
   }
}

class Multiton
{
   
   public function Multiton()
   {
      super();
   }
}

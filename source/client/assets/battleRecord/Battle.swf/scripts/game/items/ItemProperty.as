package game.items
{
   import flash.utils.Dictionary;
   
   public class ItemProperty implements IDescription
   {
      
      private static var _xml:XML;
      
      private static const ITEM_PROPERTIES_DIC:Dictionary = new Dictionary();
      
      private var _data:XML;
      
      public function ItemProperty(param1:XML, param2:Multiton)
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
            addProperty(new ItemProperty(_loc2_,new Multiton()));
         }
      }
      
      private static function addProperty(param1:ItemProperty) : void
      {
         var _loc2_:String = param1.id;
         if(hasProperty(_loc2_))
         {
            throw new Error("templateID:" + _loc2_ + " 已经存在.");
         }
         ITEM_PROPERTIES_DIC[_loc2_] = param1;
      }
      
      private static function hasProperty(param1:String) : Boolean
      {
         return Boolean(ITEM_PROPERTIES_DIC[param1]);
      }
      
      public static function getProperty(param1:String) : ItemProperty
      {
         if(!hasProperty(param1))
         {
            throw new Error("属性" + param1 + "不存在.");
         }
         return ITEM_PROPERTIES_DIC[param1];
      }
      
      public static function listProperties() : String
      {
         var _loc2_:ItemProperty = null;
         var _loc1_:String = "";
         for each(_loc2_ in ITEM_PROPERTIES_DIC)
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
      
      public static function numProperties() : int
      {
         return listPropertyID().length;
      }
      
      public static function listPropertyID() : Vector.<uint>
      {
         var _loc2_:* = undefined;
         var _loc1_:Vector.<uint> = Vector.<uint>([]);
         for(_loc2_ in ITEM_PROPERTIES_DIC)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get id() : String
      {
         return this._data.@id;
      }
      
      public function get name() : String
      {
         return this._data.@name;
      }
      
      public function get description() : String
      {
         return this._data.@description;
      }
      
      public function get type() : String
      {
         return this._data.@type;
      }
      
      public function get printPriority() : String
      {
         return this._data.@printPriority;
      }
      
      public function toString() : String
      {
         return "[id:" + this.id + "\tname:" + this.name + "\ttype:" + this.type + "\tprintPriority:" + this.printPriority + "\tdescription:" + this.description + "]";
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

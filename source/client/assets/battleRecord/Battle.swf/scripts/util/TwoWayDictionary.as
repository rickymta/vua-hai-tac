package util
{
   import flash.utils.Dictionary;
   
   public class TwoWayDictionary
   {
      
      private static const INSTANCE_MAP:Object = {};
      
      private var _key:String;
      
      private var _dic1:Dictionary;
      
      private var _dic2:Dictionary;
      
      public function TwoWayDictionary(param1:String, param2:Multiton)
      {
         super();
         if(!param2)
         {
            throw new Error("Multiton Error!");
         }
         this._dic1 = new Dictionary();
         this._dic2 = new Dictionary();
      }
      
      public static function getInstance(param1:String) : TwoWayDictionary
      {
         return INSTANCE_MAP[param1] = INSTANCE_MAP[param1] || new TwoWayDictionary(param1,new Multiton());
      }
      
      public static function deleteInstance(param1:String) : void
      {
         var _loc2_:TwoWayDictionary = null;
         if(INSTANCE_MAP[param1])
         {
            _loc2_ = INSTANCE_MAP[param1] as TwoWayDictionary;
            _loc2_.clear();
            _loc2_._key = null;
            _loc2_._dic1 = null;
            _loc2_._dic2 = null;
            delete INSTANCE_MAP[param1];
         }
      }
      
      public static function hasInstance(param1:String) : Boolean
      {
         return INSTANCE_MAP[param1];
      }
      
      public static function listKey() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in INSTANCE_MAP)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get key() : String
      {
         return this._key;
      }
      
      public function creat2WayLink(param1:Object, param2:Object) : void
      {
         this.delete2WayLink(param1);
         this.delete2WayLink(param2);
         this._dic1[param1] = param2;
         this._dic2[param2] = param1;
      }
      
      public function delete2WayLink(param1:Object) : void
      {
         if(this._dic1[param1])
         {
            delete this._dic2[this._dic1[param1]];
            delete this._dic1[param1];
         }
         if(this._dic2[param1])
         {
            delete this._dic1[this._dic2[param1]];
            delete this._dic2[param1];
         }
      }
      
      public function getObject(param1:Object) : Object
      {
         return this._dic1[param1] || this._dic2[param1];
      }
      
      public function check(param1:Object, param2:Object) : Boolean
      {
         if(this._dic1[param1] == param2 && this._dic2[param2] == param1)
         {
            return true;
         }
         if(this._dic2[param1] == param2 && this._dic1[param2] == param1)
         {
            return true;
         }
         return false;
      }
      
      public function clear() : void
      {
         var _loc1_:Object = null;
         for(_loc1_ in this._dic1)
         {
            this.delete2WayLink(_loc1_);
         }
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

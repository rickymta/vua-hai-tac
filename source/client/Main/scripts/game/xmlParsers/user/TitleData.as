package game.xmlParsers.user
{
   import flash.utils.Dictionary;
   
   public class TitleData
   {
      
      private var _xml:XML;
      
      public function TitleData()
      {
         super();
      }
      
      public function get titleType() : String
      {
         return this._xml.@type;
      }
      
      public function get titleTime() : String
      {
         return this._xml.@titleTime;
      }
      
      public function get titleUrl() : String
      {
         return this._xml.@titelUrl;
      }
      
      public function get titleDes() : String
      {
         return this._xml.@titleDes;
      }
      
      public function get titleName() : String
      {
         return this._xml.@titleName;
      }
      
      public function get titleID() : int
      {
         return this._xml.@titleID;
      }
      
      public function get color() : uint
      {
         return uint(this._xml.@color);
      }
      
      public function get ungetDesc() : String
      {
         return String(this._xml.@unget_desc);
      }
      
      public function get unget_type() : int
      {
         return int(this._xml.@unget_type);
      }
      
      public function get priority_level() : int
      {
         return int(this._xml.@priority_level);
      }
      
      public function get properties() : Array
      {
         if(String(this._xml.@properties) == "" || String(this._xml.@properties) == "0")
         {
            return [];
         }
         return String(this._xml.@properties).split("|");
      }
      
      public function setData(param1:XML) : void
      {
         this._xml = param1;
      }
      
      public function get propertiesAddValues() : Array
      {
         if(this._xml.@properties == "")
         {
            return [];
         }
         var _loc1_:Array = [];
         var _loc2_:Array = String(this._xml.@properties).split("|");
         var _loc3_:Array = String(this._xml.@values).split("|");
         var _loc4_:int = int(_loc2_.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc2_[_loc5_] != "")
            {
               _loc1_.push({
                  "property":_loc2_[_loc5_],
                  "value":_loc3_[_loc5_]
               });
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function get equipAddValues() : Dictionary
      {
         if(this._xml.@properties == "")
         {
            return null;
         }
         var _loc1_:Dictionary = new Dictionary();
         var _loc2_:Array = String(this._xml.@properties).split("|");
         var _loc3_:Array = String(this._xml.@values).split("|");
         var _loc4_:int = int(_loc2_.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc2_[_loc5_] != "")
            {
               _loc1_[_loc2_[_loc5_]] = _loc3_[_loc5_];
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function get unEquipPropertiesAddValues() : Array
      {
         if(this._xml.@properties_unweaponed == "")
         {
            return [];
         }
         var _loc1_:Array = [];
         var _loc2_:Array = String(this._xml.@properties_unweaponed).split("|");
         var _loc3_:Array = String(this._xml.@values_unweaponed).split("|");
         var _loc4_:int = int(_loc2_.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc2_[_loc5_] != "")
            {
               _loc1_.push({
                  "property":_loc2_[_loc5_],
                  "value":_loc3_[_loc5_]
               });
            }
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function getAddValueByPeopertyID(param1:int) : Number
      {
         if(this._xml.@properties == "")
         {
            return 0;
         }
         var _loc2_:int = 0;
         var _loc3_:Array = String(this._xml.@properties).split("|");
         var _loc4_:Array = String(this._xml.@values).split("|");
         var _loc5_:int = int(_loc3_.length);
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_)
         {
            if(int(_loc3_[_loc6_]) == param1)
            {
               _loc2_ += _loc4_[_loc6_];
            }
            _loc6_++;
         }
         return _loc2_;
      }
      
      public function getUnequipAddValueByPeopertyID(param1:int) : Number
      {
         if(this._xml.@properties == "")
         {
            return 0;
         }
         var _loc2_:int = 0;
         var _loc3_:Array = String(this._xml.@properties_unweaponed).split("|");
         var _loc4_:Array = String(this._xml.@values_unweaponed).split("|");
         var _loc5_:int = int(_loc3_.length);
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_)
         {
            if(int(_loc3_[_loc6_]) == param1)
            {
               _loc2_ += _loc4_[_loc6_];
            }
            _loc6_++;
         }
         return _loc2_;
      }
   }
}


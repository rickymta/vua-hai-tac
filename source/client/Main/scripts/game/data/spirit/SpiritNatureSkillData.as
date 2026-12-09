package game.data.spirit
{
   import flash.utils.Dictionary;
   
   public class SpiritNatureSkillData
   {
      
      private var _name:String;
      
      private var _icon:String;
      
      private var _description:String;
      
      public var changePropertyID:Array = [];
      
      public var increasePerLv:Array = [];
      
      private var _id:int;
      
      private var _lv:int;
      
      private var _lock:int;
      
      private var _addValue:Dictionary;
      
      public function SpiritNatureSkillData(param1:Object)
      {
         var _loc2_:String = null;
         super();
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
         this.setInfo(SpiritNatureSkillManager.instance.getPetSkillByID(this.id.toString()));
      }
      
      public function setInfo(param1:XML) : void
      {
         var _loc6_:Array = null;
         this.changePropertyID = [];
         this.increasePerLv = [];
         this._addValue = new Dictionary();
         this.icon = param1.attribute("icon");
         this.name = param1.attribute("name");
         this.description = param1.attribute("description");
         var _loc2_:String = param1.attribute("property");
         var _loc3_:Array = _loc2_.split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = String(_loc3_[_loc5_]).split("|");
            this._addValue[int(_loc6_[0])] = int(_loc6_[1]);
            this.changePropertyID.push(int(_loc6_[0]));
            this.increasePerLv.push(int(_loc6_[1]));
            _loc5_++;
         }
      }
      
      public function getPropertyValueByID(param1:int) : Number
      {
         return this._addValue[param1] ? Number(this._addValue[param1]) : 0;
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function get lv() : int
      {
         return this._lv;
      }
      
      public function set lv(param1:int) : void
      {
         this._lv = param1;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function set name(param1:String) : void
      {
         this._name = param1;
      }
      
      public function get icon() : String
      {
         return this._icon;
      }
      
      public function set icon(param1:String) : void
      {
         this._icon = param1;
      }
      
      public function get description() : String
      {
         return this._description;
      }
      
      public function set description(param1:String) : void
      {
         this._description = param1;
      }
   }
}


package game.data.pet
{
   import flash.utils.Dictionary;
   
   public class PetSkillData
   {
      
      private var _name:String;
      
      private var _icon:String;
      
      private var _description:String;
      
      private var _changePropertyID:Array;
      
      private var _increasePerLv:Array;
      
      private var _id:int;
      
      private var _lv:int;
      
      private var _lock:int;
      
      private var _addValue:Dictionary;
      
      public function PetSkillData(param1:Object)
      {
         var _loc2_:String = null;
         super();
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
         if(this.lv != 0)
         {
            this.setInfo(PetSkillManager.instance.getPetSkillByID(this.id.toString()));
         }
      }
      
      public function setInfo(param1:XML) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         this._addValue = new Dictionary();
         for each(_loc2_ in param1.attributes())
         {
            if(_loc2_.name() == "changePropertyID" || _loc2_.name() == "increasePerLv")
            {
               this[_loc2_.name().toString()] = _loc2_.split("|");
            }
            else
            {
               this[_loc2_.name().toString()] = _loc2_;
            }
         }
         _loc3_ = int(this.changePropertyID.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            if(!this._addValue[this.changePropertyID[_loc4_]])
            {
               this._addValue[this.changePropertyID[_loc4_]] = 0;
            }
            this._addValue[int(this.changePropertyID[_loc4_])] = this._addValue[int(this.changePropertyID[_loc4_])] + int(this.increasePerLv[_loc4_]);
            _loc4_++;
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
      
      public function get lock() : int
      {
         return this._lock;
      }
      
      public function set lock(param1:int) : void
      {
         this._lock = param1;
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
      
      public function get changePropertyID() : Array
      {
         return this._changePropertyID;
      }
      
      public function set changePropertyID(param1:Array) : void
      {
         this._changePropertyID = param1;
      }
      
      public function get increasePerLv() : Array
      {
         return this._increasePerLv;
      }
      
      public function set increasePerLv(param1:Array) : void
      {
         this._increasePerLv = param1;
      }
   }
}


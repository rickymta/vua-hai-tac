package game.xmlParsers.affix
{
   public final class AffixManager
   {
      
      private static var _data:XML;
      
      private static var _keyToInt:Object;
      
      public function AffixManager()
      {
         super();
      }
      
      public static function initAffixInfo(param1:XML) : void
      {
         _data = param1.copy();
         _keyToInt = new Object();
         var _loc2_:int = _data.children().length();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _keyToInt[String(_data.children()[_loc3_].@affixType)] = int(_data.children()[_loc3_].@id);
            _loc3_++;
         }
      }
      
      public static function creatAffix(param1:int, param2:Number) : IAffix
      {
         var affix:XMLList = null;
         var affixID:int = param1;
         var value:Number = param2;
         affix = _data.children().(@id == affixID);
         return new Affix(affixID,affix.@affixName,affix.@affixType,affix.@print,value,int(affix.attribute("class")));
      }
      
      public static function keyToInt(param1:String) : int
      {
         return _keyToInt[param1];
      }
   }
}

import game.Environment;
import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
import game.xmlParsers.affix.IAffix;

class Affix implements IAffix
{
   
   private var _id:int;
   
   private var _affixName:String;
   
   private var _print:String;
   
   private var _value:Number;
   
   private var _affixType:String;
   
   private var _valueClass:int;
   
   public function Affix(param1:int, param2:String, param3:String, param4:String, param5:Number, param6:int)
   {
      super();
      this._id = param1;
      this._affixName = param2;
      this._print = param4;
      if(param6 == 1)
      {
         this._value = 100 * param5 / Environment.PETSKILL_RATEBASE;
      }
      else if(param6 == 2)
      {
         this._value = param5 / Environment.PETSKILL_RATEBASE;
      }
      else
      {
         this._value = param5;
      }
      this._affixType = param3;
      this._valueClass = param6;
   }
   
   public function get id() : int
   {
      return this._id;
   }
   
   public function get affixName() : String
   {
      return this._affixName;
   }
   
   public function print() : String
   {
      if(this._id >= 35 && this._id <= 40)
      {
         return this._print.replace(/\{s\}/g,NumberHelper.getNumberString(this._value,4));
      }
      if(this._id == 3 || this._id == 4 || this._id == 5)
      {
         return this._print.replace(/\{s\}/g,NumberHelper.getNumberString(this._value,3));
      }
      return this._print.replace(/\{s\}/g,NumberHelper.getNumberString(this._value,2));
   }
   
   public function get value() : Number
   {
      return this._value;
   }
   
   public function get affixType() : String
   {
      return this._affixType;
   }
   
   public function get valueClass() : int
   {
      return this._valueClass;
   }
   
   public function updateValue(param1:Number) : void
   {
      if(this._valueClass == 1)
      {
         this._value = 100 * param1 / Environment.PETSKILL_RATEBASE;
      }
      else if(this._valueClass == 2)
      {
         this._value = param1 / Environment.PETSKILL_RATEBASE;
      }
      else
      {
         this._value = param1;
      }
   }
}
